unit TimLogic;

interface

uses
  System.SysUtils, System.Classes, System.StrUtils, System.Math, Winapi.Windows, TimApi;


type
  // Result Record
  TTimResult = record
    Success: Boolean;
    ResponseCode: Integer;
    StatusMessage: string;
    Amount: string;
    TipAmount: string;
    Currency: string;
    AuthCode: string;
    AcqRef: string;
    CardNumber: string;
    CardName: string;
    MerchantReceipt: string;
    CustomerReceipt: string;
    TransRef: string;
    TransSeq: string;
  end;

  // Controller Class
  TTimController = class
  private
    FTerminal: TaObject;
    FPosId: string;
    FIpAddress: string;
    FPort: Integer;
    FConnected: Boolean;

    // Thread Safety
    FLock: TRTLCriticalSection;

    // --- LOGGING ---
    FLogDir: string;
    FLogFileCount: Integer;
    FCurrentLogFile: string; // Keeps the filename constant for this session
    FLogLevel: Integer;

    // --- TRANSACTION SETTINGS ---
    FTipAllowed: Boolean;
    FGuides: Integer;
    function CreateSettings: TaObject;
    function ExtractReceipt(PrintDataObj: TaObject; Recipient: Integer): string;
    procedure ParseResponse(ResponseObj: TaObject; var Res: TTimResult);

    function PerformTransaction(TransType: Integer; Amount: Currency;
                                Ref: string = ''; Seq: string = '';
                                AcqRef: string = ''; InvoiceNum: string = ''): TTimResult;
  public
    constructor Create(PosID, IpAddress: string; Port: Integer);
    destructor Destroy; override;

    // --- PROPERTIES ---
    property LogDir: string read FLogDir write FLogDir;
    property LogFileCount: Integer read FLogFileCount write FLogFileCount;
    property LogLevel: Integer read FLogLevel write FLogLevel;

    property TipAllowed: Boolean read FTipAllowed write FTipAllowed;
    property Guides: Integer read FGuides write FGuides;


    // --- ACTIONS ---
    function Connect: Boolean;
    procedure Disconnect;
    function Cancel: Boolean;
    function Purchase(Amount: Currency; InvoiceNum: string = ''; AcqRef: string = ''): TTimResult; // AcqRef : vnovèitev rezervacije po poteku - èe je POS tako nastavljen
    function Reversal(Amount: Currency; OriginalRef, OriginalSeq: string): TTimResult;
    function Credit(Amount: Currency): TTimResult;
    function Reservation(Amount: Currency; InvoiceNum: string = ''): TTimResult;
    function PurchaseReservation(Amount: Currency; AcqRef: string): TTimResult;
    function AdjustReservation(Amount: Currency; AcqRef: string): TTimResult;
    function CancelReservation(AcqRef: string): TTimResult;
    function DailyClosing(out Receipt: string): Boolean;

    function GetTerminalState(out ConnStatus, TrxStatus: Integer): Boolean;
    function IsTerminalBusy: Boolean;
    function RebootTerminal: Boolean;
    function IsDllLoaded: Boolean;
    procedure UnloadDll;
    procedure Init(var pInput:TTimResult);

    // Internal raw logging method
    procedure WriteToLogFile(const RawLine: string);
    // Application level logging
    procedure LogApp(const Msg: string);
  end;

implementation

// -----------------------------------------------------------------------------


uses Global_params;// INTERNAL LOGGING CALLBACK
// -----------------------------------------------------------------------------
type
  PTaLogRecord = ^TTaLogRecord;
  TTaLogRecord = record
    Level: Integer;           // ta_e_log_level_t
    ThreadID: Cardinal;
    FileName: PAnsiChar;      // Matches "SIX.TimApi.Terminal" in your screenshot
    MethodName: PAnsiChar;    // Matches "<constructor>" or method name
    LineNumber: Integer;
    Message: PAnsiChar;       // The actual message
    // ...
  end;

