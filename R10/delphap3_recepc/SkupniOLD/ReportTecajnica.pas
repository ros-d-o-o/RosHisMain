unit ReportTecajnica;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ReportOsnova, Qrctrls, quickrpt, ExtCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQRtecajnica = class(TQROsnova)
    sqlTecajnica: TFDQuery;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    sqlTecajnicaTECAJNICA_ID: TFloatField;
    sqlTecajnicaVALUTA_ID: TFloatField;
    sqlTecajnicaEM: TFloatField;
    sqlTecajnicaNAK_TEC_EFE: TFloatField;
    sqlTecajnicaNAK_TEC_CEK: TFloatField;
    sqlTecajnicaSRE_TEC: TFloatField;
    sqlTecajnicaPRO_TEC_EFE: TFloatField;
    sqlTecajnicaPRO_TEC_CEK: TFloatField;
    QRDBText3: TQRDBText;
    QRLTECAJNICA: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel5: TQRLabel;
    QRDBText8: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape4: TQRShape;
    QRShape1: TQRShape;
    procedure QRDBText2Print(sender: TObject; var Value: String);
    procedure QRLTECAJNICAPrint(sender: TObject; var Value: String);
    procedure sqlTecajnicaBeforeOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRtecajnica: TQRtecajnica;

implementation

uses
  DataTecajnicaOsnova, DataValuteOsnova;

{$R *.DFM}

procedure TQRtecajnica.QRDBText2Print(sender: TObject; var Value: String);
begin
  inherited;
  try
    dmValuteOsnova.sqlNazivValute.Close;
    dmValuteOsnova.sqlNazivValute.params[0].AsInteger:=sqlTecajnicaVALUTA_ID.AsInteger;
    dmValuteOsnova.sqlNazivValute.Open;
    Value:=dmValuteOsnova.sqlNazivValuteOZNAKA.AsString;
  except
    Value:=sqlTecajnicaVALUTA_ID.AsString;
  end;

end;



procedure TQRtecajnica.QRLTECAJNICAPrint(sender: TObject;
  var Value: String);
begin
  inherited;
  if dmTecajnicaOsnova.tblTecajnicaTECAJNICABANKE.AsString = '' then
     Value:='Teèajnica številka  '+sqlTecajnicaTECAJNICA_ID.AsString
  else
     Value:='Teèajnica številka  '+sqlTecajnicaTECAJNICA_ID.AsString+
            '  Banèna oznaka/številka '+dmTecajnicaOsnova.tblTecajnicaTECAJNICABANKE.AsString;
end;

procedure TQRtecajnica.sqlTecajnicaBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  (dataset as TFDQuery).params[0].AsInteger:=dmTecajnicaOsnova.tblTecajnicaTECAJNICA_ID.AsInteger;
end;

end.
