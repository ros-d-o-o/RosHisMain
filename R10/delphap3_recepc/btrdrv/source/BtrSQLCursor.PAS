{**$D-,L-}
{$S-,R-,G+}
{F+}
{**********************************************************************}
{*  PROJEKT : DELPHI                                                  *}
{*  MODUL   : TBtrSQLCursor                                           *}
{*  OPIS    : Vmesnik za Scalable SQL                                 *}
{*  AVTOR   : DV                                                      *}
{**********************************************************************}
{*  SPREMEMBE                                                         *}
{**********************************************************************}
{*  DV   | mar   1996   | nova verzija za Delphi                      *}
{*  DV   | mar   1997   | nova verzija za Delphi 2                    *}
{*  DV   | jun   1997   | nova verzija za Delphi 3                    *}
{**********************************************************************}

unit BtrSQLCursor;

interface
uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, DBITypes, BtrTypes, BtrErr, SqlApi32, BtrConst, BtrFDesc, 
  BtrCursor, BtrDDF;

type
  TBtrSQLCursor = class(TBtrCursor)
  private
    FCursorID : SmallInt;             { interna oznaka kurzorja }

    procedure CheckSession;
    procedure OpenSQLSession;
  protected
    function InternalGet(Buffer:PChar;ukaz:Word;WithLock:Boolean):Integer;override;
    procedure InternalOpen(UpdateOptions.RequestLive:Boolean);
    procedure InternalClose;
    procedure InitFileDesc(UpdateOptions.RequestLive:Boolean);
  public
    constructor Create(DDF:TBtrDDF);override;
    destructor  Destroy;override;

    procedure InitRecord(Buffer:PChar);override;

    function GetBookmark(Buffer:PChar):Integer;override;
    function SetToBookmark(Buffer:PChar):Integer;override;

    function ModifyRecord(Buffer:PChar):Integer;override;
    function InsertRecord(Buffer:PChar):Integer;override;
    function DeleteRecord:Integer;override;

    procedure UnlockRecord;override;

    procedure QFree;override;
    function  QExec(PCursor : phDBICur):Integer;override;
    function  QSetParams(ParamsCount : Integer;
                         NameLen : Integer;
                         NameBuffer : PChar;
                         TextLen : Integer;
                         TextBuffer : PChar):Integer;override;
    function  QPrepare(SQLText : PChar;UpdateOptions.RequestLive:Boolean):Integer;override;
  published
    property CursorID : SmallInt read FCursorID;
  end;

function TruncStringParam(const PPar : string; ZSpar : PChar; MaxLen : Integer):PChar;

procedure ScalableSQLUnload;

implementation

var
  CurrentSQLSession : SmallInt = -1;

procedure ScalableSQLUnload;
begin
  XQLStop;
end;

function TruncStringParam(const PPar : string; ZSpar : PChar; MaxLen : Integer):PChar;
begin
  if Length(ppar)>=maxlen then
    begin
      Move(ppar[1],zspar[0],maxlen);
      Result := zspar;
    end
  else
    Result := StrPCopy(zspar,ppar);
end;


{ TBtrSQLCursor }

constructor TBtrSQLCursor.Create(DDF:TBtrDDF);
begin
  inherited Create(DDF);
end;

destructor TBtrSQLCursor.Destroy;

begin
  InternalClose;
  inherited Destroy;
end;

procedure TBtrSQLCursor.CheckSession;
begin
  if DDF.SQLSession=-1 then
    OpenSQLSession;
  if DDF.SQLSession<>CurrentSQLSession then
    begin
      BtrCheck(xPutSessionID(DDF.SQLSession));
      CurrentSQLSession := DDF.SQLSession;
    end;
end;

procedure TBtrSQLCursor.OpenSQLSession;
const
  NullPChar : PChar = #0;
var
  DataPath : array[0..63] of Char;
  SID : SmallInt;
begin
  TruncStringParam(DDF.DDFPath,Datapath,64);
  BtrCheck(XQLLogin (NullPChar,  { user }
                     NullPChar,  { password }
                     DataPath,   { DDF  path - samo pot !!! }
                     DataPath,   { search path }
                     NullPChar,  { reserved }
                     0));        { reserved }
  BtrCheck(xGetSessionID(SID));
  DDF.SQLSession := SID;
end;

procedure TBtrSQLCursor.InternalOpen(UpdateOptions.RequestLive:Boolean);
begin
  CheckSession;
  BtrCheck(XQLCursor(FCursorID));
end;

procedure TBtrSQLCursor.InitFileDesc(UpdateOptions.RequestLive:Boolean);
var
  RL,BMS,NOF : Word;
  FD:PBtrFieldDescList;
  NOS,NOI : Byte;