// -----------------------------------------------------------------------------
// GLOBAL C-CALLBACK
// This function receives logs FROM the DLL and sends them to your Delphi Log
// -----------------------------------------------------------------------------
procedure C_GlobalLogCallback(Rec: PTaLogRecord; UserPtr: Pointer); cdecl;
var
  Controller: TTimController;
  LogMsg, SourceFile: string;
  LevelStr: string;
begin
  if (Rec = nil) or (UserPtr = nil) then Exit;

  Controller := TTimController(UserPtr);

  // 1. Check Level
  if Rec^.Level > Controller.LogLevel then Exit;

  // 2. Extract Data (Safely convert C-Strings)
  if Rec^.Message <> nil then
    LogMsg := string(UTF8String(Rec^.Message))
  else
    LogMsg := '';

  if Rec^.FileName <> nil then
    SourceFile := string(UTF8String(Rec^.FileName))
  else
    SourceFile := '';

  // ---------------------------------------------------------------------------
  // NOISE FILTER
  // Exclude lines containing specific substrings in Message or Source File
  // ---------------------------------------------------------------------------
  if (Pos('threading_windows', SourceFile) > 0) or (Pos('threading_windows', LogMsg) > 0) or
     (Pos('internal/statemachine/', SourceFile) > 0) or (Pos('internal/statemachine/', LogMsg) > 0)
     or (Pos('ENTER', LogMsg) > 0)
     or (Pos('EXIT', LogMsg) > 0)
     then
  begin
    Exit; // Skip this log entry
  end;
  // ---------------------------------------------------------------------------

  // 3. Decode Level
  case Rec^.Level of
    0: LevelStr := '[OFF] ';
    1: LevelStr := '[SEVERE] ';
    2: LevelStr := '[WARN] ';
    3: LevelStr := '[INFO] ';
    4: LevelStr := '[FINE] ';
    5: LevelStr := '[FINEST] ';
    else LevelStr := '[LOG] ';
  end;

  // 4. Write to File
  // We include the SourceFile in the log if you want to see where it came from,
  // or just the message. Here is the standard format:
  if SourceFile <> '' then
    Controller.LogApp(LevelStr + '[' + SourceFile + '] ' + LogMsg)
  else
    Controller.LogApp(LevelStr + LogMsg);
end;

{ TTimController }
(*
constructor TTimController.Create(PosID, IpAddress: string; Port: Integer);
var
  Header: string;
begin
  inherited Create;
  if not System.SysUtils.FileExists(ExtractFilePath(ParamStr(0)) + 'timapi.dll') then
     exit;

  InitializeCriticalSection(FLock);

  FPosId := PosID;
  FIpAddress := IpAddress;
  FPort := Port;
  FTerminal := nil;
  FConnected := False;

  FTipAllowed := False;
  FGuides := ta_c_guide_retail or ta_c_guide_gastro or ta_c_guide_hospitality; // test 29.01.2026
//  FGuides := ta_c_guide_retail or ta_c_guide_hospitality;

  FLogDir := '';
  FLogFileCount := 10;
  FLogLevel := 5; // INFO

  // --- GENERATE SESSION FILENAME ---
  // Format: TimApp_YYYYMMDD_HHNN.txt
  ForceDirectories(ExtractFilePath(ParamStr(0)) + 'Logs');
  FCurrentLogFile := ExtractFilePath(ParamStr(0)) + 'Logs\TimApp_' +
                     FormatDateTime('yyyymmdd_hhnn', Now) + '.txt';

  // --- WRITE HEADER ---
  Header := 'Date: ' + FormatDateTime('yyyy-mm-dd', Now) + sLineBreak +
            '********************************************************************************' + sLineBreak +
            '* TimApi Delphi Driver Session Start *' + sLineBreak +
            '********************************************************************************';
  WriteToLogFile(Header);

  // Attach Logger
  try
    ta_logger_set_global_logger(@C_GlobalLogCallback, Self);
  except
  end;
end;
*)
//(*
constructor TTimController.Create(PosID, IpAddress: string; Port: Integer);
var
  Header: string;
  FoundPath: string;
  IpToString:string;
