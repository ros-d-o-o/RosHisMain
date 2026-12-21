unit uEcrConsts;

interface

const
  // Control Characters (Page 6)
  STX = #$02;
  ETX = #$03;
  EOT = #$04;
  ACK = #$06;
  NAK = #$15;
  FS  = #$1C; // File Separator (ASCII 28)

  // Message IDs
  MSG_REQ_TRANSACTION  = '00';
  MSG_ANS_TRANSACTION  = '10';

type
  // Transaction Types (Page 15)
  TEcrTransType = (
    ettInit           = 00,
    ettSale           = 01,
    ettPreAuth        = 02,
    ettCashAdv        = 03,
    ettPreAuthCompl   = 04,
    ettRefund         = 05,
    ettOfflineSale    = 06,
    ettSaleCash       = 07,
    ettPayServices    = 08,
    ettBalance        = 09,
    ettVoid           = 10,
    ettCancelPrev     = 11,
    ettVoidAuth       = 12,
    ettSaleInstall    = 20,
    ettSettlement     = 30,
    ettPrintData      = 97
  );

  TPrinterFlag = (pfECR = 0, pfPOS = 1);
var
 CurrencyCode:string='978';

implementation

end.
