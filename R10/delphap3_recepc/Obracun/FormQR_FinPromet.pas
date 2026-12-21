{ QuickReport list template }

unit FormQR_FinPromet;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, DB, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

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
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Datum_odPrint(sender: TObject; var Value: String);
    procedure Datum_doPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    ID_oper : byte;
    OdObrata,DoObrata : LongInt;
  public
    { Public declarations }
  end;

var
  QR_FinPromet: TQR_FinPromet;

  procedure TiskajFinancniPromet(ID : byte);

implementation

uses
  DataObracun, UnitKonvertSQL, Global_params;

{$R *.DFM}

procedure TiskajFinancniPromet(ID : byte);
begin
  with QR_FinPromet,dmObracun do begin

    ID_oper := ID;

    if ID_oper = 3 then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := TekociObrat;
      DoObrata := TekociObrat;
    end;

    Prevedi_SQL(sqlFinPromet);

    sqlFinPromet.Close;

    if ID in [2,3] then
      sqlFinPromet.SQL.Text := KonvertSQL.Prevedi_SQL(
        'select SysDate as DATUM,SINT_PLACILA.TIP_PLACILO_ID,PLACILO.TIP_PLACILO, '+
        '       SUM(SINT_PLACILA.ZNESEK) as B_ZNESEK, '+
        '       SUM(SINT_PLACILA.NETO_ZNESEK) as N_ZNESEK '+
        'from SINT_PLACILA,PLACILO '+
        'where SINT_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID(+) and '+
        '      SINT_PLACILA.DATUM>=:DatumOd and '+
        '      SINT_PLACILA.DATUM<=:DatumDo and '+
        '      SINT_PLACILA.OBRAT_ID>=:ObratOd and '+
        '      SINT_PLACILA.OBRAT_ID<=:ObratDo '+
        'group by SINT_PLACILA.TIP_PLACILO_ID,PLACILO.TIP_PLACILO '+
        'order by SINT_PLACILA.TIP_PLACILO_ID ')
    else
      sqlFinPromet.SQL.Text := KonvertSQL.Prevedi_SQL(
        'select SINT_PLACILA.DATUM,SINT_PLACILA.TIP_PLACILO_ID,PLACILO.TIP_PLACILO, '+
        '       SUM(SINT_PLACILA.ZNESEK) as B_ZNESEK, '+
        '       SUM(SINT_PLACILA.NETO_ZNESEK) as N_ZNESEK '+
        'from SINT_PLACILA,PLACILO '+
        'where SINT_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID(+) and '+
        '      SINT_PLACILA.DATUM>=:DatumOd and '+
        '      SINT_PLACILA.DATUM<=:DatumDo and '+
        '      SINT_PLACILA.OBRAT_ID>=:ObratOd and '+
        '      SINT_PLACILA.OBRAT_ID<=:ObratDo '+
        'group by SINT_PLACILA.DATUM,SINT_PLACILA.TIP_PLACILO_ID,PLACILO.TIP_PLACILO '+
        'order by SINT_PLACILA.DATUM,SINT_PLACILA.TIP_PLACILO_ID ');

    sqlFinPromet.ParamByName('ObratOd').AsInteger := OdObrata;
    sqlFinPromet.ParamByName('ObratDo').AsInteger := DoObrata;
    sqlFinPromet.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlFinPromet.ParamByName('DatumDo').AsDateTime:= DatumDo;
    sqlFinPromet.Prepare;
    sqlFinPromet.Open;

    Group_datum.Enabled := ID=1;
    SkupajDatum.Enabled := ID=1;
    QRLabel1.Enabled := ID=1;

    if OutputBin_Izp_prm <> 0 then
      QR_FinPromet.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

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
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_FinPromet.Datum_doPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_FinPromet.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if ID_oper=3 then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

end.
