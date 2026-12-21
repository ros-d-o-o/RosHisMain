{ definicija strukture baze }
unit Btrfdesc;

interface
uses
  BtrTypes, DBITypes;

const
  MAX_FIELDS = 1024;

const
  DelphDateOffset = -584023;
  WinDateOffset = 0;

  UseWinDates : Boolean = False;
  UseOpDates  : Boolean = False;
  UseBtrDates : Boolean = True{False};

type
  BtrDateRec = packed record
    case Boolean of
    False : (D : Byte;
             M : Byte;
             Y : Word);
    True  : (BDate : Integer);
  end;

  BtrTimeRec = packed record
    case Boolean of
    False : (Stot : Byte;
             Sek  : Byte;
             Min  : Byte;
             Ure  : Byte);
    True  : (BTime : Integer);
  end;

type
  { TFieldDesc }

  TBtrFieldName = string[20];

  TBtrFieldDesc = packed record
    Name     : TBtrFieldName;
    DataType : Byte;
    Offset   : Word;
    Size     : Word;
    Dec      : Byte;
    Flags    : Byte;
    FieldId  : Word; { stevilka, ki jo vodi Xtrieve }
  end;

{ TIPI:
  0 - array[Size] OF Char;
  1 - Numeric : Size - 1 => Unsigned Byte
                       2 => SmallInteger
                       4 => LongInt
  2 - Float   : Size - 4 => Single
                       8 => Double
  3 - Date (Btrieve)
  4 - Time (Btrieve)
241 - Date (Magic Date - 1901)
240 - Time (Magic Time)
 10 - string[Size-1]
 11 - array[0..Size-1] OF Char (C string)
 14 - Unsigned : Size 2,4
 15 - AutoInc : Size - 2 => AutoInc Word
                       4 => AutoInc Long
255 - Real
}

  PBtrFieldDescList = ^TBtrFieldDescList;
  TBtrFieldDescList = packed array[0..MAX_FIELDS-1] of TBtrFieldDesc; { fiktivno polje }

  { TBtrIndexDesc }
  TBtrIndexDesc = packed record
    Number : Byte;
    Part   : Byte;
    Field  : Word;
    Flags  : Word;
  end;

  PBtrIndexDescList = ^TBtrIndexDescList;
  TBtrIndexDescList = packed array[0..118] of TBtrIndexDesc; { fiktivno polje }

  { record za primerjave }
  PCompRec = ^TCompRec;
  TCompRec = packed record
    case Byte of
    0 : (AStr  : array[1..255] OF Char);
    1 : (CStr  : array[0..255] OF Char);
    2 : (PStr  : ShortString);
    3 : (IByte : Byte);
    4 : (IWord : Word);
    5 : (IInt  : SmallInt);
    6 : (ILong : LongInt);
    7 : (FSgl  : Single);
    8 : (FDbl  : Double);
    9 : (FReal : Real);
  end;

type
  TBtrFileDesc = class
  private
    FRecLen       : Word;               { velikost zapisa }
    FBookMarkSize : Word;               { velikost BookMarka }
    FNoOfFields   : Word;               { definicija polj }
    FFieldDesc    : PBtrFieldDescList;
    FNoOfSegs     : Byte;               { definicija kljucev }
    FNoOfIndexs   : Byte;
    FIndexDesc    : PBtrIndexDescList;
    FCanModify    : Boolean;
    FRequestLive  : Boolean;            { za Query }
    FBtrDates     : Boolean;
    FYU7          : Boolean;

    function  GetFieldDesc(FldNo:Integer):TBtrFieldDesc;virtual;
    function  GetIndexDesc(KeyNo,FldNo:Byte):TBtrIndexDesc;virtual;
    function  GetSegmDesc(SegmNo:Byte):TBtrIndexDesc;virtual;
  public
    constructor Create;
    destructor Destroy;override;

    procedure SetData(RL,BMS,NOF : Word;
                      FD:PBtrFieldDescList;
                      NOS,NOI : Byte;
                      ID : PBtrIndexDescList);

    procedure ClearDesc;