procedure InitDesc;
var
  DescBuf  : array[0..1024] of Char;
  DType,ISize,DPlaces,DLen,NLen : SmallInt;
  I : Integer;
  TmpBuf : PChar;
  RecL : SmallInt;
  RecC,RejC : LongInt;
  Status : Integer;

begin
  try
//    GetMem(DescBuf,1024);
    { prvi prehod - ugotovimo stevilo polj }
    NOF := 0;
    NOS := 0;
    NOI := 0;
    NLen := 1024;
    Status := XQLDescribe(CursorID,NOF+1,DType,ISize,DPlaces,
                      DLen,NLen,DescBuf[0]);
    while Status=0 do
      begin
        Inc(NOF);
        NLen := 1024;
        Status := XQLDescribe(CursorID,NOF+1,DType,ISize,DPlaces,
                          DLen,NLen,DescBuf[0]);
      end;
(*
    while XQLDescribe(CursorID,NOF+1,DType,ISize,DPlaces,
                      DLen,NLen,DescBuf[0])=0 do
      begin
        Inc(NOF);
        NLen := 1024;
      end;
*)
    FD := AllocMem(NOF * SizeOf(TBtrFieldDesc));

    { se enkrat skozi }
    RL := 2; { upostevamo besedo za dolzino zapisa }
    I  := 0;
    NLen := 1024;
    while XQLDescribe(CursorID,I+1,DType,ISize,DPlaces,
                      DLen,NLen,DescBuf[0])=0 do
      begin
        with FD^[i] DO
          begin
            if NLen > 20 then
              begin
                Move(DescBuf[0],Name[1],20);
                Name[0] := #20;
              end
            else
              begin
                Move(DescBuf[0],Name[1],NLen);
                Name[0] := Chr(NLen);
              end;
            DataType := DType;
            Offset   := RL;
            Size     := ISize;
            Dec      := DPlaces;
            Flags    := 0;
            FieldId  := DLen;
          end;
        Inc(RL,ISize);
        Inc(I);
        NLen := 1024;
      end;

    { po potrebi ugotovimo dolzino Bookmarka }
    BMS := SizeOf(AddressRec)+2; { upostevamo besedo za dolzino }
    if FileDesc.UpdateOptions.RequestLive then
      begin
        GetMem(TmpBuf,RL);
        try
          RecL := RL;
          RecC := 1;
          RejC := -1;
          Status := xFetch(CursorID,RecL,1,RecC,RejC,TmpBuf[0]);
          if Status=0 then { citanje je uspelo }
            begin
              { precitamo tekoco pozicijo - uporabimo kar DescBuf }
              RecL := 1024;
              RecC := 1;
              RejC := -1;
              Status := xFetch(CursorID,RecL,5,RecC,RejC,DescBuf[0]);
              if Status = 0 then
                begin
                  { prenesemo podatek o dolzini pozicije }
                  Move(DescBuf[0],BMS,2);
                  Inc(BMS,2); { in povecamo za besedo velikosti }
                end;
            end;
        finally
          FreeMem(TmpBuf,RL);
        end;
      end;
  finally
//    FreeMem(DescBuf,1024);
  end;
end;

begin
  FileDesc.UpdateOptions.RequestLive := UpdateOptions.RequestLive;
  InitDesc;
  FileDesc.SetData(RL,BMS,NOF,FD,NOS,NOI,nil);
end;

procedure TBtrSQLCursor.InternalClose;
var
  Status : Integer;
begin
  CheckSession;
  FFileDesc.ClearDesc;  { deinicializacija definicije polj }
  Status := XQLFree(CursorID);
  if Status <> 0 then
    BtrError(Status);
end;

procedure TBtrSQLCursor.QFree;
begin
  CheckSession;
  XQLFree(CursorID);
end;

function  TBtrSQLCursor.QExec(PCursor : phDBICur):Integer;
begin
  CheckSession;
  Result := XQLExec(CursorID);
  if Result = 0 then
    if PCursor<>nil then
      PCursor^ := HDBICur(Self);
end;

function TBtrSQLCursor.QSetParams(ParamsCount : Integer;
                                  NameLen : Integer;
                                  NameBuffer : PChar;
                                  TextLen : Integer;
                                  TextBuffer : PChar):Integer;
begin
  CheckSession;
  Result := XQLSubst(CursorID,ParamsCount,NameLen,NameBuffer[0],TextLen,TextBuffer[0]);
end;

function TBtrSQLCursor.QPrepare(SQLText : PChar;UpdateOptions.RequestLive:Boolean):Integer;
var
  SLen : SmallInt;
begin
  InternalOpen(UpdateOptions.RequestLive); { klice tudi CheckSession }
  Slen := StrLen(SQLText);
  Result := XQLCompile(CursorID,Slen,SQLText[0]);
  if Result < 0 then { Opozorila ignoriramo }
    Result := 0;
  InitFileDesc(UpdateOptions.RequestLive);
end;

