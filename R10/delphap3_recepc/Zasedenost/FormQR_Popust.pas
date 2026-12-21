unit FormQR_Popust;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQR_Popust = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    sqlPopust: TFDQuery;
    QRDBText10: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    sqlPopustPOPUST_ID: TFloatField;
    sqlPopustNAZIV: TStringField;
    sqlPopustODSTOTEK: TFloatField;
    sqlPopustZNESEK: TFloatField;
    sqlPopustSTATUS: TFloatField;
    sqlPopustVRSTA: TStringField;
    sqlPopustLETO_OD: TFloatField;
    sqlPopustLETO_DO: TFloatField;
    sqlPopustDODATNO_L: TStringField;
    sqlPopustOBRAT_ID: TFloatField;
    QRLabel1: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel3: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel6: TQRLabel;
    QRDBText5: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_Popust: TQR_Popust;

  procedure TiskajPopust;

implementation

uses
  Global_params;

{$R *.DFM}


procedure TiskajPopust;
begin
  with QR_popust do begin
    sqlPopust.Close;
    sqlPopust.Open;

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
