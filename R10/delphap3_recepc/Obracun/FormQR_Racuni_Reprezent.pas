unit FormQR_Racuni_Reprezent;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_Racuni_Reprezent = class(TQuickRep)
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
    QRDBText8: TQRDBText;
    QRLabel6: TQRLabel;
    sqlRacuniStornoTIP_PLACILO: TStringField;
    sqlRacuniStornoPARTNER_ID: TFloatField;
    sqlRacuniStornoNAZIV_PLACNIK: TStringField;
    sqlRacuniStornoNAZIV: TStringField;
    QRGroup1: TQRGroup;
    QRDBText10: TQRDBText;
    QRBand2: TQRBand;
    QRExpr2: TQRExpr;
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
  QR_Racuni_Reprezent: TQR_Racuni_Reprezent;

  procedure TiskajRacune_Reprezent;


implementation

uses
  DataObracun, Global_params, UnitKonvertSQL;


{$R *.DFM}

{ --- MSSQL
SELECT RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RACUNI.DOKUMENT_ID, RACUNI.HOTEL_PROST,
       CASE RACUNI.GOST_ID WHEN 0  THEN RACUNI.NAZIV_GOST  ELSE GOST.NAZIV END  as IME_GOSTA,
       RACUNI.PRIJAVA_ID,  CAST(ROUND(CAST(RACUNI.DATUM_RACUNA AS FLOAT),0,1) AS DATETIME)  as DATUM, RACUNI.ZNESEK_RACUNA,
       P.TIP_PLACILO, P.PARTNER_ID, P.NAZIV as NAZIV_PLACNIK,
       RACUNI.OPOMBA, OSEBJE.NAZIV
FROM   RACUNI  LEFT OUTER JOIN GOST ON RACUNI.GOST_ID=GOST.GOST_ID 
               LEFT OUTER JOIN OSEBJE ON RACUNI.OSEBA_ID=OSEBJE.OSEBA_ID,
     (select RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.RACUN_ZAP, PLACILO.TIP_PLACILO,
                RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV
      from   RACUNI_PLACILA  LEFT OUTER JOIN PARTNER ON RACUNI_PLACILA.PARTNER_ID=PARTNER.PARTNER_ID,
               PLACILO  
      WHERE  RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID
              and PLACILO.TIP_PARTNER = 5) P
WHERE
      RACUNI.STATUS in (1,2) AND
      RACUNI.RACUN_ID = P.RACUN_ID AND
      RACUNI.RACUN_ZAP = P.RACUN_ZAP AND
      RACUNI.OBRAT_ID = 686501 AND
      RACUNI.DATUM_RACUNA >= '01.03.2008' AND
      RACUNI.DATUM_RACUNA <= '01.04.2008'
ORDER BY P.TIP_PLACILO,RACUNI.DOKUMENT_ID

}

procedure TiskajRacune_Reprezent;
begin
  with dmObracun,QR_Racuni_Reprezent do begin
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
      QR_Racuni_Reprezent.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Racuni_Reprezent.DetailBand1BeforePrint(Sender: TQRCustomBand;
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

procedure TQR_Racuni_Reprezent.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_Racuni_Reprezent.sqlRacuniStornoCalcFields(DataSet: TDataSet);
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
  end;
end;

end.
