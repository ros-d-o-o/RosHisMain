unit TimApi;

interface

uses
  System.SysUtils, System.AnsiStrings;

const
  TimDll = 'TimApi.dll';

  // --- RESULT CODES (ta_e_result_code) ---
  ta_c_rc_undefined             = 0;
  ta_c_rc_ok                    = 1;

  // General Errors
  ta_c_rc_api_cancel_ecr        = 2;
  ta_c_rc_api_invalid_answer    = 3;

  // Communication Errors
  ta_c_rc_api_connect_fail_server   = 7;
  ta_c_rc_api_connect_fail_terminal = 8;
  ta_c_rc_api_connection_lost_terminal = 10;
  ta_c_rc_api_timeout_terminal      = 14;

  // Runtime Errors
  ta_c_rc_invalid_argument      = 139;
  ta_c_rc_out_of_memory         = 140;
  ta_c_rc_system_error          = 141;

  // --- CONSTANTS -------------------------------------------------------------

  // Boolean
  ta_c_b_false = 0;
  ta_c_b_true  = 1;

  // Connection Modes
  ta_c_cm_broadcast = 0;
  ta_c_cm_on_fix_ip = 1;

  // --- GUIDES ---
  ta_c_guide_retail               = 1;
  ta_c_guide_gastro               = 128;
  ta_c_guide_hospitality          = 256;

  // --- CURRENCIES ---
  ta_c_currency_eur       = 50;

  // --- RECIPIENTS ---
  ta_c_recipient_merchant   = 1;
  ta_c_recipient_cardholder = 2;

  // --- TRANSACTION TYPES ---
  ta_c_tt_purchase = 1;
  ta_c_tt_credit   = 2;
  ta_c_tt_reversal = 3;

  ta_c_tt_reservation          = 18; // Start (Block funds)
  ta_c_tt_adjust_reservation   = 19; // Change amount
  ta_c_tt_cancel_reservation   = 20; // Void block
  ta_c_tt_purchase_reservation = 21; // Commit (Charge)


  // --- TRANSACTION STATUS (Matches transaction_status.h) ---
  ta_c_ts_undefined             = 0;
  ta_c_ts_busy                  = 1; // Internal busy (e.g. timed balance)
  ta_c_ts_idle                  = 2; // Ready for new transaction
  ta_c_ts_wait_for_card         = 3;
  ta_c_ts_reading_card          = 4;
  ta_c_ts_application_selection = 5;
  ta_c_ts_wait_for_proceed      = 6;
  ta_c_ts_dcc_selection         = 7;
  ta_c_ts_enter_tip             = 8;
  ta_c_ts_pin_entry             = 9;
  ta_c_ts_signature_capture     = 10;
  ta_c_ts_processing            = 11;
  ta_c_ts_wait_for_commit       = 12;
  ta_c_ts_account_selection     = 13;

  // --- CONNECTION STATUS (Matches connection_status.h) ---
  ta_c_cs_undefined    = 0;
  ta_c_cs_disconnected = 1; // Physical/TCP connection missing
  ta_c_cs_logged_out   = 2; // Connected, but not logged in (Session inactive)
  ta_c_cs_logged_in    = 3; // Ready for transactions

// --- LOG LEVELS ---
  ta_c_ll_off     = 0;
  ta_c_ll_severe  = 1;
  ta_c_ll_warning = 2;
  ta_c_ll_info    = 3;
  ta_c_ll_fine    = 4;
  ta_c_ll_finest  = 5;

type
  // --- TYPES -----------------------------------------------------------------
  TaObject = Pointer;
  TaResultCode = Integer;
  TaBool       = Integer;
  TaConnMode   = Integer;

