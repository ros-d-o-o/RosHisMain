unit uEcrPaymentController;

interface

uses
  System.SysUtils, System.Classes, System.SyncObjs, System.Math,
  uEcrConsts, uEcrTransport, uEcrProtocol;

type
  TEcrPaymentResult = record
    Success: Boolean;
    SlipData: string;
    OutputAmount: Currency;
    TipAmount: Currency;
    ErrorMsg: string;
    ResponseCode: string;
    DisplayMessage: string;
    PosResponse:TEcrResponse;
  end;

  TStatusUpdateEvent = procedure(const Msg: string; CanCancel: Boolean) of object;
  TPaymentCompleteEvent = procedure(Success: Boolean; const ResultData: TEcrPaymentResult) of object;

  TEcrPaymentThread = class(TThread)
  private
    FHost: string;
    FPort: Integer;
    FTransType: TEcrTransType;
    FAmount: Currency;
    FReference: string;
    FTerminalID: string;
    FSourceID: string;
    FCashierID: string;
    FPrintFlag: Char;
    FOnStatusUpdate: TStatusUpdateEvent;
    FOnComplete: TPaymentCompleteEvent;

    FTransport: IEcrTransport;
    FCurrentStatus: string;
    FCanCancel: Boolean;
    FResultData: TEcrPaymentResult;
    FCancelRequestCount: Integer;

    procedure DoStatusUpdate;
    procedure DoComplete;
    procedure OnEcrDisplayMessage(Sender: TObject; const Msg: string);
    function OnCheckCancelEvent(Sender: TObject): Integer;
    Function CreateSlipData(const Res:TEcrResponse;pTipAmount:Currency=0):string;
  protected
    procedure Execute; override;
  public
    constructor Create(
      const AHost: string; APort: Integer;
      ATransType: TEcrTransType; AAmount: Currency; const ARef: string;
      const ATerminalID: string; const ASourceID: string; const ACashierID: string;
      APrintFlag: Char;
      AOnStatusUpdate: TStatusUpdateEvent; AOnComplete: TPaymentCompleteEvent
    );
    procedure SendCancel;
    procedure ForceDisconnect;
    property ResultData: TEcrPaymentResult read FResultData;
  end;

  TEcrPaymentController = class
  private
    FHost: string;
    FPort: Integer;
    FTerminalID: string;
    FSourceID: string;
    FCashierID: string;
    FPrintFlag: Char;
    FActiveThread: TEcrPaymentThread;
    FOnStatusUpdate: TStatusUpdateEvent;
    FOnComplete: TPaymentCompleteEvent;
    FLock: TCriticalSection;
  public
    constructor Create(
      const AHost: string; APort: Integer;
      const ATerminalID: string = '00';
      const ASourceID: string = '00';
      const ACashierID: string = '00';
      const APrintFlag: Char = '1'
    );
    destructor Destroy; override;

    procedure StartPayment(ATransType: TEcrTransType; AAmount: Currency; const ARef: string);
    procedure CancelTransaction;
    procedure ForceDisconnect;
    function IsActive: Boolean;

    property PrintFlag: Char read FPrintFlag write FPrintFlag;
    property OnStatusUpdate: TStatusUpdateEvent read FOnStatusUpdate write FOnStatusUpdate;
    property OnComplete: TPaymentCompleteEvent read FOnComplete write FOnComplete;
  end;

implementation

{ TEcrPaymentThread }

constructor TEcrPaymentThread.Create(
  const AHost: string; APort: Integer;
  ATransType: TEcrTransType; AAmount: Currency; const ARef: string;
  const ATerminalID: string; const ASourceID: string; const ACashierID: string;
  APrintFlag: Char;
  AOnStatusUpdate: TStatusUpdateEvent; AOnComplete: TPaymentCompleteEvent
);
begin
  inherited Create(True); // Create suspended
  FHost := AHost;
  FPort := APort;
  FTransType := ATransType;
  FAmount := AAmount;
  FReference := ARef;
  FTerminalID := ATerminalID;
  FSourceID := ASourceID;
  FCashierID := ACashierID;
  FPrintFlag := APrintFlag;
  FOnStatusUpdate := AOnStatusUpdate;
  FOnComplete := AOnComplete;
  FreeOnTerminate := False;
  FCancelRequestCount := 0;
