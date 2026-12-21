unit uEcrProtocol;

interface

uses
  Classes, SysUtils, DateUtils, Math, AnsiStrings, Generics.Collections,
  uEcrConsts, uEcrTransport, uEmvUtils;

type
  TEcrDisplayMessageEvent = procedure(Sender: TObject; const Msg: string) of object;
  TEcrCheckCancelEvent = function(Sender: TObject): Integer of object;

  {
    Refactored Response Class
    Contains all fields from Legacy TEcrPosResponse + New Control Fields
  }
  TEcrResponse = class
  public
    // --- Internal Control Fields ---
    Success: Boolean;          // True if RespCode is 01 or 02
    ResponseCode: string;      // From Header (e.g. '01', '04', '26')
    TextResponse: string;      // Human readable result ('APPROVED', 'FAIL', etc.)
    RawData: AnsiString;       // The full raw string received
    DebugRawHex: string;       // Hex representation for debugging

    // --- Message 10 Header Fields (Fixed Width) ---
    Identifier: string;           // 1
    TerminalID: string;           // 2
    SourceID: string;             // 3
    SequentialNumber: string;     // 4
    TransactionType: string;      // 5
    TransactionFlag: string;      // 6
    TransactionNumber: string;    // 7
    BatchNumber: string;          // 8
    TransactionDate: string;      // 9 (DDMMYY)
    TransactionTime: string;      // 10 (HHMMSS)

    // --- Message 10 Data Fields (FS Separated) ---
    TransactionAmount1: string;   // 12
    AmountExponent: string;       // 15
    AmountCurrency: string;       // 17
    CardDataSource: string;       // 19
    CardNumber: string;           // 21
    ExpirationDate: string;       // 23
    AuthorizationCode: string;    // 27
    TIDNumber: string;            // 29
    MIDNumber: string;            // 31
    CompanyName: string;          // 33
    DisplayMessage: string;       // 41
    InputData: string;            // 44
    EMVData: string;              // 46
    SignatureLinePrintFlag: string; // 48
    AcquirerName: string;         // 50
    DebitTransactionCount: string;    // 51
    DebitTransactionAmount: string;   // 52
    RefundTransactionCount: string;   // 53
    RefundTransactionAmount: string;  // 54
    MoreMessagesFlag: string;     // 56
    InstallmentsNumber: string;   // 58
    FullResponseCode: string;     // 60
    TransactionStatus: string;    // 62
    SPDHTerminalTotals: string;   // 64
    SPDHHostTotals: string;       // 66
    PINBlock: string;             // 68
    CardholderName: string;       // 70
    RRN: string;                  // 72
    PINFlag: string;              // 74
    TransactionAmount2: string;   // 76 (Tip)
    PayservicesData: string;      // 78
    AvailableBalance: string;     // 80
    OfflineCryptogram: string;    // 82
    LoyaltyData: string;          // 84
    FormattedTextToPrint: string; // 86
    DCCNumber: string;            // 88
    DCCProvider: string;          // 90
    DCCExchangeRate: string;      // 92
    DCCExchangeRateDate: string;  // 94
    DCCMarkUpPercent: string;     // 96
    DCCAmount: string;            // 98
    DCCDisclaimer: string;        // 100
    DCCStatus: string;            // 102
    DCCCUrrencySymbol: string;    // 104
    InstantPaymentReference: string; // 106
    PersonalVehicleCardData: string; // 108
    MifareCardType: string;       // 110
    MifareCardUID: string;        // 112
    F4GCode: string;              // 114
    RadcomTransportationSpecificData: string; // 116
    AcquirerID: string;           // 118
    TransactionID: string;        // 120
    CreditType: string;           // 122
    InstallmentsDelay: string;    // 124
    SPDHSequenceNumber: string;   // 126

    // --- Parsed EMV Tags ---
    EMV_DF_AID: string;           // Tag 84
    EMV_TVR: string;              // Tag 95
    EMV_APN: string;              // Tag 9F12
    EMV_AC: string;               // Tag 9F26
    EMV_CID: string;              // Tag 9F27
    EMV_CVM: string;              // Tag 9F34
    EMV_TSI: string;              // Tag 9B

    // Methods
    procedure Clear;
    // Helper to convert string amounts to Currency
    function GetAmountValue(const ValueStr: string): Extended;
  end;

  // Helper class to build the Request String with correct FS padding
  TEcrRequestBuilder = class
  private
    FFields: array[5..70] of AnsiString;
    function IsSeparatorField(Index: Integer): Boolean;
  public
    constructor Create;
    procedure SetField(Index: Integer; const Value: AnsiString);
    procedure Clear;
    function BuildPayload: AnsiString;
  end;

  TEcrProtocol = class
  private
    FTransport: IEcrTransport;
    FSeqNum: Integer;
    FTerminalID: AnsiString;
    FSourceID: AnsiString;
    FCashierID: AnsiString;
    FPrinterFlag: AnsiChar;
    FBuilder: TEcrRequestBuilder;
    FOnDisplayMessage: TEcrDisplayMessageEvent;
    FOnCheckCancel: TEcrCheckCancelEvent;
    FRRNreferenca:String;
    FLastHoldCode: string;
    // Helpers
    procedure SendCancelPacket;
    function GetNextSeqNum: AnsiString;
    function CalculateLRC(const Data: AnsiString): AnsiChar;
    function FormatCashier(const ID: AnsiString): AnsiString;
    function LeftPadChr(const S: AnsiString; Len: Integer; C: AnsiChar): AnsiString;
    function AmountToStr(Amt: Currency): AnsiString;
    function GetPart(const Parts: TArray<string>; Index: Integer): string;
    function MaskPAN(const PAN: string): string;

    // Parsing Logic
    procedure ParseEmvData(const RawHex: string; const Resp: TEcrResponse);
    procedure ParseMessage10(const Data: AnsiString; const Response: TEcrResponse);
    procedure ParseMessage26(const Data: AnsiString; const Response: TEcrResponse); // Error
    procedure ParseMessage25(const Data: AnsiString; const Response: TEcrResponse); // Hold
    function ParseGenericResponse(const Data: AnsiString; const Response: TEcrResponse): Boolean;

    // Core Communication
    function SendPacket(const Payload: AnsiString; out Response: TEcrResponse): Boolean;
    function WaitForACK: Boolean;
    procedure SendACK;

  public
    constructor Create(ATransport: IEcrTransport);
    destructor Destroy; override;

    property TerminalID: AnsiString read FTerminalID write FTerminalID;
    property SourceID: AnsiString read FSourceID write FSourceID;
    property CashierID: AnsiString read FCashierID write FCashierID;
    property PrinterFlag: AnsiChar read FPrinterFlag write FPrinterFlag;
    property RRNreferenca: String read FRRNreferenca write FRRNreferenca;
    property OnDisplayMessage: TEcrDisplayMessageEvent read FOnDisplayMessage write FOnDisplayMessage;
    property OnCheckCancel: TEcrCheckCancelEvent read FOnCheckCancel write FOnCheckCancel;
    property LastHoldCode: string read FLastHoldCode;

    // --- Transaction Methods (Caller must Free the returned TEcrResponse) ---
    function Init: TEcrResponse;
    function Sale(Amount: Currency; TransNum: AnsiString = ''; CurrencyCode: AnsiString = '978'): TEcrResponse;
    function PreAuthorization(Amount: Currency; TransNum: AnsiString = ''): TEcrResponse;
    function PreAuthCompletion(Amount: Currency; TransNum: AnsiString = ''): TEcrResponse;
    function VoidPreAuth(OriginalAmount: Currency; TransNum: AnsiString): TEcrResponse;
    function Refund(Amount: Currency; TransNum: AnsiString = ''): TEcrResponse;
    function BalanceInquiry: TEcrResponse;
    function VoidTransaction(OriginalTransAmount: Currency; TransNum: AnsiString): TEcrResponse;
    function CancelPrevious: TEcrResponse;
    function SaleInstallments(Amount: Currency; Installments: Integer; TransNum: AnsiString = ''): TEcrResponse;
    function Settlement: TEcrResponse;
    function CancelTransaction: TEcrResponse;
    function PrintData(const TextToPrint: AnsiString): TEcrResponse;
    function GetTransactionAmount(pTrans:string): Extended;
  end;

