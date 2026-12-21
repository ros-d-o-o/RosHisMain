unit uEcrPaymentDlgVcl;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  uEcrConsts, uEcrPaymentController;

type
  TfrmEcrPaymentVcl = class(TForm)
    pnlBackground: TPanel;
    lblTitle: TLabel;
    lblOpType: TLabel;
    lblAmount: TLabel;
    lblStatus: TLabel;
    lblInstructions: TLabel;
    btnCancel: TButton;
    pnlProgressTrack: TPanel;
    pnlProgressIndicator: TPanel;
    tmrProgress: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure tmrProgressTimer(Sender: TObject);
  private
    FController: TEcrPaymentController;
    FHost: string;
    FPort: Integer;
    FTransType: TEcrTransType;
    FAmount: Currency;
    FReference: string;
    FTerminalID: string;
    FSourceID: string;
    FCashierID: string;
    
    FResultData: TEcrPaymentResult;
    FIsCompleted: Boolean;
    FAnimDirection: Integer;
    FCancelTimeoutTicks: Integer;
    
    procedure OnStatusUpdate(const Msg: string; CanCancel: Boolean);
    procedure OnComplete(Success: Boolean; const ResultData: TEcrPaymentResult);
  public
    property Host: string write FHost;
    property Port: Integer write FPort;
    property TransType: TEcrTransType write FTransType;
    property Amount: Currency write FAmount;
    property Reference: string write FReference;
    property TerminalID: string write FTerminalID;
    property SourceID: string write FSourceID;
    property CashierID: string write FCashierID;
    
    property ResultData: TEcrPaymentResult read FResultData;
  end;

function ShowEcrPaymentVcl(
  AOwner: TComponent;
  const AHost: string;
  APort: Integer;
  ATransType: TEcrTransType;
  AAmount: Currency;
  const AReference: string;
  var AResult: TEcrPaymentResult;
  const ATerminalID: string = '00';
  const ASourceID: string = '00';
  const ACashierID: string = '00'
): Boolean;

implementation

{$R *.dfm}

function ShowEcrPaymentVcl(
  AOwner: TComponent;
  const AHost: string;
  APort: Integer;
  ATransType: TEcrTransType;
  AAmount: Currency;
  const AReference: string;
  var AResult: TEcrPaymentResult;
  const ATerminalID: string;
  const ASourceID: string;
  const ACashierID: string
): Boolean;
var
  Dlg: TfrmEcrPaymentVcl;
begin
  Dlg := TfrmEcrPaymentVcl.Create(AOwner);
  try
    Dlg.Host := AHost;
    Dlg.Port := APort;
    Dlg.TransType := ATransType;
    Dlg.Amount := AAmount;
    Dlg.Reference := AReference;
    Dlg.TerminalID := ATerminalID;
    Dlg.SourceID := ASourceID;
    Dlg.CashierID := ACashierID;
    
    Dlg.ShowModal;
    
    AResult := Dlg.ResultData;
    Result := AResult.Success;
  finally
    Dlg.Free;
  end;
end;

procedure TfrmEcrPaymentVcl.FormCreate(Sender: TObject);
begin
  FAnimDirection := 1;
  FIsCompleted := False;
  FillChar(FResultData, SizeOf(FResultData), 0);
  
  // Set default connection params (just in case)
  FTerminalID := '00';
  FSourceID := '00';
  FCashierID := '00';
  FCancelTimeoutTicks := -1;
  FAnimDirection := 1;
end;

procedure TfrmEcrPaymentVcl.FormDestroy(Sender: TObject);
begin
  if Assigned(FController) then
    FreeAndNil(FController);
end;

procedure TfrmEcrPaymentVcl.FormShow(Sender: TObject);
var
  OpName: string;
  PrintFlag:char;
