{**$D-,L-}
{$S-,R-,G+,V-}
{F+}
{**********************************************************************}
{*  PROJEKT : DELPHI                                                  *}
{*  MODUL   : BtrCursor                                               *}
{*  OPIS    : Splosni kurzor za Btrieve                               *}
{*  AVTOR   : DV                                                      *}
{**********************************************************************}
{*  SPREMEMBE                                                         *}
{**********************************************************************}
{*  DV   | jun   1997   | nova verzija za Delphi 3.0                  *}
{**********************************************************************}

unit BtrCursor;
interface
uses
  BtrFDesc, DB, Classes, BtrDDF;

const
  MAX_FILTER = 5; { maksimalno stevilo filtrov }

type
  TBtrCursor = class(TPersistent)
  protected
    FFileDesc : TBtrFileDesc;
    FDDF      : TBtrDDF;

    FState : Byte;                    { stanje datoteke }
                                      { 0 - normal }
                                      { 1 - pred prvim zapisom }
                                      { 2 - za zadnjim zapisom }

    { filtri }
    FFilterActivated : Boolean;       { True, ce je aktiven kaksni filter }
    FFilters : array[0..MAX_FILTER-1] of Pointer;{ splosni seznam filtrov }
    FNoOfFil : Integer;               { stevilo podanih filtrov }

    function ApplyFilter(Buffer:PChar;Forw:Boolean):Integer;virtual;
    function InternalAddFilter(FilHan : Pointer):Integer;
    function InternalRemoveFilter(FilHan : Pointer):Integer;
    function ActiveFilterExists:Boolean;

    function InternalGet(Buffer:PChar;Ukaz:Word;WithLock:Boolean):Integer;virtual;abstract;
    procedure AcceptRecord(Buffer:PChar;var Accept:Boolean);
  public
    constructor Create(DDF:TBtrDDF);virtual;
    destructor Destroy;override;

    function Open(const TableName,IndexName:string):Integer;virtual; abstract;

    function SetToBegin : Integer; virtual;
    function SetToEnd : Integer; virtual;

    procedure InitRecord(Buffer:PChar);virtual;

    function GetCurrentRecord(Buffer:PChar):Integer;virtual;
    function GetCurrentRecordWLock(Buffer:PChar):Integer;virtual;
    function GetNextRecord(Buffer:PChar):Integer;virtual;
    function GetPriorRecord(Buffer:PChar):Integer;virtual;
    function GetRecordForKey(FieldCount,PartialKeyLen:Integer;
                             Buf,ResBuf:PChar;
                             SkipRangeFields:Boolean):Integer;virtual;abstract;
    function SetToKey(SearchCond:Word;FieldCount:Integer;Buf:PChar;SkipRangeFields:Boolean):Integer;virtual;abstract;

    function CloneCursor(var NewCursor:TBtrCursor):Integer;virtual;abstract;
    function SetToCursor(Source:TBtrCursor):Integer;virtual;abstract;

    function GetBookmark(Buffer:PChar):Integer;virtual;abstract;
    function SetToBookmark(Buffer:PChar):Integer;virtual;abstract;
    function CompareBookmarks(Bookmark1, Bookmark2:TBookmark;
                              var Res : Integer):Integer;virtual;

    function ModifyRecord(Buffer:PChar):Integer;virtual;abstract;
    function InsertRecord(Buffer:PChar):Integer;virtual;abstract;
    function DeleteRecord:Integer;virtual;abstract;

    procedure UnlockRecord;virtual;abstract;

    function  GetExactRecordCount(var RecCo:Integer):Integer;virtual;

    procedure GetIndexInfo(var IndexFieldCount: Integer;var IndexFieldMap:DBIKey;
                           var CaseInsensitive:Boolean;var KeyLen:Word);virtual;
    function  SwitchToIndex(const IndexName:string):Integer;virtual;


    function  SetRange(KeyItself,SameKey : Boolean;
      StartFieldCount:Byte;StartKey:PChar;StartInclusive:Boolean;
      EndFieldCount:Byte;EndKey:PChar;EndInclusive:Boolean):Integer;virtual;
    function  ResetRange:Integer;virtual;
    function  NoOfRangeFields:Integer;virtual; { vrne stevilo polj v kjucu ranga }

    { delo s filtri }

    function AddFilter(DS:Integer;FF,FD:Pointer;Pri:Integer;var FilHan:HDBIFilter):Integer;
    function DropFilter(FilHan:HDBIFilter):Integer;
    function ActivateFilter(FilHan:HDBIFilter):Integer;
    function DeActivateFilter(FilHan:HDBIFilter):Integer;

    { delo z blobi }

    function OpenBlob(Buffer:PChar;OpenMode:DbiOpenMode;State:TDataSetState):Integer;virtual;abstract;
    function FreeBlob:Integer;virtual;abstract;
    function GetBlob(Position : Integer; NoOfBytes : Integer;
                     P : Pointer; var Readed : Integer):Integer;virtual;abstract;
    function PutBlob(Position : LongInt; NoOfBytes : Integer;
                     P : Pointer):Integer;virtual;abstract;
    function TruncateBlob(Position : Integer):Integer;virtual;abstract;
    function GetBlobSize(var BlobSize : Integer):Integer;virtual;abstract;

    { delo z SQL }
    procedure QFree;virtual;
    function  QExec(PCursor : phDBICur):Integer;virtual;
    function  QSetParams(ParamsCount : Integer;
                         NameLen : Integer;
                         NameBuffer : PChar;
                         TextLen : Integer;
                         TextBuffer : PChar):Integer;virtual;
    function QPrepare(SQLText : PChar;UpdateOptions.RequestLive:Boolean):Integer;virtual;

    property FileDesc : TBtrFileDesc read FFileDesc;
    property DDF : TBtrDDF read FDDF;
  end;

  TBtrCursorClass = class of TBtrCursor;