implementation

function IsCancelMessage(const Msg: string): Boolean;
var
  UpperMsg: string;
begin
  UpperMsg := UpperCase(Msg);
  Result := (Pos('CANCEL', UpperMsg) > 0) or
            (Pos('PREKINJEN', UpperMsg) > 0) or
            (Pos('ODPOVED', UpperMsg) > 0) or
            (Pos('ABORT', UpperMsg) > 0) or
            (Pos('NEUSPES', UpperMsg) > 0) or
            (Pos('NEUSPEŠ', UpperMsg) > 0) or
            (Pos('DECLINED', UpperMsg) > 0) or
            (Pos('ZAVRNJENO', UpperMsg) > 0) or
            (Pos('FAIL', UpperMsg) > 0);
end;

{ TEcrResponse }

procedure TEcrResponse.Clear;
begin
  // Reset key fields. Since strings are managed types, we don't strictly need to zero memory,
  // but good for logic reset.
  Success := False;
  ResponseCode := '';
  TextResponse := '';
  RawData := '';
  DebugRawHex := '';
  Identifier := '';
  // ... (Optional: Clear other fields if reusing object, but standard pattern is Create/Free)
end;

function TEcrResponse.GetAmountValue(const ValueStr: string): Extended;
var
  LRawAmount: Int64;
  LExp: Integer;
