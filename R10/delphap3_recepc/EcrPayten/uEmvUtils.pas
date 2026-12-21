unit uEmvUtils;

interface

uses Classes, SysUtils, Generics.Collections;

type
  TEMVTag = record
    Tag: string;
    Length: Integer;
    Value: string;
  end;

  TEMVData = class
  private
    FTags: TDictionary<string, string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure ParseTLV(const pHexData: string);
    function GetTagValue(const Tag: string): string;
    property Tags: TDictionary<string, string> read FTags;
  end;

implementation

{ TEMVData }

constructor TEMVData.Create;
begin
  FTags := TDictionary<string, string>.Create;
end;

destructor TEMVData.Destroy;
begin
  FTags.Free;
  inherited;
end;

function HexStrToInt(const S: string): Integer;
begin
  if not TryStrToInt('$' + S, Result) then Result := 0;
end;

procedure TEMVData.ParseTLV(const pHexData: string);
var
  i, DataLen: Integer;
  Tag, LenStr: string;
  Len, NumBytes: Integer;
  FirstByte: Byte;
begin
  FTags.Clear;
  i := 1;
  DataLen := Length(pHexData);

  while i < DataLen do
  begin
    // 1. Read Tag
    Tag := pHexData[i] + pHexData[i+1];
    i := i + 2;
    // Check if tag is 2 bytes (See EMV spec: if bits 1-5 of first byte are 1)
    if (StrToInt('$' + Tag) and $1F) = $1F then
    begin
      Tag := Tag + pHexData[i] + pHexData[i+1];
      i := i + 2;
    end;

    // 2. Read Length
    if i > DataLen then Break;
    LenStr := pHexData[i] + pHexData[i+1];
    i := i + 2;
    Len := HexStrToInt(LenStr);

    // Handle multi-byte length (if bit 8 is 1)
    if (Len and $80) = $80 then
    begin
      NumBytes := Len and $7F;
      LenStr := '';
      while NumBytes > 0 do
      begin
        LenStr := LenStr + pHexData[i] + pHexData[i+1];
        i := i + 2;
        Dec(NumBytes);
      end;
      Len := HexStrToInt(LenStr);
    end;

    // 3. Read Value
    if (i + (Len * 2) - 1) > DataLen then Break; // Safety check

    if Len > 0 then
      FTags.AddOrSetValue(Tag, Copy(pHexData, i, Len * 2));

    i := i + (Len * 2);
  end;
end;

function TEMVData.GetTagValue(const Tag: string): string;
begin
  if not FTags.TryGetValue(Tag, Result) then
    Result := '';
end;

end.
