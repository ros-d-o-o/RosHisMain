unit FormQR_ZbirWebPlacil;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Qrctrls, quickrpt, ExtCtrls, QRPRNTR, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQRZbirWebPlacil = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel3: TQRLabel;
    DatumUraOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumUraDo: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    SkupajSpiska: TQRBand;
    QRShape5: TQRShape;
    QRLabel7: TQRLabel;
    QRShape4: TQRShape;
    SkupB_znes: TQRExpr;
    sqlRacuni_placila: TFDQuery;
    QRLabel8: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape3: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel15: TQRLabel;
    QRBand1: TQRBand;
    QRLabel16: TQRLabel;
    QRGroup1: TQRGroup;
    Kartica: TQRDBText;
    DetailPlacil: TQRBand;
    StevilkaPlac: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    N_Znesek: TQRDBText;
    QRExpr1: TQRExpr;
    sqlRacuni_placilaREZERVACIJA_ID: TFloatField;
    sqlRacuni_placilaNAZIV_OSEBA: TStringField;
    sqlRacuni_placilaOBRAT_ID: TFloatField;
    sqlRacuni_placilaNAZIV: TStringField;
    sqlRacuni_placilaDATUM_ZAC: TDateTimeField;
    sqlRacuni_placilaDATUM_KON: TDateTimeField;
    sqlRacuni_placilaDATUM: TDateTimeField;
    sqlRacuni_placilaTIP_KARTICE: TStringField;
    sqlRacuni_placilaDEVIZNI_ZNESEK: TFloatField;
    sqlRacuni_placilaOZNAKA: TStringField;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    ChildBand1: TQRChildBand;
    QRDBText5: TQRDBText;
    QRDBText8: TQRDBText;
    sqlUnior: TFDQuery;
    sqlRacuni_placilaTRACK_ID: TStringField;
    sqlRacuni_placilaTRAN_ID: TStringField;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure DatumUraOdPrint(sender: TObject; var Value: String);
    procedure DatumUraDoPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    ID_oper : byte;
  public
    { Public declarations }
  end;

var
  QRZbirWebPlacil: TQRZbirWebPlacil;

  procedure TiskajZbirnikWebPlacil;
  procedure IzvoziZbirnikWebPlacil;

implementation

uses
  DataObracun, DataSQL, Global_params, AsciiStandard, OdjavaGlob;

{$R *.DFM}

procedure TiskajZbirnikWebPlacil;
begin
  with QRZbirWebPlacil,dmObracun do begin
    if VecObratov_prm then
      ID_oper := 2
    else
      ID_oper := 1;

    sqlRacuni_placila.Close;
    if Recepcija_prm='UNIOR' then
      sqlRacuni_placila.SQL.Text := sqlUnior.SQL.Text;

    DetailPlacil.HasChild := Recepcija_prm='UNIOR';

    if ID_oper = 1 then begin
      sqlRacuni_placila.ParamByName('OdObrat').AsInteger := TekociObrat;
      sqlRacuni_placila.ParamByName('DoObrat').AsInteger := TekociObrat;
    end
    else begin
      sqlRacuni_placila.ParamByName('OdObrat').AsInteger := 1;
      sqlRacuni_placila.ParamByName('DoObrat').AsInteger := 999999999;
    end;
    if Recepcija_prm='HIT' then
      sqlRacuni_placila.ParamByName('StatR').AsString := 'X'
    else
      sqlRacuni_placila.ParamByName('StatR').AsString := 'S';
    sqlRacuni_placila.ParamByName('OdDat').AsDateTime := DatumOd;
    sqlRacuni_placila.ParamByName('DoDat').AsDateTime := DatumDo;
    sqlRacuni_placila.Prepare;
    sqlRacuni_placila.Open;


    if Recepcija_prm='UNIOR' then begin
      QRGroup1.Expression := 'sqlRacuni_placila.OBRAT_ID';
      Kartica.DataField := 'NAZIV';
      QRLabel15.Caption := 'Tip kartice';
      QRDBText7.DataField := 'TIP_KARTICE';
    end;

    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      QuickReport.Preview;

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure IzvoziZbirnikWebPlacil;
var
  ImeDat : string;
begin
  with QRZbirWebPlacil,dmObracun do begin
    if VecObratov_prm then
      ID_oper := 2
    else
      ID_oper := 1;

    sqlRacuni_placila.Close;
    if Recepcija_prm='UNIOR' then
      sqlRacuni_placila.SQL.Text := sqlUnior.SQL.Text;

    if ID_oper = 1 then begin
      sqlRacuni_placila.ParamByName('OdObrat').AsInteger := TekociObrat;
      sqlRacuni_placila.ParamByName('DoObrat').AsInteger := TekociObrat;
    end
    else begin
      sqlRacuni_placila.ParamByName('OdObrat').AsInteger := 1;
      sqlRacuni_placila.ParamByName('DoObrat').AsInteger := 999999999;
    end;
    if Recepcija_prm='HIT' then
      sqlRacuni_placila.ParamByName('StatR').AsString := 'X'
    else
      sqlRacuni_placila.ParamByName('StatR').AsString := 'S';
    sqlRacuni_placila.ParamByName('OdDat').AsDateTime := DatumOd;
    sqlRacuni_placila.ParamByName('DoDat').AsDateTime := DatumDo;
    sqlRacuni_placila.Prepare;
    sqlRacuni_placila.Open;

    if Recepcija_prm='UNIOR' then begin
      sqlRacuni_placilaTRACK_ID.Visible := true;
      sqlRacuni_placilaTRAN_ID.Visible := true;
    end;

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'ZBIRNIK_WEB_PLACIL', ImeDat) then begin
        SaveToAscii(sqlRacuni_placila,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlRacuni_placila,PotGosti_prm+'ZBIRNIK_WEB_PLACIL.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

    sqlRacuni_placila.Close;
  end;
end;



procedure TQRZbirWebPlacil.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if ID_oper = 1 then
      Value := NazivObrata(TekociObrat)
    else
      Value := NazivObrata(OceObrat);
end;

procedure TQRZbirWebPlacil.DatumUraOdPrint(sender: TObject; var Value: String);
begin
  with dmObracun do
    Value := DateTimeToStr(DatumOd);
end;

procedure TQRZbirWebPlacil.DatumUraDoPrint(sender: TObject; var Value: String);
begin
  with dmObracun do
    Value := DateTimeToStr(DatumDo);
end;

end.