begin
  Result := 0.0;
  if Trim(ValueStr) = '' then Exit;

  // Assume implicit +2 exponent if we can't find one, or parse logically
  // Note: The protocol usually sends "TransactionAmount1" and "AmountExponent" separately.
  // This helper should ideally combine them, but here we parse just the raw value string
  // assuming implied cents (div 100) if no exponent logic is passed.

  if TryStrToInt64(ValueStr, LRawAmount) then
  begin
    // Default ECR behavior is typically cents
    Result := LRawAmount / 100.0;
  end;
end;

{ TEcrRequestBuilder }

constructor TEcrRequestBuilder.Create;
begin
  Clear;
end;

procedure TEcrRequestBuilder.Clear;
var
  i: Integer;
begin
  for i := Low(FFields) to High(FFields) do
    FFields[i] := '';
end;

procedure TEcrRequestBuilder.SetField(Index: Integer; const Value: AnsiString);
begin
  if (Index >= Low(FFields)) and (Index <= High(FFields)) then
    FFields[Index] := Value;
end;

function TEcrRequestBuilder.IsSeparatorField(Index: Integer): Boolean;
begin
  // Maps the Protocol Spec "FS" locations
  case Index of
    9, 11, 12, 14: Result := True;
    16..19: Result := True;
    21..23: Result := True;
    25, 27, 29, 32, 34, 36, 38, 40, 42, 44, 46, 48, 50, 52, 54, 56, 58, 60: Result := True;
    else Result := False;
  end;
end;

function TEcrRequestBuilder.BuildPayload: AnsiString;
var
  i: Integer;
begin
  Result := '';
  for i := 5 to 60 do
  begin
    if IsSeparatorField(i) then
      Result := Result + FS
    else
      Result := Result + FFields[i];
  end;
end;

{ TEcrProtocol }

constructor TEcrProtocol.Create(ATransport: IEcrTransport);
begin
  FTransport := ATransport;
  FBuilder := TEcrRequestBuilder.Create;
  FSeqNum := 1;
  FTerminalID := '00';
  FSourceID := '00';
  FCashierID := '00';
  FPrinterFlag := '0';
end;

destructor TEcrProtocol.Destroy;
begin
  FBuilder.Free;
  inherited;
end;

// --- Helper Functions ---

function TEcrProtocol.LeftPadChr(const S: AnsiString; Len: Integer; C: AnsiChar): AnsiString;
begin
  Result := S;
  while Length(Result) < Len do Result := C + Result;
end;

function TEcrProtocol.GetNextSeqNum: AnsiString;
begin
  Result := LeftPadChr(AnsiString(IntToStr(FSeqNum)), 4, '0');
  Inc(FSeqNum);
  if FSeqNum > 9999 then FSeqNum := 1;
end;

function TEcrProtocol.FormatCashier(const ID: AnsiString): AnsiString;
begin
  Result := LeftPadChr(ID, 2, '0');
  if Length(Result) > 2 then Result := Copy(Result, Length(Result)-1, 2);
end;

function TEcrProtocol.AmountToStr(Amt: Currency): AnsiString;
begin
  Result := AnsiString(IntToStr(Round(Amt * 100)));
end;

function TEcrProtocol.CalculateLRC(const Data: AnsiString): AnsiChar;
var i: Integer; b: Byte;
begin
  b := 0;
  for i := 1 to Length(Data) do b := b xor Ord(Data[i]);
  Result := AnsiChar(b);
end;

function TEcrProtocol.GetPart(const Parts: TArray<string>; Index: Integer): string;
begin
  if (Index >= 0) and (Index < Length(Parts)) then
    Result := Parts[Index]
  else
    Result := '';
end;

procedure TEcrProtocol.SendCancelPacket;
var
  Payload: AnsiString;
  PayloadBytes, PacketBytes: TBytes;
  bLRC: Byte;
  i: Integer;
begin
  // Message 23 must always use literal '23000000' as per protocol specification (no FS separator)
  Payload := '23000000';

  SetLength(PayloadBytes, Length(Payload));
  if Length(Payload) > 0 then
    Move(Payload[1], PayloadBytes[0], Length(Payload));

  // LRC Calculation: XOR of all bytes from Payload up to ETX (inclusive)
  bLRC := 0;
  for i := 0 to Length(PayloadBytes) - 1 do
    bLRC := bLRC xor PayloadBytes[i];
  bLRC := bLRC xor Ord(ETX);

  SetLength(PacketBytes, Length(PayloadBytes) + 3);
  PacketBytes[0] := Ord(STX);
  if Length(PayloadBytes) > 0 then
    Move(PayloadBytes[0], PacketBytes[1], Length(PayloadBytes));
  PacketBytes[Length(PacketBytes) - 2] := Ord(ETX);
  PacketBytes[Length(PacketBytes) - 1] := bLRC;

  try
    FTransport.PurgeBuffer;
    // Send cancel packet twice for reliability, matching working terminal behavior
    FTransport.SendData(PacketBytes);
    Sleep(100);
    FTransport.SendData(PacketBytes);
  except
    // Ignore transfer errors on cancellation
  end;
