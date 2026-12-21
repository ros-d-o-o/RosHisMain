unit ICE5500Ecr;

interface

uses
  System.SysUtils, System.StrUtils, System.Character, System.Math,System.Classes,
  System.Generics.Collections, // For TDictionary
  System.NetEncoding;
const
  STX = #2; // Start of Text
  ETX = #3; // End of Text
  FS  = #$1C; // Field Separator
  NAK = #$15; // Negative Acknowledge
(*

Operacije :
placilo : 01
preavtorizacija : 02
preavt vnovčitev: 04
refund : 05
storno : 10
storno preavtorizacije: 12

parametri:
IP naslov:
port:
tiskanje slipa na POS : tiskanje = 1 ali 0
*)

type
  TEcrArray = array of string;

type
  TEcrPosResponse = record
    // Based on the specification, mapping data fields sequentially.
    // Spec # | Name                 | Comment
    //---------------------------------------------------------------------
    Identifier: string;           // 1
    TerminalID: string;           // 2
    SourceID: string;             // 3
    SequentialNumber: string;     // 4
    TransactionType: string;      // 5
    TransactionFlag: string;      // 6
    TransactionNumber: string;    // 7   št.potrdila (slip_id)
    BatchNumber: string;          // 8
    TransactionDate: string;      // 9 (DDMMYY)
    TransactionTime: string;      // 10 (HHMMSS)
    // Spec 11 is FS
    TransactionAmount1: string;   // 12
    // Spec 13 is FS, Spec 14 is FS (this means an empty part in split array to skip)
    AmountExponent: string;       // 15 (Sign + Numeric, e.g., +0)
    // Spec 16 is FS
    AmountCurrency: string;       // 17 (ISO Code)
    // Spec 18 is FS
    CardDataSource: string;       // 19 (M, S, K, C, I, E)
    // Spec 20 is FS
    CardNumber: string;           // 21 (Masked)
    // Spec 22 is FS
    ExpirationDate: string;       // 23 (MMYY, Masked)
    // Spec 24,25,26 are FS, FS, FS (two empty parts in split array to skip)
    AuthorizationCode: string;    // 27
    // Spec 28 is FS
    TIDNumber: string;            // 29 (Terminal Identification Number)
    // Spec 30 is FS
    MIDNumber: string;            // 31 (Merchant Identification Number)
    // Spec 32 is FS
    CompanyName: string;          // 33 (MASTERCARD, VISA, etc.)
    // Spec 34,35,36,37,38,39,40 are FS (6 empty parts to skip)
    DisplayMessage: string;       // 41
    // Spec 42 is FS
    // Spec 43 is FS (another empty part to skip)
    InputData: string;            // 44 (Additional Input Data)
    // Spec 45 is FS
    EMVData: string;              // 46 (TLV Format)
    // Spec 47 is FS
    SignatureLinePrintFlag: string; // 48 (0: Signature required, 1: Signature not required)
    // Spec 49 is FS
    AcquirerName: string;         // 50
    // Spec 51-54 are for Settlement/Batch Status, often not in transaction response
    DebitTransactionCount: string;    // 51 (Optional)
    DebitTransactionAmount: string;   // 52 (Optional)
    RefundTransactionCount: string;   // 53 (Optional)
    RefundTransactionAmount: string;  // 54 (Optional)
    // Spec 55 is FS
    MoreMessagesFlag: string;     // 56 (0: No more, 1: More messages)
    // Spec 57 is FS
    InstallmentsNumber: string;   // 58 (Optional)
    // Spec 59 is FS
    FullResponseCode: string;     // 60 (Host response code)
    // Spec 61 is FS
    TransactionStatus: string;    // 62 (For printing)
    // Spec 63 is FS
    SPDHTerminalTotals: string;   // 64 (Optional)
    // Spec 65 is FS
    SPDHHostTotals: string;       // 66 (Optional)
    // Spec 67 is FS
    PINBlock: string;             // 68 (Optional)
    // Spec 69 is FS
    CardholderName: string;       // 70 (Optional)
    // Spec 71 is FS
    RRN: string;                  // 72 (Retrieval Reference Number)
    // Spec 73 is FS
    PINFlag: string;              // 74 (0: PIN not entered, 1: PIN entered)
    // Spec 75 is FS
    TransactionAmount2: string;   // 76 (Optional, e.g. Tip)
    // Spec 77 is FS
    PayservicesData: string;      // 78 (Optional, TLV)
    // Spec 79 is FS
    AvailableBalance: string;     // 80 (Optional)
    // Spec 81 is FS
    OfflineCryptogram: string;    // 82 (Optional)
    // Spec 83 is FS
    LoyaltyData: string;          // 84 (Optional, TLV)
    // Spec 85 is FS
    FormattedTextToPrint: string; // 86 (Optional)
    // Spec 87 is FS
    DCCNumber: string;            // 88 (Optional)
    // Spec 89 is FS
    DCCProvider: string;          // 90 (Optional)
    // Spec 91 is FS
    DCCExchangeRate: string;      // 92 (Optional)
    // Spec 93 is FS
    DCCExchangeRateDate: string;  // 94 (Optional)
    // Spec 95 is FS
    DCCMarkUpPercent: string;     // 96 (Optional)
    // Spec 97 is FS
    DCCAmount: string;            // 98 (Optional)
    // Spec 99 is FS
    DCCDisclaimer: string;        // 100 (Optional)
    // Spec 101 is FS
    DCCStatus: string;            // 102 (Optional, 'A'/'D')
    // Spec 103 is FS
    DCCCUrrencySymbol: string;    // 104 (Optional)
    // Spec 105 is FS
    InstantPaymentReference: string; // 106 (Optional)
    // Spec 107 is FS
    PersonalVehicleCardData: string; // 108 (Optional, TLV)
    // Spec 109 is FS
    MifareCardType: string;       // 110 (Optional)
    // Spec 111 is FS
    MifareCardUID: string;        // 112 (Optional)
    // Spec 113 is FS
    F4GCode: string;              // 114 (Optional)
    // Spec 115 is FS
    RadcomTransportationSpecificData: string; // 116 (Optional)
    // Spec 117 is FS
    AcquirerID: string;           // 118 (Optional)
    // Spec 119 is FS
    TransactionID: string;        // 120 (Optional)
    // Spec 121 is FS
    CreditType: string;           // 122 (Optional, S: Store, F: Financial Institution)
    // Spec 123 is FS
    InstallmentsDelay: string;    // 124 (Optional, Dxx or Mxx)
    // Spec 125 is FS
    SPDHSequenceNumber: string;   // 126 (Optional)
    // Spec 127 is FS (end)
    EMV_DF_AID: string;           // Tag 84 (Application Dedicated File Name / AID)
    EMV_TVR: string;              // Tag 95 (Terminal Verification Results)
    EMV_APN: string;              // Tag 9F12 (Application Preferred Name - often text)
    EMV_AC: string;               // Tag 9F26 (Application Cryptogram)
    EMV_CID: string;              // Tag 9F27 (Cryptogram Information Data)
    EMV_CVM: string;              // Tag 9F34 (Cardholder Verification Method Results)
    EMV_TSI: string;              // Tag 9B (Transaction Status Information - from spec notes)
    // Helper to get Amount1 as a numeric value
    function GetTransactionAmount1Value: Extended;
    // Helper to get Amount2 as a numeric value
    function GetTransactionAmount2Value: Extended;
  end;


type
  TEcrPlacilo = record
    pIpadress:String;
    pPort:Integer;
    TerminalId: String;
    PosId: string;
    CashierID: string;
    Racun_Id:Integer;
    Pozicija_id:Integer;
    ValutaId: String;
    Znesek: Currency;
    ZnesekPos:Currency; // tisto kar vnre POS za napitnino
    Napitnina :Currency; // ZnesekPos-Znesek
    TransType: String; // 01 - PLAČILO, 10 - STORNO, 05 - REFUND
    TransTypeNaziv: String; // 01 - PLAČILO, 10 - STORNO, 05 - REFUND
    RRNreferenca: String;  // referenca za reversal
    NazivKartice:String; // MASTERCARD,VISA
    Kupec_Id:Integer;   //
    PlaciloId:Integer; //
    StKartice:String;
    Tiskanje:String;   // tiskanje NA pos = 1 ali 0 NE TISKAMO
    c_fs: integer;
// odgovor
    Status:string;   // TRANSAKCIJA ODOBRENA, 'NEUSPEŠNA TRANSAKCIJA'
    Slip_id:string;  // ŠT. potrdila za storno zadnje ipd.  = referenca  referenca za reversal
    Slip:String; // za output
    AVT:string;
    slip_print:string;
    slip_prints:string;
    authorization:string;
    OdgOK:string;
    OdgFault: String;
    RRNMESTO:integer;
  end;