implementation
uses
  SysUtils, BtrConst;

type
  RecordFilterFunct = function (DataSet : Integer; RecBuf: Pointer; RecNo: Integer): Smallint; stdcall;

  TBtrFilter = class
  private
    FPriority   : Integer;
    FActive     : Boolean;
    FFilterData : Pointer;
    FDataSet    : Integer;
    FFilterFunct : RecordFilterFunct;
  public
    constructor Create(DS:Integer;FF:RecordFilterFunct;FD:Pointer;Pri:Integer);
    procedure AcceptRecord(Buffer:PChar;var Accept:Boolean);virtual;
  end;


constructor TBtrCursor.Create(DDF:TBtrDDF);
begin
  inherited Create;
  FFileDesc := TBtrFileDesc.Create;
  FDDF := DDF;
end;

destructor TBtrCursor.Destroy;
begin
  FFileDesc.Free;
  inherited Destroy;
end;

function TBtrCursor.SetToBegin : Integer;
begin
  FState := 1; { pred zacetkom }
  Result := 0;
end;

function TBtrCursor.SetToEnd : Integer;
begin
  FState := 2; { za koncem }
  Result := 0;
end;

procedure TBtrCursor.InitRecord(Buffer:PChar);
begin
  FillChar(Buffer^,FileDesc.RecLen,0);
end;

function TBtrCursor.GetNextRecord(Buffer:PChar):Integer;
begin
  if FState = 1 then { pred prvim }
    Result := InternalGet(Buffer,1,False) { first }
  else if FState = 2 then
    Result := beEND_OF_FILE
  else
    Result := InternalGet(Buffer,2,False);
  if (Result = 0) and FFilterActivated then
    Result := ApplyFilter(Buffer,True);
end;

function TBtrCursor.GetPriorRecord(Buffer:PChar):Integer;
begin
  if FState = 2 then { za zadnjim }
    Result := InternalGet(Buffer,4,False) { last }
  else if FState = 1 then { pred prvim }
    Result := beEND_OF_FILE
  else
    Result := InternalGet(Buffer,3,False);
  if (Result = 0) and FFilterActivated then
    Result := ApplyFilter(Buffer,False);
