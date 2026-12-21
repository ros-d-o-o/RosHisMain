{**$D-,L-}
{$S-,R-,G+,V-}
{F+}
{**********************************************************************}
{*  PROJEKT : DELPHI                                                  *}
{*  MODUL   : BTR                                                     *}
{*  OPIS    : Vmesnik za Btrieve                                      *}
{*  AVTOR   : DV                                                      *}
{**********************************************************************}
{*  SPREMEMBE                                                         *}
{**********************************************************************}
{*  DV   | avg   1995   | nova verzija za Delphi                      *}
{**********************************************************************}

unit Btr;

interface
uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, BtrConst, BtrTypes, BtrAPIW, BtrErr;

type

{ Forward declarations }

  TCustomBtrieve = class;

{ TBtrieve }

  TCustomBtrieve = class(TComponent)
  private
    FActive   : Boolean;              { ali je datoteka odprta }
    FStreamedActive : Boolean;        { kopija FActive pri nalaganju }

    FPosBlock : Pointer;              { Btrieve file handle }
    FDataBuf  : Pointer;              { kazalec na podatkovni vmesnik }
    FKeyBuf   : Pointer;              { kazalec na vmesnik kljuca }
    FRecLen   : Integer;              { velikos rekorda }
    FKeyLen   : Byte;                 { maksimalna dolzina kljuca }
    FCurKey   : Byte;                 { stevilka tekocega kljuca }

    FAutoCreate : Boolean;            { avtomatsko kreira bazo, ce ne obstaja }
    FWriteOver  : Boolean;            { pri kreiranju pobrise stare podatke }
    FPath     : PathStr;              { ime zbirke }
    FOwner    : OwnerStr;             { lastnik zbirke }
    FFileInfo : string;               { file info }
    FOpenMode : TOpenMode;            { nacin odprtja datoteke (bo...) }
    FLockMode : TLockMode;            { nacin zaklepanja }
    FFileFlags : Word;                { atributi zbirke }

    FFlags    : LongInt;              { dodatne interne zastavice }
                                      { 1 - DataBuf je kreiran v Open }
                                      { 2 - KeyBuf je kreiran v Open }
                                      { 3 - PosBlock je kreiran v Open }

    FStatus   : Integer;              { status zadnje operacije }
    FEof      : Boolean;              { Smo na koncu zbirke }
    FFound    : Boolean;              { iskani zapis je najden }

    procedure SetPath(const NewPath : PathStr);
    procedure SetActive(Value: Boolean);
  protected
    procedure InternalOpen;virtual;
    procedure InternalClose;virtual;
    procedure CheckActive;
    procedure CheckInactive;
  public
    constructor Create(AOwner: TComponent);override;
    destructor  Destroy;override;

    procedure BtrError(ErrorCode: Integer);

    function CreateFile : Integer;

    procedure InitCustom(BtPath   : PathStr;
                         BtOwner  : OwnerStr;
                         OpenM    : TOpenMode;
                         LockM    : TLockMode;
                     var BtDataBuf;
                     var BtKeyBuf;
                         StrFileInfo : string;
                         WriteOver : Boolean);

    procedure Init(BtPath : PathStr;
               var BtDataBuf;
               var BtKeyBuf;
                   StrFileInfo : string);

    procedure Loaded; override;
    procedure SetKey(NewKey:Byte);virtual;
    procedure SetDataBuf(NewDataBuf:Pointer);
    procedure SetKeyBuf(NewKeyBuf:Pointer);
    procedure SetPosBlock(NewPosBlock:Pointer);
    procedure SetBuffers(NewDataBuf,NewKeyBuf,NewPosBlock:Pointer);
    procedure ClearBuffers;
    procedure SetRecLen(NewRecLen: Integer);
    procedure SetKeyLen(NewKeyLen: Byte);

    procedure Open;
    procedure Close;

    function CreateSupplementalIndex (var Spec;
                                      SpecSize : Integer) : Integer;
    function DropSupplementalIndex (KeyNum : Byte) : Integer;

    function Stat (var Spec     : MaxSpecification;
                   var SpecSize : Integer;
                   var BtExtPath  : PathStr) : Integer;

    function SetOwner (BtOwner : OwnerStr;
                       RWOnly  : boolean;
                       Encrypt : boolean) : Integer;

    function ClearOwner : Integer;

    function Get (GetMode  : Word;
                  LockMode : Word) : Integer;

    function GetKey (GetMode  : Word;
                     LockMode : Word) : Integer;

    function Step (StepMode : Word;
                   LockMode : Word) : Integer;

    function GetPosition (var Addr : AddressRec) : Integer;
    function GetDirect (LockMode : Word;
                        Addr     : AddressRec) : Integer;

    procedure GetPos (var Addr : AddressRec);
    procedure SetPos (Addr : AddressRec);

    function Insert : Integer;
    function Update : Integer;
    function Delete : Integer;

    function UnlockSingle : Integer;
    function UnlockOneMulti (Addr : AddressRec) : Integer;
    function UnlockAllMulti : Integer;

    function GetFirst(lockMode:Word):Integer;
    function GetLast(lockMode:Word):Integer;
    function GetNext(lockMode:Word):Integer;
    function GetPrevious(lockMode:Word):Integer;
    function GetEqual(lockMode:Word):Integer;
    function GetGreater(lockMode:Word):Integer;
    function GetGreaterEq(lockMode:Word):Integer;
    function GetLess(lockMode:Word):Integer;
    function GetLessEq(lockMode:Word):Integer;

    function GetFirstKey(lockMode:Word):Integer;
    function GetLastKey(lockMode:Word):Integer;
    function GetNextKey(lockMode:Word):Integer;
    function GetPreviousKey(lockMode:Word):Integer;
    function GetEqualKey(lockMode:Word):Integer;
    function GetGreaterKey(lockMode:Word):Integer;
    function GetGreaterEqKey(lockMode:Word):Integer;
    function GetLessKey(lockMode:Word):Integer;
    function GetLessEqKey(lockMode:Word):Integer;
    function StepFirst(lockMode:Word):Integer;
    function StepLast(lockMode:Word):Integer;
    function StepNext(lockMode:Word):Integer;
    function StepPrevious(lockMode:Word):Integer;

    { kratke variante - vrne True, ce podatek obstaja }
    function Next:Boolean;
    function Prev:Boolean;
    function First:Boolean;
    function Last:Boolean;
    function Equal:Boolean;
    function Less:Boolean;
    function Greater:Boolean;
    function LessEq:Boolean;
    function GreaterEq:Boolean;

    { specializirane funkcije }
    function NoOfRec : Longint;  { stevilo zapisov v bazi }

    procedure Clone(NewFilePath : PathStr;
                    Mode        : TOpenMode);
    {- clone an empty copy of the file }
    function Copy(OutFile:PathStr): Integer;
    {- copy all possible records to a new Btrieve file }
    function Load(InputFilePath : PathStr): Integer;
    {- read the contents of a DOS file and insert }
    function Recover(NewFilePath : PathStr): Integer;
    {- write the contents of the file to a DOS file }
    function Save(NewFilePath : PathStr): Integer;
    {- write the contents of the file to a DOS file }

    procedure DoBeforeOpen;virtual;
    procedure DoAfterOpen;virtual;
    procedure DoBeforeClose;virtual;
    procedure DoAfterClose;virtual;

    property Active : Boolean read FActive write SetActive;
    property AutoCreate : Boolean read FAutoCreate write FAutoCreate default True;
    property WriteOver : Boolean read FWriteOver write FWriteOver;
    property PosBlock : Pointer read FPosBlock write SetPosBlock;
    property DataBuf : Pointer read FDataBuf write SetDataBuf;
    property KeyBuf : Pointer read FKeyBuf write SetKeyBuf;
    property CurKey : Byte read FCurKey write SetKey;
    property Path : PathStr read FPath write SetPath;
    property Owner : OwnerStr read FOwner write FOwner;
    property RecLen : Integer read FRecLen write SetRecLen;
    property KeyLen : Byte read FKeyLen write SetKeyLen;
    property FileInfo : string read FFileInfo write FFileInfo;
    property OpenMode : TOpenMode read FOpenMode write FOpenMode default Normal;
    property LockMode : TLockMode read FLockMode write FLockMode default NoLock;
    property EOF : Boolean read FEof;
    property Found : Boolean read FFound;
    property Status : Integer read FStatus write FStatus;
    property FileFlags : Word read FFileFlags; { atributi zbirke }
  published
  end;

  TBtrieve = class(TCustomBtrieve)
  public
  published
    property Active;
    property AutoCreate;
    property WriteOver;
    property CurKey;
    property Path;
    property Owner;
    property RecLen;
    property KeyLen;
    property FileInfo;
    property OpenMode;
    property LockMode;
    property Status;
  end;

