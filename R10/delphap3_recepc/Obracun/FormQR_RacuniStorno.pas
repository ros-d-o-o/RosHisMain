unit FormQR_RacuniStorno;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_RacuniStorno = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    SobaGosta: TQRDBText;
    QRDBText3: TQRDBText;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRDBText1: TQRDBText;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRExpr1: TQRExpr;
    QRLabel7: TQRLabel;
    QRDBText7: TQRDBText;
    QRMemo1: TQRMemo;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    sqlRacuniStorno: TFDQuery;
    sqlRacuniStornoOpis_vrsta: TStringField;
    sqlRacuniStornoOPOMBA: TStringField;
    sqlRacuniStornoRACUN_ID: TFloatField;
    sqlRacuniStornoRACUN_ZAP: TFloatField;
    sqlRacuniStornoDOKUMENT_ID: TStringField;
    sqlRacuniStornoHOTEL_PROST: TFloatField;
    sqlRacuniStornoIME_GOSTA: TStringField;
    sqlRacuniStornoPRIJAVA_ID: TFloatField;
    sqlRacuniStornoDATUM: TDateTimeField;
    sqlRacuniStornoZNESEK_RACUNA: TFloatField;
    sqlRacuniStornoOpis_zapored: TStringField;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel8: TQRLabel;
    QRDBText6: TQRDBText;
    sqlRacuniStornoStevilkaSobe: TIntegerField;
    QRLabel3: TQRLabel;
    sqlRacuniStornoNAZIV: TStringField;
    QRDBText8: TQRDBText;
    QRLabel6: TQRLabel;
    sqlRacuniStornoTIP_PLACILO_ID: TFloatField;
    sqlRacuniStornoRac_dob: TStringField;
    QRDBText9: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure sqlRacuniStornoCalcFields(DataSet: TDataSet);
  private

  public

  end;

var
  QR_RacuniStorno: TQR_RacuniStorno;

  procedure TiskajStorniraneRacune;


implementation

uses
  DataObracun, Global_params, UnitKonvertSQL;


{$R *.DFM}

procedure TiskajStorniraneRacune;
begin
  with dmObracun,QR_RacuniStorno do begin
    sqlRacuniStorno.Close;
    sqlRacuniStorno.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRacuniStorno.SQL.Text);
    sqlRacuniStorno.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlRacuniStorno.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlRacuniStorno.ParamByName('DatumDo').AsDateTime := DatumDo;
    sqlRacuniStorno.Open;

    QRDBText4.Enabled := Dokument_id_prm;
    if Dokument_id_prm then
      QRLabel2.Left := 0;

    if OutputBin_Izp_prm <> 0 then
      QR_RacuniStorno.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_RacuniStorno.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmObracun do
    if (sqlRacuniStorno['OPOMBA']<>'') AND (sqlRacuniStorno['OPOMBA']<>Null) then begin
      DetailBand1.Height := 36;
      QRMemo1.Lines.Text := sqlRacuniStorno['OPOMBA'];
    end
    else begin
      QRMemo1.Lines.Text := '';
      DetailBand1.Height := 26;
    end;
end;

procedure TQR_RacuniStorno.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_RacuniStorno.sqlRacuniStornoCalcFields(DataSet: TDataSet);
begin
  with dmObracun do begin
    case sqlRacuniStornoRACUN_ZAP.AsInteger of
      0 :  sqlRacuniStorno['Opis_zapored'] := Koncni_str
      else sqlRacuniStorno['Opis_zapored'] := IntToStr(sqlRacuniStorno['RACUN_ZAP']) + Vmesni_str;
    end;

    case sqlRacuniStornoHOTEL_PROST.AsInteger of
      0 : sqlRacuniStorno['Opis_vrsta'] := Hotelski_str;
      1 : sqlRacuniStorno['Opis_vrsta'] := Prosti_str;
      2 : sqlRacuniStorno['Opis_vrsta'] := Zunanji_str;
    end;

    if sqlRacuniStornoPRIJAVA_ID.AsInteger <> 0 then
      sqlRacuniStorno['StevilkaSobe'] := StevilkaSobeGosta(sqlRacuniStorno['PRIJAVA_ID']);

    if sqlRacuniStornoTIP_PLACILO_ID.AsInteger = 1 then
      sqlRacuniStorno['Rac_dob'] := AnsiLowerCase(Dobavnica_str)
    else
      sqlRacuniStorno['Rac_dob'] := AnsiLowerCase(Racun_str);
  end;
end;

end.