procedure InitPodatki(pPodatki:TEcrPlacilo);
Function PayTenErc(var pPlacilo:TEcrPlacilo):String;
function LeftPadChr(const Niz: string; Len: integer; Ch: Char): string;
function getlrc(data: string): Char;
function Replace(var Str: string; const OldS, NewS: string; const CaseSensitive: boolean): string;
procedure parsajslip(var pPlacilo:TEcrPlacilo);
procedure ParseEcrPosResponse(const pPlacilo:TEcrPlacilo;const AResponseString: string; out AResponseData: TEcrPosResponse);
//procedure parsajslip(SLIP: WideString; var slip_print, slip_prints, AVT: String);

implementation

// Helper to convert a hex string (representing bytes) to an array of bytes
function HexStringToByteArray(const HexStr: string): TBytes;
begin
  if Trim(HexStr) = '' then
  begin
    SetLength(Result, 0);
    Exit;
  end;
  // TNetEncoding.Base16.Decode expects an even length string.
  // The EMVData field should already be a valid hex representation.
  try
    Result := TNetEncoding.Base64.DecodeStringToBytes(HexStr);
  except
    on E: Exception do
      raise Exception.CreateFmt('Invalid hex string for byte array conversion: %s. Error: %s', [HexStr, E.Message]);
  end;

  end;

function HexStringToByteArray_Manual(const HexStr: string): TBytes;
var
  I, Len: Integer;
  S: string;
begin
  S := Trim(HexStr);
  Len := Length(S);
  if (Len = 0) or (Odd(Len)) then // Must be even length and not empty
  begin
    SetLength(Result, 0);
    Exit;
  end;

  SetLength(Result, Len div 2);
  try
    for I := 0 to (Len div 2) - 1 do
    begin
      Result[I] := StrToInt('$' + Copy(S, (I * 2) + 1, 2));
    end;
  except
    on E: Exception do
      raise Exception.CreateFmt('Invalid hex string for byte array conversion: "%s". Error: %s', [HexStr, E.Message]);
  end;
end;


// Helper to convert a hex string (representing ASCII/Default encoded bytes) to a human-readable string
function HexBytesToReadableString(const HexValue: string; UseASCII: Boolean = True): string;
var
  Bytes: TBytes;
begin
  Result := '';
  if Trim(HexValue) = '' then Exit;
  try
    Bytes := HexStringToByteArray_Manual(HexValue);
//    Bytes := HexStringToByteArray(HexValue);
    if UseASCII then
      Result := TEncoding.ASCII.GetString(Bytes)
    else
      Result := TEncoding.Default.GetString(Bytes); // Or another specific encoding if known
  except
    on E: Exception do
      Result := '{Error HexToString: ' + E.Message + ': ' + HexValue + '}';
  end;
end;

// Function to parse a single TLV object from a hex string
// Modifies CurrentIndex to point after the parsed TLV object.
// Output parameters: TagStr (hex), ValueStr (hex), L_ValueBytes (length of value in bytes)
function ParseSingleTlv(const EmvHexStr: string; var CurrentIndex: Integer;
                         out TagStr: string; out ValueStr: string; out L_ValueBytes: Integer): Boolean;
var
  TagByte1Value, TagByteXValue: Byte;
  LenByte1Value: Byte;
  NumLenBytes: Integer;
  TempIndexForCopy: Integer; // 1-based index for Copy
  I: Integer;
  HexPair: string;
begin
  Result := False;
  TagStr := '';
  ValueStr := '';
  L_ValueBytes := 0;
  TempIndexForCopy := CurrentIndex;

  if (TempIndexForCopy + 1) >= Length(EmvHexStr) then Exit; // Not enough data for even a 1-byte tag (2 hex chars)

  // 1. Parse TAG
  HexPair := Copy(EmvHexStr, TempIndexForCopy, 2);
  TagByte1Value := StrToInt('$' + HexPair);
  TagStr := HexPair;
  Inc(TempIndexForCopy, 2);

  if (TagByte1Value and $1F) = $1F then // Check bits b5-b1 of the first tag byte
  begin
    // Multi-byte tag
    repeat
      if (TempIndexForCopy + 1) >= Length(EmvHexStr) then Exit; // Not enough data
      HexPair := Copy(EmvHexStr, TempIndexForCopy, 2);
      TagByteXValue := StrToInt('$' + HexPair);
      TagStr := TagStr + HexPair;
      Inc(TempIndexForCopy, 2);
    until (TagByteXValue and $80) = 0; // Bit 8 is 0, this is the last byte of the tag
  end;

  // 2. Parse LENGTH
  if (TempIndexForCopy + 1) >= Length(EmvHexStr) then Exit; // Not enough data for length
  HexPair := Copy(EmvHexStr, TempIndexForCopy, 2);
  LenByte1Value := StrToInt('$' + HexPair);
  Inc(TempIndexForCopy, 2);

  if (LenByte1Value and $80) = $80 then
  begin
    // Long form length: LenByte1Value & $7F gives the number of subsequent length bytes
    NumLenBytes := LenByte1Value and $7F;
    if (NumLenBytes = 0) or (NumLenBytes > 4) then Exit; // Invalid BER-TLV length (usually max 4 bytes for length)
    if (TempIndexForCopy + (NumLenBytes * 2) -1) > Length(EmvHexStr) then Exit; // Not enough data

    L_ValueBytes := 0;
    for I := 1 to NumLenBytes do
    begin
      HexPair := Copy(EmvHexStr, TempIndexForCopy, 2);
      L_ValueBytes := (L_ValueBytes shl 8) + StrToInt('$' + HexPair);
      Inc(TempIndexForCopy, 2);
    end;
  end
  else
  begin
    // Short form length: LenByte1Value is the length
    L_ValueBytes := LenByte1Value;
  end;

  // 3. Parse VALUE
  if (L_ValueBytes < 0) then Exit; // Invalid length
  if (TempIndexForCopy + (L_ValueBytes * 2) - 1) > Length(EmvHexStr) then Exit; // Not enough data

  if L_ValueBytes > 0 then
    ValueStr := Copy(EmvHexStr, TempIndexForCopy, L_ValueBytes * 2)
  else
    ValueStr := ''; // Value can be empty

  Inc(TempIndexForCopy, L_ValueBytes * 2);

  CurrentIndex := TempIndexForCopy; // Commit the new index
  Result := True;
end;


procedure ParseEmvDataToRecordFields(const ARawEmvHexData: string; var AResponseData: TEcrPosResponse);
var
  EmvTags: TDictionary<string, string>;
  CurrentPosInHexStr: Integer; // 1-based index for string Copy operations
  Tag, ValueHex: string;
  ValueLengthInBytes: Integer;
begin
  if Trim(ARawEmvHexData) = '' then Exit;
//  TestAPNDecoding;

  // Initialize EMV fields in the record to ensure they are clear if not found
  AResponseData.EMV_DF_AID := '';
  AResponseData.EMV_TVR    := '';
  AResponseData.EMV_APN    := '';
  AResponseData.EMV_AC     := '';
  AResponseData.EMV_CID    := '';
  AResponseData.EMV_CVM    := '';
  AResponseData.EMV_TSI    := '';

  EmvTags := TDictionary<string, string>.Create;
  try
    CurrentPosInHexStr := 1;
    while CurrentPosInHexStr <= Length(ARawEmvHexData) do
    begin
      if ParseSingleTlv(ARawEmvHexData, CurrentPosInHexStr, Tag, ValueHex, ValueLengthInBytes) then
      begin
        EmvTags.AddOrSetValue(UpperCase(Tag), ValueHex); // Store tags as uppercase for consistent lookup
      end
      else
      begin
        // Optional: Log an error "Failed to parse TLV structure at index..."
        Break; // Stop parsing if TLV structure is broken
      end;
    end;

    // Populate record fields from the parsed EmvTags dictionary
    if EmvTags.TryGetValue('84', ValueHex) then
      AResponseData.EMV_DF_AID := ValueHex; // Often the AID itself
    if EmvTags.TryGetValue('95', ValueHex) then
      AResponseData.EMV_TVR := ValueHex;
    if EmvTags.TryGetValue('9F12', ValueHex) then // Application Preferred Name
      AResponseData.EMV_APN := HexBytesToReadableString(ValueHex, True); // True for ASCII
    if EmvTags.TryGetValue('9F26', ValueHex) then // Application Cryptogram
      AResponseData.EMV_AC := ValueHex;
    if EmvTags.TryGetValue('9F27', ValueHex) then // Cryptogram Information Data
      AResponseData.EMV_CID := ValueHex;
    if EmvTags.TryGetValue('9F34', ValueHex) then // Cardholder Verification Method Results
      AResponseData.EMV_CVM := ValueHex;
    if EmvTags.TryGetValue('9B', ValueHex) then // Transaction Status Information
      AResponseData.EMV_TSI := ValueHex;

    // Add lookups for other desired tags here...
    // Example: if EmvTags.TryGetValue('5F2A', ValueHex) then AResponseData.EMV_CurrencyCode := ValueHex;

  finally
    EmvTags.Free;
  end;
end;

// Helper function to safely get a part from the split array
function GetPart(const Parts: TArray<string>; Index: Integer): string;
begin
  if (Index >= 0) and (Index < Length(Parts)) then
    Result := Parts[Index]
  else
    Result := '';
end;