(*    procedure GetFieldsInIndex(IndexNo:Byte;var IndexFieldCount: Integer;
                               var IndexFieldMap:DBIKey);*)
    procedure GetIndexInfo(IndexNo:Byte;var IndexFieldCount: Integer;
                    var IndexFieldMap:DBIKey;var CaseInsensitive:Boolean);
    procedure GetKeyInfo(Key : Byte;var NumSegs,FirstSeg : Byte);
    function  EqualKey(Key1,Key2:PChar;StartSeg,SegCnt:Byte):Boolean;
    function  CompareKey(Key1,Key2:PChar;StartSeg,SegCnt:Byte):Integer;
    procedure PrepareKeyBuf(FirstSeg,RngSegCnt,SegCnt:Byte;Buf,KeyBuf:PChar);
    procedure PrepareRangeKey(FirstSeg,NumRangeSeg,SegCnt:Byte;
                              Buf,Key:PChar;Start,SkipRangeSegs:Boolean);

    function  GetKeyNoByName(const name:ShortString):Byte;
    function  GetField(FieldNo:Integer; RecBuf, Buffer:PChar;
                       var IsBlank : LongBool):Integer;
    function  PutField(FieldNo:Integer; RecBuf, Buffer:PChar):Integer;

    property RecLen : Word read FRecLen write FRecLen; { velikost zapisa }
    property BookMarkSize : Word read FBookMarkSize write FBookMarkSize; { velikost BookMarka }
    property NoOfFields : Word read FNoOfFields;  { definicija polj }
    property NoOfSegs   : Byte read FNoOfSegs;    { definicija kljucev }
    property NoOfIndexs : Byte read FNoOfIndexs;
    property FieldDesc[FldNo:Integer] : TBtrFieldDesc read GetFieldDesc;
    property IndexDesc[KeyNo,FldNo:Byte] : TBtrIndexDesc read GetIndexDesc;
    property SegmDesc[SegmNo:Byte] : TBtrIndexDesc read GetSegmDesc;
    property CanModify : Boolean read FCanModify write FCanModify;
    property UpdateOptions.RequestLive : Boolean read FRequestLive write FRequestLive;
    property BtrDates : Boolean read FBtrDates write FBtrDates;
    property YU7 : Boolean read FYU7 write FYU7;
  end;

  procedure YU7ToCE(Buf:PChar;len:Integer);
  procedure CEToYU7(Buf:PChar;len:Integer);
  procedure BtrFDesc2DelphFDesc(BtrFieldD:TBtrFieldDesc;FieldNo:Word;
                                var DBIFieldD:FLDDesc);
  function CompKeyValue(Buf1,Buf2 : PChar;DataType : Byte;Size : Word):Integer;
  { 0 - Buf1=Buf2, -1 - Buf1<Buf2, 1 - Buf1>Buf2 }
  function EqualKeyValue(Buf1,Buf2 : PChar;DataType : Byte;Size : Word):Boolean;
  procedure SetMinKeyValue(Buf : PChar;DataType : Byte;Size : Word);
  procedure SetMaxKeyValue(Buf : PChar;DataType : Byte;Size : Word);

  function BtrDateToDelphiDate(BtrDate:Integer):TDateTime;
  function DelphiDateToBtrDate(DelphiDate:TDateTime):Integer;
  function BtrTimeToDelphiTime(BtrTime:Integer):TDateTime;
  function DelphiTimeToBtrTime(DelphiTime:TDateTime):Integer;

  function BtrDateToInternalDate(BtrDate:Integer):Integer;
  function InternalDateToBtrDate(InternalDate:Integer):Integer;
  function BtrTimeToInternalTime(BtrTime:Integer):Integer;
  function InternalTimeToBtrTime(InternalTime:Integer):Integer;

  function CompareBtrDates(D1,D2:Integer):Integer;
  function CompareBtrTimes(T1,T2:Integer):Integer;

implementation

uses
  SysUtils;

{ splosne funkcije }
procedure BtrFDesc2DelphFDesc(BtrFieldD:TBtrFieldDesc;FieldNo:Word;
                              var DBIFieldD:FLDDesc);

procedure SetDBITYpe(BtrType,BtrSize,BtrDec:Word;
                     var iFldType,iSubType:Word;
                     var iUnits:SmallInt);
begin
  iFldType := fldUNKNOWN;
  iSubType := 0;
  iUnits := 0;
  CASE BtrType OF
    0 : begin iFldType := fldZSTRING; iUnits := BtrSize; end;
    1 : begin
          if BtrSize = 1 then
            begin iFldType := fldUINT16; iUnits := 3; end
          else if BtrSize = 2 then
            begin iFldType := fldINT16; iUnits := 5; end
          else if BtrSize = 4 then
            begin iFldType := fldINT32; iUnits := 10; end
        end;
    2 : begin  { Float }
          if BtrSize = 4 then { Single }
            begin iFldType := fldFLOAT; iUnits := 7; end
          else if BtrSize = 8 then { Double }
            begin iFldType := fldFLOAT; iUnits := 15; end
        end;
  255 : begin   { Real }
          iFldType := fldFLOAT; { kot Double }
          iUnits := 15;
        end;
241,3 : begin   { Date }
          iFldType := fldDate;
          iUnits   := 10;
        end;
240,4 : begin   { Time }
          iFldType := fldTime;
          iUnits   := 10;
        end;
10,11 : begin iFldType := fldZSTRING; iUnits := BtrSize-1; end; { C,P-string }
12,13 : begin  { NOTE, LVAR }
          iFldType := fldBLOB;
          iUnits   := BtrSize;
          if BtrType=12 then
            iSubType := fldstMEMO
          else
            iSubType := fldstGRAPHIC;
        end;
   14 : begin { Unsigned }
          if BtrSize = 2 then
            begin iFldType := fldUINT16; iUnits := 5; end { word }
          else if BtrSize = 4 then
            begin iFldType := fldINT32; iUnits := 10; end { long integer }
        end;
   15 : begin { AUtoInc }
          iSubType := fldstAUTOINC;
          if BtrSize = 2 then
            begin iFldType := fldINT16; iUnits := 5; end
          else if BtrSize = 4 then
            begin iFldType := fldINT32; iUnits := 10; end;
        end;
  end; { CASE }
end;

begin
  with BtrFieldD,DBIFieldD do
    begin
      iFldNum      := FieldNo;         { Field number (1..n) }
      StrPCopy(szName,Trim(Name));     { Field name }
      SetDBITYpe(DataType,Size,Dec,iFldType,iSubType,iUnits1);
      iUnits2      := Dec;             { Decimal places etc. }
      iOffset      := Offset;          { Offset in the record (computed) }
      if (DataType = 1) AND (Size = 1) then { Byte=>Word }
        iLen         := 2              { Length in bytes (computed) }
      else
        iLen         := Size;          { Length in bytes (computed) }
      iNullOffset  := 0;               { for Null bits (computed) }
      efldvVchk    := fldvNOCHECKS;    { Field Has vcheck (computed) }
      efldrRights  := fldrREADWRITE;   { Field Rights (computed) }
      bCalcField   := False;           { Is Calculated field (computed) }
    end;
end;