end;

// --- Core Communication ---

function TEcrProtocol.WaitForACK: Boolean;
var Buffer: TBytes; Start: TDateTime;
begin
  Result := False; Start := Now;
  while MilliSecondsBetween(Now, Start) < 3000 do begin
    Buffer := FTransport.ReceiveData(50);
    if (Length(Buffer) > 0) and (Buffer[0] = Ord(ACK)) then Exit(True);
    if (Length(Buffer) > 0) and (Buffer[0] = Ord(NAK)) then Exit(False);
  end;
end;

procedure TEcrProtocol.SendACK;
var B: TBytes; begin SetLength(B, 1); B[0] := Ord(ACK); FTransport.SendData(B); end;

function TEcrProtocol.SendPacket(const Payload: AnsiString; out Response: TEcrResponse): Boolean;
var
  PacketBytes, RecvBytes: TBytes;
  PayloadBytes: TBytes;
  bLRC: Byte;
  RecvStr: AnsiString;
  i: Integer;
  IsFinal: Boolean;
  GlobalStart: TDateTime;
  PacketStart: TDateTime;
  CancelSentCount: Integer;
  CurrentCancelCount: Integer;
  LastCancelSentTime: TDateTime;
begin
  // Create the response object here. Caller must free it.
  Response := TEcrResponse.Create;
  Response.Success := False;

  // 1. Construct and Send Request using raw bytes to avoid Unicode/Ansi conversion corruption
  SetLength(PayloadBytes, Length(Payload));
  if Length(Payload) > 0 then
    Move(Payload[1], PayloadBytes[0], Length(Payload));

  // Calculate LRC
  bLRC := 0;
  for i := 0 to Length(PayloadBytes) - 1 do
    bLRC := bLRC xor PayloadBytes[i];
  bLRC := bLRC xor Ord(ETX);

  SetLength(PacketBytes, Length(PayloadBytes) + 3);
  PacketBytes[0] := Ord(STX);
  if Length(PayloadBytes) > 0 then
    Move(PayloadBytes[0], PacketBytes[1], Length(PayloadBytes));
  PacketBytes[Length(PacketBytes) - 2] := Ord(ETX);
  PacketBytes[Length(PacketBytes) - 1] := bLRC;

  FTransport.PurgeBuffer;
  FTransport.SendData(PacketBytes);

  // 2. Wait for initial ACK
  if not WaitForACK then
  begin
    Response.TextResponse := 'TIMEOUT_ACK';
    Exit(False);
  end;

  // 3. Loop for Responses (State Machine)
  GlobalStart := Now;
  CancelSentCount := 0;
  LastCancelSentTime := 0;

  repeat
    // Check Global Timeout (e.g. 5 minutes total safety)
    if MinutesBetween(Now, GlobalStart) > 5 then
    begin
      Response.TextResponse := 'GLOBAL_TIMEOUT';
      Exit(False);
    end;

    // Poll for data while checking for cancellation
    RecvBytes := nil;
    PacketStart := Now;
    repeat
      // Check if cancellation requested
      if Assigned(FOnCheckCancel) then
      begin
        CurrentCancelCount := FOnCheckCancel(Self);
        if CurrentCancelCount > 0 then
        begin
          // Send immediately on a new click (CurrentCancelCount > CancelSentCount),
          // or auto-resend every 1.5 seconds if still waiting for terminal response
          if (CurrentCancelCount > CancelSentCount) or (MilliSecondsBetween(Now, LastCancelSentTime) >= 1500) then
          begin
            SendCancelPacket;
            CancelSentCount := CurrentCancelCount;
            LastCancelSentTime := Now;
          end;
        end;
      end;

      // Check global timeout
      if MinutesBetween(Now, GlobalStart) > 5 then
        Break;

      // Check timeout for this specific packet wait (60s)
      if SecondsBetween(Now, PacketStart) > 60 then
        Break;

      // Receive data with small timeout
      RecvBytes := FTransport.ReceiveData(200);
      if Length(RecvBytes) > 0 then
      begin
        // If it's a 1-byte ACK or NAK, consume it and keep polling!
        // This is crucial because when we send Message 23, the terminal replies with ACK.
        if (Length(RecvBytes) = 1) and ((RecvBytes[0] = Ord(ACK)) or (RecvBytes[0] = Ord(NAK))) then
        begin
          RecvBytes := nil; // Ignore/discard control byte and keep waiting
        end
        else
          Break; // Valid frame or larger data, exit polling loop to process it
      end;

      Sleep(10);
    until False;

    if Length(RecvBytes) < 4 then
    begin
      Response.TextResponse := 'NO_DATA_RX';
      Exit(False);
    end;

    SendACK;

    // Unwrap Frame
    SetLength(RecvStr, Length(RecvBytes));
    Move(RecvBytes[0], RecvStr[1], Length(RecvBytes));

    // Remove any leading ACK (#$06) or NAK (#$15) control bytes in case they got coalesced
    while (Length(RecvStr) > 0) and ((RecvStr[1] = ACK) or (RecvStr[1] = NAK)) do
      Delete(RecvStr, 1, 1);

    if (Length(RecvStr) > 0) and (RecvStr[1] = STX) then Delete(RecvStr, 1, 1);
    i := Pos(ETX, RecvStr);
    if i > 0 then SetLength(RecvStr, i - 1);

    // Update Raw Data
    Response.RawData := RecvStr;
    Response.DebugRawHex := '';
    for i := 1 to Length(RecvStr) do
      Response.DebugRawHex := Response.DebugRawHex + IntToHex(Ord(RecvStr[i]), 2) + ' ';

    // Parse logic determines if we stop or loop
    IsFinal := ParseGenericResponse(RecvStr, Response);

  until IsFinal;

  Result := Response.Success;