// Helper function to safely extract a substring (1-based index)
function SafeCopy(const S: string; StartIndex, Count: Integer): string;
begin
  if (StartIndex <= 0) or (StartIndex > Length(S)) or (Count <= 0) then
    Result := ''
  else
  begin
    if StartIndex + Count - 1 > Length(S) then
      Result := Copy(S, StartIndex, Length(S) - StartIndex + 1)
    else
      Result := Copy(S, StartIndex, Count);
  end;
end;

procedure ParseEcrPosResponse(const pPlacilo:TEcrPlacilo;const AResponseString: string; out AResponseData: TEcrPosResponse);
var
  S: string;
  Parts: TArray<string>;
  StxPos, EtxPos: Integer;
  PartIdx: Integer;      // Index for the 'Parts' array (0-based for Parts)
  CurrentPos: Integer;   // Current position within InitialSegment string (1-based for Copy)
  InitialSegment: string;
begin
  FillChar(AResponseData, SizeOf(TEcrPosResponse), 0); // Initialize record

  S := AResponseString;

  if S.StartsWith(NAK) then
    Delete(S, 1, Length(NAK));

  StxPos := Pos(STX, S);
  EtxPos := Pos(ETX, S);

  if (StxPos = 0) or (EtxPos = 0) or (EtxPos < StxPos) then
    Exit; // Invalid framing

  S := Copy(S, StxPos + Length(STX), EtxPos - (StxPos + Length(STX)) );
  Parts := SplitString(S, FS);

  if Length(Parts) = 0 then
    Exit; // No data

  // --- Parse fields 1-10 from the first segment (Parts[0]) ---
  InitialSegment := Parts[0];
  CurrentPos := 1; // 1-based index for SafeCopy

  // Spec # | Name                 | Size | Example Value (from version 1 string)
  AResponseData.Identifier       := SafeCopy(InitialSegment, CurrentPos, 2); Inc(CurrentPos, 2); // 1. Size 2
  AResponseData.TerminalID       := SafeCopy(InitialSegment, CurrentPos, 2); Inc(CurrentPos, 2); // 2. Size 2
  AResponseData.SourceID         := SafeCopy(InitialSegment, CurrentPos, 2); Inc(CurrentPos, 2); // 3. Size 2
  AResponseData.SequentialNumber := SafeCopy(InitialSegment, CurrentPos, 4); Inc(CurrentPos, 4); // 4. Size 4
  AResponseData.TransactionType  := SafeCopy(InitialSegment, CurrentPos, 2); Inc(CurrentPos, 2); // 5. Size 2
  AResponseData.TransactionFlag  := SafeCopy(InitialSegment, CurrentPos, 2); Inc(CurrentPos, 2); // 6. Size 2
  AResponseData.TransactionNumber:= SafeCopy(InitialSegment, CurrentPos, 6); Inc(CurrentPos, 6); // 7. Size 6
  AResponseData.BatchNumber      := SafeCopy(InitialSegment, CurrentPos, 4); Inc(CurrentPos, 4); // 8. Size 4
  AResponseData.TransactionDate  := SafeCopy(InitialSegment, CurrentPos, 6); Inc(CurrentPos, 6); // 9. Size 6 (DDMMYY)
  // Field 10 (TransactionTime) has size 6 (HHMMSS) in spec.
  // Example strings provide 4 chars (HHMM). SafeCopy will handle this.
  AResponseData.TransactionTime  := SafeCopy(InitialSegment, CurrentPos, 6); // 10. Size 6

  // --- Assign subsequent FS-separated parts to record fields ---
  // PartIdx will now refer to the index in the 'Parts' array.
  // Parts[0] was InitialSegment. Spec 11 is the FS after InitialSegment.
  // So, Spec 12 (TransactionAmount1) will be in Parts[1].
  PartIdx := 1; // Start with Parts[1]

  // Spec 12: TransactionAmount1 (is Parts[1])
  AResponseData.TransactionAmount1      := GetPart(Parts, PartIdx); Inc(PartIdx);
  // Spec 13 is FS (delimiter). Spec 14 is FS (creates empty part in Parts array).
  // Current PartIdx points to the empty part (e.g., Parts[2] if TxAmount1 was Parts[1]).
  Inc(PartIdx); // Skip this empty part.
  // Spec 15: AmountExponent (e.g., Parts[3])
  AResponseData.AmountExponent          := GetPart(Parts, PartIdx); Inc(PartIdx);
  // Spec 16 is FS (delimiter)
  // Spec 17: AmountCurrency (e.g., Parts[4])
  AResponseData.AmountCurrency          := GetPart(Parts, PartIdx); Inc(PartIdx);
  // Spec 18 is FS (delimiter)
  // Spec 19: CardDataSource (e.g., Parts[5])
  AResponseData.CardDataSource          := GetPart(Parts, PartIdx); Inc(PartIdx);
  // Spec 20 is FS (delimiter)
  // Spec 21: CardNumber (e.g., Parts[6])
  AResponseData.CardNumber              := GetPart(Parts, PartIdx); Inc(PartIdx);
  // Spec 22 is FS (delimiter)
  // Spec 23: ExpirationDate (e.g., Parts[7])
  AResponseData.ExpirationDate          := GetPart(Parts, PartIdx); Inc(PartIdx);
  // Spec 24 (FS), 25 (FS), 26 (FS). This creates two empty parts.
  Inc(PartIdx); // Skip first empty part (e.g., Parts[8])
  Inc(PartIdx); // Skip second empty part (e.g., Parts[9])
  // Spec 27: AuthorizationCode (e.g., Parts[10])
  AResponseData.AuthorizationCode       := GetPart(Parts, PartIdx); Inc(PartIdx);
  // Spec 28 is FS
  AResponseData.TIDNumber               := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 29
  // Spec 30 is FS
  AResponseData.MIDNumber               := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 31
  // Spec 32 is FS
  AResponseData.CompanyName             := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 33
  // Spec 34(FS), 35(FS), 36(FS), 37(FS), 38(FS), 39(FS), 40(FS). Creates 6 empty parts.
  Inc(PartIdx); Inc(PartIdx); Inc(PartIdx); Inc(PartIdx); Inc(PartIdx); Inc(PartIdx); // Skip 6 empty parts
  AResponseData.DisplayMessage          := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 41
  // Spec 42(FS), Spec 43(FS). Creates 1 empty part.
  Inc(PartIdx); // Skip 1 empty part
  AResponseData.InputData               := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 44
  // Spec 45 is FS
  AResponseData.EMVData                 := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 46
  // Spec 47 is FS
  AResponseData.SignatureLinePrintFlag  := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 48
  // Spec 49 is FS
  AResponseData.AcquirerName            := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 50

  AResponseData.DebitTransactionCount   := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 51
  AResponseData.DebitTransactionAmount  := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 52
  AResponseData.RefundTransactionCount  := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 53
  AResponseData.RefundTransactionAmount := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 54
  // Spec 55 is FS
  AResponseData.MoreMessagesFlag        := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 56
  // Spec 57 is FS
  AResponseData.InstallmentsNumber      := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 58
  // Spec 59 is FS
  AResponseData.FullResponseCode        := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 60
  // Spec 61 is FS
  AResponseData.TransactionStatus       := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 62
  // Spec 63 is FS
  AResponseData.SPDHTerminalTotals      := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 64
  // Spec 65 is FS
  AResponseData.SPDHHostTotals          := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 66
  // Spec 67 is FS
  AResponseData.PINBlock                := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 68
  // Spec 69 is FS
  AResponseData.CardholderName          := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 70
  // Spec 71 is FS
  AResponseData.RRN                     := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 72
  var pRRNMESTO:Integer;
  pRRNMESTO:=pPlacilo.RRNMESTO;
  if pPlacilo.RRNMESTO=0 then
     pRRNMESTO:=34;
  AResponseData.RRN                     := GetPart(Parts, pRRNMESTO);
  // Spec 73 is FS
  AResponseData.PINFlag                 := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 74
  // Spec 75 is FS
  AResponseData.TransactionAmount2      := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 76
  // Spec 77 is FS
  AResponseData.PayservicesData         := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 78
  // Spec 79 is FS
  AResponseData.AvailableBalance        := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 80
  // Spec 81 is FS
  AResponseData.OfflineCryptogram       := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 82
  // Spec 83 is FS
  AResponseData.LoyaltyData             := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 84
  // Spec 85 is FS
  AResponseData.FormattedTextToPrint    := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 86
  // Spec 87 is FS
  AResponseData.DCCNumber               := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 88
  // Spec 89 is FS
  AResponseData.DCCProvider             := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 90
  // Spec 91 is FS
  AResponseData.DCCExchangeRate         := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 92
  // Spec 93 is FS
  AResponseData.DCCExchangeRateDate     := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 94
  // Spec 95 is FS
  AResponseData.DCCMarkUpPercent        := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 96
  // Spec 97 is FS
  AResponseData.DCCAmount               := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 98
  // Spec 99 is FS
  AResponseData.DCCDisclaimer           := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 100
  // Spec 101 is FS
  AResponseData.DCCStatus               := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 102
  // Spec 103 is FS
  AResponseData.DCCCUrrencySymbol       := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 104
  // Spec 105 is FS
  AResponseData.InstantPaymentReference := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 106
  // Spec 107 is FS
  AResponseData.PersonalVehicleCardData := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 108
  // Spec 109 is FS
  AResponseData.MifareCardType          := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 110
  // Spec 111 is FS
  AResponseData.MifareCardUID           := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 112
  // Spec 113 is FS
  AResponseData.F4GCode                 := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 114
  // Spec 115 is FS
  AResponseData.RadcomTransportationSpecificData := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 116
  // Spec 117 is FS
  AResponseData.AcquirerID              := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 118
  // Spec 119 is FS
  AResponseData.TransactionID           := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 120
  // Spec 121 is FS
  AResponseData.CreditType              := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 122
  // Spec 123 is FS
  AResponseData.InstallmentsDelay       := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 124
  // Spec 125 is FS
  AResponseData.SPDHSequenceNumber      := GetPart(Parts, PartIdx); Inc(PartIdx); // Spec 126
  // Spec 127 is FS (end of message)
  if Trim(AResponseData.EMVData) <> '' then
  begin
    try
      ParseEmvDataToRecordFields(AResponseData.EMVData, AResponseData);
    except
      on E: Exception do
      begin
        // Log or display the EMV parsing error, but don't let it crash the main parsing
        // For example: MemoLog.Lines.Add('Error parsing EMV data: ' + E.Message);
        // Parsed EMV fields will remain empty or partially filled.
      end;
    end;
  end;
