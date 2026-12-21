unit BtrProcs;

interface
uses
  BtrConst,BtrTypes,BtrAPIW;

function BeginTransaction (LockM : Word) : Integer;
function AbortTransaction: Integer;
function EndTransaction: Integer;
function GetVersion(VAR Version : VersionRec) : Integer;
function BtrieveReset(ConnectNum : Integer) : Integer;
procedure BtrieveUnload;

implementation

{*************************}
{
{} function BeginTransaction (LockM : Word) : Integer;
{
{  marks the beginning of transaction
{
{  input:     LockMode    transaction lock mode (specifies only wait/nowait)
{
{  output:    returns     operation status code
{
{*************************}
var
  DummyPos : PositionBlockArr;
  Dummy : Integer;

begin
  Dummy := 0;
  BeginTransaction := Btrv (bcBeginTrans + LockM, DummyPos, Dummy, Dummy,
                            Dummy, { SizeOf(Dummy),} 0);
end;


{*************************}
{
{} function AbortTransaction: Integer;
{
{  aborts transaction
{
{  output:    returns     operation status code
{
{*************************}
var
  DummyPos : PositionBlockArr;
  Dummy : Integer;

begin
  Dummy := 0;
  AbortTransaction := Btrv (bcAbortTrans, DummyPos, Dummy, Dummy,
                            Dummy, { SizeOf(Dummy),} 0);
end;


{*************************}
{
{} function EndTransaction: Integer;
{
{  marks end of transaction
{
{  output:    returns     operation status code
{
{*************************}
var
  DummyPos : PositionBlockArr;
  Dummy : Integer;

begin
  Dummy := 0;
  EndTransaction := Btrv (bcEndTrans, DummyPos, Dummy, Dummy,
                          Dummy, { SizeOf(Dummy), } 0);
end;

{ * * * * * Btrieve common routines * * * * * }

{} function GetVersion(VAR Version : VersionRec) : Integer;
{
{  gets Btrieve manager's version
{
{  output:  returns    operation status code
{
{*************************}

var
  Size : Integer;
  DummyPos : PositionBlockArr;
  Dummy    : Integer;

begin
  Size := SizeOf (VersionRec);
  Dummy := 0;
  GetVersion := Btrv (bcVersion, DummyPos, Version, Size, Dummy, { SizeOf(Dummy),} 0);
end;


{*************************}
{
{} function BtrieveReset (ConnectNum : Integer) : Integer;
{
{  resets Btrieve manager and closes all files
{
{  input:    ConnectNum  connection number
{                        (0 for single version or idle station)
{
{  output:   returns     operation status code
{
{*************************}
var
  DummyPos : PositionBlockArr;
  Dummy    : Integer;

begin
  Dummy := 0;
  BtrieveReset := Btrv (bcReset, DummyPos, Dummy, Dummy, ConnectNum, {SizeOf(ConnectNum),} $FE);
end;

Procedure BtrieveUnload;
var
  DummyPos : PositionBlockArr;
  Dummy    : Integer;

begin
  Dummy := 0;
  Btrv (bcStop, DummyPos, Dummy, Dummy, Dummy, {SizeOf(Dummy),} 0);
end;


end.
