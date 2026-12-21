unit Arr2Ext;

interface
type
  ArrayOfChar = packed array[1..10] of Char;

function ArrayToExtended(Arr:ArrayOfChar):Extended;
function ExtendedToArray(Ext:Extended):ArrayOfChar;

implementation
type
  ConvBuf = packed record
  case Byte of
  0:(E : Extended);
  1:(A : ArrayOfChar);
  end;

function ArrayToExtended(Arr:ArrayOfChar):Extended;
begin
  Result := ConvBuf(Arr).E;
end;

function ExtendedToArray(Ext:Extended):ArrayOfChar;
begin
  Result := ConvBuf(Ext).A;
end;

end.
