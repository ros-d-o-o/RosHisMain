unit QRRTMtestunit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRWebControls, QRCtrls, QuickRpt,
  Vcl.ExtCtrls;

type
  TRTMTestrep = class(TForm)
    QuickRep1: TQuickRep;
    TitleBand1: TQRBand;
    QRReportFrame1: TQRReportFrame;
    QRWebLabel1: TQRWebLabel;
    QRWebButton1: TQRWebButton;
    Inp1: TQRWebInput;
    QRWebButton2: TQRWebButton;
    firstButton: TQRWebButton;
    lastButton: TQRWebButton;
    prevButton: TQRWebButton;
    nextButton: TQRWebButton;
    pagelabel: TQRWebLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  RTMTestrep: TRTMTestrep;

implementation

{$R *.dfm}

end.