begin
  inherited Create;
  try
  InitializeCriticalSection(FLock);

  // 1. Determine which folder contains the DLL
  if (SixCdllPath='') or (SixCdllPathInit=SixCdllPath) then Begin
    FoundPath := '';
    if System.SysUtils.FileExists(ExtractFilePath(ParamStr(0)) + 'timapi.dll') then
      FoundPath := ExtractFilePath(ParamStr(0))
    else if System.SysUtils.FileExists(ExtractFilePath(ParamStr(0)) + SixCdllPath + 'timapi.dll') then
      FoundPath := ExtractFilePath(ParamStr(0)) + SixCdllPath
    else
      if System.SysUtils.FileExists(SixCdllPath + 'timapi.dll') then
         FoundPath := SixCdllPath
    else
      Exit; // Exit if the DLL isn't in any of the 3 paths
    // Ensure the path has a trailing backslash so folder concatenation works flawlessly
    FoundPath := IncludeTrailingPathDelimiter(FoundPath);

    // Update the global variable so the rest of the application knows exactly where it was found
    SixCdllPath := FoundPath;

    // 2. Instruct Windows to add this specific folder to its DLL search path
    // This makes "external delayed" work flawlessly with custom folders!
    Winapi.Windows.SetDllDirectory(PChar(FoundPath));
  end;
  FPosId := PosID;
  FIpAddress := IpAddress;
  FPort := Port;
  FTerminal := nil;
  FConnected := False;

  FTipAllowed := False;

  If SixNapitnine then
    FTipAllowed := True
  else
    FTipAllowed := False;

  FGuides := ta_c_guide_retail or ta_c_guide_gastro or ta_c_guide_hospitality;

  FLogDir := '';
  FLogFileCount := 10;
  FLogLevel := 5; // INFO

  // --- GENERATE SESSION FILENAME IN THE DLL DIRECTORY ---
  IpToString:=IpAddress.Replace('.','');
  if SixCdllPath='\' then Begin
    ForceDirectories('Logs');
    FCurrentLogFile :=  'Logs\TimApp_' + FormatDateTime('yyyymmdd_hhnn_'+IpToString, Now) + '.txt';
  End
  else Begin
  ForceDirectories(SixCdllPath + 'Logs');
  FCurrentLogFile := SixCdllPath + 'Logs\TimApp_' + FormatDateTime('yyyymmdd_hhnn_'+IpToString, Now) + '.txt';
  End;

  // --- WRITE HEADER ---
  Header := 'Date: ' + FormatDateTime('yyyy-mm-dd', Now) + sLineBreak +
            '********************************************************************************' + sLineBreak +
            '* TimApi Delphi Driver Session Start *' + sLineBreak +
            '********************************************************************************';
  WriteToLogFile(Header);

  // Attach Logger
  try
    ta_logger_set_global_logger(@C_GlobalLogCallback, Self);
  except
  end;
  except
  end;
end;

//*)

destructor TTimController.Destroy;
begin
  try
    ta_logger_set_global_logger(nil, nil);
  except
  end;
  try
  Disconnect;
  DeleteCriticalSection(FLock);
  except
  end;
  inherited;
end;

// =============================================================================
// THREAD-SAFE FILE WRITER
// =============================================================================
procedure TTimController.WriteToLogFile(const RawLine: string);
var
  F: TextFile;
begin
  EnterCriticalSection(FLock);
  try
    AssignFile(F, FCurrentLogFile);
    try
      if FileExists(FCurrentLogFile) then Append(F) else Rewrite(F);
      Writeln(F, RawLine);
    except
      // Create new file if lock issue occurs to prevent crash
    end;
    CloseFile(F);
  finally
    LeaveCriticalSection(FLock);
  end;
end;

// Application Log Wrapper (Mimics the layout)
procedure TTimController.LogApp(const Msg: string);
var
  Formatted: string;
