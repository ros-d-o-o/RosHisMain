unit FormQR_ProdKanal;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQR_ProdKanal = class(TForm)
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
    sqlProdKanal: TFDQuery;
    QRDBText10: TQRDBText;
    QRDBText1: TQRDBText;
    sqlProdKanalTIP_PK_ID: TFloatField;
    sqlProdKanalNAZIV: TStringField;
    sqlProdKanalNEAKTIVNO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_ProdKanal: TQR_ProdKanal;

  procedure TiskajProdKanal;

implementation

uses
  Global_params;

{$R *.DFM}


procedure TiskajProdKanal;
begin
  with QR_ProdKanal do begin
    sqlProdKanal.Close;
    sqlProdKanal.Open;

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