{********************
{*
{*} implementation
{*
{********************}
uses
  BtrCreat;

function Tee(var x:Integer; y : Integer):Integer;
{ Poveze drugi parameter (y) z prvim (x) in ga vrne kot rezultat funkcije }
begin
  x := y;
  Result := y;
end;

{ * * * * * Btrieve methods * * * * * }

constructor TCustomBtrieve.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ClearBuffers;
  FAutoCreate := True;
  FOpenMode := Normal;
  FLockMode := NoLock;
end;

procedure TCustomBtrieve.InitCustom(BtPath   : PathStr;
                                    BtOwner  : OwnerStr;
                                    OpenM    : TOpenMode;
                                    LockM    : TLockMode;
                                var BtDataBuf;
                                var BtKeyBuf;
                                    StrFileInfo : string;
                                    WriteOver : BOOLEAN);
begin
  CheckInactive;
  FPath  := BtPath;   { ime zbirke   }
  FOwner := BtOwner;
  FOpenMode := OpenM;
  FLockMode := LockM;
  FFileInfo := StrFileInfo;
  FWriteOver := WriteOver;
  FAutoCreate := True;
  SetDataBuf(@BtDataBuf);
  SetKeyBuf(@BtKeyBuf);
  Open;
end;

procedure TCustomBtrieve.Init(BtPath : PathStr;
                          var BtDataBuf;
                          var BtKeyBuf;
                              StrFileInfo : string);
begin
  InitCustom(BtPath,'',Normal,Nolock,BtDataBuf,BtKeyBuf,
             StrFileInfo, FALSE);
end;

procedure TCustomBtrieve.BtrError(ErrorCode: Integer);
begin
  BtrErr.BtrErrorMsg(ErrorCode,FPath);
end;

procedure TCustomBtrieve.ClearBuffers;
begin
  { dealociramo vmesnike }
  SetDataBuf(nil);
  SetKeyBuf(nil);
  SetPosBlock(nil);
  FEOF      := True;
  FFound    := False;
  FStatus   := 0;
  FPath     := '';
  FFlags    := 0;
  FCurKey   := 0;
end;

procedure TCustomBtrieve.SetBuffers(NewDataBuf,NewKeyBuf,NewPosBlock:Pointer);
begin
  if NewDataBuf<>nil then
    SetDataBuf(NewDataBuf);
  if NewKeyBuf<>nil then
    SetKeyBuf(NewKeyBuf);
  if NewPosBlock<>nil then
    SetKeyBuf(NewPosBlock);
end;

procedure TCustomBtrieve.SetDataBuf(NewDataBuf:Pointer);
begin
  { sprostimo morebitni alocirani pomnilnik }
  if (FFlags and 1)<>0 then  { podatkovni vmesnik je bil alociran lokalno }
    begin
      FreeMem(FDataBuf,FRecLen);
      FFlags := FFlags and $FFFE;
    end;
  FDataBuf := NewDataBuf;
end;

procedure TCustomBtrieve.SetKeyBuf(NewKeyBuf:Pointer);
begin
  { sprostimo morebitni alocirani pomnilnik }
  if (FFlags and 2)<>0 then  { vmesnik za kljuc je bil alociran lokalno }
    begin
      FreeMem(FKeyBuf,FKeyLen);
      FFlags := FFlags and $FFFD;
    end;
  FKeyBuf := NewKeyBuf;
end;

procedure TCustomBtrieve.SetPosBlock(NewPosBlock:Pointer);
begin
  { sprostimo morebitni alocirani pomnilnik }
  if (FFlags and 4)<>0 then  { PosBlock je bil alociran lokalno }
    begin
      FreeMem(FPosBlock,SizeOf(PositionBlockArr));
      FFlags := FFlags and $FFFB;
    end;
  FPosBlock := NewPosBlock;
end;

procedure TCustomBtrieve.SetActive(Value: Boolean);
begin
  if (csReading in ComponentState) then
  begin
    if Value then FStreamedActive := Value;
  end
  else
    if FActive <> Value then
    begin
      if Value then
      begin
        DoBeforeOpen;
        try
          InternalOpen;
        except
          InternalClose;
          raise;
        end;
        DoAfterOpen;
      end else
      begin
        if not (csDestroying in ComponentState) then DoBeforeClose;
        InternalClose;
        if not (csDestroying in ComponentState) then DoAfterClose;
      end;
    end;
end;

procedure TCustomBtrieve.SetPath(const NewPath : PathStr);
begin
  CheckInactive;
  FPath := NewPath;
end;

procedure TCustomBtrieve.CheckActive;
begin
  if not FActive then BtrError(1);
end;

procedure TCustomBtrieve.CheckInactive;
begin
  if FActive then BtrError(1);
end;

procedure TCustomBtrieve.SetRecLen(NewRecLen: Integer);
begin
  if FRecLen<>NewRecLen then
    begin
      { preinicializiramo vmesnike }
      if (FDataBuf<>nil) and ((FFLags and 1)<>0) then { lokalni vmesnik }
        begin
          FreeMem(FDataBuf,FRecLen);
          GetMem(FDataBuf,NewRecLen);
        end;
      FRecLen := NewRecLen;
    end;
end;

procedure TCustomBtrieve.SetKeyLen(NewKeyLen: Byte);
begin
  if FKeyLen<>NewKeyLen then
    begin
      { preinicializiramo vmesnike }
      if (FKeyBuf<>nil) and ((FFLags and 2)<>0) then { lokalni vmesnik }
        begin
          FreeMem(FKeyBuf,FKeyLen);
          GetMem(FKeyBuf,NewKeyLen);
        end;
      FKeyLen := NewKeyLen;
    end;
end;

procedure TCustomBtrieve.Loaded;
begin
  inherited Loaded;
  try
    if FStreamedActive then Active := True;
  except
    if csDesigning in ComponentState then
      Application.HandleException(Self)
    else
      raise;
  end;
end;

procedure TCustomBtrieve.InternalOpen;
var
  OwnerLen : Integer;
 { PathLen  : Byte;}
  CStrPath  : Array[0..63] OF Char;
  CStrOwner : Array[0..8] OF Char;

  FInfo    : MaxSpecification;  { informacija o odprti zbirki }
  SpecSize : Integer;           { velikost informacij }
  i,j      : INTEGER;  { stevci, indeksi }
  ep       : string[3];   { dv 3.5 }
  dolz,max_dolz : Byte;   { za dolocanje maksimalne dolzine kljuca }

begin
  { potrebujemo PosBlock }
  if FPosBlock=nil then
    begin
      GetMem(FPosBlock,SizeOf(PositionBlockArr));
      FFLags := FFlags OR 4;     { oznacimo interno alokacijo }
    end;
  {PathLen := Length(FPath)+1;}
  OwnerLen := Length(FOwner)+1;  { dolzina imena lastnika zbirke }

  StrPCopy(CStrPath,FPath);      { pretvorimo v AsciiZ }
  StrPCopy(CStrOwner,FOwner);

  { po potrebi zbirko kreiramo }
  if not FileExists(FPath) OR FWriteOver then
    if not FAutoCreate then
      BtrError(beFILE_NOT_OPEN)
    else
      CreateFile;

  if (FStatus<>0) then
    BtrError(FStatus);

  FStatus := Btrv (bcOpen + ToLockMode[FLockMode],
                   FPosBlock^, CStrOwner, OwnerLen,
                   CStrPath, {PathLen,} ToOpenMode[FOpenMode]);

  if FStatus = 0 then { uspesno odpiranje }
    begin
      SpecSize := SizeOf(MaxSpecification);
      FStatus := Stat(FInfo,SpecSize,ep);  { status zbirke }
      if FStatus = 0 then { uspesno }
        begin  { dopolnimo osnovne informacije }
          FFileFlags := FInfo.FileSpec.FileFlags;
          FRecLen := FInfo.FileSpec.RecLen;   { dolzina zapisa }
          FKeyLen := 0; { maksimalna dolzina kljuca }
          FCurKey := 0;
          { ce obstajajo indeksi, se postavimo na prvega }
          if FInfo.FileSpec.NumIdx>0 then
            begin
              { ugotovimo maksimalno velikost kljuca }
              max_dolz := 0;
              j := 0;  { zaporedna stevilka segmenta v vseh kljucih }
              FOR i:= 1 TO FInfo.FileSpec.NumIdx do { skozi vse kljuce }
                begin
                  dolz := FInfo.KeySpec[j].KeyLen; { prvi segment kljuca }
                  while (FInfo.KeySpec[j].KeyFlags and $10) <> 0 do { skozi preostale segmente istega }
                    begin
                      Inc(j);
                      dolz := dolz+FInfo.KeySpec[j].KeyLen; { naslednji segment kljuca }
                    end;
                  { postavljeni smo na zadnjem segmentu nekega kljuca }
                  if dolz>max_dolz then { novi maksimum }
                    max_dolz := dolz;
                  Inc(j); { prvi segment naslednjega kljuca }
                end;
              FKeyLen := max_dolz;
            end
          else
            FCurkey := $FF;
          { inicializiramo vmesnike }
          if FDataBuf=nil then
            begin
              GetMem(FDataBuf,FRecLen);
              FFlags   := FFlags OR 1; { oznacimo interno alokacijo pomnilnika }
            end;
          if FKeyBuf=nil then
            begin
              GetMem(FKeyBuf,FKeyLen);
              FFlags  := FFlags OR 2;  { oznacimo interno alokacijo pomnilnika }
            end;
          if FCurKey>=0 then  { obstaja kljuc - postavimo se na prvi zapis }
            FStatus := Get(bcGetFirst,blNolock)
          else             { ni indeksiran - postavimo se na prvi fizicni zapis }
            FStatus := Step(bcGetFirst,blNolock);
        end
      else if (FStatus<>0) then
        BtrError(FStatus);
    end
  else if (FStatus<>0) then
    BtrError(FStatus);
  FActive := FStatus=0;
end;

procedure TCustomBtrieve.InternalClose;
var
  Dummy  : Integer;

begin
  Dummy := 0;
  FStatus := Btrv (bcClose, FPosBlock^, Dummy, Dummy,
                   Dummy, {SizeOf(Dummy),} Dummy);
  FActive := False;
end;

procedure TCustomBtrieve.Open;
begin
  Active := True;
end;

procedure TCustomBtrieve.Close;
begin
  Active := False;
end;

procedure TCustomBtrieve.DoBeforeOpen;
begin
end;

procedure TCustomBtrieve.DoAfterOpen;
begin
end;

procedure TCustomBtrieve.DoBeforeClose;
begin
end;

procedure TCustomBtrieve.DoAfterClose;
begin
end;

{*************************}
{
{} destructor TCustomBtrieve.Destroy;
{
{*************************}

begin
  Close;
  ClearBuffers;
  inherited Destroy;
end;


{*************************}
{
{} function TCustomBtrieve.CreateSupplementalIndex (var Spec;
                                                    SpecSize : Integer) : Integer;
{
{  creates supplemental index
{
{  input:     Spec        supplemental key (& alt. col. seq.) specification
{
{  output:    returns     operation status code
{
{*************************}
var
  Dummy : Integer;

begin
  FStatus := Btrv (bcCreateSupIdx, FPosBlock^, Spec, SpecSize,
                   Dummy, {SizeOf(Dummy),} Dummy);
  CreateSupplementalIndex := FStatus;
end;


{*************************}
{
{} function TCustomBtrieve.DropSupplementalIndex (KeyNum : Byte) : Integer;
{
{  drops supplemental index
{
{  input:     KeyNum      supplemental key number to drop
{
{  output:    returns     operation status code
{
{*************************}
var
  Dummy : Integer;

begin
  Dummy := 0;
  FStatus := Btrv (bcDropSupIdx, FPosBlock^, Dummy, Dummy,
                   Dummy, {SizeOf(Dummy),} KeyNum);
  DropSupplementalIndex := FStatus;
end;


{ Moznost konflikta z dolzino BtExpPath !!! }
{*************************}
{
{} function TCustomBtrieve.Stat (var Spec     : MaxSpecification;
{}                               var SpecSize : Integer;
{}                               var BtExtPath  : PathStr) : Integer;
{
{  refreshes Btrieve file description and status
{
{  output:    Spec        file & key specification
{             SpecSize    specification size
{             ExtPath     extension file location (AsciiZ) - ni v uporabi
{             returns     operation status code
{
{*************************}

begin
  Stat := tee(FStatus,Btrv (bcStat, FPosBlock^, Spec, SpecSize,
              BtExtPath, {0,} 0));
end;


{*************************}
{
{} function TCustomBtrieve.SetOwner (BtOwner : OwnerStr;
{}                                   RWOnly  : boolean;
{}                                   Encrypt : boolean) : Integer;
{
{  sets Btrieve file owner
{
{  input:     BtOwner     ime lastnika
{             RWOnly      R/W status
{             Encrypt     data encryption
{
{  output:    returns     operation status code
{
{*************************}

var
  OwnerAttr : Integer;
  OwnerLen1 : Integer;
{  OwnerLen2 : Integer;}
  CStrOwner1: Array[0..10] of Char;
  CStrOwner2: Array[0..10] of Char;

begin
  FOwner   := BtOwner;
  OwnerLen1:= Length(BtOwner) + 1;
  StrPCopy(CStrOwner1,BtOwner);
  StrPCopy(CStrOwner2,BtOwner);
  if RWOnly then
    OwnerAttr := 1
  else
    OwnerAttr := 0;
  if Encrypt then
    Inc (OwnerAttr, 2);
  SetOwner := tee(FStatus,Btrv (bcSetOwner, FPosBlock^, CStrOwner1, OwnerLen1,
                  CStrOwner2, {OwnerLen2,} OwnerAttr));
end;


{*************************}
{
{} function TCustomBtrieve.ClearOwner : Integer;
{
{  clears Btrieve file owner
{
{  output:    returns     operation status code
{
{*************************}
var
  Dummy : Integer;

begin
  Dummy := 0;
  ClearOwner := tee(FStatus,Btrv (bcClearOwner, FPosBlock^, Dummy, Dummy,
                                  Dummy, {SizeOf(Dummy),} Dummy));
end;

{*************************}
{
{} function TCustomBtrieve.Get(GetMode  : Word;
{}                             LockMode : Word) : Integer;
{
{  gets indexed record & key
{
{  input:     GetMode     get suboperation
{             LockMode    record locking mode
{
{  output:    Data        data buffer
{             RecLen      record length
{             Key         key
{             returns     operation status code
{
{*************************}

begin
  if (GetMode<bcGetEq) OR (GetMode>bcGetLast) then
    begin
      FFound  := False;
      FStatus := 1;     { napaka }
    end
  else
    begin
      FStatus:=Btrv(GetMode + LockMode, FPosBlock^, FDataBuf^, FRecLen,
                    FKeyBuf^, {FKeyLen,} FCurKey);

      { preverimo napako LVAR }
      if ((FFlags and 1)<>0) and (FStatus=22) then
        FStatus := 0;

      FFound := FStatus = 0; { ali najden }
      if not FFound then
        if (FStatus = 9) OR (FStatus = 4) then { EOF ali not found }
          FStatus := 0;  { popravimo status }
    end;
  FEof := not FFound;
  Get := FStatus;
end;


{*************************}
{
{} function TCustomBtrieve.GetKey(GetMode  : Word;
{}                                LockMode : Word) : Integer;
{
{  gets key
{
{  input:     GetMode     get suboperation
{             LockMode    record locking mode
{
{  output:    Key         key
{             returns     operation status code
{
{*************************}
var
  Dummy : Integer;

begin
  if (GetMode<bcGetEq) OR (GetMode>bcGetLast) then
    begin
      FFound   := False;
      FStatus := 1;    { napaka }
    end
  else
    begin
      Dummy := 0;
      FStatus := Btrv(GetMode + LockMode + bcGetKeyOnly,
                      FPosBlock^, Dummy, Dummy, FKeyBuf^, {FKeyLen,} FCurKey);
      FFound := FStatus = 0; { ali najden }
      if not FFound then
        if (FStatus = 9) OR (FStatus = 4) then { EOF ali not found }
          FStatus := 0;  { popravimo status }
    end;
  FEof   := not FFound;
  GetKey := FStatus;
end;


{*************************}
{
{} function TCustomBtrieve.Step (StepMode : Word;
{}                               LockMode : Word) : Integer;
{
{  gets sequential record
{
{  input:     StepMode    step suboperation
{             LockMode    record locking mode
{
{  output:    Data        data buffer
{             RecLen      record length
{             returns     operation status code
{
{*************************}
var
  Dummy : Integer;

begin
  if (StepMode<>bcStepFirst) and (StepMode<>bcStepNext) and
     (StepMode<>bcStepLast) and (StepMode<>bcStepPrev) then
    begin
      FFound   := False;
      FStatus := 1;    { napaka }
    end
  else
    begin
      Dummy := 0;
      FStatus := Btrv (StepMode + LockMode, FPosBlock^, FDataBuf^, FRecLen,
                       Dummy, {SizeOf(Dummy),} Dummy);
      FFound := FStatus = 0; { ali najden }
      if not FFound then
        if (FStatus = 9) OR (FStatus = 4) then { EOF ali not found }
          FStatus := 0;  { popravimo status }
    end;
  
  FEof := not FFound;
  Step := FStatus;
end;


{*************************}
{
{} function TCustomBtrieve.GetPosition (var Addr : AddressRec) : Integer;
{
{  gets current record address
{
{
{  output:    Addr        current record's address
{             returns     operation status code
{
{*************************}

var
  AddrLen : Integer;
  Dummy : Integer;

begin
  AddrLen := SizeOf(Addr);
  GetPosition := tee(FStatus,Btrv (bcGetPos, FPosBlock^, Addr, AddrLen,
                                   Dummy, {SizeOf(Dummy),} Dummy));
end;


{*************************}
{
{} function TCustomBtrieve.GetDirect (LockMode : Word;
{}                                    Addr     : AddressRec) : Integer;
{
{  gets record according to its address
{
{  input:     LockMode    record locking mode
{             Addr        record address
{
{  output:    Data        data buffer
{             RecLen      record length
{             Key         key
{             returns     operation status code
{
{*************************}

begin
  if FRecLen >= 4 then
    begin
      Move (Addr, FDataBuf^, SizeOf (Addr));
      FStatus := Btrv(bcGetDirect + LockMode, FPosBlock^,
                      FDataBuf^, FRecLen,
                      FKeyBuf^, {FKeyLen,} FCurKey);
      { preverimo napako LVAR }
      if ((FFlags and 1)<>0) and (FStatus=22) then
        FStatus := 0;
      GetDirect := FStatus;
    end
  else
    GetDirect := tee(FStatus,22);
end;

procedure TCustomBtrieve.GetPos(var Addr : AddressRec);

begin
  GetPosition(Addr);
end;


procedure TCustomBtrieve.SetPos(Addr : AddressRec);

begin
  GetDirect(blNoLock,Addr);
end;

{*************************}
{
{} function TCustomBtrieve.Insert : Integer;
{
{  inserts record
{
{  input:     Data        data buffer
{             RecLen      data buffer length
{             KeyNum      key number
{
{  output:    Key         key
{             returns     operation status code
{
{*************************}

begin
  Insert := Btrv(bcInsert,FPosBlock^,FDataBuf^,FRecLen,
                 FKeyBuf^,{FKeyLen,}FCurKey);
end;


{*************************}
{
{} function TCustomBtrieve.Update : Integer;
{
{  updates record
{
{  input:     Data        data buffer
{             RecLen      data buffer length
{             KeyNum      key number
{
{  output:    Key         key
{             returns     operation status code
{
{*************************}

begin
  Update := tee(FStatus,Btrv(bcUpdate,FPosBlock^, FDataBuf^,FRecLen,
                             FKeyBuf^, {FKeyLen,} FCurKey));
end;


{*************************}
{
{} function TCustomBtrieve.Delete : Integer;
{
{  deletes current record
{
{  output:    returns     operation status code
{
{*************************}
var
  Dummy : Integer;

begin
  Dummy  := 0;
  Delete := tee(FStatus,Btrv(bcDelete,FPosBlock^,Dummy,FRecLen,
                             Dummy,{SizeOf(Dummy),} Dummy));
end;


{*************************}
{
{} function TCustomBtrieve.UnlockSingle : Integer;
{
{  unlocks single record
{
{  output:    returns     operation status code
{
{*************************}

var
  Dummy : Integer;

begin
  Dummy := 0;
  UnlockSingle := tee(FStatus,Btrv(bcUnlock, FPosBlock^, Dummy, Dummy,
                                   Dummy, {SizeOf(Dummy),} 0));
end;


{*************************}
{
{} function TCustomBtrieve.UnlockOneMulti(Addr : AddressRec) : Integer;
{
{  unlock single record among many locked
{
{  input:     Addr        record address
{
{  output:    returns     operation status code
{
{*************************}

var
  AddrLen : Integer;
  Dummy : Integer;

begin
  AddrLen := SizeOf(Addr);
  UnlockOneMulti := tee(FStatus,Btrv(bcUnlock, FPosBlock^, Addr, AddrLen,
                                     Dummy, {SizeOf(Dummy),} $FF));
end;


{*************************}
{
{} function TCustomBtrieve.UnlockAllMulti : Integer;
{
{  unlock all records
{
{  output:    returns     operation status code
{
{*************************}
var
  Dummy : Integer;

begin
  Dummy := 0;
  UnlockAllMulti := tee(FStatus,Btrv(bcUnlock, FPosBlock^, Dummy, Dummy,
                                     Dummy, {SizeOf(Dummy),} $FE));
end;


procedure TCustomBtrieve.SetKey(NewKey : Byte);

begin
  FCurKey := NewKey;
  FStatus := 0;  { vse O.K. }
end;

function TCustomBtrieve.GetFirst(lockMode:Word):Integer;
begin
  GetFirst := Get(bcGetFirst,LockMode);
end;

function TCustomBtrieve.GetLast(lockMode:Word):Integer;

begin
  GetLast := Get(bcGetLast,LockMode);
end;

function TCustomBtrieve.GetNext(lockMode:Word):Integer;

begin
  GetNext := Get(bcGetNext,LockMode);
end;

function TCustomBtrieve.GetPrevious(lockMode:Word):Integer;

begin
  GetPrevious := Get(bcGetPrev,LockMode);
end;

function TCustomBtrieve.GetEqual(lockMode:Word):Integer;

begin
  GetEqual := Get(bcGetEq,LockMode);
end;

function TCustomBtrieve.GetGreater(lockMode:Word):Integer;
begin
  GetGreater := Get(bcGetGreat,LockMode);
end;

function TCustomBtrieve.GetGreaterEq(lockMode:Word):Integer;

begin
  GetGreaterEq := Get(bcGetGreatEq,LockMode);
end;

function TCustomBtrieve.GetLess(lockMode:Word):Integer;

begin
  GetLess := Get(bcGetLess,LockMode);
end;

function TCustomBtrieve.GetLessEq(lockMode:Word):Integer;

begin
  GetLessEq := Get(bcGetLessEq,LockMode);
end;

function TCustomBtrieve.Next:Boolean;

begin
  Get(bcGetNext,blNoLock);
  Next := FFound;
end;

function TCustomBtrieve.Prev:Boolean;

begin
  Get(bcGetPrev,blNoLock);
  Prev := FFound;
end;

function TCustomBtrieve.First:Boolean;

begin
  Get(bcGetFirst,blNoLock);
  First := FFound;
end;

function TCustomBtrieve.Last:Boolean;

begin
  Get(bcGetLast,blNoLock);
  Last := FFound;
end;

function TCustomBtrieve.Equal:Boolean;

begin
  Get(bcGetEq,blNoLock);
  Equal := FFound;
end;

function TCustomBtrieve.Less:Boolean;

begin
  Get(bcGetLess,blNoLock);
  Less := FFound;
end;

function TCustomBtrieve.Greater:Boolean;

begin
  Get(bcGetGreat,blNoLock);
  Greater := FFound;
end;

function TCustomBtrieve.LessEq:Boolean;

begin
  Get(bcGetLessEq,blNoLock);
  LessEq := FFound;
end;

function TCustomBtrieve.GreaterEq:Boolean;

begin
  Get(bcGetGreatEq,blNoLock);
  GreaterEq := FFound;
end;

function TCustomBtrieve.GetFirstKey(lockMode:Word):Integer;

begin
  GetFirstKey := GetKey(bcGetFirst,LockMode);
end;

function TCustomBtrieve.GetLastKey(lockMode:Word):Integer;

begin
  GetLastKey := GetKey(bcGetLast,LockMode);
end;

function TCustomBtrieve.GetNextKey(lockMode:Word):Integer;

begin
  GetNextKey := GetKey(bcGetNext,LockMode);
end;

function TCustomBtrieve.GetPreviousKey(lockMode:Word):Integer;

begin
  GetPreviousKey := GetKey(bcGetPrev,LockMode);
end;

function TCustomBtrieve.GetEqualKey(lockMode:Word):Integer;

begin
  GetEqualKey := GetKey(bcGetEq,LockMode);
end;

function TCustomBtrieve.GetGreaterKey(lockMode:Word):Integer;
begin
  GetGreaterKey := GetKey(bcGetGreat,LockMode);
end;

function TCustomBtrieve.GetGreaterEqKey(lockMode:Word):Integer;

begin
  GetGreaterEqKey := GetKey(bcGetGreatEq,LockMode);
end;

function TCustomBtrieve.GetLessKey(lockMode:Word):Integer;

begin
  GetLessKey := GetKey(bcGetLess,LockMode);
end;

function TCustomBtrieve.GetLessEqKey(lockMode:Word):Integer;

begin
  GetLessEqKey := GetKey(bcGetLessEq,LockMode);
end;

function TCustomBtrieve.StepFirst(lockMode:Word):Integer;

begin
  StepFirst := Step(bcStepFirst,lockMode);
end;

function TCustomBtrieve.StepLast(lockMode:Word):Integer;

begin
  StepLast := Step(bcStepLast,lockMode);
end;

function TCustomBtrieve.StepNext(lockMode:Word):Integer;

begin
  StepNext := Step(bcStepNext,lockMode);
end;

function TCustomBtrieve.StepPrevious(lockMode:Word):Integer;

begin
  StepPrevious := Step(bcStepPrev,lockMode);
end;

{***************************************************************************}

function TCustomBtrieve.CreateFile:Integer;

var
  FInfo    : MaxSpecification;  { specifikacije }
  SpecSize : Integer;           { ,velikost specifikacij }
  WrtOver  : Integer;
{  PathLen  : Byte;}
  CStrPath : ARRAY[0..63] OF Char;
begin
  FStatus := MakeFileInfo(FFileInfo,FInfo,SpecSize);
  if FStatus=0 then
    begin
      if FWriteOver then WrtOver := 0
                    else WrtOver := -1;
    {  PathLen := Length(FPath)+1;}
      StrPCopy(CStrPath,FPath);
      FStatus := Btrv (bcCreate, FPosBlock^, FInfo, SpecSize ,
                       CStrPath, {PathLen,} WrtOver);
      if (FStatus<>0) then
        BtrError(FStatus);
    end;
  CreateFile := FStatus;
end;

function TCustomBtrieve.NoOfRec : Longint;  { stevilo zapisov v bazi }
var
  FInfo    : MaxSpecification;  { informacija o odprti zbirki }
  SpecSize : Integer;           { velikost informacij }
  ep       : PathStr;

begin
  SpecSize := SizeOf(MaxSpecification);
  FStatus  := Stat(FInfo,SpecSize,ep{ExtPath});  { status zbirke }
  if FStatus = 0 then { uspesno }
    NoOfRec := FInfo.FileSpec.NumRec  { stevilo zapisov }
  else
    NoOfRec := 0;
end;

procedure TCustomBtrieve.Clone(NewFilePath:PathStr;Mode:TOpenMode);
var
  DummyPos : PositionBlockArr;
  FInfo    : MaxSpecification;  { informacija o odprti zbirki }
  SpecSize : Integer;           { velikost informacij }
  ep       : PathStr;
{  PathLen  : Byte;}
  CStrPath : ARRAY[0..63] OF Char;
begin
  CheckActive;
  if (FPath=NewFilePath) then
    begin
      FStatus := 1;     { napaka }
      Exit;
    end;
  SpecSize := SizeOf(MaxSpecification);
  FStatus := Stat(FInfo,SpecSize,ep);  { status zbirke }
{  PathLen := Length(NewFilePath)+1;}
  StrPCopy(CStrPath,NewFilePath);
  FStatus := BTRV (bcCreate , DummyPos , FInfo, SpecSize,
                   CStrPath, {PathLen,} ToOpenMode[Mode]);
end;

function TCustomBtrieve.Copy(OutFile:PathStr):Integer;
var
  OFile : TCustomBtrieve;

begin
  CheckActive;
  OFile := TCustomBtrieve.Create(@Self);
  OFile.InitCustom(OutFile,'',Accelerated,NoLock,FDataBuf^,
                   FKeyBuf^,'*',False);

  StepFirst(blNoLock);
  while (FStatus=0) and (OFile.FStatus=0) do
    begin
      OFile.Insert;
      StepNext(blNoLock);
    end;
  if (FStatus <> 0) then
    Copy := FStatus
  else if (OFile.FStatus <> 0) then
    Copy := OFile.FStatus
  else
    Copy := 0;
  OFile.Close;
  OFile.Free;
end;

function TCustomBtrieve.Load(InputFilePath:PathStr):Integer;
var
  znak:CHAR;
  IORes:INTEGER;
  Len:Word;
  LenStr:string [ 5 ] ;
  f:file ;
  Buf:POINTER;

begin
  Getmem(Buf,$FFF0);
  if (Buf=nil) then
    begin
      LOAD := 1;
      Exit;
    end;
  {$I-}
  ASSIGNFILE (f,INPUTFILEPATH);
  SYSTEM.RESET (f,1);
  IORes := IORESULT ;
  FStatus := 0;
  while (FStatus=0) and (IORes=0) and not System.EOF(f) do
    begin
      BlockRead(f,znak,1);
      IORes := IORESULT ;
      LenStr := '';
      while (znak <> ',')and (znak <> ' ')and (znak <> #26)and (IORes =0 ) do
        begin
          LenStr:= LenStr + znak ;
          BLOCKREAD (f , znak , 1 );
          IORes := IORESULT ;
        end ;
      if (IORes =0 )and(znak <> #26)then
        begin
          VAL (LenStr , Len , IORes );
          if (IORes <> 0) then
            begin
              LOAD := 1;
              Exit;
            end
          else
            begin
              BLOCKREAD (f,Buf^,Len);
              IORes := IOResult;
              if (IORes=0)then
                begin
                  BLOCKREAD (f,LenStr,2);
                  IORes := IORESULT ;
                end ;
              if Len > FRecLen then
                Len := FRecLen ;
              MOVE (Buf^,FDataBuf^,Len);
              Insert;
            end;
        end;
    end;
  if (FStatus <> 0) then
    LOAD := FStatus
  else if (IORes <> 0) then
    LOAD := IORes
  else
    LOAD := 0 ;
  SYSTEM.CLOSE(f);
  {$I+}
end;

function  TCustomBtrieve.Recover(NewFilePath : PathStr): Integer;
  {- write the contents of the file to a DOS file }
var
  IORes:INTEGER;
  LenStr:string [ 6 ] ;
  f:file ;
  CurPosi:LONGINT;
  Posi:LONGINT;

  procedure Prenesi(OP:INTEGER);
  begin
    while (FStatus = 0) and (IORes = 0) do
      begin
        GetPos(Posi);
        if (Posi=CurPosi) then
          EXIT ;
        STR(FRecLen,LenStr);
        LenStr := LenStr + ',';
        BlockWrite(f,LenStr[1],Length(LenStr));
        IORes := IOResult;
        if (IORes =0) then
          begin
            BLOCKWRITE (f,FDataBuf^,FRecLen);
            IORes := IOResult;
          end ;
        if (IORes=0) then
          begin
            LenStr := #13#10;
            BLOCKWRITE (f,LenStr[1],2);
            IORes := IOResult;
          end ;
        Get(OP,blNoLock);
      end;
  end;

begin
  CheckActive;
  if (FPath=NewFilePath) then
    begin
      RECOVER := 1;
      EXIT;
    end;
  {$I-}
  ASSIGNFILE (f, NEWFILEPATH );
  REWRITE (f, 1 );
  IORes := IORESULT ;
  CurPosi := 0 ;
  StepFirst(blNoLock);
  Prenesi (bcStepNext);
  if (FStatus <> 0) then
    begin
      CurPosi := Posi ;
      StepLast(blNoLock);
      Prenesi(bcStepPrev);
    end;
  LenStr:= #26;
  BLOCKWRITE (f,LenStr[1],1);
  if (IORes = 0) then
    IORes := IOResult;
  if (FStatus <> 0) then
    Recover := FStatus
  else if (IORes <> 0) then
    Recover := IORes
  else
    Recover := 0 ;
  SYSTEM.Close(f);
  {$I+}
end;

function TCustomBtrieve.Save(NewFilePath:PathStr):Integer;
var
  IORes:INTEGER;
  LenStr:string [ 6 ] ;
  f:file ;

begin
  CheckActive;
  if (FPath=NewFilePath) then
    begin
      SAVE := 1;
      EXIT;
    end ;
  {$I-}
  ASSIGNFILE(f,NEWFILEPATH );
  REWRITE(f,1);
  IORes := IORESULT ;
  GetFirst(blNoLock);
  while not FEOF and (FStatus <> 0) and (IORes = 0) do
    begin
      if (FStatus = 0) then
        begin
          STR (FRecLen,LenStr );
          LenStr := LenStr + ',';
          BLOCKWRITE (f , LenStr [ 1 ] , LENGTH (LenStr ));
          IORes := IORESULT ;
          if (IORes =0 )then
            begin
              BLOCKWRITE (f , FDataBuf^, FRecLen);
              IORes := IORESULT ;
            end ;
          if (IORes =0 )then
            begin
              LenStr := #13#10;
              BLOCKWRITE (f , LenStr [ 1 ] , 2 );
              IORes := IORESULT ;
            end;
        end;
      GetNext(blNoLock);
    end;
  LenStr := #26;
  BLOCKWRITE (f , LenStr [ 1 ] , 1 );
  if (IORes =0 ) then
    IORes := IORESULT;
  if (FStatus <> 0) then
    SAVE := FStatus
  else if (IORes <> 0) then
    SAVE := IORes
  else
    SAVE := 0 ;
  SYSTEM.CLOSE(f);
  {$I+}
end;

end.