function CompKeyValue(Buf1,Buf2 : PChar;DataType : Byte;Size : Word):Integer;
{ 0 - Buf1=Buf2, -1 - Buf1<Buf2, 1 - Buf1>Buf2 }
var
  s1,s2 : ShortString;
begin
  Result := 0;
  CASE DataType OF
    0 : begin
          s1[0] := Chr(Size);
          s2[0] := Chr(Size);
          Move(Buf1[0],s1[1],Size);
          Move(Buf2[0],s2[1],Size);
          Result := AnsiCompareStr(s1,s2);     { array OF Char }
        end;
    1 : begin
          if Size = 1 then
            begin
              if Buf1[0]<Buf2[0] then
                Result := -1
              else if Buf1[0]>Buf2[0] then
                Result := 1;
            end
          else if Size = 4 then
            begin
              if PCompRec(Buf1)^.ILong<PCompRec(Buf2)^.ILong then
                Result := -1
              else if PCompRec(Buf1)^.ILong>PCompRec(Buf2)^.ILong then
                Result := 1;
            end
          else
            begin
              if PCompRec(Buf1)^.IInt<PCompRec(Buf2)^.IInt then
                Result := -1
              else if PCompRec(Buf1)^.IInt>PCompRec(Buf2)^.IInt then
                Result := 1;
            end
        end;
    2 : begin  { Float }
          if Size = 8 then
            begin
              if PCompRec(Buf1)^.FDbl<PCompRec(Buf2)^.FDbl then
                Result := -1
              else if PCompRec(Buf1)^.FDbl>PCompRec(Buf2)^.FDbl then
                Result := 1;
            end
          else
            begin
              if PCompRec(Buf1)^.FSgl<PCompRec(Buf2)^.FSgl then
                Result := -1
              else if PCompRec(Buf1)^.FSgl>PCompRec(Buf2)^.FSgl then
                Result := 1;
            end
        end;
  255 : begin  { Real }
          if PCompRec(Buf1)^.FReal<PCompRec(Buf2)^.FReal then
            Result := -1
          else if PCompRec(Buf1)^.FReal>PCompRec(Buf2)^.FReal then
            Result := 1;
        end;
240,241:begin   { Date,Time - ni cisto prav !!! }
          if PCompRec(Buf1)^.ILong<PCompRec(Buf2)^.ILong then
            Result := -1
          else if PCompRec(Buf1)^.ILong>PCompRec(Buf2)^.ILong then
            Result := 1;
        end;
    3 : begin   { Btrieve date }
          if UseBtrDates then
            Result := CompareBtrDates(PCompRec(Buf1)^.ILong,PCompRec(Buf2)^.ILong)
          else if PCompRec(Buf1)^.ILong<PCompRec(Buf2)^.ILong then
            Result := -1
          else if PCompRec(Buf1)^.ILong>PCompRec(Buf2)^.ILong then
            Result := 1;
        end;
    4 : begin   { Btrieve time }
          if UseBtrDates then
            Result := CompareBtrTimes(PCompRec(Buf1)^.ILong,PCompRec(Buf2)^.ILong)
          else if PCompRec(Buf1)^.ILong<PCompRec(Buf2)^.ILong then
            Result := -1
          else if PCompRec(Buf1)^.ILong>PCompRec(Buf2)^.ILong then
            Result := 1;
        end;
   10 : Result := AnsiCompareStr(PCompRec(Buf1)^.PStr,PCompRec(Buf2)^.PStr);
   11 : Result := AnsiCompareStr(StrPas(Buf1),StrPas(Buf2));
   14 : begin { Unsigned - za Long ni cisto prav !!! }
          if Size = 4 then
            begin
              if PCompRec(Buf1)^.ILong<PCompRec(Buf2)^.ILong then
                Result := -1
              else if PCompRec(Buf1)^.ILong>PCompRec(Buf2)^.ILong then
                Result := 1;
            end
          else
            begin
              if PCompRec(Buf1)^.IWord<PCompRec(Buf2)^.IWord then
                Result := -1
              else if PCompRec(Buf1)^.IWord>PCompRec(Buf2)^.IWord then
                Result := 1;
            end
        end;
   15 : begin { AutoInc }
          if Size = 4 then
            begin
              if Abs(PCompRec(Buf1)^.ILong)<Abs(PCompRec(Buf2)^.ILong) then
                Result := -1
              else if Abs(PCompRec(Buf1)^.ILong)>Abs(PCompRec(Buf2)^.ILong) then
                Result := 1;
            end
          else
            begin
              if Abs(PCompRec(Buf1)^.IInt)<Abs(PCompRec(Buf2)^.IInt) then
                Result := -1
              else if Abs(PCompRec(Buf1)^.IInt)>Abs(PCompRec(Buf2)^.IInt) then
                Result := 1;
            end
        end;
  end; { CASE }
end;

function EqualKeyValue(Buf1,Buf2 : PChar;DataType : Byte;Size : Word):Boolean;
var
  s1,s2 : ShortString;
begin
  Result := False;
  CASE DataType OF
    0 : begin
          s1[0] := Chr(Size);
          s2[0] := Chr(Size);
          Move(Buf1[0],s1[1],Size);
          Move(Buf2[0],s2[1],Size);
          Result := AnsiCompareStr(s1,s2)=0;     { array OF Char }
        end;
    1 : begin
          if Size = 1 then
            Result := Buf1[0]=Buf2[0]
          else if Size = 4 then
            Result := PCompRec(Buf1)^.ILong=PCompRec(Buf2)^.ILong
          else
            Result := PCompRec(Buf1)^.IInt=PCompRec(Buf2)^.IInt;
        end;
    2 : begin  { Float }
          if Size = 8 then
            Result := PCompRec(Buf1)^.FDbl=PCompRec(Buf2)^.FDbl
          else
            Result := PCompRec(Buf1)^.FSgl=PCompRec(Buf2)^.FSgl
        end;
  255 : begin  { Real }
          Result := PCompRec(Buf1)^.FReal=PCompRec(Buf2)^.FReal;
        end;
