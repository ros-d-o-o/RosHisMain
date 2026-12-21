unit FormQR_StatGosta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQR_StatGosta = class(TForm)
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
    sqlStatGosta: TFDQuery;
    QRDBText10: TQRDBText;
    QRDBText1: TQRDBText;
    sqlStatGostaSTATUS_GOSTA_ID: TStringField;
    sqlStatGostaNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_StatGosta: TQR_StatGosta;

  procedure TiskajStatGosta;

implementation

uses
  Global_params;

{$R *.DFM}


procedure TiskajStatGosta;
begin
  with QR_StatGosta do begin
    sqlStatGosta.Close;
    sqlStatGosta.Open;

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