begin
  // Format: LEVEL   TIME   SOURCE   METHOD   MESSAGE
  Formatted := Format('%-5s   %s   %-35s %-25s   %s',
    ['APP', FormatDateTime('hh:nn:ss.zzz', Now), 'TimLogic', 'LogApp', Msg]);

  WriteToLogFile(Formatted);
end;

// =============================================================================
// SETUP
// =============================================================================

function TTimController.CreateSettings: TaObject;
var
  IpStr, LogDirObj: TaObject;
  TipVal: Integer;
begin
  try
  ta_terminal_settings_create(Result);

  ta_terminal_settings_set_connection_mode(Result, ta_c_cm_on_fix_ip);
  IpStr := TimString(FIpAddress);
  ta_terminal_settings_set_connection_ip_string(Result, IpStr);
  ta_object_release(IpStr);
  ta_terminal_settings_set_connection_ip_port(Result, FPort);

  ta_terminal_settings_set_auto_commit(Result, ta_c_b_true);
  ta_terminal_settings_set_enabled_keep_alive(Result, ta_c_b_true);
  ta_terminal_settings_set_guides(Result, FGuides);

  if FTipAllowed then TipVal := ta_c_b_true else TipVal := ta_c_b_false;
  ta_terminal_settings_set_tip_allowed(Result, TipVal); // 29.01.2026
//  ta_terminal_settings_set_tip_allowed(Result, 0);

  // Note: We use our own logger now, but we can still set the SDK dir if needed
  if FLogDir <> '' then
  begin
    ForceDirectories(FLogDir);
    LogDirObj := TimString(FLogDir);
    ta_terminal_settings_set_log_dir(Result, LogDirObj);
    ta_object_release(LogDirObj);

    if FLogFileCount > 0 then
      ta_terminal_settings_set_log_retain_file_count(Result, FLogFileCount);
  end;
  except

  end;
end;

// ... The rest of the functions (Connect, PerformTransaction, etc.) ...
// ... Copy them exactly as they were in the previous working version ...
// ... Just make sure they call 'LogApp' or 'WriteToLogFile' if you modified them ...

function TTimController.Connect: Boolean;
var
  Settings, PosIdObj: TaObject;
  Res: Integer;
begin
Result := False;
try
  if FConnected and (FTerminal <> nil) then Exit(True);

  LogApp('Connecting to ' + FIpAddress);

  Settings := CreateSettings;
  try
    if ta_terminal_create(FTerminal, Settings) <> ta_c_rc_ok then Exit(False);

    PosIdObj := TimString(FPosId);
    ta_terminal_set_pos_id(FTerminal, PosIdObj);
    ta_object_release(PosIdObj);

    Res := ta_terminal_login(FTerminal);
    if Res <> ta_c_rc_ok then
    begin
      LogApp('Login Failed: ' + IntToStr(Res));
      ta_terminal_dispose(FTerminal);
      FTerminal := nil;
      Exit(False);
    end;

    FConnected := True;
    Result := True;
  finally
    ta_object_release(Settings);
  end;
except
  Result := False;
end;
end;

procedure TTimController.Disconnect;
begin
try
  if FTerminal <> nil then
  begin
    ta_terminal_logout(FTerminal);
    ta_terminal_dispose(FTerminal);
    FTerminal := nil;
    FConnected := False;
  end;
except
end;
end;

function TTimController.Cancel: Boolean;
begin
try
  if FTerminal <> nil then
    Result := (ta_terminal_cancel(FTerminal) = ta_c_rc_ok)
  else
    Result := False;
except
    Result := False;
end;
end;

function TTimController.PerformTransaction(TransType: Integer; Amount: Currency;
  Ref, Seq, AcqRef, InvoiceNum: string): TTimResult;
var
  AmountObj, RequestObj, DataObj, RefObj, SeqObj, StrObj, UserObj, ResponseObj: TaObject; // Added UserObj
  Res: Integer;
