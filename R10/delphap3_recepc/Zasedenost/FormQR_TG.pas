unit FormQR_TG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQR_TipiGostov = class(TForm)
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
    sqlTG: TFDQuery;
    sqlTGTIP_GOST_ID: TFloatField;
    sqlTGNAZIV: TStringField;
    sqlTGNAC_OBR_STORITEV: TFloatField;
    sqlTGVRSTA_CENIK: TFloatField;
    sqlTGPREOBLACENJE: TFloatField;
    sqlTGMAXPOP_H: TFloatField;
    sqlTGMAXPOP_D: TFloatField;
    sqlTGMAXPOP_Z: TFloatField;
    sqlTGOPROSCEN: TStringField;
    sqlTGNEAKTIVNO: TStringField;
    QRDBText10: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_TipiGostov: TQR_TipiGostov;

  procedure TiskajTipiGostov;

implementation

uses
  Global_params;

{$R *.DFM}


procedure TiskajTipiGostov;
begin
  with QR_TipiGostov do begin
    sqlTG.Close;
    sqlTG.Open;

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