end;

function TBtrCursor.GetCurrentRecord(Buffer:PChar):Integer;
var
  Accept : Boolean;
begin
  if (FState <> 0) then { zunaj obsega }
    begin
      Result := beEND_OF_FILE;
      Exit;
    end
  else
    Result := InternalGet(Buffer,0,False);
  if (Result = 0) and FFilterActivated then
    begin
      Accept := True;
      AcceptRecord(Buffer,Accept);
      if not Accept then
        Result := beEND_OF_FILE;
    end;
  if Result=beEND_OF_FILE then { ce smo izgubili pozicijo tekocega }
    FState := 1; { se postavimo pred prvim }
end;

function TBtrCursor.GetCurrentRecordWLock(Buffer:PChar):Integer;
begin
  if (FState <> 0) then { zunaj obsega }
    Result := beEND_OF_FILE
  else
    Result := InternalGet(Buffer,0,True);
end;

function TBtrCursor.GetExactRecordCount(var RecCo:Integer):Integer;
var
  TmpState   : Byte;
  BookmarkBuffer : array[0..255] of Char; { splosni buffer za Bookmark }
begin
  Result := 0;
  RecCo := 0;

  { zapomnimo si tekoce stanje }
  TmpState := FState;

  if TmpState=0 then  { ali si je potrebno zapomniti pozicijo }
    GetBookmark(BookmarkBuffer);

  if InternalGet(nil,1,False) = 0 then { first }
    repeat
      Inc(RecCo);
    until InternalGet(nil,2,False) <> 0; { next }

  if TmpState=0 then  { ali je potrebno obnoviti pozicijo }
    SetToBookmark(BookmarkBuffer);

  FState := TmpState; { prejsnje stanje }
end;

function TBtrCursor.CompareBookmarks(Bookmark1, Bookmark2:TBookmark;
                                     var Res : Integer):Integer;
begin
  Result := 0;
  if CompareMem(Bookmark1,Bookmark2,FileDesc.BookMarkSize) then
    Res := 0
  else
    Res := 1;
end;

function TBtrCursor.SwitchToIndex(const IndexName:string):Integer;
begin
  Result := 0;
end;

procedure TBtrCursor.GetIndexInfo(var IndexFieldCount: Integer;
                                  var IndexFieldMap:DBIKey;
                                  var CaseInsensitive:Boolean;
                                  var KeyLen:Word);
begin
  IndexFieldCount := 0;
  CaseInsensitive := True;
  KeyLen := 0;
end;

function TBtrCursor.SetRange(KeyItself,SameKey : Boolean;
      StartFieldCount:Byte;StartKey:PChar;StartInclusive:Boolean;
      EndFieldCount:Byte;EndKey:PChar;EndInclusive:Boolean):Integer;
begin
  Result := 0;
end;

function TBtrCursor.ResetRange:Integer;
begin
  Result := 0;
end;

function TBtrCursor.NoOfRangeFields:Integer;
{ vrne stevilo polj v kjucu ranga }
begin
  Result := 0;
end;

{ delo z SQL }

procedure TBtrCursor.QFree;
begin
end;

function TBtrCursor.QExec(PCursor : phDBICur):Integer;
begin
  Result := 1;
end;

function TBtrCursor.QSetParams(ParamsCount : Integer;
                               NameLen : Integer;
                               NameBuffer : PChar;
                               TextLen : Integer;
                               TextBuffer : PChar):Integer;
begin
  Result := 1;
end;

function TBtrCursor.QPrepare(SQLText : PChar;UpdateOptions.RequestLive:Boolean):Integer;
begin
  Result := 1;
end;


{ delo s filtri }

constructor TBtrFilter.Create(DS:Integer;FF:RecordFilterFunct;FD:Pointer;Pri:Integer);
begin
  FPriority := Pri;
  FFilterData := FD;
  FDataSet := DS;
  FFilterFunct := FF;
end;