begin
try
  Init(Result);
  if not Connect then
  begin
    Result.StatusMessage := 'Connection Failed';
    Result.ResponseCode := -1;
    Exit;
  end;

  LogApp('TRX START: Type=' + IntToStr(TransType) + ' Amount=' + CurrToStr(Amount));
  ta_amount_create(AmountObj, Round(Amount * 100), ta_c_currency_eur);
  RequestObj := nil; DataObj := nil; UserObj := nil; ResponseObj := nil; // Initialize UserObj

  try
    if (Ref <> '') or (Seq <> '') or (AcqRef <> '') or (InvoiceNum <> '') then
    begin
      ta_transaction_request_create(RequestObj);
      ta_transaction_request_set_amount(RequestObj, AmountObj);
      ta_transaction_data_create(DataObj);

      if InvoiceNum <> '' then
      begin
        // Convert your Invoice text to an Integer Object expected by the SDK
        StrObj := TimInt(StrToInt64Def(InvoiceNum, 0));
        ta_transaction_data_set_ecr_seq_counter(DataObj, StrObj);
        ta_object_release(StrObj);
      end;
      if Ref <> '' then
      begin
        RefObj := TimInt(StrToInt64Def(Ref, 0));
        ta_transaction_data_set_trans_ref(DataObj, RefObj);
        ta_object_release(RefObj);
      end;
      if Seq <> '' then
      begin
        SeqObj := TimInt(StrToInt64Def(Seq, 0));
        ta_transaction_data_set_trans_seq(DataObj, SeqObj);
        ta_object_release(SeqObj);
      end;
      if AcqRef <> '' then
      begin
        StrObj := TimString(AcqRef);
        ta_transaction_data_set_acq_trans_ref(DataObj, StrObj);
        ta_object_release(StrObj);
      end;

      ta_transaction_request_set_transaction_data(RequestObj, DataObj);
      Res := ta_terminal_transaction2(FTerminal, TransType, RequestObj, ResponseObj);
    end
    else
    begin
      Res := ta_terminal_transaction(FTerminal, TransType, AmountObj, ResponseObj);
    end;

    Result.ResponseCode := Res;

    if Res = ta_c_rc_ok then
    begin
      Result.Success := True;
      Result.StatusMessage := 'Approved';
      ParseResponse(ResponseObj, Result);
      LogApp('TRX SUCCESS: Auth=' + Result.AuthCode + ' Ref=' + Result.TransRef);
    end
    else
    begin
      Result.StatusMessage := TimGetResultCodeStr(Res);
      LogApp('TRX FAIL: ' + Result.StatusMessage);
    end;

  finally
    ta_object_release(AmountObj);
    if UserObj <> nil then ta_object_release(UserObj); // Clean up UserObj
    if DataObj <> nil then ta_object_release(DataObj);
    if RequestObj <> nil then ta_object_release(RequestObj);
    if ResponseObj <> nil then ta_object_release(ResponseObj);
  end;
except
  // Consider logging the exception here instead of silencing it completely
end;
end;

function TTimController.ExtractReceipt(PrintDataObj: TaObject; Recipient: Integer): string;
var
  List, Item, StrObj: TaObject;
  Count, I, Rec: Integer;
begin
try
  Result := '';
  if PrintDataObj = nil then Exit;
  if ta_print_data_get_receipts(PrintDataObj, List) <> ta_c_rc_ok then Exit;
  if List = nil then Exit;

  ta_list_get_count(List, Count);
  for I := 0 to Count - 1 do
  begin
    if ta_list_get_at(List, I, Item) = ta_c_rc_ok then
    begin
      ta_receipt_get_recipient(Item, Rec);
      if Rec = Recipient then
      begin
        ta_receipt_get_value(Item, StrObj);
        Result := TimGetStr(StrObj);
        Break;
      end;
    end;
  end;
except

end;
end;

function DecodeAmount(AmountObj: TaObject): string;
var
  Val: Int64;
  Exp, CurEnum: Integer;
  FinalVal: Double;
  CurStr: string;
