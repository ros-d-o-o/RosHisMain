unit FormIzpisDnevni;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Quickrep, StdCtrls, ExtCtrls;

type
  TQRDnevniObracun = class(TForm)
    QuickReport: TQuickReport;
    Title: TQRBand;
    PageHeader: TQRBand;
    Detail: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRSysData1: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRGroup_stor: TQRGroup;
    NazivStoritve: TQRDBText;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Znesek: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    GlavaVrste: TQRBand;
    NogaVrste: TQRBand;
    SkupZnes_vrste: TQRDBCalc;
    NazivVrste: TQRDBText;
    SkupajZneski: TQRBand;
    SkupZnesek: TQRDBCalc;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    SkupKol_vrste: TQRDBCalc;
    Detail_plac: TQRBand;
    NazivPlacila: TQRDBText;
    ZnesekPlac: TQRDBText;
    GlavaPlacil: TQRBand;
    QRLabel8: TQRLabel;
    NogaPlacil: TQRBand;
    QRLabel9: TQRLabel;
    Skup_placila: TQRDBCalc;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRDnevniObracun: TQRDnevniObracun;

implementation

uses DataObracun, DataStoritve;

{$R *.DFM}

end.
