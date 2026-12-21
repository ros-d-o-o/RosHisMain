unit FormQR_TipProstor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQR_TipProstor = class(TForm)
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
    sqlTipProstor: TFDQuery;
    QRDBText10: TQRDBText;
    QRDBText1: TQRDBText;
    sqlTipProstorTIP_PROSTOR_ID: TFloatField;
    sqlTipProstorNAZIV: TStringField;
    sqlTipProstorST_LEZISC: TFloatField;
    QRLabel1: TQRLabel;
    QRDBText2: TQRDBText;
    sqlTipProstorST_POM_LEZISC: TFloatField;
    QRLabel3: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel5: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel6: TQRLabel;
    sqlTipProstorNAZIV_POTRD: TStringField;
    QRDBText5: TQRDBText;
    sqlTipProstorKATEGORIJA_ID: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_TipProstor: TQR_TipProstor;

  procedure TiskajTipProstor;

implementation

uses
  Global_params, FormQR_ProdKanal;

{$R *.DFM}


procedure TiskajTipProstor;
begin
  with QR_TipProstor do begin
    sqlTipProstor.Close;
    sqlTipProstor.Open;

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