end;

function TEcrPosResponse.GetTransactionAmount1Value: Extended;
var
  LRawAmount: Int64;
  LExp: Integer;
  LExpStr: string;
begin
  Result := 0.0;
  if Trim(TransactionAmount1) = '' then Exit;

  if not TryStrToInt64(TransactionAmount1, LRawAmount) then
    raise Exception.CreateFmt('Invalid TransactionAmount1 format: "%s"', [TransactionAmount1]);

  LExpStr := AmountExponent;
  if LExpStr = '' then LExpStr := '+0';

  if (Length(LExpStr) > 0) and ((LExpStr[1] = '+') or (LExpStr[1] = '-')) then
  begin
    if not TryStrToInt(Copy(LExpStr, 2, Length(LExpStr)-1), LExp) then
      raise Exception.CreateFmt('Invalid AmountExponent format (value): "%s"', [AmountExponent]);
    if LExpStr[1] = '-' then LExp := -LExp;
  end
  else if TryStrToInt(LExpStr, LExp) then
  begin
    // Parsed successfully as integer without sign
  end
  else
  begin
    raise Exception.CreateFmt('Invalid AmountExponent format: "%s"', [AmountExponent]);
  end;

  Result := LRawAmount / Power(10, LExp);
end;

function TEcrPosResponse.GetTransactionAmount2Value: Extended;
var
  LRawAmount: Int64;
  LExp: Integer;
  LExpStr: string;
begin
  Result := 0.0;
  if Trim(TransactionAmount2) = '' then Exit;

  if not TryStrToInt64(TransactionAmount2, LRawAmount) then
    raise Exception.CreateFmt('Invalid TransactionAmount2 format: "%s"', [TransactionAmount2]);

  LExpStr := AmountExponent; // Assume same exponent as Amount1
  if Trim(TransactionAmount1) = '' then
      LExpStr := '+2'
  else if LExpStr = '' then
      LExpStr := '+0';


  if (Length(LExpStr) > 0) and ((LExpStr[1] = '+') or (LExpStr[1] = '-')) then
  begin
    if not TryStrToInt(Copy(LExpStr, 2, Length(LExpStr)-1), LExp) then
      raise Exception.CreateFmt('Invalid AmountExponent for Amount2 (derived): "%s"', [AmountExponent]);
    if LExpStr[1] = '-' then LExp := -LExp;
  end
  else if TryStrToInt(LExpStr, LExp) then
  begin
     // Parsed successfully
  end
  else
  begin
    raise Exception.CreateFmt('Invalid AmountExponent for Amount2 (derived): "%s"', [AmountExponent]);
  end;

  Result := LRawAmount / Power(10, LExp);
end;

function HexToString(H: String): String;
var
  I: integer;
var
  r: String;
begin
  Result := '';
  for I := 1 to length(H) div 2 do
    r := r + Char(StrToInt('$' + Copy(H, (I - 1) * 2 + 1, 2)));
  Result := r;
end;

function HexStrToInt(const str: string): integer;
begin
  Result := StrToInt('$' + str);
end;


function Replace(var Str: string; const OldS, NewS: string; const CaseSensitive: boolean): string;
var
  i: integer;
  tmpS: string;
begin
  tmpS := '';
  repeat
    if CaseSensitive then
      i := Pos(OldS, Str)
    else
      i := Pos(LowerCase(OldS), LowerCase(Str));
    if i > 0 then
    begin
      tmpS := tmpS + Copy(Str, 1, i - 1) + NewS;
      Str := Copy(Str, i + length(OldS), MaxInt);
    end
    else
      tmpS := tmpS + Str;
  until i <= 0;
  Str := tmpS;
  result := tmpS;
end;

function getlrc(data: string): Char;
var
  i: integer;
var
  a: byte;
var
  t: byte;
begin
  try
    t := 0;
    for i := low(data) to high(data) do // 21.12.2023 prej for i:=0 to
    begin
      a := ord(data[i]);
      t := t xor a;
    end;
    result := chr(t);
  except
  end;
end;


function LeftPadChr(const Niz: string; Len: integer; Ch: Char): string;
var
  Delta: integer;
begin
  Delta := Len - length(Niz);
  if Delta <= 0 then
    result := Niz
  else
    result := StringOfChar(Ch, Delta) + Niz;
end;


Function PayTenErc(var pPlacilo:TEcrPlacilo):String;
var
  MyStrings: TEcrArray;
  i,pomrid:integer;
  stsporocila:string;
  c_fs:integer;
  c_stx:integer;
  c_etx:integer;
  poms,lrc:string;
  pomznes:Integer;
  pomracunid:string;

Begin
try
  c_fs:=pPlacilo.c_fs;
  c_stx:=2;
  c_etx := 3;
  SetLength(MyStrings, 61);  // iz 41 na 57 da pošljemo RRN referenco za refund, preauth complet

   if pPlacilo.TransType='01' then
     stsporocila:='0001'
   else
   if pPlacilo.TransType='10' then Begin // vodi transaction
     stsporocila:='0010';
   end
   else
   if pPlacilo.TransType='11' then Begin // cancel previous transaction
     stsporocila:='0011';
   end
   else
   if pPlacilo.TransType='02' then // preauth
     stsporocila:='0002'
   else
   if pPlacilo.TransType='05' then Begin// refund
     stsporocila:='0005';
   End
   else
   if pPlacilo.TransType='04' then // preauth completion
     stsporocila:='0004'
   else
   if pPlacilo.TransType='12' then Begin    // void authorization/preauthoruzation
     stsporocila:='0012';
   end;

  if (pPlacilo.TransType='10') or (pPlacilo.TransType='05') then // pri stornu ne smemo navesti številke ki je že bila uporabljena !
    pomracunid:='0' // testiraj še za refund storno leje tako pravilno
  else
    pomracunid:=pPlacilo.Racun_Id.ToString;


  MyStrings[0] := '00'; // pričnemo z 0 ==> referenca v spec je +1
  MyStrings[1] := '00';
  MyStrings[2] := '00';
  MyStrings[3] := '0000'; // če ni 0000 ali unique - potem NE delujejo nadaljne transakcije !kako zagovotoviti sekvenco, če progam pade oz. gre znova ? lokalna tabela  ?
//  MyStrings[3] := stsporocila;
  MyStrings[4] := pPlacilo.TransType;
  MyStrings[5] := pPlacilo.Tiskanje; // 0 ali 1
  MyStrings[6] := pPlacilo.CashierID; // blagajnik

  if pPlacilo.slip_id<>'' then
    MyStrings[7] := LeftPadChr(pPlacilo.slip_id, 6, '0') // storno referenca
  else begin
    if pPlacilo.Racun_Id>999999 then Begin
       pomrid:=pPlacilo.Racun_Id mod 999999;
       pomracunid:=pomrid.ToString;
    End
    else
      pomracunid:=pPlacilo.Racun_Id.ToString;
    MyStrings[7] := LeftPadChr(pomracunid, 6, '0');
  end;
//  if pPlacilo.TransType='10' then    // test
//    MyStrings[7] := '000000';
//  MyStrings[7] := '000000';// test nekaj mi ne deluje

  MyStrings[8] := ''+chr(c_fs);  // opomba morda je ''+ brez veze in je samo chr(c_fs)
// 04.11.2024 convert
  pomznes:=Round(pPlacilo.Znesek*100);
  poms:=IntToStr(pomznes);