end;

// --- Parsing Logic ---

function TEcrProtocol.ParseGenericResponse(const Data: AnsiString; const Response: TEcrResponse): Boolean;
var
  MsgID: string;
begin
  Result := False; // Default: Continue waiting

  if Length(Data) < 2 then Exit;
  MsgID := string(Copy(Data, 1, 2));

  if MsgID = '10' then
  begin
    ParseMessage10(Data, Response);
    Result := True; // Stop Loop
  end
  else if (MsgID = '26') or (MsgID = '22') or (MsgID = '24') then
  begin
    ParseMessage26(Data, Response);
    Response.ResponseCode := MsgID;
    Result := True; // Stop Loop
  end
  else if (MsgID = '25') or (MsgID = '20') then
  begin
    ParseMessage25(Data, Response);
    // Fire event to UI
    if Assigned(FOnDisplayMessage) then
      FOnDisplayMessage(Self, Response.DisplayMessage);
      
    if IsCancelMessage(Response.DisplayMessage) then
    begin
      Response.Success := False;
      Response.TextResponse := 'CANCELLED: ' + Response.DisplayMessage;
      Result := True; // Stop Loop
    end
    else
      Result := False; // Continue Loop
  end
  else
  begin
    Response.Identifier := MsgID;
    Response.ResponseCode := 'UNKNOWN';
    Response.TextResponse := 'Unknown Msg: ' + MsgID;
    Result := True;
  end;
end;

procedure TEcrProtocol.ParseMessage26(const Data: AnsiString; const Response: TEcrResponse);
var
  SepPos: Integer;
begin
  if Length(Data) >= 8 then
  begin
    Response.Identifier       := string(Copy(Data, 1, 2));
    Response.TerminalID       := string(Copy(Data, 3, 2));
    Response.SourceID         := string(Copy(Data, 5, 2));
    Response.SequentialNumber := string(Copy(Data, 7, 2));

    SepPos := Pos(FS, Data);
    if SepPos > 8 then
      Response.DisplayMessage := string(Copy(Data, 9, SepPos - 9))
    else
      Response.DisplayMessage := string(Copy(Data, 9, Length(Data)));
  end;

  Response.DisplayMessage := Trim(Response.DisplayMessage);
  if (Response.Identifier = '24') and (Response.DisplayMessage = '') then
    Response.DisplayMessage := 'Transaction Cancelled';
  Response.ResponseCode := '26';
  Response.Success := False;
  Response.TextResponse := 'ERROR: ' + Response.DisplayMessage;
end;

procedure TEcrProtocol.ParseMessage25(const Data: AnsiString; const Response: TEcrResponse);
var
  SepPos: Integer;
  CodePart: string;
begin
  if Length(Data) >= 8 then
  begin
    SepPos := Pos(FS, Data);
    if SepPos > 8 then
    begin
      Response.DisplayMessage := string(Copy(Data, 9, SepPos - 9));
      CodePart := Trim(string(Copy(Data, SepPos + 1, Length(Data) - SepPos)));
      Response.ResponseCode := CodePart;
    end
    else
    begin
      Response.DisplayMessage := string(Copy(Data, 9, Length(Data)));
      Response.ResponseCode := '25';
    end;
  end;

  Response.DisplayMessage := Trim(Response.DisplayMessage);
  FLastHoldCode := Response.ResponseCode;
  // Success remains False as this is intermediate
  Response.TextResponse := Response.DisplayMessage;