begin
try
  Result := '';
  if AmountObj = nil then Exit;

  // 1. Get raw value (e.g. 1050)
  if ta_amount_get_value(AmountObj, Val) <> ta_c_rc_ok then Exit;

  // 2. Get exponent (e.g. 2)
  if ta_amount_get_exponent(AmountObj, Exp) <> ta_c_rc_ok then Exp := 2; // Default

  // 3. Get Currency (e.g. 50)
  if ta_amount_get_currency(AmountObj, CurEnum) <> ta_c_rc_ok then CurEnum := 0;

  // 4. Calculate Float (1050 / 100 = 10.50)
  FinalVal := Val / Power(10, Exp);

  // 5. Map Currency Enum to String
  case CurEnum of
    50: CurStr := 'EUR';
    31: CurStr := 'CHF';
    148: CurStr := 'USD';
    53: CurStr := 'GBP';
    113: CurStr := 'RSD';
    12: CurStr := 'BAM';
    63: CurStr := 'HRK';
    else CurStr := ''; // Unknown
  end;

  Result := FormatFloat('0.00', FinalVal);
//  if CurStr <> '' then // dont want CUrEnum in result
//    Result := Result + ' ' + CurStr;
except

end;
end;

procedure TTimController.ParseResponse(ResponseObj: TaObject; var Res: TTimResult);
var
  PrintData, Info, CardData, StrObj, IntObj,  AmountObj, TipObj: TaObject;
begin
try
  // 1. Get Final Total Amount
  if ta_transaction_response_get_amount(ResponseObj, AmountObj) = ta_c_rc_ok then
  begin
    Res.Amount := DecodeAmount(AmountObj);
    // Extract just the currency string if needed for the record
    // (Logic included in DecodeAmount returns "12.50 EUR")
  end;

  // 2. Get Tip Amount
  if ta_transaction_response_get_amount_tip(ResponseObj, TipObj) = ta_c_rc_ok then
  begin
    Res.TipAmount := DecodeAmount(TipObj);
  end;

  if ta_transaction_response_get_print_data(ResponseObj, PrintData) = ta_c_rc_ok then
  begin
    Res.MerchantReceipt := ExtractReceipt(PrintData, ta_c_recipient_merchant);
    Res.CustomerReceipt := ExtractReceipt(PrintData, ta_c_recipient_cardholder);
  end;

  if ta_transaction_response_get_transaction_information(ResponseObj, Info) = ta_c_rc_ok then
  begin
    ta_transaction_information_get_auth_code(Info, StrObj);
    Res.AuthCode := TimGetStr(StrObj);
    ta_transaction_information_get_acq_trans_ref(Info, StrObj);
    Res.AcqRef := TimGetStr(StrObj);
    ta_transaction_information_get_trans_ref(Info, IntObj);
    Res.TransRef := TimGetIntStr(IntObj);
    ta_transaction_information_get_trans_seq(Info, IntObj);
    Res.TransSeq := TimGetIntStr(IntObj);
  end;

  if ta_transaction_response_get_card_data(ResponseObj, CardData) = ta_c_rc_ok then
  begin
    ta_card_data_get_brand_name(CardData, StrObj);
    Res.CardName := TimGetStr(StrObj);
    ta_card_data_get_card_number_printable(CardData, StrObj);
    Res.CardNumber := TimGetStr(StrObj);
  end;
except

end;
end;

function TTimController.Purchase(Amount: Currency; InvoiceNum: string = ''; AcqRef: string = ''): TTimResult;
begin
Result := PerformTransaction(ta_c_tt_purchase, Amount, '', '', AcqRef, InvoiceNum);
end;

function TTimController.Reversal(Amount: Currency; OriginalRef, OriginalSeq: string): TTimResult;
begin
  Result := PerformTransaction(ta_c_tt_reversal, Amount, OriginalRef, OriginalSeq);
end;

function TTimController.Credit(Amount: Currency): TTimResult;
begin
  Result := PerformTransaction(ta_c_tt_credit, Amount);
