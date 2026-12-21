unit FormQR_Prostor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQR_Prostor = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel4: TQRLabel;
    sqlProstor: TFDQuery;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    Detail: TQRBand;
    QRDBText10: TQRDBText;
    QRDBText1: TQRDBText;
    sqlProstorPROSTOR_ID: TFloatField;
    sqlProstorTIP_PROSTOR_ID: TFloatField;
    sqlProstorNADSTROPJE: TFloatField;
    sqlProstorOPIS_LEGE: TStringField;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    sqlProstorOPREMA: TStringField;
    QRDBText4: TQRDBText;
    QRLabel6: TQRLabel;
    QRDBText5: TQRDBText;
    sqlProstorTIP_PROSTORA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_Prostor: TQR_Prostor;

  procedure TiskajProstor;

implementation

uses
  Global_params, FormQR_ProdKanal, DataZased;

{$R *.DFM}


procedure TiskajProstor;
begin
  with QR_Prostor, dmZased do begin
    sqlProstor.ParamByName('OBRAT').AsInteger := TekociObrat;
    sqlProstor.Close;
    sqlProstor.Open;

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
