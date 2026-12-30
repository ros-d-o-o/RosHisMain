unit QRWebPreviewAu;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QuickRpt, QRWebControls, Vcl.ExtCtrls,
  QRCtrls, qrpctrls;

type
  TWebPreviewfrmA = class(TForm)
    QuickRep1: TQuickRep;
    TitleBand1: TQRBand;
    repFrame: TQRReportFrame;
    indexFrame: TQRReportFrame;
    indexCountry: TQRWebButton;
    splitH: TQRWebSplitter;
    msglabel: TQRWebLabel;
    custIndButton: TQRWebButton;
    QRWebLabel1: TQRWebLabel;
    QRWebIndex1: TQRWebIndex;
    QRWebIndex2: TQRWebIndex;
    QRWebLabel2: TQRWebLabel;
    QRWebLabel3: TQRWebLabel;
    QRWebLabel4: TQRWebLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  WebPreviewfrmA: TWebPreviewfrmA;

implementation

{$R *.dfm}

end.