end;

procedure TEcrProtocol.ParseMessage10(const Data: AnsiString; const Response: TEcrResponse);
var
  S, InitialSegment: string;
  Parts: TArray<string>;
  PartIdx: Integer;
begin
  S := string(Data);
  Parts := S.Split([Char(FS)]);
  if Length(Parts) = 0 then Exit;

  // Header
  InitialSegment := Parts[0];
  if Length(InitialSegment) >= 14 then
  begin
    Response.Identifier       := Copy(InitialSegment, 1, 2);
    Response.TerminalID       := Copy(InitialSegment, 3, 2);
    Response.SourceID         := Copy(InitialSegment, 5, 2);
    Response.SequentialNumber := Copy(InitialSegment, 7, 4);
    Response.TransactionType  := Copy(InitialSegment, 11, 2);
    Response.TransactionFlag  := Copy(InitialSegment, 13, 2);

    Response.ResponseCode := Response.TransactionFlag;
    Response.Success := (Response.ResponseCode = '01') or (Response.ResponseCode = '02');

    if Response.Success then
      Response.TextResponse := 'APPROVED'
    else
      Response.TextResponse := 'DECLINED ' + Response.ResponseCode;

    if Length(InitialSegment) >= 20 then Response.TransactionNumber:= Copy(InitialSegment, 15, 6);
    if Length(InitialSegment) >= 24 then Response.BatchNumber      := Copy(InitialSegment, 21, 4);
    if Length(InitialSegment) >= 30 then Response.TransactionDate  := Copy(InitialSegment, 25, 6);
    if Length(InitialSegment) >= 36 then Response.TransactionTime  := Copy(InitialSegment, 31, 6);
  end;

  // Data Parts
  PartIdx := 1;
  Response.TransactionAmount1     := GetPart(Parts, PartIdx); Inc(PartIdx);
  Inc(PartIdx); // Skip FS 14
  Response.AmountExponent         := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.AmountCurrency         := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.CardDataSource         := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.CardNumber             := MaskPAN(GetPart(Parts, PartIdx));
  Inc(PartIdx);  //21
  Response.ExpirationDate         := GetPart(Parts, PartIdx); Inc(PartIdx);

  Inc(PartIdx); Inc(PartIdx); // Skip 24, 26

  Response.AuthorizationCode      := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.TIDNumber              := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.MIDNumber              := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.CompanyName            := GetPart(Parts, PartIdx); Inc(PartIdx);

  Inc(PartIdx); Inc(PartIdx); Inc(PartIdx); Inc(PartIdx); Inc(PartIdx); Inc(PartIdx); // Skip 34-40

  Response.DisplayMessage         := GetPart(Parts, PartIdx); Inc(PartIdx);
  Inc(PartIdx); // Skip 43
  Response.InputData              := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.EMVData                := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.SignatureLinePrintFlag := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.AcquirerName           := GetPart(Parts, PartIdx); Inc(PartIdx);

  Response.DebitTransactionCount  := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.DebitTransactionAmount := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.RefundTransactionCount := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.RefundTransactionAmount:= GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.MoreMessagesFlag       := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.InstallmentsNumber     := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.FullResponseCode       := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.TransactionStatus      := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.SPDHTerminalTotals     := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.SPDHHostTotals         := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.PINBlock               := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.CardholderName         := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.RRN                    := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.PINFlag                := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.TransactionAmount2     := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.PayservicesData        := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.AvailableBalance       := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.OfflineCryptogram      := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.LoyaltyData            := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.FormattedTextToPrint   := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.DCCNumber              := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.DCCProvider            := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.DCCExchangeRate        := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.DCCExchangeRateDate    := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.DCCMarkUpPercent       := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.DCCAmount              := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.DCCDisclaimer          := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.DCCStatus              := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.DCCCUrrencySymbol      := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.InstantPaymentReference:= GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.PersonalVehicleCardData:= GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.MifareCardType         := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.MifareCardUID          := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.F4GCode                := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.RadcomTransportationSpecificData := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.AcquirerID             := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.TransactionID          := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.CreditType             := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.InstallmentsDelay      := GetPart(Parts, PartIdx); Inc(PartIdx);
  Response.SPDHSequenceNumber     := GetPart(Parts, PartIdx); Inc(PartIdx);

  if Response.EMVData <> '' then
    ParseEmvData(Response.EMVData, Response);
end;

