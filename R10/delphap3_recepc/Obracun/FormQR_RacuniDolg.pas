unit FormQR_RacuniDolg;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_RacuniDolg = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRExpr1: TQRExpr;
    QRMemo1: TQRMemo;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    sqlRacuniDolg: TFDQuery;
    sqlRacuniDolgRACUN_ID: TFloatField;
    sqlRacuniDolgRACUN_ZAP: TFloatField;
    sqlRacuniDolgDOKUMENT_ID: TStringField;
    sqlRacuniDolgHOTEL_PROST: TFloatField;
    sqlRacuniDolgIME_GOSTA: TStringField;
    sqlRacuniDolgPROSTOR_ID: TFloatField;
    sqlRacuniDolgDATUM: TDateTimeField;
    sqlRacuniDolgZNESEK: TFloatField;
    sqlRacuniDolgOPOMBA: TStringField;
    sqlRacuniDolgNAZIV: TStringField;
    sqlRacuniDolgOBRAT: TStringField;
    sqlRacuniDolgOpis_vrsta2: TStringField;
    sqlRacuniDolgOpis_zapored2: TStringField;
    sqlRacuniDolgOPIS: TStringField;
    sqlDolg: TFDQuery;
    sqlAll: TFDQuery;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRShape3: TQRShape;
    QRExpr2: TQRExpr;
    sqlRacuniDolgPARTNER: TStringField;
    QRGroup2: TQRGroup;
    QRBand3: TQRBand;
    QRExpr3: TQRExpr;
    QRDBText11: TQRDBText;
    QRShape4: TQRShape;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText6: TQRDBText;
    SobaGosta: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel10: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure sqlRacuniDolgCalcFields(DataSet: TDataSet);
  private

  public

  end;

var
  QR_RacuniDolg: TQR_RacuniDolg;

  procedure TiskajRacuneDolg(ID : byte);
  procedure IzvoziRacuneDolg(ID : byte);


implementation

uses
  DataObracun, Global_params, UnitKonvertSQL, UnitPrevod, AsciiStandard, 
  OdjavaGlob;


{$R *.DFM}

procedure TiskajRacuneDolg(ID : byte);
begin
  with dmObracun,QR_RacuniDolg do begin
    sqlRacuniDolg.Close;

    if ID=1 then begin
      sqlRacuniDolg.SQL.Text := sqlDolg.SQL.Text;
      Naslov.Caption := PrevedenTekst('STOP LISTA - RAÈUNI DOLG');
    end
    else begin
      sqlRacuniDolg.SQL.Text := sqlAll.SQL.Text;
      Naslov.Caption := PrevedenTekst('STOP LISTA DOLŽNIKOV');
    end;

    sqlRacuniDolg.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRacuniDolg.SQL.Text);
    sqlRacuniDolg.ParamByName('Tip_dolg').AsInteger := PlaciloDolg_prm;
    sqlRacuniDolg.ParamByName('P_ID').AsInteger := 0;
    sqlRacuniDolg.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlRacuniDolg.ParamByName('DatumDo').AsDateTime := DatumDo;
    sqlRacuniDolg.Open;

    QRDBText4.Enabled := Dokument_id_prm;

    if OutputBin_Izp_prm <> 0 then
      QR_RacuniDolg.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure IzvoziRacuneDolg(ID : byte);
var
  ImeDat,NaslovDat : string;
begin
  with dmObracun,QR_RacuniDolg do begin
    sqlRacuniDolg.Close;

    if ID=1 then begin
      sqlRacuniDolg.SQL.Text := sqlDolg.SQL.Text;
      NaslovDat := PrevedenTekst('STOP_LISTA_RACUNI_DOLG');
    end
    else begin
      sqlRacuniDolg.SQL.Text := sqlAll.SQL.Text;
      NaslovDat := PrevedenTekst('STOP_LISTA_DOLZNIKOV');
    end;

    sqlRacuniDolg.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRacuniDolg.SQL.Text);
    sqlRacuniDolg.ParamByName('Tip_dolg').AsInteger := PlaciloDolg_prm;
    sqlRacuniDolg.ParamByName('P_ID').AsInteger := 0;
    sqlRacuniDolg.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlRacuniDolg.ParamByName('DatumDo').AsDateTime := DatumDo;
    sqlRacuniDolg.Open;

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, NaslovDat, ImeDat) then begin
        SaveToAscii(sqlRacuniDolg,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlRacuniDolg,PotGosti_prm+ NaslovDat+'.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

    sqlRacuniDolg.Close;
  end;
end;


procedure TQR_RacuniDolg.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmObracun do
    if (sqlRacuniDolg['OPOMBA']<>'') AND (sqlRacuniDolg['OPOMBA']<>Null) then begin
      DetailBand1.Height := 36;
      QRMemo1.Lines.Text := sqlRacuniDolg['OPOMBA'];
    end
    else begin
      QRMemo1.Lines.Text := '';
      DetailBand1.Height := 26;
    end;
end;

procedure TQR_RacuniDolg.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
//    Value := NazivObrata(TekociObrat);
    Value := sqlRacuniDolgOBRAT.AsString;
end;

procedure TQR_RacuniDolg.sqlRacuniDolgCalcFields(DataSet: TDataSet);
begin
  with dmObracun do begin
    case sqlRacuniDolgRACUN_ZAP.AsInteger of
      0 :  sqlRacuniDolg['Opis_zapored'] := Koncni_str
      else sqlRacuniDolg['Opis_zapored'] := IntToStr(sqlRacuniDolg['RACUN_ZAP']) + Vmesni_str;
    end;

    case sqlRacuniDolgHOTEL_PROST.AsInteger of
      0 : sqlRacuniDolg['Opis_vrsta'] := Hotelski_str;
      1 : sqlRacuniDolg['Opis_vrsta'] := Prosti_str;
      2 : sqlRacuniDolg['Opis_vrsta'] := Zunanji_str;
    end;

  end;
end;

end.