begin
  // Set Operation Title
  case FTransType of
    ettInit:          OpName := 'TERMINAL INITIALIZATION';
    ettSale:          OpName := 'NAKUP';
    ettPreAuth:       OpName := 'PRE-AUTHORIZATION';
    ettPreAuthCompl:  OpName := 'PRE-AUTH NAKUP';
    ettVoidAuth:      OpName := 'STORNO PRE-AUTHORIZATION';
    ettRefund:        OpName := 'DOBROPIS';
    ettBalance:       OpName := 'BALANCE INQUIRY';
    ettVoid:          OpName := 'STORNO TRANSAKCIJE';
    ettCancelPrev:    OpName := 'STORNO ZADNJE';
    ettSettlement:    OpName := 'SETTLEMENT';
    ettPrintData:     OpName := 'PRINT DATA';
  else
    OpName := 'TRANSACTION';
  end;
  lblOpType.Caption := OpName;

  // Set Amount Label
  if FTransType in [ettSale, ettPreAuth, ettPreAuthCompl, ettVoidAuth, ettRefund, ettVoid] then
    lblAmount.Caption := Format('%0.2f EUR', [FAmount])
  else
    lblAmount.Caption := '---';

  lblStatus.Caption := 'Povezujem se na terminal...';
  tmrProgress.Enabled := True;
// 23.09.2026 èe hoèemo da se ne izpisuje listek na POS-u ga moramo izklopit PrintFlag='0'

// if EcrPay_print_prm then
//   PrintFlag='0'
// else
//   PrintFlag='1';

  // Instantiate Controller
//  FController := TEcrPaymentController.Create(FHost, FPort, FTerminalID, FSourceID, FCashierID,PrintFlag); // 23.06.2026
  FController := TEcrPaymentController.Create(FHost, FPort, FTerminalID, FSourceID, FCashierID);
  FController.OnStatusUpdate := OnStatusUpdate;
  FController.OnComplete := OnComplete;
  
  // Start execution
  try
    FController.StartPayment(FTransType, FAmount, FReference);
  except
    on E: Exception do
    begin
      FResultData.Success := False;
      FResultData.ErrorMsg := E.Message;
      OnComplete(False, FResultData);
    end;
  end;
end;

procedure TfrmEcrPaymentVcl.btnCancelClick(Sender: TObject);
begin
  if FIsCompleted then
  begin
    ModalResult := mrCancel;
    Exit;
  end;

  btnCancel.Caption := 'Prekinjam...';
  lblStatus.Caption := 'Zahteva za prekinitev...';
  
  // Start the 10-second fallback cancel timeout (100 ticks of 100ms)
  FCancelTimeoutTicks := 100;
  
  // Send cancel command to controller
  if Assigned(FController) then
    FController.CancelTransaction;
end;

procedure TfrmEcrPaymentVcl.OnStatusUpdate(const Msg: string; CanCancel: Boolean);
begin
  lblStatus.Caption := Msg;
  btnCancel.Enabled := CanCancel;
end;

procedure TfrmEcrPaymentVcl.OnComplete(Success: Boolean; const ResultData: TEcrPaymentResult);
begin
  FIsCompleted := True;
  FResultData := ResultData;
  tmrProgress.Enabled := False;
  
  if Success then
    ModalResult := mrOk
  else
  begin
    if ResultData.ErrorMsg <> '' then
      lblStatus.Caption := ResultData.ErrorMsg
    else
      lblStatus.Caption := 'Transakcija prekinjena';
    Application.ProcessMessages;
    Sleep(1500);
    ModalResult := mrCancel;
  end;
end;

procedure TfrmEcrPaymentVcl.tmrProgressTimer(Sender: TObject);
begin
  // Move progress indicator (marquee effect)
  pnlProgressIndicator.Left := pnlProgressIndicator.Left + FAnimDirection * 5;
  
  if pnlProgressIndicator.Left + pnlProgressIndicator.Width >= pnlProgressTrack.Width then
  begin
    pnlProgressIndicator.Left := pnlProgressTrack.Width - pnlProgressIndicator.Width;
    FAnimDirection := -1;
  end
  else if pnlProgressIndicator.Left <= 0 then
  begin
    pnlProgressIndicator.Left := 0;
    FAnimDirection := 1;
  end;

  // Fallback cancellation timer check
  if FCancelTimeoutTicks > 0 then
  begin
    Dec(FCancelTimeoutTicks);
    if FCancelTimeoutTicks = 0 then
    begin
      lblStatus.Caption := 'Prekinitev timeout. Prekinitev povezave...';
      if Assigned(FController) then
        FController.ForceDisconnect;
    end;
  end;
end;

end.