function HexToAscii(const HexStr: string): string;
var
  i: Integer;
  Code: Integer;
begin
  Result := '';
  i := 1;
  while i < Length(HexStr) do
  begin
    // Parse 2 hex characters at a time
    if TryStrToInt('$' + Copy(HexStr, i, 2), Code) then
    begin
      // Only append printable characters (optional safety) or valid ASCII
      if Code > 0 then
        Result := Result + Chr(Code);
    end;
    Inc(i, 2);
  end;
  Result := Trim(Result);
end;

procedure TEcrProtocol.ParseEmvData(const RawHex: string; const Resp: TEcrResponse);
var
  TLV: TEMVData;
begin
  TLV := TEMVData.Create;
  try
    TLV.ParseTLV(RawHex);
    Resp.EMV_DF_AID := TLV.GetTagValue('84');
    Resp.EMV_TVR    := TLV.GetTagValue('95');
//    Resp.EMV_APN    := TLV.GetTagValue('9F12');
    Resp.EMV_AC     := TLV.GetTagValue('9F26');
    Resp.EMV_CID    := TLV.GetTagValue('9F27');
    Resp.EMV_CVM    := TLV.GetTagValue('9F34');
    Resp.EMV_TSI    := TLV.GetTagValue('9B');

    Resp.EMV_APN    := HexToAscii(TLV.GetTagValue('9F12'));

  finally
    TLV.Free;
  end;
end;

// -----------------------------------------------------------------------------
// Transaction Implementations
// -----------------------------------------------------------------------------

function TEcrProtocol.Init: TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '00');
  FBuilder.SetField(6, '0');
  FBuilder.SetField(7, FormatCashier(FCashierID));
  FBuilder.SetField(8, '');
  FBuilder.SetField(33, '00');
  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.Sale(Amount: Currency; TransNum: AnsiString; CurrencyCode: AnsiString): TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '01');
  FBuilder.SetField(6, FPrinterFlag);
  FBuilder.SetField(7, FormatCashier(FCashierID));
  if TransNum = '' then TransNum := '000000';
  FBuilder.SetField(8, LeftPadChr(TransNum, 6, '0'));
  FBuilder.SetField(10, AmountToStr(Amount));
  FBuilder.SetField(13, '+0');
  FBuilder.SetField(15, CurrencyCode);
  FBuilder.SetField(33, '00');

  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.Refund(Amount: Currency; TransNum: AnsiString): TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '05');
  FBuilder.SetField(6, FPrinterFlag);
  FBuilder.SetField(7, FormatCashier(FCashierID));
  if TransNum = '' then TransNum := '000000';
  FBuilder.SetField(8, LeftPadChr(TransNum, 6, '0'));
  FBuilder.SetField(10, AmountToStr(Amount));
  FBuilder.SetField(13, '+0');
  FBuilder.SetField(15, CurrencyCode);
  FBuilder.SetField(33, '00');
  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.VoidTransaction(OriginalTransAmount: Currency; TransNum: AnsiString): TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '10');
  FBuilder.SetField(6, FPrinterFlag);
  FBuilder.SetField(7, FormatCashier(FCashierID));
  if TransNum = '' then TransNum := '000000';
  FBuilder.SetField(8, LeftPadChr(TransNum, 6, '0'));
  FBuilder.SetField(10, AmountToStr(OriginalTransAmount));
// begin dodal 10.06.2026
  FBuilder.SetField(13, '+0');
  FBuilder.SetField(15, CurrencyCode);
// end dodal 10.06.2026
  FBuilder.SetField(33, '00');
  if RRNreferenca<>'' then
    FBuilder.SetField(56, LeftPadChr(RRNreferenca, 12, '0')); // storno referenca   // RRN   Retrieval Reference Number (for Refund, Preauthorization Completionand Refund Specific transaction));

  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.PreAuthorization(Amount: Currency; TransNum: AnsiString): TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '02');
  FBuilder.SetField(6, FPrinterFlag);
  FBuilder.SetField(7, FormatCashier(FCashierID));
  if TransNum = '' then TransNum := '000000';
  FBuilder.SetField(8, LeftPadChr(TransNum, 6, '0'));
  FBuilder.SetField(10, AmountToStr(Amount));
  FBuilder.SetField(13, '+0');
  FBuilder.SetField(15, CurrencyCode);
  FBuilder.SetField(33, '00');
  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.PreAuthCompletion(Amount: Currency; TransNum: AnsiString): TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '04');
  FBuilder.SetField(6, FPrinterFlag);
  FBuilder.SetField(7, FormatCashier(FCashierID));
  if TransNum = '' then TransNum := '000000';
  FBuilder.SetField(8, LeftPadChr(TransNum, 6, '0'));
  FBuilder.SetField(10, AmountToStr(Amount));
  FBuilder.SetField(13, '+0');
  FBuilder.SetField(15, CurrencyCode);
  FBuilder.SetField(33, '00');
  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.BalanceInquiry: TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '09');
  FBuilder.SetField(6, FPrinterFlag);
  FBuilder.SetField(7, FormatCashier(FCashierID));
  FBuilder.SetField(8, '000001');
  FBuilder.SetField(33, '00');
  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.CancelPrevious: TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '11');
  FBuilder.SetField(6, FPrinterFlag);
  FBuilder.SetField(7, FormatCashier(FCashierID));
  FBuilder.SetField(8, '000001');
  FBuilder.SetField(33, '00');
  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.VoidPreAuth(OriginalAmount: Currency; TransNum: AnsiString): TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '12');
  FBuilder.SetField(6, FPrinterFlag);
  FBuilder.SetField(7, FormatCashier(FCashierID));
  if TransNum = '' then TransNum := '000000';
  FBuilder.SetField(8, LeftPadChr(TransNum, 6, '0'));
  FBuilder.SetField(10, AmountToStr(OriginalAmount));
