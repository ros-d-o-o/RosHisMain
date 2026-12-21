unit FormQR_ZbirKartic;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Qrctrls, quickrpt, ExtCtrls, QRPRNTR, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQRZbirKartic = class(TForm)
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
    sqlRacuni_placila: TFDQuery;
    sqlRacuni_placilaSTEVILKA: TStringField;
    sqlRacuni_placilaNAZIV: TStringField;
    sqlRacuni_placilaDATUM_PLAC: TDateTimeField;
    sqlRacuni_placilaZNESEK: TFloatField;
    sqlRacuni_placilaNETO_ZNESEK: TFloatField;
    QRLabel8: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape3: TQRShape;
    sqlRacuni_placilaRACUN_ID: TFloatField;
    sqlRacuni_placilaRACUN_ZAP: TFloatField;
    sqlRacuni_placilaPROVIZIJA: TFloatField;
    sqlRacuni_placilaOpis_zapored: TStringField;
    sqlRacuni_placilaZn_proviz: TFloatField;
    sqlRacuni_placilaImeGosta: TStringField;
    sqlRacuni_placilaSobaGosta: TIntegerField;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel15: TQRLabel;
    SkupZn_prov: TQRExpr;
    QRBand1: TQRBand;
    QRLabel16: TQRLabel;
    QRGroup1: TQRGroup;
    Partner: TQRDBText;
    DetailPlacil: TQRBand;
    StevilkaPlac: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText1: TQRDBText;
    B_Znesek: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    N_Znesek: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure DatumUraOdPrint(sender: TObject; var Value: String);
    procedure DatumUraDoPrint(sender: TObject; var Value: String);
    procedure sqlRacuni_placilaCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    ID_oper : byte;
    Skup_B,Skup_N,Skup_P : Double;
  public
    { Public declarations }
  end;

var
  QRZbirKartic: TQRZbirKartic;

  procedure TiskajZbirnikKreditnihKartic;

implementation

uses
  DataObracun, DataSQL, Global_params, UnitKonvertSQL;

{$R *.DFM}

procedure TiskajZbirnikKreditnihKartic;
begin
  with QRZbirKartic,dmObracun do begin
    ID_oper := 1;

    sqlRacuni_placila.Close;

    if OmejitevPlacil_KK_prm<>'' then
      sqlRacuni_placila.SQL.Text := KonvertSQL.Prevedi_SQL(
        'SELECT RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.RACUN_ZAP, '+
               'RACUNI_PLACILA.STEVILKA, PARTNER.NAZIV, RACUNI_PLACILA.DATUM_PLAC, '+
               'RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.NETO_ZNESEK, RACUNI_PLACILA.PROVIZIJA '+
        'FROM RACUNI_PLACILA, PLACILO, PARTNER '+
        'WHERE RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND '+
              'RACUNI_PLACILA.OBRAT_ID >= :OdObrat AND '+
              'RACUNI_PLACILA.OBRAT_ID <= :DoObrat AND '+
              'RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND '+
              'RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND '+
              'RACUNI_PLACILA.STATUS <> 0 AND '+
              'RACUNI_PLACILA.STATUS <> 3 AND '+
              'RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
              'RACUNI_PLACILA.TIP_PLACILO_ID in (' + OmejitevPlacil_KK_prm + ') '+
//              'PLACILO.TIP_PARTNER = :Tip_Kred '+
        'order by PARTNER.NAZIV,RACUNI_PLACILA.DATUM_PLAC,RACUNI_PLACILA.RACUN_ID ')
    else if OmejitevPlacilIztrzek_prm then
      sqlRacuni_placila.SQL.Text := KonvertSQL.Prevedi_SQL(
        'SELECT RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.RACUN_ZAP, '+
               'RACUNI_PLACILA.STEVILKA, PARTNER.NAZIV, RACUNI_PLACILA.DATUM_PLAC, '+
               'RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.NETO_ZNESEK, RACUNI_PLACILA.PROVIZIJA '+
        'FROM RACUNI_PLACILA, PLACILO, PARTNER '+
        'WHERE RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND '+
              'RACUNI_PLACILA.OBRAT_ID >= :OdObrat AND '+
              'RACUNI_PLACILA.OBRAT_ID <= :DoObrat AND '+
              'RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND '+
              'RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND '+
              'RACUNI_PLACILA.STATUS <> 0 AND '+
              'RACUNI_PLACILA.STATUS <> 3 AND '+
              'RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+
              'RACUNI_PLACILA.TIP_PLACILO_ID in (' + OmejitevPlacil_prm + ') AND '+
              'PLACILO.TIP_PARTNER = :Tip_Kred '+
        'order by PARTNER.NAZIV,RACUNI_PLACILA.DATUM_PLAC,RACUNI_PLACILA.RACUN_ID ');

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
    if OmejitevPlacil_KK_prm='' then
      sqlRacuni_placila.ParamByName('Tip_Kred').AsInteger := TipKreditor_prm;

    sqlRacuni_placila.Prepare;
    sqlRacuni_placila.Open;

    Skup_B := 0;
    Skup_N := 0;
    Skup_P := 0;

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


procedure TQRZbirKartic.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if ID_oper = 1 then
      Value := NazivObrata(TekociObrat)
    else
      Value := NazivObrata(OceObrat);
end;

procedure TQRZbirKartic.DatumUraOdPrint(sender: TObject; var Value: String);
begin
  with dmObracun do
    Value := DateTimeToStr(DatumOd);
end;

procedure TQRZbirKartic.DatumUraDoPrint(sender: TObject; var Value: String);
begin
  with dmObracun do
    Value := DateTimeToStr(DatumDo);
end;

procedure TQRZbirKartic.sqlRacuni_placilaCalcFields(DataSet: TDataSet);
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

end.