procedure TBtrFilter.AcceptRecord(Buffer:PChar;var Accept:Boolean);
begin
  Accept := FFilterFunct(FDataSet,Buffer,0)<>0;
end;

function TBtrCursor.ApplyFilter(Buffer:PChar;Forw:Boolean):Integer;
var
  Accept : Boolean;
begin
  Result := 0;
  repeat
    Accept := True;
    AcceptRecord(Buffer,Accept);
    if not Accept then
      if Forw then
        Result := InternalGet(Buffer,2,False)
      else
        Result := InternalGet(Buffer,3,False);
  until (Result<>0) or Accept;
end;

function TBtrCursor.InternalAddFilter(FilHan : Pointer):Integer;
var
  I,J : Integer;
begin
  if FNoOfFil>=MAX_FILTER then
    Result := 1
  else
    begin { poiscemo mesto glede na prioriteto }
      Result := 0;
      I := 0;
      while (I<=FNoOfFil-1) and
        (TBtrFilter(FilHan).FPriority<TBtrFilter(FFilters[I]).FPriority) do
        Inc(I);
      for J := FNoOfFil-1 downto I do
        FFilters[J] := FFilters[J-1];
      FFilters[I] := FilHan;
      Inc(FNoOfFil);
      FFilterActivated := ActiveFilterExists;  { True, ce je aktiven kaksni filter }
    end;
end;

function TBtrCursor.InternalRemoveFilter(FilHan : Pointer):Integer;
var
  I,J : Integer;
begin
  if FNoOfFil<=0 then
    Result := 1
  else
    begin { poiscemo mesto glede na prioriteto }
      Result := 0;
      I := 0;
      while (I<=FNoOfFil-1) and (FFilters[I]<>FilHan) do
        Inc(I);
      for J := I to FNoOfFil-1-1 do
        FFilters[I] := FFilters[I+1];
      Dec(FNoOfFil);
      FFilterActivated := ActiveFilterExists;  { True, ce je aktiven kaksni filter }
    end;
end;

function TBtrCursor.ActiveFilterExists:Boolean;
var
  I : Integer;
begin
  Result := False;
  for I:=0 to FNoOfFil-1 do
    if TBtrFilter(FFilters[I]).FActive then
      begin
        Result := True;
      end;
end;


function TBtrCursor.ActivateFilter(FilHan:HDBIFilter):Integer;
var
  I : Integer;
begin
  Result := 1;
  for I := 0 to FNoOfFil-1 do
    if FFilters[I] = FilHan then
      begin
        Result := 0;
        TBtrFilter(FFilters[I]).FActive := True;
        FFilterActivated := True;
        Exit;
      end;
end;

function TBtrCursor.DeActivateFilter(FilHan:HDBIFilter):Integer;
var
  I : Integer;
begin
  Result := 1;
  for I := 0 to FNoOfFil-1 do
    if FFilters[I] = FilHan then
      begin
        Result := 0;
        TBtrFilter(FFilters[I]).FActive := False;
        FFilterActivated := ActiveFilterExists;  { True, ce je aktiven kaksni filter }
        Exit;
      end;
end;

procedure TBtrCursor.AcceptRecord(Buffer:PChar;var Accept:Boolean);
{ Accept je ob vstopu postavljen na True }
var
  I : Integer;
begin
  for I:=0 to FNoOfFil-1 do
    with TBtrFilter(FFilters[I]) do
      if FActive then
        begin
          AcceptRecord(Buffer,Accept);
          if Accept then Exit;
        end;
end;

function TBtrCursor.AddFilter(DS:Integer;FF,FD:Pointer;Pri:Integer;var FilHan:HDBIFilter):Integer;
begin
  Result := 0;
  FilHan := HDBIFilter(TBtrFilter.Create(DS,FF,FD,Pri));
  if FilHan<>nil then
    Result := InternalAddFilter(FilHan);
end;

function TBtrCursor.DropFilter(FilHan:HDBIFilter):Integer;
begin
  Result := InternalRemoveFilter(FilHan);
  if Result=0 then
    TBtrFilter(FilHan).Free;
end;

end.
