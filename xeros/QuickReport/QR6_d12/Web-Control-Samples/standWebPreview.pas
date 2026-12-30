unit standWebPreview;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRWebControls, QRCtrls, QuickRpt, Vcl.ExtCtrls, qrpctrls;

type
  TstandPrevFrm = class(TForm)
    QuickRep1: TQuickRep;
    TitleBand1: TQRBand;
    repFrame1: TQRReportFrame;
    QRWebButton1: TQRWebButton;
    nextButton: TQRWebButton;
    prevButton: TQRWebButton;
    lastButton: TQRWebButton;
    firstButton: TQRWebButton;
    QRWebButton7: TQRWebButton;
    ZoomButton: TQRWebButton;
    splitterA: TQRWebSplitter;
    Bannerlabel: TQRWebLabel;
    msgLabel: TQRWebLabel;
    pagelabel: TQRWebLabel;
    zoomInput: TQRWebInput;
    spl0: TQRWebSplitter;
    searchInput: TQRWebInput;
    searchMsg: TQRWebLabel;
    wwordCB: TQRWebCheckBox;
    QRWebFinder1: TQRWebFinder;
    srchButton: TQRWebButton;
    srchNext: TQRWebButton;
    QRWebImage1: TQRWebImage;
    pageBut: TQRWebButton;
    pageInp: TQRWebInput;
    QRWebPageSelect1: TQRWebPageSelect;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  standPrevFrm: TstandPrevFrm;

implementation

{$R *.dfm}

end.