// begin dodal 10.06.2026
  FBuilder.SetField(13, '+0');
  FBuilder.SetField(15, CurrencyCode);
// end dodal 10.06.2026

  FBuilder.SetField(33, '00');
  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.SaleInstallments(Amount: Currency; Installments: Integer; TransNum: AnsiString): TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '20');
  FBuilder.SetField(6, FPrinterFlag);
  FBuilder.SetField(7, FormatCashier(FCashierID));
  if TransNum = '' then TransNum := '000000';
  FBuilder.SetField(8, LeftPadChr(TransNum, 6, '0'));
  FBuilder.SetField(10, AmountToStr(Amount));
  FBuilder.SetField(13, '+0');
  FBuilder.SetField(15, CurrencyCode);
  FBuilder.SetField(28, AnsiString(IntToStr(Installments)));
  FBuilder.SetField(33, '00');
  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.Settlement: TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '30');
  FBuilder.SetField(6, FPrinterFlag);
  FBuilder.SetField(7, FormatCashier(FCashierID));
  FBuilder.SetField(8, '');
  FBuilder.SetField(33, '00');
  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.CancelTransaction: TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(1, '23');
  FBuilder.SetField(2, '00');
  FBuilder.SetField(3, '00');
  FBuilder.SetField(4, '00');
//  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
  SendPacket(FBuilder.BuildPayload, Result);
end;




function TEcrProtocol.PrintData(const TextToPrint: AnsiString): TEcrResponse;
begin
  FBuilder.Clear;
  FBuilder.SetField(5, '97');
  FBuilder.SetField(6, FPrinterFlag);
  FBuilder.SetField(7, FormatCashier(FCashierID));
  FBuilder.SetField(8, '');
  FBuilder.SetField(36, TextToPrint);
  SendPacket(MSG_REQ_TRANSACTION + FTerminalID + FSourceID + GetNextSeqNum + FBuilder.BuildPayload, Result);
end;

function TEcrProtocol.GetTransactionAmount(pTrans:string): Extended;
var
  LRawAmount: Int64;
  LExp: Integer;
  LExpStr: string;
begin
  Result := 0.0;
  if Trim(pTrans) = '' then Exit;

  if not TryStrToInt64(pTrans, LRawAmount) then
    raise Exception.CreateFmt('Invalid TransactionAmount format: "%s"', [pTrans]);

  LExpStr := '+2';

  if (Length(LExpStr) > 0) and ((LExpStr[1] = '+') or (LExpStr[1] = '-')) then
  begin
    if not TryStrToInt(Copy(LExpStr, 2, Length(LExpStr)-1), LExp) then
      raise Exception.CreateFmt('Invalid AmountExponent  (derived): "%s"', [LExpStr]);
    if LExpStr[1] = '-' then LExp := -LExp;
  end
  else if TryStrToInt(LExpStr, LExp) then
  begin
     // Parsed successfully
  end
  else
  begin
    raise Exception.CreateFmt('Invalid AmountExponent or Amount2 (derived): "%s"', [LExpStr]);
  end;

  Result := LRawAmount / Power(10, LExp);
end;

function TEcrProtocol.MaskPAN(const PAN: string): string;
var
  L: Integer;
begin
  // Remove any existing spaces if necessary, or keep formatting.
  // Assuming raw string from ECR is continuous.
  L := Length(PAN);

  if L > 4 then
    // Create a string of stars for length-4, then append the last 4 chars
    Result := StringOfChar('*', L - 4) + Copy(PAN, L - 3, 4)
  else
    // If 4 digits or less, return as is (or return '****' if you prefer strict hiding)
    Result := PAN;
end;

end.