end;

procedure TEcrPaymentThread.OnEcrDisplayMessage(Sender: TObject; const Msg: string);
var
  Protocol: TEcrProtocol;
  HoldCode: string;
  UpperMsg: string;
begin
  FCurrentStatus := Msg;

  if Assigned(Sender) and (Sender is TEcrProtocol) then
  begin
    Protocol := TEcrProtocol(Sender);
    HoldCode := Protocol.LastHoldCode;

    if HoldCode = '54' then
      FCanCancel := False
    else
    begin
      UpperMsg := UpperCase(Msg);
      if (Pos('PIN', UpperMsg) > 0) or
         (Pos('PROCES', UpperMsg) > 0) or
         (Pos('AVTORIZ', UpperMsg) > 0) or
         (Pos('WAIT', UpperMsg) > 0) or
         (Pos('ČAKAJ', UpperMsg) > 0) or
         (Pos('KARTIC', UpperMsg) > 0) then
        FCanCancel := False;
    end;
  end;

  Synchronize(DoStatusUpdate);
end;

procedure TEcrPaymentThread.DoStatusUpdate;
begin
  if Assigned(FOnStatusUpdate) then
    FOnStatusUpdate(FCurrentStatus, FCanCancel);
end;

function TEcrPaymentThread.CreateSlipData(const Res: TEcrResponse;pTipAmount:Currency=0): string;
var
  Slip: TStringList;
  TxDate, TxTime: string;
  Amt, Tip, Total: Extended;
  TxTypeName: string;
begin
  if not Assigned(Res) then Exit;

  Slip := TStringList.Create;
  try
    // 1. Format Date (DDMMYY -> DD.MM.YYYY)
    if Length(Res.TransactionDate) = 6 then
      TxDate := Copy(Res.TransactionDate, 1, 2) + '.' +
                Copy(Res.TransactionDate, 3, 2) + '.20' +
                Copy(Res.TransactionDate, 5, 2)
    else
      TxDate := Res.TransactionDate;

    // 2. Format Time (HHMMSS -> HH:MM:SS)
    if Length(Res.TransactionTime) = 6 then
      TxTime := Copy(Res.TransactionTime, 1, 2) + ':' +
                Copy(Res.TransactionTime, 3, 2) + ':' +
                Copy(Res.TransactionTime, 5, 2)
    else
      TxTime := Res.TransactionTime;

    // 3. Calculate Amounts using your helper
    Amt := Res.GetAmountValue(Res.TransactionAmount1)-pTipAmount;
    Tip := pTipAmount;

    Total := Amt+tip;

    // 4. Resolve Transaction Type Name (Example: '01' -> 'SALE')
    if Res.TransactionType = '01' then TxTypeName := 'SALE'
    else if Res.TransactionType = '05' then TxTypeName := 'REFUND'
    else if Res.TransactionType = '10' then TxTypeName := 'VOID/STORNO'
    else TxTypeName := Res.TransactionType; // Fallback

    // --- Build the Slip ---
    Slip.Add('Transaction :');
    Slip.Add('------------------------------');

    // Merchant Data: Usually you pull this from DB/Config, using Res.CompanyName as fallback
//    Slip.Add('Ros Demo');
//    Slip.Add('Mlinska ulica 32');
//    Slip.Add('1000 Ljubljana');
//    Slip.Add('------------------------------');

    // Transaction Info
    Slip.Add(TxDate + ' ' + TxTime);

    // Card info (e.g., "Mastercard **** **** **** 2021")
    // Res.AcquirerName often holds the card brand in some protocols, or EMV_APN
    Slip.Add(Res.CompanyName);
    Slip.Add(Res.AcquirerName + ' ' + Res.CardNumber);

    // Amounts
    Slip.Add(Format('Amount:          EUR %0.2f', [Amt]));
    if  pTipAmount<>0 then Begin
      Slip.Add(Format('Tip Amount:      EUR %0.2f', [Tip]));
      Slip.Add(Format('Total Amount:    EUR %0.2f', [Total]));
    End;

    // Details
    Slip.Add(' ');
    Slip.Add('Type:            ' + TxTypeName);
    Slip.Add(' ');
    Slip.Add('Transaction details:');

    // If TextResponse is empty, fallback to 'CLEARED' or DisplayMessage
    if Res.TextResponse <> '' then
      Slip.Add('Status:          ' + Res.TextResponse)
    else
      Slip.Add('Status:          CLEARED');

    Slip.Add(Format('Authorization code:(%s) - %s', [Res.ResponseCode, Res.AuthorizationCode]));
    Slip.Add('ARQC:            ' + Res.EMV_AC);
    Slip.Add('AID:             ' + Res.EMV_DF_AID);

    // You can determine Contactless via CardDataSource or EMV tags (e.g. 'CTLS')
    if (Res.CardDataSource = 'C') or (Res.CardDataSource = 'CTLS') then
      Slip.Add('Contactless');

