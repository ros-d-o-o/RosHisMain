unit webtabunit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRWebControls, QuickRpt, QRCtrls,
  Vcl.ExtCtrls;

type
  TWebTabrep = class(TForm)
    QuickRep1: TQuickRep;
    TitleBand1: TQRBand;
    QRWebLabel1: TQRWebLabel;
    tabb1: TQRWebButton;
    tabb2: TQRWebButton;
    tabb3: TQRWebButton;
    tabb4: TQRWebButton;
    tabframe: TQRReportFrame;
    QRWebTabs1: TQRWebTabs;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  WebTabrep: TWebTabrep;

implementation

{$R *.dfm}

end.