(* // 04.11.2024 zamenjava convert begin
  poms:=CurrToStr(pPlacilo.Znesek);
  if poms.Contains(',') or poms.Contains('.') then
//  if Pos(',', poms) > 0) then
  begin
    poms := Replace(poms, ',', '', false);
    poms := Replace(poms, '.', '', false);
  end
  else
    poms := poms + '00';
*) // 04.11.2024 zamenjava convert end
  MyStrings[9] := poms;
  MyStrings[10] := ''+ chr(c_fs);
  MyStrings[11] := ''+ chr(c_fs);
  MyStrings[12] := '+0'; // exponent
  MyStrings[13] := ''+ chr(c_fs);
  MyStrings[14] := pPlacilo.ValutaId;
  MyStrings[15] := ''+ chr(c_fs);
  MyStrings[16] := ''+ chr(c_fs);
  MyStrings[17] := ''+ chr(c_fs);
  MyStrings[18] := ''+ chr(c_fs);
  MyStrings[19] := ''; // authorization code
  MyStrings[20] := ''+ chr(c_fs);
  MyStrings[21] := ''+ chr(c_fs);
  MyStrings[22] := ''+ chr(c_fs);
  MyStrings[23] := ''; // Label for input data
  MyStrings[24] := ''+ chr(c_fs);
  MyStrings[25] := ''; // Insurance
  MyStrings[26] := ''+ chr(c_fs);
  MyStrings[27] := ''; // Instalments number
  MyStrings[28] := ''+ chr(c_fs);
  MyStrings[29] := ''; // minimum input
  MyStrings[30] := ''; // max input
  MyStrings[31] := ''; // mask input
  MyStrings[32] := ''+ chr(c_fs);
  MyStrings[33] := '00'; // Language ID  // TEST 04.11.2024 JEZIK ID
  MyStrings[34] := ''+ chr(c_fs);
  MyStrings[35] := ''; // print data    - do sem  je enako kot prej ...

  MyStrings[36] := ''+ chr(c_fs);
  MyStrings[37] := '';
  MyStrings[38] := ''+ chr(c_fs);

  MyStrings[39] := '' ; // Transaction amount 2 (napitnina)
  MyStrings[40]:= ''+ chr(c_fs);

//  MyStrings[36] := ''+ chr(c_fs);
//  MyStrings[37] := LeftPadChr(pPlacilo.TerminalId, 10, '0');  // cashier id2 ne deluje :-(
//  MyStrings[38] := ''+ chr(c_fs);

// 04.11.2024 DALE VEN BEGIN

(*
  poms:=CurrToStr(pPlacilo.Napitinina);
  if poms.Contains(',') or poms.Contains('.') then
//  if Pos(',', poms) > 0) then
  begin
    poms := Replace(poms, ',', '', false);
    poms := Replace(poms, '.', '', false);
  end
  else
    poms := poms + '00';
  MyStrings[39] := LeftPadChr(poms, 12, '0') ; // Transaction amount 2 (napitnina)
  MyStrings[40]:= ''+ chr(c_fs);
*)
//
  MyStrings[41] := ''; // payservice data
  MyStrings[42]:= ''+ chr(c_fs);


  MyStrings[43] := ''; // transaction activation code
  MyStrings[44]:= ''+ chr(c_fs);
  MyStrings[45] := ''; // instant payment reference
  MyStrings[46]:= ''+ chr(c_fs);
  MyStrings[47] := ''; // qr code data
  MyStrings[48]:= ''+ chr(c_fs);
  MyStrings[49] := ''; // spec proce flag
  MyStrings[50]:= ''+ chr(c_fs);
  MyStrings[51] := ''; // radcom  data
  MyStrings[52]:= ''+ chr(c_fs);
  MyStrings[53] := ''; // transaction identifier
  MyStrings[54]:= ''+ chr(c_fs);
  if pPlacilo.RRNreferenca<>'' then
    MyStrings[55] := LeftPadChr(pPlacilo.RRNreferenca, 12, '0'); // storno referenca   // RRN   Retrieval Reference Number (for Refund, Preauthorization Completionand Refund Specific transaction)
//  else
//    MyStrings[55] := LeftPadChr(pPlacilo.RacunId, 12, '0');
//  MyStrings[55] := '123456789012'; // RRN   Retrieval Reference Number (for Refund, Preauthorization Completionand Refund Specific transaction)
  MyStrings[56]:= ''+ chr(c_fs);
  MyStrings[57]:= '';
  MyStrings[58]:= ''+ chr(c_fs);
  MyStrings[59]:= '';
  MyStrings[60]:= ''+ chr(c_fs);

  for i := low(MyStrings) to High(MyStrings) do
    Result:=Result+MyStrings[i];

  Result := Result + chr(c_etx);    // zaključimo z c_etx

  lrc := getlrc(PChar(Result));

  Result := chr(c_stx) + Result + lrc; // zkljuimo sporočilo
except

end;

End;


procedure parsajEMV(e: WideString; polja: Tstrings);
var
  pos_tip, Data: String;
  vm_start, pos_dolzina: integer;
begin
  {
    TIP  DOLŽINA              DATA
    84   07       A0000000031010    DF
    95   05       000000000         TVR
    9F12 04 56 49 53 41       APN
    9F26 08 A05264B31F702AA3  AC
    9F27 01 80                CID
    9F34 03 000000            CVM
  }

  // DF
  try
  pos_tip := AnsiLeftStr(e, 2);
  vm_start := 3;
  pos_dolzina := HexStrToInt(AnsiMidStr(e, vm_start, 2));
  vm_start := vm_start + 2;
  Data := AnsiMidStr(e, vm_start, pos_dolzina * 2);
  vm_start := vm_start + pos_dolzina * 2;
  polja.Add(Data); // DF 0
  pos_tip := AnsiMidStr(e, vm_start, 2);
  vm_start := vm_start + 2;
  pos_dolzina := HexStrToInt(AnsiMidStr(e, vm_start, 2));
  vm_start := vm_start + 2;
  Data := AnsiMidStr(e, vm_start, pos_dolzina * 2);
  vm_start := vm_start + pos_dolzina * 2;
  polja.Add(Data); // TVR 1
  pos_tip := AnsiMidStr(e, vm_start, 4);
  vm_start := vm_start + 4;
  pos_dolzina := HexStrToInt(AnsiMidStr(e, vm_start, 2));
  vm_start := vm_start + 2;
  Data := AnsiMidStr(e, vm_start, pos_dolzina * 2);
  polja.Add(HexToString(Data)); // apn 2
  vm_start := vm_start + pos_dolzina * 2;
  pos_tip := AnsiMidStr(e, vm_start, 4);
  vm_start := vm_start + 4;
  pos_dolzina := HexStrToInt(AnsiMidStr(e, vm_start, 2));
  vm_start := vm_start + 2;
  Data := AnsiMidStr(e, vm_start, pos_dolzina * 2);
  polja.Add(Data); // AID        3
  vm_start := vm_start + pos_dolzina * 2;
  pos_tip := AnsiMidStr(e, vm_start, 4);
  vm_start := vm_start + 4;
  pos_dolzina := HexStrToInt(AnsiMidStr(e, vm_start, 2));
  vm_start := vm_start + 2;
  Data := AnsiMidStr(e, vm_start, pos_dolzina * 2);
  polja.Add(Data); // CID
  vm_start := vm_start + pos_dolzina * 2;
  pos_tip := AnsiMidStr(e, vm_start, 4);
  vm_start := vm_start + 4;
  pos_dolzina := HexStrToInt(AnsiMidStr(e, vm_start, 2));
  vm_start := vm_start + 2;
  Data := AnsiMidStr(e, vm_start, pos_dolzina * 2);
  polja.Add(Data); // CVMR
  except
  end;
end;

procedure Parsajtekst(ALine: string; AFields: Tstrings; ValueSeparator: Char);
var
  iState: cardinal;
  I: cardinal;
  iLength: cardinal;
  sField: string;
begin
  try
  iLength := length(ALine);

  if iLength = 0 then
    Exit;

  iState := 0;
  sField := '';

  for I := 1 to iLength do
  begin
    case iState of

      0:
	begin
	  sField := '';
	  if ALine[I] = '"' then
	  begin
	    iState := 2;
	  end
	  else if ALine[I] = ValueSeparator then
	  begin
	    AFields.Add(sField);

	    if (I = iLength) then
	      AFields.Add('');

	  end
	  else
	  begin
	    sField := ALine[I];
	    iState := 1;
	    if (I = iLength) then
	      AFields.Add(sField);
	  end;
	end;

      // ----------------------------------------------------------------------//

      1:
	begin
	  if ALine[I] = ValueSeparator then
	  begin
	    AFields.Add(sField);

	    if (I = iLength) then
	    begin
	      AFields.Add('');
	    end
	    else
	    begin
	      iState := 0;
	    end;
	  end
	  else
	  begin
	    sField := sField + ALine[I];
	    if (I = iLength) then
	      AFields.Add(sField);
	  end;
	end;

      // ----------------------------------------------------------------------//

      2:
	begin
	  case ALine[I] of
	    '"':
	      begin
		if (I < iLength) then
		begin
		  if (ALine[I + 1] = ValueSeparator) then
		  begin
		    iState := 1
		  end
		  else
		  begin
		    iState := 3;
		  end;
		end
		else
		begin
		  AFields.Add(sField);
		end;
	      end
	  else
	    begin
	      sField := sField + ALine[I];
	    end;
	  end;
	end;

      // ----------------------------------------------------------------------//

      3:
	begin
	  case ALine[I] of
	    '"':
	      begin
		sField := sField + ALine[I];
		iState := 2;
	      end;
	  end;
	end;

      // ----------------------------------------------------------------------//
    end;
  end;
  except

  end;