end;

function TTimController.Reservation(Amount: Currency; InvoiceNum: string = ''): TTimResult;
begin
  Result := PerformTransaction(ta_c_tt_reservation, Amount, '', '', '', InvoiceNum);
end;

function TTimController.PurchaseReservation(Amount: Currency; AcqRef: string): TTimResult;
begin
  Result := PerformTransaction(ta_c_tt_purchase_reservation, Amount, '', '', AcqRef);
end;

function TTimController.AdjustReservation(Amount: Currency; AcqRef: string): TTimResult;
begin
  Result := PerformTransaction(ta_c_tt_adjust_reservation, Amount, '', '', AcqRef);
end;

function TTimController.CancelReservation(AcqRef: string): TTimResult;
begin
  Result := PerformTransaction(ta_c_tt_cancel_reservation, 0, '', '', AcqRef);
end;

function TTimController.DailyClosing(out Receipt: string): Boolean;
var
  ResponseObj, PrintData: TaObject;
  Res: Integer;
begin
try
  Result := False;
  Receipt := '';
  LogApp('BALANCE: Start');
  if not Connect then Exit;

  Res := ta_terminal_balance(FTerminal, ResponseObj);
  if Res = ta_c_rc_ok then
  begin
    if ta_balance_response_get_print_data(ResponseObj, PrintData) = ta_c_rc_ok then
    begin
      Receipt := ExtractReceipt(PrintData, ta_c_recipient_merchant);
      Result := True;
      LogApp('BALANCE: Success');
    end;
    ta_object_release(ResponseObj);
  end
  else
    LogApp('BALANCE: Failed ' + IntToStr(Res));

  Disconnect;
except

end;
end;

function TTimController.GetTerminalState(out ConnStatus, TrxStatus: Integer): Boolean;
var
  StatusObj: TaObject;
begin
  Result := False;
  ConnStatus := 0;
  TrxStatus := 0;
try
  if FTerminal = nil then
  begin
    if not Connect then Exit;
  end;

  if ta_terminal_get_terminal_status(FTerminal, StatusObj) = ta_c_rc_ok then
  begin
    ta_terminal_status_get_connection_status(StatusObj, ConnStatus);
    ta_terminal_status_get_transaction_status(StatusObj, TrxStatus);
    ta_object_release(StatusObj);
    Result := True;
  end;
except
end;
end;

function TTimController.IsTerminalBusy: Boolean;
var
  Conn, Trx: Integer;
begin
try
  Result := False;
  if GetTerminalState(Conn, Trx) then
  begin
    if Trx <> ta_c_ts_idle then Result := True;
  end;
except

end;
end;

function TTimController.RebootTerminal: Boolean;
var
  Res: Integer;
begin
  Result := False;
try
  if not Connect then Exit;

  Res := ta_terminal_reboot(FTerminal);
  if Res = ta_c_rc_ok then
  begin
    Result := True;
    Disconnect;
  end;
except

end;
end;

function TTimController.IsDllLoaded: Boolean;
begin
  Result := GetModuleHandle(PChar(TimDll)) <> 0;
end;

procedure TTimController.Init(var pInput:TTimResult);
Begin
    pInput.Success:=False;
    pInput.ResponseCode:=0;
    pInput.StatusMessage:='';
    pInput.Amount:='';
    pInput.TipAmount:='';
    pInput.Currency:='';
    pInput.AuthCode:='';
    pInput.AcqRef:='';
    pInput.CardNumber:='';
    pInput.CardName:='';
    pInput.MerchantReceipt:='';
    pInput.CustomerReceipt:='';
    pInput.TransRef:='';
    pInput.TransSeq:='';

End;

procedure TTimController.UnloadDll;
var
  Handle: THandle;
begin
try
  Disconnect;
  Handle := GetModuleHandle(PChar(TimDll));
  if Handle <> 0 then
  begin
    while FreeLibrary(Handle) do;
  end;
  FConnected := False;
except

end;
end;



end.