// --- ASYNC CALLBACK SIGNATURES ---
  TTransactionCompletedCallback = procedure(terminal: TaObject; response: TaObject; user_data: Pointer); cdecl;
  TLoginCompletedCallback = procedure(terminal: TaObject; result_code: TaResultCode; user_data: Pointer); cdecl;

  // --- ASYNC TRANSACTIONS ---
  function ta_terminal_transaction_async(terminal: TaObject; transType: Integer; amount: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_transaction2_async(terminal: TaObject; transType: Integer; request: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_login_async(terminal: TaObject): TaResultCode; cdecl; external TimDll delayed;


  // --- HELPER FUNCTIONS ------------------------------------------------------
  function TimString(const Value: string): TaObject;
  function TimInt(const Value: Int64): TaObject;
  function TimGetStr(Obj: TaObject): string;
  function TimGetIntStr(Obj: TaObject): string; // Helper to get Integer Object as String
  function TimGetStatusStr(StatusCode: Integer): string;
  function TimGetResultCodeStr(Code: Integer): string;
  function TimGetConnectionStatusStr(StatusCode: Integer): string;
  // ===========================================================================
  // C DLL IMPORTS
  // ===========================================================================

  // --- OBJECT & BASIC TYPES ---
  function ta_object_retain(obj: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_object_release(obj: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_string_create(out str_obj: TaObject; content: PAnsiChar; length: NativeUInt): TaResultCode; cdecl; external TimDll delayed;
  function ta_string_get_pointer(str_obj: TaObject; out pointer: PAnsiChar): TaResultCode; cdecl; external TimDll delayed;
  function ta_integer_create(out int_obj: TaObject; value: Int64): TaResultCode; cdecl; external TimDll delayed;
  function ta_integer_get_value(int_obj: TaObject; out value: Int64): TaResultCode; cdecl; external TimDll delayed;

  // --- SETTINGS ---
  function ta_terminal_settings_create(out settings: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_connection_mode(settings: TaObject; mode: TaConnMode): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_connection_ip_string(settings: TaObject; ip_string: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_connection_ip_port(settings: TaObject; port: Integer): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_terminal_id(settings: TaObject; term_id: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_auto_commit(settings: TaObject; auto_commit: TaBool): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_guides(settings: TaObject; guides: Integer): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_integrator_id(settings: TaObject; integrator_id: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_enabled_keep_alive(settings: TaObject; enabled: TaBool): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_tip_allowed(settings: TaObject; enabled: TaBool): TaResultCode; cdecl; external TimDll delayed;
  // --- TERMINAL CORE ---
  function ta_terminal_create(out terminal: TaObject; settings: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_dispose(terminal: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_set_pos_id(terminal: TaObject; pos_id: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_login(terminal: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_logout(terminal: TaObject): TaResultCode; cdecl; external TimDll delayed;

  // --- STATUS & ACTIONS ---
  function ta_terminal_get_terminal_status(terminal: TaObject; out status: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_status_get_connection_status(status: TaObject; out conn_status: Integer): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_status_get_transaction_status(status: TaObject; out trx_status: Integer): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_cancel(terminal: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_balance(terminal: TaObject; out response: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_reboot(terminal: TaObject): TaResultCode; cdecl; external TimDll delayed;

  // --- TRANSACTIONS ---
  function ta_amount_create(out amount: TaObject; value: Int64; currency: Integer): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_transaction(terminal: TaObject; transType: Integer; amount: TaObject; out response: TaObject): TaResultCode; cdecl; external TimDll delayed;
  // Advanced Transaction (for Reversal/Ref)
  function ta_terminal_transaction2(terminal: TaObject; transType: Integer; request: TaObject; out response: TaObject): TaResultCode; cdecl; external TimDll delayed;

  // --- TRANSACTION REQUEST & DATA (For Inputs) ---
  function ta_transaction_request_create(out request: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_request_set_amount(request: TaObject; amount: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_request_get_transaction_data(request: TaObject; out data: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_data_set_trans_ref(trx_data: TaObject; ref: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_data_set_trans_seq(trx_data: TaObject; seq: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_data_set_acq_trans_ref(trx_data: TaObject; acq_ref: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_data_set_ecr_seq_counter(trx_data: TaObject; ecr_seq: TaObject): TaResultCode; cdecl; external TimDll delayed;

  function ta_balance_response_get_print_data(response: TaObject; out print_data: TaObject): TaResultCode; cdecl; external TimDll delayed;

  function ta_transaction_request_set_user_id(request: TaObject; user_id: Int64): TaResultCode; cdecl; external TimDll delayed;


  // --- CARD DATA (For Output: Card Name) ---
  function ta_card_data_get_brand_name(card_data: TaObject; out brand_name: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_response_get_card_data(response: TaObject; out card_data: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_card_data_get_card_number_printable(card_data: TaObject; out card_num: TaObject): TaResultCode; cdecl; external TimDll delayed;
// --- TRANSACTION DATA LIFECYCLE ---
  function ta_transaction_data_create(out trx_data: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_request_set_transaction_data(request: TaObject; trx_data: TaObject): TaResultCode; cdecl; external TimDll delayed;

// Set the "Terminal Reference" (Good for Invoice Strings)
  function ta_transaction_data_set_trm_trans_ref(trx_data: TaObject; trm_ref: TaObject): TaResultCode; cdecl; external TimDll delayed;

  // --- RESPONSE PARSING ---
  function ta_transaction_response_get_print_data(response: TaObject; out print_data: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_response_get_transaction_information(response: TaObject; out info: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_reconciliation_response_get_print_data(response: TaObject; out print_data: TaObject): TaResultCode; cdecl; external TimDll delayed;

// --- TRANSACTION RESPONSE (Amounts) ---
  function ta_transaction_response_get_amount(response: TaObject; out amount: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_response_get_amount_tip(response: TaObject; out amount: TaObject): TaResultCode; cdecl; external TimDll delayed;

  // --- AMOUNT OBJECT (Reading Data) ---
  function ta_amount_get_value(amount: TaObject; out value: Int64): TaResultCode; cdecl; external TimDll delayed;
  function ta_amount_get_exponent(amount: TaObject; out exponent: Integer): TaResultCode; cdecl; external TimDll delayed;
  function ta_amount_get_currency(amount: TaObject; out currency: Integer): TaResultCode; cdecl; external TimDll delayed;
  // --- TRANSACTION INFORMATION (Reading Results) ---
  function ta_transaction_information_get_auth_code(trx_info: TaObject; out auth_code: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_information_get_acq_trans_ref(trx_info: TaObject; out acq_ref: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_information_get_six_trx_ref_num(trx_info: TaObject; out six_ref: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_information_get_account_number(trx_info: TaObject; out acc_num: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_information_get_trans_seq(trx_info: TaObject; out seq: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_information_get_trm_trans_ref(trx_info: TaObject; out ref: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_transaction_information_get_trans_ref(trx_info: TaObject; out ref: TaObject): TaResultCode; cdecl; external TimDll delayed;

  // --- RECEIPTS ---
  function ta_print_data_get_receipts(print_data: TaObject; out receipts_list: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_receipt_get_recipient(receipt: TaObject; out recipient: Integer): TaResultCode; cdecl; external TimDll delayed;
  function ta_receipt_get_value(receipt: TaObject; out value_str: TaObject): TaResultCode; cdecl; external TimDll delayed;

  // --- LIST HELPER ---
  function ta_list_get_count(list: TaObject; out count: Integer): TaResultCode; cdecl; external TimDll delayed;
  function ta_list_get_at(list: TaObject; index: Integer; out item: TaObject): TaResultCode; cdecl; external TimDll delayed;

// --- LOGGING SETTINGS ---
  function ta_terminal_settings_set_log_dir(settings: TaObject; log_dir: TaObject): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_log_retain_file_count(settings: TaObject; count: Integer): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_log_file_count_per_archive(settings: TaObject; count: Integer): TaResultCode; cdecl; external TimDll delayed;
  function ta_terminal_settings_set_log_retain_archive_count(settings: TaObject; count: Integer): TaResultCode; cdecl; external TimDll delayed;

  procedure ta_logger_set_global_logger(callback: Pointer; user_ptr: Pointer); cdecl; external TimDll delayed;

implementation

function TimGetStr(Obj: TaObject): string;
var P: PAnsiChar;
begin
  Result := '';
  if (Obj <> nil) and (ta_string_get_pointer(Obj, P) = ta_c_rc_ok) then
    Result := string(UTF8String(P));
end;

function TimGetIntStr(Obj: TaObject): string;
var Val: Int64;
begin
  Result := '';
  if (Obj <> nil) and (ta_integer_get_value(Obj, Val) = ta_c_rc_ok) then
    Result := IntToStr(Val);
end;

function TimString(const Value: string): TaObject;
var Utf8: UTF8String;
begin
  Utf8 := UTF8String(Value);
  if ta_string_create(Result, PAnsiChar(Utf8), Length(Utf8)) <> ta_c_rc_ok then Result := nil;
end;

function TimInt(const Value: Int64): TaObject;
begin
  if ta_integer_create(Result, Value) <> ta_c_rc_ok then Result := nil;
end;

function TimCheck(Code: TaResultCode): Boolean;
begin
  Result := (Code = ta_c_rc_ok);
end;

function TimGetStatusStr(StatusCode: Integer): string;
begin
  case StatusCode of
    0: Result  := 'Undefined';
    1: Result  := 'Busy (Internal Action)';
    2: Result  := 'Idle (Ready)';
    3: Result  := 'WaitForCard (Insert/Swipe)';
    4: Result  := 'ReadingCard';
    5: Result  := 'ApplicationSelection';
    6: Result  := 'WaitForProceed';
    7: Result  := 'DccSelection';
    8: Result  := 'EnterTip';
    9: Result  := 'PinEntry';
    10: Result := 'SignatureCapture';
    11: Result := 'Processing';
    12: Result := 'WaitForCommit';
    13: Result := 'AccountSelection';
    else Result := 'Unknown Status: ' + IntToStr(StatusCode);
  end;
end;

function TimGetResultCodeStr(Code: Integer): string;
begin
  case Code of
    0: Result := 'Undefined';
    1: Result := 'OK (Success)';

    // API General
    2: Result := 'Cancelled by ECR';
    3: Result := 'Invalid Answer';
    4: Result := 'Feature Disabled';
    5: Result := 'Function Disallowed (License)';
    6: Result := 'Persistency Problem';

    // Communication
    7: Result := 'Connect Fail: TIM Server';
    8: Result := 'Connect Fail: EFT Terminal';
    9: Result := 'Connection Lost: TIM Server';
    10: Result := 'Connection Lost: EFT Terminal';
    11: Result := 'Ethernet Disconnected';
    12: Result := 'RS232 Disconnected';
    13: Result := 'Timeout: TIM Server';
    14: Result := 'Timeout: EFT Terminal';

    // Server / Hardware
    15: Result := 'Server: Invalid Answer';
    16: Result := 'Server: Invalid Request';
    19: Result := 'Server: Connect Fail Terminal';
    22: Result := 'Hardware: Chip Reader Unavailable';
    23: Result := 'Hardware: Magstripe Unavailable';
    24: Result := 'Hardware: NFC Unavailable';
    25: Result := 'Hardware: Display Unavailable';
    27: Result := 'Hardware: RS232 Unavailable';

    // Card Reader
    32: Result := 'Card Reader Error (Chip)';
    33: Result := 'Card Reader Error (Magstripe)';
    34: Result := 'Card Reader Error (NFC)';
    35: Result := 'Card Error (Chip)';
    38: Result := 'Read Error';
    39: Result := 'Read Timeout';
    40: Result := 'Card Insertion Timeout';
    43: Result := 'Card Timeout';
    44: Result := 'Card Not Readable';
    48: Result := 'Card Unexpectedly Present';

    // User Interaction
    53: Result := 'Cardholder Stop (Cancel Button)';
    54: Result := 'Cardholder Timeout';
    55: Result := 'Card Removed';

    // TIM / Protocol
    56: Result := 'Timeout: ECR';
    57: Result := 'Connect Fail: Payment Host';
    58: Result := 'Connection Lost: Payment Host';
    60: Result := 'Communication Failure';
    63: Result := 'SIXml General Error';
    64: Result := 'SIXml Invalid Request';
    69: Result := 'Busy: Other Controller';
    70: Result := 'Busy: Maintenance';
    71: Result := 'Busy: Another Request Pending';
    73: Result := 'Terminal Wakeup Failure';

    // Transaction Specifics
    74: Result := 'No Common Applications';
    75: Result := 'Limit Exceeded';
    77: Result := 'Declined: CVM Failed';
    79: Result := 'Invalid Auth Response';
    80: Result := 'Declined: Generic';
    81: Result := 'Declined: Saldo Too Low';
    82: Result := 'Declined: Wrong PIN';
    83: Result := 'Declined: Card Blocked';
    84: Result := 'Declined: Security Issue';
    85: Result := 'Declined: Usage Control';
    89: Result := 'Commit Timeout';
    90: Result := 'Rollback Impossible';
    93: Result := 'Basket Declined';
    97: Result := 'Declined: Card Error';
    98: Result := 'Declined: Card Expired';
    99: Result := 'Declined: Transaction Invalid';
    100: Result := 'Declined: Try Later';
    102: Result := 'Declined: Invalid Merchant';
    104: Result := 'Declined: Wrong Currency';
    106: Result := 'Declined: Wrong Card Number';
    121: Result := 'Transaction Mismatch';
    135: Result := 'Card Blacklisted';
    136: Result := 'Product Not Supported';

    // Runtime
    139: Result := 'Invalid Argument (C-API)';
    140: Result := 'Out of Memory (C-API)';
    141: Result := 'System Error (C-API)';

    else Result := 'Unknown Error Code: ' + IntToStr(Code);
  end;
end;

function TimGetConnectionStatusStr(StatusCode: Integer): string;
begin
  case StatusCode of
    0: Result := 'Undefined';
    1: Result := 'Disconnected';
    2: Result := 'Connected (Logged Out)';
    3: Result := 'Logged In (Ready)';
    else Result := 'Unknown Status: ' + IntToStr(StatusCode);
  end;
end;

end.