end;

function StrOfStr(const SubStr: string; const Len: integer): string;
begin
	Result := SubStr;
	while Length(Result) < Len do
		Result := Result + SubStr;
	Result := copy(Result, 1, Len);
end;

function RPad(const Str: string; const Len: integer): string;
var
	delta: integer;
begin
	Result := copy(Str, 1, Len);
	delta := Len - Length(Result);
	Result := Result + StrOfStr(' ', delta);
end;

function LPad(const Str: string; const Len: integer): string;
var
	delta: integer;
begin
	Result := copy(Str, 1, Len);
	delta := Len - Length(Result);
	Result := StrOfStr(' ', delta) + Result;
end;

procedure parsajslip(var pPlacilo:TEcrPlacilo);
var
  polja, poljaizpis, emvdata: Tstrings;
  I,j: integer;
  vms: String;
  datum, ura, stornot: String;
  vrednost: currency;
  Storno, podpis: boolean;
  MyStrings: TEcrArray;
  poms:string;
  MojOdgSlip:string;
var  ResponseData: TEcrPosResponse;
var  ResponseStr1: string;
var  ResponseStr2: string;
begin
  // 100000123401020000080010120318120725000000000100+0978C49870899999979059999472238C0714319001831718VISA      ODOBRENO             R:A-8407A0000000031010950500000000009F1204564953419F2608A05264B31F702AA39F2701809F340300000010A-/001C10-
  // 100000123410020000080010120318120725000000000100+0978C49870899999979059999472238C0714319001831718VISA      ODOBRENO             R:008407A0000000031010950500000000009F1204564953419F2608A05264B31F702AA39F2701809F34030000001000/000C10,

(*
 InputStringWithControlChars :=
    System.Chr(21) + // NAK
    System.Chr(2) +  // STX
    '100000000010020001750012110625143545' +
    System.Chr(29) + // GS
    '000000000200' +
    System.Chr(28) + // FS
    System.Chr(28) + // FS
    '+0' +
    System.Chr(28) + // FS
    '97' +
    System.Chr(28) + // FS
    System.Chr(29) + // GS
    System.Chr(28);  // FS
*)

  polja := TStringList.Create;
  emvdata := TStringList.Create;
try
// payten adriatic - check začetne char/byte in enega odstrani 12.06.2025
// 17.6.2025 novo begin

ParseEcrPosResponse(pPlacilo,pPlacilo.slip, ResponseData);
// 17.6.2025 novo end;

  poms:=pPlacilo.slip;
