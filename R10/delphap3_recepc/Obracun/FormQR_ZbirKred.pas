unit FormQR_ZbirKred;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Qrctrls, quickrpt, ExtCtrls, QRPRNTR, qrexpr, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQRZbirKred = class(TForm)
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
    SkupN_znes: TQRExpr;
    SubDetail_SeznemPlacil: TQRSubDetail;
    StevilkaPlac: TQRDBText;
    Partner: TQRDBText;
    B_Znesek: TQRDBText;
    N_Znesek: TQRDBText;
    QRDBText1: TQRDBText;
    sqlRacuni_placila: TFDQuery;
    sqlRacuni_placilaSTEVILKA: TStringField;
    sqlRacuni_placilaNAZIV: TStringField;
    sqlRacuni_placilaDATUM_PLAC: TDateTimeField;
    sqlRacuni_placilaZNESEK: TFloatField;
    sqlRacuni_placilaNETO_ZNESEK: TFloatField;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape3: TQRShape;
    DetailPlacil: TQRBand;
    NazivPlac_seznam: TQRDBText;
    sqlRacuni_placilaRACUN_ID: TFloatField;
    sqlRacuni_placilaRACUN_ZAP: TFloatField;
    sqlRacuni_placilaPROVIZIJA: TFloatField;
    sqlRacuni_placilaOpis_zapored: TStringField;
    sqlRacuni_placilaZn_proviz: TFloatField;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    sqlRacuni_placilaImeGosta: TStringField;
    sqlRacuni_placilaSobaGosta: TIntegerField;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel15: TQRLabel;
    SkupZn_prov: TQRExpr;
    QRBand1: TQRBand;
    SkupajBruto: TQRLabel;
    SkupajNeto: TQRLabel;
    SkupajProvizija: TQRLabel;
    QRLabel16: TQRLabel;
    sqlRacuni_placilaDOKUMENT_ID: TStringField;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure DatumUraOdPrint(sender: TObject; var Value: String);
    procedure DatumUraDoPrint(sender: TObject; var Value: String);
    procedure NazivPlac_seznamPrint(sender: TObject; var Value: String);
    procedure DetailPlacilBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure sqlRacuni_placilaCalcFields(DataSet: TDataSet);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupB_znesPrint(sender: TObject; var Value: String);
    procedure SkupZn_provPrint(sender: TObject; var Value: String);
    procedure SkupN_znesPrint(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
    ID_oper : byte;
    Skup_B,Skup_N,Skup_P : Double;
  public
    { Public declarations }
  end;

var
  QRZbirKred: TQRZbirKred;

  procedure TiskajZbirnikKreditirjev(ID : byte);

implementation

uses
  DataObracun, DataSQL, Global_params;

{$R *.DFM}

procedure TiskajZbirnikKreditirjev(ID : byte);
begin
  with QRZbirKred,dmObracun do begin
    ID_oper := ID;

    tblTip_placil.Close;
    tblTip_placil.Open;

    sqlRacuni_placila.Close;
    if ID_oper = 1 then begin
      sqlRacuni_placila.ParamByName('ODOBRAT').AsInteger := TekociObrat;
      sqlRacuni_placila.ParamByName('DOOBRAT').AsInteger := TekociObrat;
    end
    else begin
      sqlRacuni_placila.ParamByName('ODOBRAT').AsInteger := 1;
      sqlRacuni_placila.ParamByName('DOOBRAT').AsInteger := 999999999;
    end;
    sqlRacuni_placila.ParamByName('DATUMOD').AsDateTime := DatumOd;
    sqlRacuni_placila.ParamByName('DATUMDO').AsDateTime:= DatumDo;
    sqlRacuni_placila.Prepare;
    sqlRacuni_placila.Open;

    Skup_B := 0;
    Skup_N := 0;
    Skup_P := 0;

    if Dokument_id_prm AND (Recepcija_prm='PALACE') then begin
      QRDBText2.DataField := 'DOKUMENT_ID';
      QRDBText3.Enabled := false;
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


procedure TQRZbirKred.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if ID_oper = 1 then
      Value := NazivObrata(TekociObrat)
    else
      Value := NazivObrata(OceObrat);
end;

procedure TQRZbirKred.DatumUraOdPrint(sender: TObject; var Value: String);
begin
  with dmObracun do
    Value := DateTimeToStr(DatumOd);
end;

procedure TQRZbirKred.DatumUraDoPrint(sender: TObject; var Value: String);
begin
  with dmObracun do
    Value := DateTimeToStr(DatumDo);
end;

procedure TQRZbirKred.NazivPlac_seznamPrint(sender: TObject;
  var Value: String);
begin
  Value := AnsiUpperCase(Value);
end;

procedure TQRZbirKred.DetailPlacilBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmObracun do
    if ( (tblTip_placilMETODA.AsInteger in [3,7]) OR
         ((Recepcija_prm='HIT') AND (tblTip_placilZAVEZANEC.AsInteger = 1)) ) AND
       ( tblTip_placilTIP_PARTNER.AsInteger <> TipKreditor_prm ) then begin
    {if (tblTip_placil['METODA'] = 3) OR
       (tblTip_placil['METODA'] = 7) OR
       ((Recepcija_prm='HIT') AND (tblTip_placil['ZAVEZANEC'] = 1)) then begin}
      if not (sqlRacuni_placila.Eof AND sqlRacuni_placila.Bof) then begin
        PrintBand := true;
        SubDetail_SeznemPlacil.Enabled := true;
        SkupajSpiska.Enabled := true;
        SkupB_znes.Reset;
        SkupN_znes.Reset;
        SkupZn_prov.Reset;
      end
      else begin
        PrintBand := false;
        SubDetail_SeznemPlacil.Enabled := false;
        SkupajSpiska.Enabled := false;
      end;

    end
    else begin
      PrintBand := false;
      SubDetail_SeznemPlacil.Enabled := false;
      SkupajSpiska.Enabled := false;
    end;
end;

procedure TQRZbirKred.sqlRacuni_placilaCalcFields(DataSet: TDataSet);
var
  Prijava,Gost : Integer;
begin
  case sqlRacuni_placilaRACUN_ZAP.AsInteger of
    0 :  sqlRacuni_placila['Opis_zapored'] := Koncni_str
    else sqlRacuni_placila['Opis_zapored'] := IntToStr(sqlRacuni_placila['RACUN_ZAP']) + Vmesni_str;
  end;

  sqlRacuni_placilaZn_proviz.AsFloat := sqlRacuni_placilaZNESEK.AsFloat -
                                        sqlRacuni_placilaNETO_ZNESEK.AsFloat;

  sqlRacuni_placila['ImeGosta'] := '';
  sqlRacuni_placila['SobaGosta'] := 0;

  try
    dmSQL.Query('select PRIJAVA_ID,GOST_ID from RACUNI '+
                 'where RACUN_ID='+IntToStr(sqlRacuni_placilaRACUN_ID.AsInteger)+
                  ' AND RACUN_ZAP='+IntToStr(sqlRacuni_placilaRACUN_ZAP.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Prijava := dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
      Gost    := dmSQL.SQL.FieldByName('GOST_ID').AsInteger;
      sqlRacuni_placila['ImeGosta'] := NazivGosta(Gost);
      sqlRacuni_placila['SobaGosta'] := StevilkaSobeGosta(Prijava);
    end;
  except
  end;
end;

procedure TQRZbirKred.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  SkupajBruto.Caption := FormatFloat('###,###,##0.00',Skup_B);
  SkupajNeto.Caption := FormatFloat('###,###,##0.00',Skup_N);
  SkupajProvizija.Caption := FormatFloat('###,###,##0.00',Skup_P);
end;

procedure TQRZbirKred.SkupB_znesPrint(sender: TObject; var Value: String);
begin
  if SkupB_znes.Value.Kind <> resError then
    Skup_B := Skup_B + SkupB_znes.Value.dblResult;
end;

procedure TQRZbirKred.SkupZn_provPrint(sender: TObject; var Value: String);
begin
  if SkupZn_prov.Value.Kind <> resError then
    Skup_P := Skup_P + SkupZn_prov.Value.dblResult;
end;

procedure TQRZbirKred.SkupN_znesPrint(sender: TObject; var Value: String);
begin
  if SkupN_znes.Value.Kind <> resError then
    Skup_N := Skup_N + SkupN_znes.Value.dblResult;
end;

procedure TQRZbirKred.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  Skup_B := 0;
  Skup_N := 0;
  Skup_P := 0;
end;

end.
