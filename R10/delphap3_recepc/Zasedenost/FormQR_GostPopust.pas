unit FormQR_GostPopust;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQR_GostPopust = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    sqlGostPopust: TFDQuery;
    QRDBText10: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    sqlGostPopustTIP_GOST_ID: TFloatField;
    sqlGostPopustPOPUST_ID: TFloatField;
    sqlGostPopustOBRAT_ID: TFloatField;
    sqlGostPopustODSTOTEK: TFloatField;
    sqlGostPopustGOST_NAZIV: TStringField;
    sqlGostPopustNAC_OBRACUN: TStringField;
    sqlGostPopustPOPUST_NAZIV: TStringField;
    sqlGostPopustODSTOTEK_OSNOVNI: TFloatField;
    sqlGostPopustODSTOTEK_TIPA: TFloatField;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel6: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_GostPopust: TQR_GostPopust;

  procedure TiskajGostPopust;

implementation

uses
  Global_params;

{$R *.DFM}


procedure TiskajGostPopust;
begin
  with QR_GostPopust do begin
    sqlGostPopust.Close;
    sqlGostPopust.Open;

    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;


end.
