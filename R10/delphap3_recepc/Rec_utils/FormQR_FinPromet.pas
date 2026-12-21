{ QuickReport list template }

unit FormQR_FinPromet;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Qrctrls, quickrpt, DB, ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TQR_FinPromet = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    Datum_od: TQRLabel;
    QRLabel12: TQRLabel;
    Datum_do: TQRLabel;
    sqlFinPromet: TFDQuery;
    sqlFinPrometDATUM: TDateTimeField;
    sqlFinPrometTIP_PLACILO_ID: TFloatField;
    sqlFinPrometTIP_PLACILO: TStringField;
    sqlFinPrometB_ZNESEK: TFloatField;
    sqlFinPrometN_ZNESEK: TFloatField;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    Group_datum: TQRGroup;
    SkupajDatum: TQRBand;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRDBText5: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLabel7: TQRLabel;
    procedure Datum_odPrint(sender: TObject; var Value: String);
    procedure Datum_doPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_FinPromet: TQR_FinPromet;

  procedure TiskajFinancniPromet;

implementation

uses
  DataRec_utils;

{$R *.DFM}

procedure TiskajFinancniPromet;
begin
  with QR_FinPromet,dmRec_utils do begin
    sqlFinPromet.Close;
    sqlFinPromet.ParamByName('OBRAT').AsInteger := TekociObrat;
    sqlFinPromet.ParamByName('DATUMOD').AsDateTime := DatumOd;
    sqlFinPromet.ParamByName('DATUMDO').AsDateTime:= DatumDo;
    sqlFinPromet.Prepare;
    sqlFinPromet.Open;

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_FinPromet.Datum_odPrint(sender: TObject;
  var Value: String);
begin
  with dmRec_utils do
    Value := DateToStr(DatumOd);
end;

procedure TQR_FinPromet.Datum_doPrint(sender: TObject;
  var Value: String);
begin
  with dmRec_utils do
    Value := DateToStr(DatumDo);
end;

procedure TQR_FinPromet.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmRec_utils do
    Value := NazivObrata(TekociObrat);
end;

end.