//    Slip.Add('Card expiry date:    ' + Res.ExpirationDate);
    Slip.Add('Terminal ID:     ' + Res.TIDNumber);
    Slip.Add('MID:             ' + Res.MIDNumber);

    // Reference is usually SequentialNumber or RRN
    Slip.Add('Reference:       ' + Res.SequentialNumber);
    Slip.Add('Št.potrdila:     ' + Res.TransactionNumber);
    Slip.Add(Res.AcquirerName);
    Slip.Add('------------------------------');
    // Finally, assign the perfectly formatted string to your result data
    Result := Slip.Text;

  finally
    Slip.Free;
  end;
end;

procedure TEcrPaymentThread.DoComplete;
begin
  if Assigned(FOnComplete) then
    FOnComplete(FResultData.Success, FResultData);
end;

procedure TEcrPaymentThread.SendCancel;
begin
  TInterlocked.Increment(FCancelRequestCount);
end;

function TEcrPaymentThread.OnCheckCancelEvent(Sender: TObject): Integer;
begin
  Result := FCancelRequestCount;
end;

procedure TEcrPaymentThread.ForceDisconnect;
begin
  if Assigned(FTransport) and FTransport.Connected then
  begin
    try
      FTransport.Disconnect;
    except
      // Ignore disconnect errors
    end;
  end;
end;

procedure TEcrPaymentThread.Execute;
var
  FEcr: TEcrProtocol;
  Res: TEcrResponse;
begin
  FCanCancel := True;
  FResultData.Success := False;
  FResultData.ErrorMsg := '';
  FResultData.SlipData := '';
  FResultData.OutputAmount := 0;
  FResultData.TipAmount := 0;

  try
    FTransport := TTcpTransport.Create(FHost, FPort);
    FEcr := TEcrProtocol.Create(FTransport);
    try
