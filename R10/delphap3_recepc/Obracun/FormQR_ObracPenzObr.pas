{ QuickReport list template }

unit FormQR_ObracPenzObr;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, DB, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_ObracPenzObr = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    Datum_od: TQRLabel;
    QRLabel12: TQRLabel;
    Datum_do: TQRLabel;
    sqlPenzObr: TFDQuery;
    QRBand1: TQRBand;
    QRShape3: TQRShape;
    QRLabel7: TQRLabel;
    sqlPenzObrCena: TFloatField;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText1: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel2: TQRLabel;
    Sk_stor: TQRExpr;
    QRDBText6: TQRDBText;
    sqlPenzObrSTORITEV_ID: TFloatField;
    sqlPenzObrNAZIV: TStringField;
    sqlPenzObrKOLICINA: TFloatField;
    sqlPenzObrZnesek: TFloatField;
    QRLabel6: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Datum_odPrint(sender: TObject; var Value: String);
    procedure Datum_doPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure sqlPenzObrCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    OdObrata,DoObrata : LongInt;
  public
    { Public declarations }
  end;

var
  QR_ObracPenzObr: TQR_ObracPenzObr;

  procedure TiskajObracunPenzionskihObrokov;

implementation

uses
  DataObracun, UnitKonvertSQL, StrFunc, AppGlob, Global_params, DataSQL, 
  DataStor_Cenik;

{$R *.DFM}

procedure TiskajObracunPenzionskihObrokov;
var
  Stavek : string;
begin
  with QR_ObracPenzObr,dmObracun do begin


    sqlPenzObr.Close;
    sqlPenzObr.SQL.Text := KonvertSQL.Prevedi_SQL(sqlPenzObr.SQL.Text);
    sqlPenzObr.ParamByName('OBRAT').AsInteger := TekociObrat;
    sqlPenzObr.ParamByName('DATUMOD').AsDateTime := DatumOd;
    sqlPenzObr.ParamByName('DATUMDO').AsDateTime:= DatumDo;

    sqlPenzObr.Prepare;
    sqlPenzObr.Open;

    if OutputBin_Izp_prm <> 0 then
      QR_ObracPenzObr.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_ObracPenzObr.Datum_odPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_ObracPenzObr.Datum_doPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_ObracPenzObr.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_ObracPenzObr.sqlPenzObrCalcFields(DataSet: TDataSet);
var
  Cena : Double;
  Valuta : integer;
  OK : boolean;
begin
  with dmObracun do
    dmsql.query('select CENIK_SESTAV_VR.CENA as CENA,CENIK_SESTAV_VR.VALUTA_ID '+
                'from CENIK_SESTAV_VR,CENIK_SEST '+
                'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
                 ' and CENIK_SEST.SES_CENIK_AI = (select MAX(CENIK_SEST.SES_CENIK_AI) '+
                                                 'from CENIK_SEST,CENIK '+
                                                 'where CENIK_SEST.VRSTA_STORITVE=2 '+
                                                  ' and CENIK_SEST.STORITEV_ID='+IntToStr(sqlPenzObrSTORITEV_ID.AsInteger) +
                                                  ' and CENIK.OBRAT_ID = '+IntToStr(TekociObrat) +
                                                  ' and CENIK.POGODBA_ID = '+IntToStr(IND_CENIK) +
                                                  ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Date)+
                                                  ' and CENIK.CENIK_AI = CENIK_SEST.CENIK_AI)','DBRECEPC');


  OK := false;
  Cena := 0;
  Valuta := 0;

  while (not dmsql.sql.EOF) AND (not OK) do begin

    Cena := dmsql.sql.FieldByName('CENA').AsFloat;
    Valuta := dmsql.sql.FieldByName('VALUTA_ID').AsInteger;

    if Valuta = VodilnaValuta_prm then
      OK := true;

    dmsql.SQL.next;
  end;

  if Valuta <> VodilnaValuta_prm then
    Cena := Tolarska_Cena(0, Cena, Valuta, Date);


  sqlPenzObr['Cena'] := Cena;
  sqlPenzObr['Znesek'] := sqlPenzObrKOLICINA.AsInteger * Cena;
end;

end.