//  poms:=poms.Replace('3636364013','3636364'); // NAK odstranimo 12.06.2025
  poms:=poms.Replace(#$15,'');


//  poms:=poms.Replace(#21,''); // NAK odstranimo 12.06.2025
//  poms:=poms.Replace(#2,'');
//  poms:=poms.Replace(#6,'');
  Parsajtekst(poms, polja, chr(28));
//  Parsajtekst(pPlacilo.SLIP, polja, chr(28));
  poljaizpis := TStringList.Create;
  SetLength(MyStrings, 128);
//  i:=0;
//  for i := 0 to 127 do begin
//    MyStrings[i]:=Slip[i+1];
//  end;
//  poms:=pPlacilo.slip;
  poms:=poms.Replace(#6,'');
  poms:=poms.Replace(#2,'');
  poms:=poms.Replace(#$15,'');
  if poms='' then Begin
     pPlacilo.SLIP:='Napaka';
     pPlacilo.slip_prints:='Napaka prints';
     pPlacilo.slip_print:='Napaka print';
     exit;
  End;
  MyStrings[0]:=poms[1]+poms[2];
  MyStrings[1]:=poms[3]+poms[4];
  MyStrings[2]:=poms[4]+poms[5];
  MyStrings[3]:=poms[6]+poms[7]+poms[8]+poms[9];  // sequential number "seq"
  MyStrings[4]:=poms[9]+poms[10]; // transaction type from request
(*    transaction flag
00 : Error in the format of the
request message
01 : Transaction accepted
without authorization code
02 : Transaction accepted
with authorization
04 : Transaction refused
05: Terminal ID
06 : Communicaation error
07: Sleep mode
08: Personal/Vehicle card data
09: Mifare card approached to
20: preavtorizacija
*)
  MyStrings[5]:=poms[11]+poms[12]; // transaction flag   getid()
  MyStrings[6]:=copy(poms,15,6);  // trans number   // 13.06.2025 iz 13 na 15 KAJ PA DALJE ?
  MyStrings[7]:=copy(poms,20,4); // batch number
  MyStrings[8]:=copy(poms,25,6); // transaction date  DDMMYY
  MyStrings[9]:=copy(poms,31,6); // transaction time     HHMMSS
  MyStrings[10]:=poms[37];
  MyStrings[11]:=copy(poms,38,12);  //  // Amount 1 znesek
  MyStrings[12]:=poms[50];
  MyStrings[13]:=poms[51];
  MyStrings[14]:=poms[52]+poms[53];
  MyStrings[15]:=poms[54];
  MyStrings[16]:=poms[55]+poms[56]+poms[57];  // iso currency
  MyStrings[17]:=poms[58];
  MyStrings[18]:=poms[59]; // card data source M,C,...
  MyStrings[19]:=poms[60];
  // moramo pogledat dolžino
  for I := 61 to 61+19 do Begin
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[20]:=copy(poms,61,i-61);   // številka kartice copy(MyStrings[20],Length(MyStrings[20])-3)    'XXXXXXXXXXXX'+copy(MyStrings[20],Length(MyStrings[20])-3)
  pPlacilo.StKartice:=MyStrings[20];
  pPlacilo.StKartice:=pPlacilo.StKartice.Replace('9','X');
  MyStrings[21]:=poms[i];
  MyStrings[22]:=copy(poms,i+1,4);
  MyStrings[23]:=poms[i+5];
  MyStrings[24]:=poms[i+6];
  MyStrings[25]:=poms[i+7];
  MyStrings[26]:=copy(poms,i+8,6); // authorization code AVT !!
  MyStrings[27]:=poms[i+14];
  MyStrings[28]:=copy(poms,i+15,8); // TID number;
  MyStrings[29]:=poms[i+23];
  j:=i+24;
  for I := j to j+15 do Begin
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[30]:=copy(poms,j,i-j); // MID number
  MyStrings[31]:=poms[i]; //
  j:=i+1;
  for I := j to j+16 do Begin
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[32]:=copy(poms,j,i-j); // MID number
  MyStrings[33]:=poms[i]; //
  MyStrings[34]:=poms[i+1]; //
  MyStrings[35]:=poms[i+2]; //
  MyStrings[36]:=poms[i+3]; //
  MyStrings[37]:=poms[i+4]; //
  MyStrings[38]:=poms[i+5]; //
  MyStrings[39]:=poms[i+6]; //
  j:=i+7;
  for I := j to j+25 do Begin
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[40]:=copy(poms,j,i-j); // message display    = ODOBRENO IPD.
  MyStrings[41]:=poms[i]; //
  MyStrings[42]:=poms[i+1]; //
  j:=i+2;
  for I := j to j+20 do Begin
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[43]:=copy(poms,j,i-j); // add input data
  MyStrings[44]:=poms[i]; //
  j:=i+1;
  for I := j to j+500 do Begin
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[45]:=copy(poms,j,i-j); // emvdata
  MyStrings[46]:=poms[i]; //
  MyStrings[47]:=poms[i+1]; //  signature required 0 , 1 not reuqired
  MyStrings[48]:=poms[i+2];
    // kako naprej , če je prazno ali polno ?
  i:=i+3;
  if poms[i]=#$1C then Begin
    MyStrings[49]:='';   // Acquirer name - opcija
    Inc(i);
  end
  else Begin
   j:=i;
   for I := j to j+10 do Begin   // Transaction status
   if poms[i]=#$1C then
       break;
   End;
   MyStrings[49]:=copy(poms,j,i-j); // Transaction status
  end;

  if poms[i]=#$1C then Begin
    MyStrings[50]:='';   // Debit transaction  Count
    Inc(i);
  end
  else Begin
     j:=i;
     for I := j to j+4 do Begin   // Transaction status
     if poms[i]=#$1C then
         break;
     End;
     MyStrings[50]:=copy(poms,j,i-j); // Transaction status
  end;
  if poms[i]=#$1C then Begin
    MyStrings[51]:='';   // Debit transaction  Amount
    Inc(i);
  end
  else Begin
     j:=i;
     for I := j to j+12 do Begin   // Transaction status
     if poms[i]=#$1C then
         break;
     End;
     MyStrings[51]:=copy(poms,j,i-j); // Transaction status
  end;
  if poms[i]=#$1C then Begin
    MyStrings[52]:='';   // refund  transaction count
    Inc(i);
  end
  else Begin
     j:=i;
     for I := j to j+4 do Begin   // Debit transaction total
     if poms[i]=#$1C then
         break;
     End;
     MyStrings[52]:=copy(poms,j,i-j); // Debit transaction total
  end;
  if poms[i]=#$1C then Begin
    MyStrings[53]:='';   // refund  transaction amount
    Inc(i);
  end
  else Begin
     j:=i;
     for I := j to j+12 do Begin   // Refund transaction count
     if poms[i]=#$1C then
         break;
     End;
     MyStrings[53]:=copy(poms,j,i-j); // Refund transaction count
  end;

  MyStrings[54]:=poms[i];

  if poms[i+1]=#$1C then
    MyStrings[55]:='' // More messages flag
  else
    MyStrings[55]:=poms[i+1]; // More messages flag

  MyStrings[56]:=poms[i+2];
  j:=i+3;
  for I := j to j+2 do Begin
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[57]:=copy(poms,j,i-j); // Installments number
  MyStrings[58]:=poms[i];
  j:=i+1;
  for I := j to j+6 do Begin   // Full ResponseCode
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[59]:=copy(poms,j,i-j); // Full ResponseCode
  MyStrings[60]:=poms[i];

  j:=i+1;
  for I := j to j+2 do Begin   // Transaction status
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[61]:=copy(poms,j,i-j); // Transaction status
  MyStrings[62]:=poms[i];

  j:=i+1;
  for I := j to j+69 do Begin   // SPDH Terminal Totals
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[63]:=copy(poms,j,i-j); // SPDH Terminal Totals i
  MyStrings[64]:=poms[i];

  j:=i+1;
  for I := j to j+69 do Begin   // SPDH  Host Totals Totals
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[65]:=copy(poms,j,i-j); // SPDH Terminal Totals i
  MyStrings[66]:=poms[i];

  j:=i+1;
  for I := j to j+16 do Begin   // PIN block
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[67]:=copy(poms,j,i-j); // SPDH Terminal Totals i
  MyStrings[68]:=poms[i];

  j:=i+1;
  for I := j to j+26 do Begin   // Carholder name
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[69]:=copy(poms,j,i-j); //
  MyStrings[70]:=poms[i];

  j:=i+1;
  for I := j to j+12 do Begin   // RRN retrieval Referrence Number
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[71]:=copy(poms,j,i-j); //
  try
    pPlacilo.RRNreferenca:=copy(poms,286,12); // na roke ?!  oz. polja[34]
    var pch:string;
    var k:integer;
    for k := Low(pPlacilo.RRNreferenca) to High(pPlacilo.RRNreferenca) do
        if  IsLetterOrDigit(pPlacilo.RRNreferenca[k]) then
           pch:=pch+pPlacilo.RRNreferenca[k];
    pPlacilo.RRNreferenca:=pch;
  except
    pPlacilo.RRNreferenca:=pPlacilo.Slip_id;
  end;
  MyStrings[72]:=poms[i];
  if poms[i+1]=#$1C then
    MyStrings[73]:='' // pin ENTERED 1 NOT ENTERED
  else
    MyStrings[73]:=poms[i+1]; // pin ENTERED 1 NOT ENTERED

  MyStrings[74]:=poms[i+2];

  j:=i+3;
  for I := j to j+12 do Begin   // NAPITNINA AMOUNT 2
    if poms[i]=#$1C then
       break;
  End;
  MyStrings[75]:=copy(poms,j,i-j); //
  MyStrings[76]:=poms[i];

  for i := low(MyStrings) to High(MyStrings) do
    MojOdgSlip:=MojOdgSlip+MyStrings[i];
// marjan
//  if polja.Count=0 then exit;
  try
  if length(trim(polja.Strings[23])) > 0 then
    parsajEMV(trim(polja.Strings[23]), emvdata);
  except
  end;
  try
  stornot := AnsiMidStr(trim(polja.Strings[0]), 11, 2);
  except
  end;
  Storno := stornot = '10';
  try
  podpis := trim(polja.Strings[24]) <> '1';
  except
  end;
  if podpis then
    pPlacilo.AVT := 'DA'
  else
    pPlacilo.AVT := 'NE';

  // poljaizpis.Add('ZACETEK   '+polja.Strings[0]);
  // poljaizpis.add('TID '+AnsiMidStr(trim(polja.Strings[0]),3,2));
  // poljaizpis.add('SID '+AnsiMidStr(trim(polja.Strings[0]),5,2));
  // poljaizpis.add('SEQ NUM '+AnsiMidStr(trim(polja.Strings[0]),7,4));

  if Storno then
    poljaizpis.Add('--------------STORNO NAKUP--------------')
  else
    poljaizpis.Add('----------------------------------------');
  poljaizpis.Add(Rpad('TID: ' + polja.Strings[11], 20) + Lpad('MID: ' + polja.Strings[12], 20));
  poljaizpis.Add(Rpad(trim(polja.Strings[13]), 24) + '************' + AnsiRightStr(polja.Strings[6], 4)); // kartica in št kartice
  if emvdata.Count > 0 then
  begin
    try
    poljaizpis.Add(Rpad('AID: ' + emvdata.Strings[0], 20) + Lpad('TVR: ' + emvdata.Strings[1], 20)); // AID in TVR
    except
    end;
    try
    case emvdata.Count of
      5: poljaizpis.Add(Rpad('APN: ' + emvdata.Strings[2], 24) ); // APN,CVMR
      6: poljaizpis.Add(Rpad('APN: ' + emvdata.Strings[2], 24) + Lpad('CVMR: ' + emvdata.Strings[5], 16)); // APN,CVMR
    end;
    except
    end;
//    poljaizpis.Add(Rpad('APN: ' + emvdata.Strings[2], 20) + Lpad('CVMR: ' + emvdata.Strings[5], 20)); // APN,CVMR
    try
    poljaizpis.Add('TC: ' + emvdata.Strings[3]);
    except

    end;
  end;
  poljaizpis.Add(Rpad('ZBIRNIK ŠT: ' + AnsiMidStr(trim(polja.Strings[0]), 21, 4), 20) + Lpad('Št. Potrdila: ' + AnsiMidStr(trim(polja.Strings[0]), 15, 6), 20));
  // poljaizpis.Add(Rpad('Datum: ' + AnsiMidStr(trim(polja.Strings[0]), 25, 6), 20) + Lpad('Ura: ' + AnsiMidStr(trim(polja.Strings[0]), 31, 6), 20));
  datum := Leftstr(AnsiMidStr(trim(polja.Strings[0]), 25, 6), 2) + '.' + AnsiMidStr(AnsiMidStr(trim(polja.Strings[0]), 25, 6), 3, 2) + '.' +
    Rightstr(AnsiMidStr(trim(polja.Strings[0]), 25, 6), 2);
  ura := Leftstr(AnsiMidStr(trim(polja.Strings[0]), 31, 6), 2) + ':' + AnsiMidStr(AnsiMidStr(trim(polja.Strings[0]), 31, 6), 3, 2) + ':' +
    Rightstr(AnsiMidStr(trim(polja.Strings[0]), 31, 6), 2);
  poljaizpis.Add(Rpad('Datum: ' + datum, 20) + Lpad('Ura: ' + ura, 20));
  vms := Rightstr(trim(polja.Strings[20]), length(trim(polja.Strings[20])) - pos(':', trim(polja.Strings[20]))); // tukaj dobim kodo iz statusa
  poljaizpis.Add(Rpad('Koda: ' + vms, 20) + Lpad('AVT: ' + polja.Strings[10], 20));
  vms := trim(Leftstr(trim(polja.Strings[20]), pos('R:', trim(polja.Strings[20])) - 2)); // dobim status
  poljaizpis.Add(Rpad('Št. Sekvence: ' + polja.Strings[12], 20) + Lpad(vms + ':' + polja.Strings[10], 20));

  vrednost := (AnsiLeftStr(polja.Strings[1], 10) + ',' + AnsiRightStr(polja.Strings[1], 2)).ToDouble;
  if Storno then
    vrednost := vrednost * -1;


  if pPlacilo.Napitnina<>0 then Begin
    poljaizpis.Add(Rpad(' ', 20));
    poljaizpis.Add(Rpad('Osnova: ', 20) + Lpad(FormatFloat('###,###,##0.00 EUR', pPlacilo.Znesek), 20));
    poljaizpis.Add(Rpad('Napitnina: ', 20) + Lpad(FormatFloat('###,###,##0.00 EUR', pPlacilo.Napitnina), 20));
    poljaizpis.Add('----------------------------------------');
    poljaizpis.Add(Rpad('Vsota: ', 20) + Lpad(FormatFloat('###,###,##0.00 EUR', vrednost), 20));
  End
  else
    poljaizpis.Add(Rpad('ZNESEK: ', 20) + Lpad(FormatFloat('###,###,##0.00 EUR', vrednost), 20));
  if not podpis then
    poljaizpis.Add('PODPIS  NI POTREBEN')
  else begin
        poljaizpis.Add(EmptyStr);
    poljaizpis.Add(EmptyStr);
    poljaizpis.Add(EmptyStr);
    poljaizpis.Add('PODPIS__________________________________');
    poljaizpis.Add(EmptyStr);
    poljaizpis.Add(EmptyStr);
    poljaizpis.Add(EmptyStr);
  end;
  poljaizpis.Add('----------------------------------------');
  pPlacilo.slip_print := poljaizpis.Text;

  poljaizpis.Clear;
  if Storno then
    poljaizpis.Add('--------------STORNO NAKUP--------------')
  else
    poljaizpis.Add('----------------------------------------');
  poljaizpis.Add(Rpad(trim(polja.Strings[13]), 24) + '************' + AnsiRightStr(polja.Strings[6], 4)); // kartica in št kartice
  poljaizpis.Add(Rpad('ZNESEK: ', 20) + Lpad(FormatFloat('###,###,##0.00 EUR', vrednost), 20));
  poljaizpis.Add(Rpad('TID: ' + polja.Strings[11], 20) + Lpad('MID: ' + polja.Strings[12], 20));
  poljaizpis.Add(Rpad('Datum: ' + datum, 20) + Lpad('Ura: ' + ura, 20));
  if emvdata.Count > 0 then
    poljaizpis.Add(Rpad('AID: ' + emvdata.Strings[0], 20) + Lpad('APN: ' + emvdata.Strings[2], 20)); // AID in APN
  // poljaizpis.Add(Rpad('ZBIRNIK ŠT: '+AnsiMidStr(trim(polja.Strings[0]), 21, 4),20)+Lpad('Št. Potrdila: '+AnsiMidStr(trim(polja.Strings[0]), 15, 6),20));

  vms := Rightstr(trim(polja.Strings[20]), length(trim(polja.Strings[20])) - pos(':', trim(polja.Strings[20]))); // tukaj dobim kodo iz statusa
  poljaizpis.Add(Rpad('Koda: ' + vms, 20) + Lpad('AVT: ' + polja.Strings[10], 20));
  vms := trim(Leftstr(trim(polja.Strings[20]), pos('R:', trim(polja.Strings[20])) - 2)); // dobim status
  poljaizpis.Add(vms);
  // poljaizpis.Add(Rpad('Št. Sekvence: '+polja.Strings[12],20)+Lpad(vms+':'+polja.Strings[10],20));
  // vrednost:= (AnsiLeftStr(polja.Strings[1], 10) + ',' + AnsiRightStr(polja.Strings[1], 2)).ToDouble;

  if not podpis then

    poljaizpis.Add('-----------PODPIS NI POTREBEN-----------')
   else begin

    poljaizpis.Add(EmptyStr);
    poljaizpis.Add('PODPIS__________________________________');
    poljaizpis.Add(EmptyStr);

   end;
    poljaizpis.Add('----------------------------------------');
  pPlacilo.slip_prints := poljaizpis.Text;
except

end;

// 17.6.2025 novo begin

pPlacilo.RRNreferenca:=ResponseData.RRN; //RRN na 34 mestu
pPlacilo.Slip_id:=ResponseData.TransactionNumber;
    var pch:string;
    var k:integer;
    pch:='';
    for k := Low(pPlacilo.RRNreferenca) to High(pPlacilo.RRNreferenca) do
        if  IsLetterOrDigit(pPlacilo.RRNreferenca[k]) then
           pch:=pch+pPlacilo.RRNreferenca[k];
pPlacilo.RRNreferenca:=pch; //RRN brez čudnih znakov
    pch:='';
    for k := Low(pPlacilo.Slip_id) to High(pPlacilo.Slip_id) do
        if  IsLetterOrDigit(pPlacilo.Slip_id[k]) then
           pch:=pch+pPlacilo.Slip_id[k];
pPlacilo.Slip_id:=pch;  //slip_id brez čudnih znakov


//  Memo1.Lines.Add('RRN ?SPDHTerminalTotals - 34: ' + ResponseData.SPDHTerminalTotals);
//  Memo1.Lines.Add('RRN ?PINBlock -36 : ' + ResponseData.PINBlock);
//  Memo1.Lines.Add('RRN -38: ' + ResponseData.RRN);
// 17.6.2025 novo end;

  // poljaizpis.Add('TRANS TYPE ' + AnsiMidStr(trim(polja.Strings[0]), 11, 2));
  // poljaizpis.Add('TRANS FLAG ' + AnsiMidStr(trim(polja.Strings[0]), 13, 2));

  // poljaizpis.Add('TRANS NUM ' + AnsiMidStr(trim(polja.Strings[0]), 15, 6));
  // poljaizpis.Add('BATCH NUM ' + AnsiMidStr(trim(polja.Strings[0]), 21, 4));
  // poljaizpis.Add('TRANS DATUM ' + AnsiMidStr(trim(polja.Strings[0]), 25, 6));
  // poljaizpis.Add('TRANS TIME ' + AnsiMidStr(trim(polja.Strings[0]), 31, 6));


  // if trim(polja.Strings[4]) = '978' then
  // poljaizpis.Add('VALUTA   EUR')
  // else
  // poljaizpis.Add('VALUTA   ' + trim(polja.Strings[4]));
  //
  // poljaizpis.Add('DATASOURCE   ' + polja.Strings[5]);
  //
  // poljaizpis.Add('EXP DATE   ' + polja.Strings[7]);
  // poljaizpis.Add('AVTORIZACIJA   ' + polja.Strings[10]);
  //
  // poljaizpis.Add('KARTICA   ' + polja.Strings[13]);
  // poljaizpis.Add('STATUS   ' + polja.Strings[20]);
  // poljaizpis.Add('EMV    ' + polja.Strings[23]);
  // parsajEMV(trim(polja.Strings[23]),emvdata);

  // poljaizpis.Add(emvdata.Text);

  // poljaizpis.Add('EMV    DEC ' + trim(polja.Strings[23]));

  { 
    0 100000123401020000080010120318120725  // 1-10 .. potrebno dodatno razèleniti
    1000000000100  //vrednost (1€) zadnji 2 sta decimalki
    2
    3+0 //eksponenta
    4978 //VALUTA
    5C //data source M : Magnetic stripe S : Smart Card K: Manual PAN entry C: Contactless
    64987089999997905 //številoka kartice -- pokriti z * prikazati zadnje 4 številke
    79999 //expiration date (maskirati)
    8prazno
    9prazno
    10472238 //avtorizacijska koda prikazati na brezžièni  Transaction accepted without authorization code
    11C0714319 //TID
    12001831718 //MID
    13VISA      //TIP KARTICE
    14 //niè
    15
    16
    17
    18
    19 //niè
    20ODOBRENO             R:A- //sporoèilo
    21
    22 //input data
    238407A0000000031010950500000000009F1204564953419F2608A05264B31F702AA39F2701809F3403000000 //EMV data
    241 //podpis potreben (1 - nepotreben, 0 potreben)
    25  //ack name
    260 //debit trans count
    27 //refund trans count
    28A-/001 //refund trans ammount
    29C1 //št sporoèil
    30 //--ne rabim
    31 //--ne rabim
    32 //--ne rabim
    33 //--ne rabim
    34 //--ne rabim
    350 //pin block
    36
    37
    38
    39
    40
    -
  }

  //
end;

(*
LItem.Text := 'PLAČILO';
LItem.TagString := '01';

LItem.Text := 'STORNO ZADNJE';
LItem.TagString := '10';

LItem.Text := 'STORNO ŠT.POTRDILA';
LItem.TagString := '10';


LItem.Text := 'PREAVTORIZACIJA';
LItem.TagString := '02';

LItem.Text := 'PREA VNOVČITEV';
LItem.TagString := '04';

LItem.Text := 'REFUND';
LItem.TagString := '05';

LItem.Text := 'STORNO PREAVT';
LItem.TagString := '12';
*)

procedure InitPodatki(pPodatki:TEcrPlacilo);
begin
  pPodatki.CashierID:='';
  pPodatki.PosId:='';
  pPodatki.Racun_Id:=0;
  pPodatki.Pozicija_id:=0;
  pPodatki.Kupec_Id:=0;
  pPodatki.ValutaId:='';
  pPodatki.Znesek:=0;
  pPodatki.ZnesekPos:=0;
  pPodatki.Napitnina:=0;
  pPodatki.TransType:='';
  pPodatki.NazivKartice:='';
  pPodatki.TerminalId:='';
  pPodatki.StKartice:='';
  pPodatki.Tiskanje:='';
  pPodatki.Status:='';
  pPodatki.Slip_id:='';
  pPodatki.Slip:='';
  pPodatki.slip_print:='';
  pPodatki.slip_prints:='';
  pPodatki.AVT:='';
  pPodatki.OdgOK:='';
  pPodatki.OdgFault:='';
  pPodatki.TransTypeNaziv:='';
//  pPodatki.pIpadress:='';
//  pPodatki.pPort:=0;

end;

end.
