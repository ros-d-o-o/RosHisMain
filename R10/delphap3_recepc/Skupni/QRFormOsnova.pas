unit QRFormOsnova;

// QuickReport Master/detail 
// - Connect a datasource to the QuickReport component
// - Connect a datasource to the DetailLink component
// - Make sure a master/detail relationship is set up between the two tables
// - Put QRDBText components on the bands

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls;

type
  TQRMDFormOsnova = class(TForm)
    QuickReport: TQuickRep;
    Title: TQRBand;
    PageHeader: TQRBand;
    Master: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRSysData1: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    DetailFooter: TQRBand;
    QRLabel5: TQRLabel;
    DetailLinkGroup: TQRDetailLink;
    QRLabel19: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRMDFormOsnova: TQRMDFormOsnova;

implementation

{$R *.DFM}

end.