240,241,
  3,4 : begin   { Date, Time }
          Result := PCompRec(Buf1)^.ILong=PCompRec(Buf2)^.ILong;
        end;
   10 : Result := AnsiCompareStr(PCompRec(Buf1)^.PStr,PCompRec(Buf2)^.PStr)=0;
   11 : Result := AnsiCompareStr(StrPas(Buf1),StrPas(Buf2))=0;
14,15 : begin { Unsigned, AutoInc - ni cisto prav !!! }
          if Size = 4 then
            Result := PCompRec(Buf1)^.ILong=PCompRec(Buf2)^.ILong
          else
            Result := PCompRec(Buf1)^.IInt=PCompRec(Buf2)^.IInt;
        end;
  end; { CASE }
end;

procedure SetMinKeyValue(Buf:PChar;DataType:Byte;Size:Word);
begin
  CASE DataType OF
    0 : FillChar(Buf[0],Size,#0);     { array OF Char }
    1 : begin
          if Size = 1      then Buf[0] := #0
          else if Size = 4 then PCompRec(Buf)^.ILong := 0{-MaxLongInt}
                           else PCompRec(Buf)^.IInt  := 0{-MaxInt};
        end;
    2 : begin  { Float }
          if Size = 8 then PCompRec(Buf)^.FDbl := -1.7E308  { Double }
                      else PCompRec(Buf)^.FSgl := -3.4E38;  { Single }
        end;
  255 : begin  { Real }
          PCompRec(Buf)^.FReal := -1.7E38;	  { MinReal }
        end;
240,241,
  3,4 : begin   { Date,Time }
          PCompRec(Buf)^.ILong := 0; { LongInt - OpDate }
        end;
10,11 : Buf[0] := #0; { C,P-string }
14,15 : begin { Unsigned, AutoInc }
          if Size = 4 then PCompRec(Buf)^.ILong := 0  { LongInt }
                      else PCompRec(Buf)^.IWord := 0; { Integer }
        end;
  end; { CASE }
end;

procedure SetNullKeyValue(Buf:PChar;DataType:Byte;Size:Word);
begin
  CASE DataType OF
    0 : FillChar(Buf[0],Size,#0);     { array OF Char }
    1 : begin
          if Size = 1      then Buf[0] := #0
          else if Size = 4 then PCompRec(Buf)^.ILong := 0
                           else PCompRec(Buf)^.IInt  := 0;
        end;
    2 : begin  { Float }
          if Size = 8 then PCompRec(Buf)^.FDbl := 0.00  { Double }
                      else PCompRec(Buf)^.FSgl := 0.00; { Single }
        end;
  255 : begin  { Real }
          PCompRec(Buf)^.FReal := 0;
        end;
240,241,
  3,4 : begin   { Date,Time }
          PCompRec(Buf)^.ILong := 0; { LongInt - OpDate }
        end;
10,11 : Buf[0] := #0; { C,P-string }
14,15 : begin { Unsigned, AutoInc }
          if Size = 4 then PCompRec(Buf)^.ILong := 0  { LongInt }
                      else PCompRec(Buf)^.IWord := 0; { Integer }
        end;
  end; { CASE }
end;

procedure SetMaxKeyValue(Buf : PChar;DataType : Byte;Size : Word);
begin
  CASE DataType OF
    0 : FillChar(Buf[0],Size,{255}#127);     { array OF Char }
    1 : begin
          if Size = 1      then Buf[0] := #255              { unsigned Byte }
          else if Size = 4 then PCompRec(Buf)^.ILong := $7FFFFFFF { LongInt }
                           else PCompRec(Buf)^.IInt  := $7FFF;    { Integer }
        end;
    2 : begin  { Float }
          if Size = 8 then PCompRec(Buf)^.FDbl := 1.7E308  { Double }
                      else PCompRec(Buf)^.FSgl := 3.4E38;  { Single }
        end;
  255 : begin  { Real }
          PCompRec(Buf)^.FReal := 1.7E38;  { cca MaxReal }
        end;
240,241:begin   { Date,Time kot Interger }
          PCompRec(Buf)^.ILong := $7FFFFFFF; { LongInt - OpDate }
        end;
  3,4 : begin   { Date,Time kot unsigned }
          PCompRec(Buf)^.ILong := $FFFFFFFF; { LongInt - OpDate }
        end;
   10 : begin { P-string }
          Buf[0] := Chr(Size-1);
          FillChar(Buf[1],Size-1,{#255}#127);
        end;
   11 : begin { C-string }
          FillChar(Buf[0],Size-1,{#255}#127);
          Buf[Size-1] := #0;
        end;
   14: begin { Unsigned }
          if Size = 4 then PCompRec(Buf)^.ILong := $FFFFFFFF { u-LongInt }
                      else PCompRec(Buf)^.IWord := $FFFF;    { Word }
        end;
   15 : begin { AutoInc }
          if Size = 4 then PCompRec(Buf)^.ILong := $7FFFFFFF { LongInt }
                      else PCompRec(Buf)^.IWord := $7FFF;    { Integer }
        end;
  end; { CASE }
end;

procedure YU7ToCE(Buf:PChar;len:Integer);
var
  i : Integer;
  c : Char;
begin
  i := 0;
  while True do
    begin
      if len=0 then   { zero terminated }
        begin
          if Buf[i]=#0 then Exit
        end
      else if i>=len then Exit;             { znana dolzina }
      c := Buf[i];
      if ((c>='A') AND (c<='Z')) OR ((c>='a') AND (c<='z')) then
        { nic }
      else
        CASE c OF
        '`' : Buf[i] := 'ž';
        '@' : Buf[i] := 'Ž';
        '{' : Buf[i] := 'š';
        '[' : Buf[i] := 'Š';
        '~' : Buf[i] := 'è';
        '^' : Buf[i] := 'È';
        '}' : Buf[i] := 'æ';
        ']' : Buf[i] := 'Æ';
        '|' : Buf[i] := 'ð';
        '\' : Buf[i] := 'Ð';
        end;
      Inc(i);
    end;
end;

procedure CEToYU7(Buf:PChar;len:Integer);
var
  i : Integer;
  c : Char;
begin
  i := 0;
  while true do
    begin
      if (len=0) AND (Buf[i]=#0) then Exit  { zero terminated }
      else if i>=len then Exit;             { znana dolzina }
      c := Buf[i];
      if ((c>='A') AND (c<='Z')) OR ((c>='a') AND (c<='z')) then
        { nic }
      else
        CASE c OF
        'ž' : Buf[i] := '`';
        'Ž' : Buf[i] := '@';
        'š' : Buf[i] := '{';
        'Š' : Buf[i] := '[';
        'è' : Buf[i] := '~';
        'È' : Buf[i] := '^';
        'æ' : Buf[i] := '}';
        'Æ' : Buf[i] := ']';
        'ð' : Buf[i] := '|';
        'Ð' : Buf[i] := '\';
        end;
      Inc(i);
    end;
end;

{ TBtrFileDesc }

constructor TBtrFileDesc.Create;
begin
  inherited Create;
  FCanModify := True;
  FBtrDates := False;
  YU7 := True;
end;

destructor TBtrFileDesc.Destroy;
begin
  ClearDesc;
  inherited Destroy;
end;

procedure TBtrFileDesc.ClearDesc;
begin
  if FFieldDesc<>NIL then
    FreeMem(FFieldDesc,FNoOfFields*SizeOf(TBtrFieldDesc));
  if FIndexDesc<>NIL then
    FreeMem(FIndexDesc,FNoOfSegs*SizeOf(TBtrIndexDesc));
  FFieldDesc := nil;
  FIndexDesc := nil;
  FRecLen    := 0;          { velikost zapisa }
  FBookMarkSize := 0;       { velikost BookMarka }
end;

procedure TBtrFileDesc.SetData(RL,BMS,NOF : Word;
                               FD:PBtrFieldDescList;
                               NOS,NOI : Byte;
                               ID : PBtrIndexDescList);
begin
  ClearDesc;
  FRecLen       := RL;   { velikost zapisa }
  FBookMarkSize := BMS;  { velikost BookMarka }
  FNoOfFields   := NOF;  { definicija polj }
  FFieldDesc    := FD;
  FNoOfSegs     := NOS;  { definicija kljucev }
  FNoOfIndexs   := NOI;
  FIndexDesc    := ID;
end;

(*procedure TBtrFileDesc.GetFieldsInIndex(IndexNo:Byte;
                                        var IndexFieldCount: Integer;
                                        var IndexFieldMap:DBIKey);
var
  i,j : Integer;
begin
  i := 0; { indeks polja znotraj enega kljuca }
  if FNoOfSegs>0 then
    for j:=0 to FNoOfSegs-1 do
      with FIndexDesc^[j] do
        begin
          if Number=IndexNo then
            begin
              IndexFieldMap[i] := Field+1;  { 0.. => 1.. }
              Inc(i);
            end;
        end;
  IndexFieldCount := i;
end;
*)
procedure TBtrFileDesc.GetIndexInfo(IndexNo:Byte;var IndexFieldCount: Integer;
                       var IndexFieldMap:DBIKey;var CaseInsensitive:Boolean);
var
  i,j : Integer;
begin
  i := 0; { indeks polja znotraj enega kljuca }
  CaseInsensitive := False;
  if FNoOfSegs>0 then
    for j:=0 to FNoOfSegs-1 do
      with FIndexDesc^[j] do
        begin
          if Number=IndexNo then
            begin
              IndexFieldMap[i] := Field+1;  { 0.. => 1.. }
              Inc(i);
              CaseInsensitive := CaseInsensitive or ((Flags and $420)<>0);
            end;
        end;
  IndexFieldCount := i;
end;

function TBtrFileDesc.GetFieldDesc(FldNo:Integer):TBtrFieldDesc;
begin
  if FldNo<FNoOfFields then
    GetFieldDesc := FFieldDesc^[FldNo]
  else
    FillChar(Result,SizeOf(TBtrFieldDesc),0);
end;

function TBtrFileDesc.GetIndexDesc(KeyNo,FldNo:Byte):TBtrIndexDesc;
var
  i : Byte;
begin
  FillChar(Result,SizeOf(TBtrIndexDesc),0);
  if FNoOfSegs>0 then
    for i:=0 to FNoOfSegs-1 do
      with FIndexDesc^[i] do
        if (Number=KeyNo) AND (Part=FldNo) then
          begin
            Result := FIndexDesc^[i];
            Exit;
          end;
end;

function TBtrFileDesc.GetSegmDesc(SegmNo:Byte):TBtrIndexDesc;
begin
  if FNoOfSegs>0 then
    Result := FIndexDesc^[SegmNo]
  else
    FillChar(Result,SizeOf(TBtrIndexDesc),0);
end;

function TBtrFileDesc.GetKeyNoByName(const name:ShortString):Byte;
var
  i : Word;
  j : Byte;

  function NumberName(const num:ShortString):Byte;
  var
    Code : Integer;
  begin
     Val(num,Result,Code);
  end;

  function IsNumber(const num:ShortString):Boolean;
  var
    i : Integer;
  begin
    IsNumber := False;
    if NOT (num[1] IN ['-','0'..'9']) then
      Exit;
    for i:=2 to Length(num) do
      if NOT (num[i] IN ['0'..'9']) then
        Exit;
    IsNumber := True;
  end;

begin
  Result := 0;
  if name='' then
    Exit;
  if name[1]='@' then { oznaka sestavljenega kljuca }
    Result := NumberName(System.Copy(name,2,999))
  else if IsNumber(name) then
    Result := NumberName(name)
  else
    begin
      { poiscemo stevilko polja s tem imenom }
      if FNoOfFields>0 then
        for i:=0 to FNoOfFields-1 do
          if FieldDesc[i].Name = name then
            begin
              { poiscemo singelton kljuc, ki uporablja to polje }
              if NoOfSegs>0 then
                for j:=0 to NoOfSegs-1 do
                  with SegmDesc[j] do
                    if (Field = i) AND (Part=0) AND
                      ((j=(NoOfSegs-1)) OR (SegmDesc[j+1].Number<>Number)) then
                      begin
                        Result := Number;
                        Exit;
                      end;
            end;
    end;
end;

function TBtrFileDesc.GetField(FieldNo:Integer; RecBuf, Buffer:PChar;
                               var IsBlank : LongBool):Integer;

function CheckBlank(Buf:PChar;Size:Word;ch:Char):Boolean;
var
  i : Integer;
begin
  if Size<>0 then
    begin
      CheckBlank := False;
      for i:=0 to Size-1 do
        if Buf[i]<>ch then
          Exit;
    end;
  CheckBlank := True;
end;

var
  s : Single;
  d : Double;
  r : Real;
  w : Word;
  l : LongInt;

begin
  if FieldNo>=NoOfFields then
    begin
      Result := -1;
      Exit;
    end;

  with FieldDesc[FieldNo] do
    CASE DataType OF
    0 : begin { array of char }
          if Buffer<>nil then
            begin
              Move(RecBuf[Offset],Buffer[0],Size);
              Buffer[Size] := #0;
              if YU7 then
                YU7ToCE(Buffer,0);
            end;
          IsBlank := CheckBlank(RecBuf+Offset,Size,' ');
        end;
    1 : begin { Integer }
          if Buffer<>nil then
            begin
              if Size=1 then { Byte => Word }
                begin
                  w := ORD(RecBuf[Offset]);
                  Move(w,Buffer[0],2);
                end
              else
                Move(RecBuf[Offset],Buffer[0],Size);
            end;
          IsBlank := CheckBlank(RecBuf+Offset,Size,#0);
        end;
    2 : begin { Float }
          if Buffer<>nil then
            begin
              if Size=4 then { single }
                begin
                  Move(RecBuf[Offset],s,Size);
                  d := s; { v double }
                  Move(d,Buffer[0],8);
                end
              else
                Move(RecBuf[Offset],Buffer[0],Size);
            end;
          IsBlank := False;
        end;
  255 : begin { Real }
          if Buffer<>nil then
            begin
              Move(RecBuf[Offset],r,Size);
              d := r; { v double }
              Move(d,Buffer[0],8);
            end;
          IsBlank := False;
        end;
  241 : begin { Magic Date 1901 }
          Move(RecBuf[Offset],l,4);
          if l=-1 then { BadDate }
            l:=0
          else if l<>0 then
            begin
              if UseWinDates then
                l := l - WinDateOffset
              else
                l := l - DelphDateOffset;
            end;
          if Buffer<>nil then
            Move(l,Buffer[0],4);
          IsBlank := l=0;
        end;
    3 : begin { Btrieve Date }
          Move(RecBuf[Offset],l,4);
          if UseBtrDates then
            l := BtrDateToInternalDate(l)
          else if l=-1 then { BadDate }
            l:=0
          else if l<>0 then
            begin
              if UseWinDates then
                l := l - WinDateOffset
              else
                l := l - DelphDateOffset;
            end;
          if Buffer<>nil then
            Move(l,Buffer[0],4);
          IsBlank := l=0;
        end;
    4 : begin { Btrieve Time }
          Move(RecBuf[Offset],l,4);
          if UseBtrDates then
            l := BtrTimeToInternalTime(l)
          else if l=-1 then { BadTime }
            l:=0;
          if Buffer<>nil then
            Move(l,Buffer[0],4);
          IsBlank := l=0;
        end;
   10 : begin { Pascal string }
          if Buffer<>nil then
            begin
              Move(RecBuf[Offset+1],Buffer[0],ORD(RecBuf[Offset]));
              Buffer[ORD(RecBuf[Offset])] := #0;
              if YU7 then
                YU7ToCE(Buffer,ORD(RecBuf[Offset]));
            end;
          IsBlank := RecBuf[Offset]=#0;
        end;
   11 : begin { C string }
          if Buffer<>nil then
            begin
              Move(RecBuf[Offset],Buffer[0],Size);
              if YU7 then
                YU7ToCE(Buffer,0);
            end;
          IsBlank := RecBuf[Offset]=#0;
        end;
   else
        begin { ostalo }
          if Buffer<>nil then
            Move(RecBuf[Offset],Buffer[0],Size);
          IsBlank := CheckBlank(RecBuf+Offset,Size,#0);
        end;
    end;
  ISBlank := False; { !!! - nic ni blank }
  Result := 0;
end;

function TBtrFileDesc.PutField(FieldNo:Integer; RecBuf, Buffer:PChar):Integer;
var
  len : Integer;
  s : Single;
  d : Double;
  r : Real;
  w : Word;
  l : LongInt;

begin
  if FieldNo>=NoOfFields then
    begin
      Result := -1;
      Exit;
    end;

  if Buffer=nil then { ni podatka - nastavimo min vrednost }
    begin
      with FieldDesc[FieldNo] do
        SetNullKeyValue(RecBuf+Offset,DataType,Size);
    end
  else
  with FieldDesc[FieldNo] do
    CASE DataType OF
    0 : begin { array of char }
          len := StrLen(Buffer);
          if len>=Size then { maksimalna mozna dolzina }
            len := Size;
          if YU7 then
            CEToYU7(Buffer,len);
          FillChar(RecBuf[Offset],Size,' ');
          Move(Buffer[0],RecBuf[Offset],len);
        end;
    1 : begin { Integer }
          if Size=1 then { Byte }
            begin
              Move(Buffer[0],w,2);
              RecBuf[Offset] := Chr(w AND $FF);
            end
          else
            Move(Buffer[0],RecBuf[Offset],Size);
        end;
    2 : begin { Float }
          if Size=4 then { single }
            begin
              Move(Buffer[0],d,8);
              try
                s := d;  { v single }
              except
                s := 0;
              end;
              Move(s,RecBuf[Offset],Size);
            end
          else
            Move(Buffer[0],RecBuf[Offset],Size);
        end;
  255 : begin { Real }
          Move(Buffer[0],d,8);
          try
            r := d;  { v Real }
          except
            r := 0;
          end;
          Move(r,RecBuf[Offset],Size);
        end;
  241 : begin { Magic Date 1901 }
          Move(Buffer[0],l,4);
          if l<>0 then
            begin
              if UseWinDates then
                l := l + WinDateOffset
              else
                l := l + DelphDateOffset;
            end;
          Move(l,RecBuf[Offset],4);
        end;
    3 : begin { Btrieve Date }
          Move(Buffer[0],l,4);
          if l<>0 then
            begin
              if UseBtrDates then
                l := InternalDateToBtrDate(l)
              else if UseWinDates then
                l := l + WinDateOffset
              else
                l := l + DelphDateOffset;
            end;
          Move(l,RecBuf[Offset],4);
        end;
    4 : begin { Btrieve Time }
          Move(Buffer[0],l,4);
          if UseBtrDates then
            l := InternalTimeToBtrTime(l);
          Move(l,RecBuf[Offset],4);
        end;
   10 : begin { Pascal string }
          len := StrLen(Buffer);
          if len>=Size then { maksimalna mozna dolzina }
            len := Size-1;
          if YU7 then
            CEToYU7(Buffer,len);
          Move(Buffer[0],RecBuf[Offset+1],len);
          RecBuf[Offset] := Chr(len);
        end;
   11 : begin { C string }
          if YU7 then
            CEToYU7(Buffer,0);
          Move(Buffer[0],RecBuf[Offset],Size);
        end;
   else
        begin { ostalo }
          Move(Buffer[0],RecBuf[Offset],Size);
        end;
    end;
  Result := 0;
end;

procedure TBtrFileDesc.GetKeyInfo(Key : Byte;var NumSegs,FirstSeg : Byte);
var
  i,j : Byte;
begin
  NumSegs  := 0;
  FirstSeg := 0;
  if NoOfSegs>0 then
    for i:=0 to NoOfSegs-1 do
      with SegmDesc[i] do
        if Number=Key then
          begin
            FirstSeg := i;
            NumSegs  := 1;
            for j:=i+1 to NoOfSegs-1 do
              with SegmDesc[j] do
                if Number<>Key then
                  Exit
                else
                  Inc(NumSegs);
            Exit;
          end;
end;

function TBtrFileDesc.EqualKey(Key1,Key2:PChar;StartSeg,SegCnt:Byte):Boolean;
var
  i : Integer;
  koffs  : Word;
begin
  Result := True;
  { primerjamo kljuc }
  koffs := 0;
  for i := StartSeg to StartSeg+SegCnt-1 do
    with FieldDesc[SegmDesc[i].Field] do
      begin
        Result := EqualKeyValue(Key1+koffs,Key2+koffs,DataType,Size);
        if not Result then { razlika }
          Exit;
        Inc(koffs,Size);
      end;
end;

function TBtrFileDesc.CompareKey(Key1,Key2:PChar;StartSeg,SegCnt:Byte):Integer;
var
  i : Integer;
  koffs  : Word;
begin
  Result := 0;
  { primerjamo kljuc }
  koffs := 0;
  for i := StartSeg to StartSeg+SegCnt-1 do
    with FieldDesc[SegmDesc[i].Field] do
      begin
        Result := CompKeyValue(Key1+koffs,Key2+koffs,DataType,Size);
        if Result<>0 then { razlika }
          Exit;
        Inc(koffs,Size);
      end;
end;

procedure TBtrFileDesc.PrepareKeyBuf(FirstSeg,RngSegCnt,SegCnt:Byte;
                                     Buf,KeyBuf:PChar);
{ inicializira segmente v kljucu iz Buf. Preskoci polja iz ranga. }
var
  koffs : Word;
  i     : Integer;
begin
  koffs := 0;
  { popravimo zacetni offset }
  for i:= 0 to SegCnt-1+RngSegCnt do  {###21.3###}
    with FieldDesc[SegmDesc[FirstSeg+i].Field] do
      begin
        if {i>(RngSegCnt-1)} i>=RngSegCnt then
          Move(Buf[Offset],KeyBuf[koffs],Size);
        Inc(koffs,Size);
      end;
end;

procedure TBtrFileDesc.PrepareRangeKey(FirstSeg,NumRangeSeg,SegCnt:Byte;
                                       Buf,Key:PChar;
                                       Start,SkipRangeSegs:Boolean);
var
  i : Integer;
  koffs  : Word;
begin
  { zgradimo kljuc }
  koffs := 0;
  for i := 0 to SegCnt-1 do
    with FieldDesc[SegmDesc[FirstSeg+i].Field] do
      begin
        if {i>=NumRangeSeg-1} i>=NumRangeSeg then
          begin
            if Start then { zacetni kljuc }
              SetMinKeyValue(Key+koffs,DataType,Size)
            else
              SetMaxKeyValue(Key+koffs,DataType,Size);
          end
        else if not SkipRangeSegs then
          Move(Buf[Offset],Key[koffs],Size);
        Inc(koffs,Size);
      end;
end;

function BtrDateToDelphiDate(BtrDate:Integer):TDateTime;
begin
  with BtrDateRec(BtrDate) do
    Result := EncodeDate(Y,M,D);
end;

function DelphiDateToBtrDate(DelphiDate:TDateTime):Integer;
var
  DD,DM,DY : Word;
begin
  DecodeDate(DelphiDate,DY,DM,DD);
  with BtrDateRec(Result) do
    begin
      D := DD;
      M := DM;
      Y := DY;
    end;
end;

function BtrDateToInternalDate(BtrDate:Integer):Integer;
begin
  if BtrDate=0 then
    Result := 0
  else
    try
      with BtrDateRec(BtrDate) do
        Result := Trunc(EncodeDate(Y,M,D))+DateDelta;
    except
      Result := 0;
    end;
end;

function InternalDateToBtrDate(InternalDate:Integer):Integer;
var
  DD,DM,DY : Word;
begin
  DecodeDate(InternalDate-DateDelta,DY,DM,DD);
  with BtrDateRec(Result) do
    begin
      D := DD;
      M := DM;
      Y := DY;
    end;
end;

function BtrTimeToDelphiTime(BtrTime:Integer):TDateTime;
begin
  try
    with BtrTimeRec(BtrTime) do
      Result := EncodeTime(Ure,Min,Sek,Stot);
  except
    Result := 0;
  end;
end;

function DelphiTimeToBtrTime(DelphiTime:TDateTime):Integer;
var
  Ur,Mi,Se,St : Word;
begin
  DecodeTime(DelphiTime,Ur,Mi,Se,St);
  with BtrTimeRec(Result) do
    begin
      Ure := Ur;
      Min := Mi;
      Sek := Se;
      Stot := St;
    end;
end;

function BtrTimeToInternalTime(BtrTime:Integer):Integer;
begin
  with BtrTimeRec(BtrTime) do
    Result := Ure*3600000 + Min*60000 + Sek*1000 + Stot*10;
end;

procedure DivMod(Dividend: Integer; Divisor: Word;
  var Result, Remainder: Word);
asm
        PUSH    EBX
        MOV     EBX,EDX
        MOV     EDX,EAX
        SHR     EDX,16
        DIV     BX
        MOV     EBX,Remainder
        MOV     [ECX],AX
        MOV     [EBX],DX
        POP     EBX
end;

function InternalTimeToBtrTime(InternalTime:Integer):Integer;
var
  Ur,Mi,Se,MSec : Word;
  MinCount, MSecCount: Word;
begin
  DivMod(InternalTime, 60000, MinCount, MSecCount);
  DivMod(MinCount, 60, Ur, Mi);
  DivMod(MSecCount, 1000, Se, MSec);
  with BtrTimeRec(Result) do
    begin
      Ure := Ur;
      Min := Mi;
      Sek := Se;
      Stot := MSec div 10; { iz tisocink v stotinke }
    end;
end;

function CompareBtrDates(D1,D2:Integer):Integer;
begin
  Result := 0;
  if BtrDateRec(D1).Y<BtrDateRec(D2).Y then
    Result := -1
  else if BtrDateRec(D1).Y>BtrDateRec(D2).Y then
    Result := 1
  else if BtrDateRec(D1).M<BtrDateRec(D2).M then
    Result := -1
  else if BtrDateRec(D1).M>BtrDateRec(D2).M then
    Result := 1
  else if BtrDateRec(D1).D<BtrDateRec(D2).D then
    Result := -1
  else if BtrDateRec(D1).D>BtrDateRec(D2).D then
    Result := 1;
end;

function CompareBtrTimes(T1,T2:Integer):Integer;
begin
  Result := 0;
  if BtrTimeRec(T1).Ure<BtrTimeRec(T2).Ure then
    Result := -1
  else if BtrTimeRec(T1).Ure>BtrTimeRec(T2).Ure then
    Result := 1
  else if BtrTimeRec(T1).Min<BtrTimeRec(T2).Min then
    Result := -1
  else if BtrTimeRec(T1).Min>BtrTimeRec(T2).Min then
    Result := 1
  else if BtrTimeRec(T1).Sek<BtrTimeRec(T2).Sek then
    Result := -1
  else if BtrTimeRec(T1).Sek>BtrTimeRec(T2).Sek then
    Result := 1
  else if BtrTimeRec(T1).Stot<BtrTimeRec(T2).Stot then
    Result := -1
  else if BtrTimeRec(T1).Stot>BtrTimeRec(T2).Stot then
    Result := 1;
end;

end.