function TBtrSQLCursor.InternalGet(Buffer:PChar;Ukaz:Word;WithLock:Boolean):Integer;
{ splosni GET }
var
  RecL : SmallInt;
  RecC,RejC : LongInt;
begin
  CheckSession;
  RecL := FileDesc.RecLen;
  RecC := 1;
  RejC := -1;
  if WithLock then
    Ukaz := Ukaz+4096; { no-wait lock with explicit unlock }
  if FileDesc.UpdateOptions.RequestLive then
    Result := xFetch(CursorID,RecL,Ukaz,RecC,RejC,Buffer[0])
  else
    begin
      Result := XQLFetch(CursorID,Ukaz,RecL,Buffer[0],RecC,0,0);
      if (Result=-109) then { opozorilo o EOF }
        if RecC=0 then
          Result := beEND_OF_FILE
        else
          Result := 0;
    end;

  if Result = 0 then
    FState := 0; { v normalno stanje }
end;

function TBtrSQLCursor.GetBookmark(Buffer:PChar):Integer;
var
  RecL : SmallInt;
  RecC,RejC : LongInt;
begin
  CheckSession;
  RecL := FileDesc.BookMarkSize;
  RecC := 1;
  RejC := 0;
  Result := xFetch(CursorID,RecL,5,RecC,RejC,Buffer[0]);
end;

function TBtrSQLCursor.SetToBookmark(Buffer:PChar):Integer;
var
  RecL : SmallInt;
  RecC,RejC : LongInt;
  TmpBuf : PChar;
begin
  CheckSession;
  GetMem(TmpBuf,FileDesc.RecLen);
  try
    Move(Buffer[0],TmpBuf[0],FileDesc.BookMarkSize);
    RecL := FileDesc.RecLen;
    RecC := 1;
    RejC := -1;
//    if FileDesc.UpdateOptions.RequestLive then
    Result := xFetch(CursorID,RecL,0+256,RecC,RejC,TmpBuf[0])
//    else
//      Result := XQLFetch(CursorID,0+256,RecL,TmpBuf[0],RecC,0,0);
  finally
    FreeMem(TmpBuf,FileDesc.RecLen);
  end;
end;

(*
function  TBtrSQLCursor.DBGetDirectLock(PosiB,DataB:PChar):Integer;
var
  RecL : SmallInt;
  RecC,RejC : LongInt;
begin
  CheckSession;
  RecC := 1;
  RejC := -1;
  RecL := FileDesc.RecLen;
  Move(PosiB[0],DataB[0],FileDesc.BookMarkSize);
  if FileDesc.UpdateOptions.RequestLive then
    Result := xFetch(CursorID,RecL,0+256+4096,RecC,RejC,DataB[0])
  else
    Result := XQLFetch(CursorID,0+256+4096,RecL,DataB[0],RecC,0,0);
end;
*)

procedure TBtrSQLCursor.InitRecord(Buffer:PChar);
begin
  FillChar(Buffer[2],FileDesc.RecLen-2,0); { ne inicializiramo dolzine }
end;

function  TBtrSQLCursor.InsertRecord(Buffer:PChar):Integer;
const
  TableNames : PChar = '*.*';
var
  TableC : SmallInt;
  RecC   : LongInt;
begin
  CheckSession;
  TableC := 1;
  RecC   := 1;
  Result := xInsert(CursorID,TableC,TableNames[0],RecC,Buffer[0]);
  FState := 0; { v normalno stanje }
end;

function TBtrSQLCursor.ModifyRecord(Buffer:PChar):Integer;
const
  TableNames : PChar = '*.*';
var
  TableC : SmallInt;
  RecC   : LongInt;
begin
  CheckSession;
  TableC := 1;
  RecC   := 1;
  Result := xUpdate(CursorID,TableC,TableNames[0],RecC,Buffer[0]);
  FState := 0; { v normalno stanje }
end;

function TBtrSQLCursor.DeleteRecord:Integer;
const
  TableNames : PChar = '*.*';
var
  TableC : SmallInt;
  RecC   : LongInt;
begin
  CheckSession;
  TableC := 1;
  RecC   := 1;
  Result := xRemove(CursorID,TableC,TableNames[0],RecC);
  FState := 0; { v normalno stanje }
end;

procedure TBtrSQLCursor.UnlockRecord;
var
  RecL : SmallInt;
  RecC,RejC : LongInt;
  DummyB : array[0..3] of char;
begin
  CheckSession;
  RecL := 0;
  RecC := 0;
  RejC := 0;
  if FileDesc.UpdateOptions.RequestLive then
    xFetch(CursorID,RecL,7,RecC,RejC,DummyB[0])
  else
    XQLFetch(CursorID,7,RecL,DummyB[0],RecC,0,0);
end;

initialization
  RegisterClass(TBtrSQLCursor);
finalization
//  XQLStop;
end.