//      FEcr.Init; 22.09.2026 damo ven ker se vedno incializira terminal
      FEcr.TerminalID := AnsiString(FTerminalID);
      FEcr.SourceID := AnsiString(FSourceID);
      FEcr.CashierID := AnsiString(FCashierID);
      FEcr.PrinterFlag := AnsiChar(FPrintFlag);
      FEcr.RRNreferenca := FReference;
      FEcr.OnDisplayMessage := OnEcrDisplayMessage;
      FEcr.OnCheckCancel := OnCheckCancelEvent;

      FTransport.Connect;

      case FTransType of
        ettInit:          Res := FEcr.Init;
        ettSale:          Res := FEcr.Sale(FAmount, AnsiString(FReference));
        ettPreAuth:       Res := FEcr.PreAuthorization(FAmount, AnsiString(FReference));
        ettPreAuthCompl:  Res := FEcr.PreAuthCompletion(FAmount, AnsiString(FReference));
        ettVoidAuth:      Res := FEcr.VoidPreAuth(FAmount, AnsiString(FReference));
        ettRefund:        Res := FEcr.Refund(FAmount, AnsiString(FReference));
        ettBalance:       Res := FEcr.BalanceInquiry;
        ettVoid:          Res := FEcr.VoidTransaction(FAmount, AnsiString(FReference));
        ettCancelPrev:    Res := FEcr.CancelPrevious;
        ettSettlement:    Res := FEcr.Settlement;
        ettPrintData:     Res := FEcr.PrintData(AnsiString(FReference));
      else
        raise Exception.Create('Unsupported transaction type');
      end;

      if Assigned(Res) then
      begin
        try
          FResultData.Success := Res.Success;
          FResultData.ResponseCode := Res.ResponseCode;
          FResultData.DisplayMessage := Res.DisplayMessage;
          if Res.Success then
          begin
            FResultData.OutputAmount := FEcr.GetTransactionAmount(Res.TransactionAmount1);
            FResultData.TipAmount := FEcr.GetTransactionAmount(Res.TransactionAmount2);
            FResultData.PosResponse := TEcrResponse.Create;
            FResultData.PosResponse.TransactionNumber := res.TransactionNumber;
            FResultData.PosResponse.CardDataSource := res.CardDataSource;
            FResultData.PosResponse.CardNumber := res.CardNumber;
            FResultData.PosResponse.CompanyName := res.CompanyName;
            FResultData.PosResponse.RRN := res.RRN;
            FResultData.PosResponse.ResponseCode := res.ResponseCode;

            FResultData.PosResponse.ResponseCode := res.ResponseCode;
            if (FResultData.TipAmount = 0.0) and ((FResultData.OutputAmount - FAmount)>0.02)  then
              FResultData.TipAmount := FResultData.OutputAmount - FAmount;
            if Res.FormattedTextToPrint<>'' then
              FResultData.SlipData := Res.FormattedTextToPrint
            else Begin
               FResultData.SlipData := CreateSlipData(res,FResultData.TipAmount);
            End;

          end
          else
          begin
            FResultData.ErrorMsg := Res.TextResponse;
            if FResultData.ErrorMsg = '' then
              FResultData.ErrorMsg := Res.DisplayMessage;
          end;
        finally
          Res.Free;
        end;
      end
      else
      begin
        FResultData.Success := False;
        FResultData.ErrorMsg := 'No response from terminal';
      end;

    finally
      FEcr.Free;
    end;

  except
    on E: Exception do
    begin
      FResultData.Success := False;
      FResultData.ErrorMsg := E.Message;
    end;
  end;

  if Assigned(FTransport) and FTransport.Connected then
  begin
    try
      FTransport.Disconnect;
    except
      // Ignore disconnect errors
    end;
  end;

  Synchronize(DoComplete);
end;

{ TEcrPaymentController }

constructor TEcrPaymentController.Create(
  const AHost: string; APort: Integer;
  const ATerminalID: string; const ASourceID: string; const ACashierID: string;
  const APrintFlag: Char
);
begin
  FHost := AHost;
  FPort := APort;
  FTerminalID := ATerminalID;
  FSourceID := ASourceID;
  FCashierID := ACashierID;
  FPrintFlag := APrintFlag;
  FLock := TCriticalSection.Create;
  FActiveThread := nil;
end;

destructor TEcrPaymentController.Destroy;
begin
  CancelTransaction;
  FLock.Acquire;
  try
    if Assigned(FActiveThread) then
    begin
      FActiveThread.WaitFor;
      FreeAndNil(FActiveThread);
    end;
  finally
    FLock.Release;
  end;
  FLock.Free;
  inherited;
end;

procedure TEcrPaymentController.StartPayment(ATransType: TEcrTransType; AAmount: Currency; const ARef: string);
begin
  FLock.Acquire;
  try
    if Assigned(FActiveThread) then
    begin
      if FActiveThread.Finished then
        FreeAndNil(FActiveThread)
      else
        raise Exception.Create('Another payment transaction is already active.');
    end;

    FActiveThread := TEcrPaymentThread.Create(
      FHost, FPort, ATransType, AAmount, ARef,
      FTerminalID, FSourceID, FCashierID, FPrintFlag,
      FOnStatusUpdate, FOnComplete
    );
    FActiveThread.Start;
  finally
    FLock.Release;
  end;
end;

procedure TEcrPaymentController.CancelTransaction;
begin
  FLock.Acquire;
  try
    if Assigned(FActiveThread) then
      FActiveThread.SendCancel;
  finally
    FLock.Release;
  end;
end;

procedure TEcrPaymentController.ForceDisconnect;
begin
  FLock.Acquire;
  try
    if Assigned(FActiveThread) then
      FActiveThread.ForceDisconnect;
  finally
    FLock.Release;
  end;
end;

function TEcrPaymentController.IsActive: Boolean;
begin
  FLock.Acquire;
  try
    Result := Assigned(FActiveThread) and not FActiveThread.Finished;
  finally
    FLock.Release;
  end;
end;

end.
