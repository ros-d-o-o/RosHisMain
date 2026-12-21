unit FormQR_RacuniStorno_Vred;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_RacuniStorno_Vred = class(TQuickRep)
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
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRExpr1: TQRExpr;
    QRLabel7: TQRLabel;
    QRMemo1: TQRMemo;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    sqlRacuniStorno: TFDQuery;
    QRDBText4: TQRDBText;
    QRLabel8: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel3: TQRLabel;
    QRDBText8: TQRDBText;
    QRLabel6: TQRLabel;
    sqlRacuniStornoSTORNO: TStringField;
    sqlRacuniStornoZNESEK_STORNO: TFloatField;
    sqlRacuniStornoPOPUST_S: TFloatField;
    sqlRacuniStornoDATUM_S: TDateTimeField;
    sqlRacuniStornoRACUN: TStringField;
    sqlRacuniStornoZNESEK: TFloatField;
    sqlRacuniStornoPOPUST: TFloatField;
    sqlRacuniStornoDATUM_RACUNA: TDateTimeField;
    sqlRacuniStornoPRIJAVA: TFloatField;
    sqlRacuniStornoSTATUS: TFloatField;
    sqlRacuniStornoPROSTOR_ID: TFloatField;
    sqlRacuniStornoIMEGOSTA: TStringField;
    sqlRacuniStornoRECEPTOR_S: TStringField;
    sqlRacuniStornoRECEPTOR: TStringField;
    QRDBText1: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel10: TQRLabel;
    QRExpr2: TQRExpr;
    sqlRacuniStornoOPOMBA: TStringField;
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
  QR_RacuniStorno_Vred: TQR_RacuniStorno_Vred;

  procedure TiskajStorniraneRacune_Vrednost;


implementation

uses
  DataObracun, Global_params, UnitKonvertSQL;


{$R *.DFM}

procedure TiskajStorniraneRacune_Vrednost;
begin
  with dmObracun,QR_RacuniStorno_Vred do begin
    sqlRacuniStorno.Close;
    sqlRacuniStorno.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRacuniStorno.SQL.Text);
    sqlRacuniStorno.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlRacuniStorno.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlRacuniStorno.ParamByName('DatumDo').AsDateTime := DatumDo;
    sqlRacuniStorno.Open;

    {
    select s.dokument_id storno, s.znesek_racuna znesek_storno,s.popust popust_s, s.datum_racuna datum_s,
         r.dokument_id racun, r.znesek_racuna znesek,
         (nvl(vr_proc_popust_1,0)+nvl(znesek_popust_1,0)+
          nvl(vr_proc_popust_2,0)+nvl(znesek_popust_2,0)+
          nvl(vr_proc_popust_3,0)+nvl(znesek_popust_3,0)+
          nvl(vr_proc_popust_4,0)+nvl(znesek_popust_4,0)) popust,
         r.datum_racuna, r.prijava_id prijava,r.status,
         r.prostor_id,k.imegosta, ss.naziv receptor_s, sr.naziv receptor
from racuni r, osebje sr, osebje ss, kartprij k,
(select r.racun_id, r.racun_zap, r.dokument_id,
        r.prijava_id, r.znesek_racuna, r.datum_racuna, r.hotel_prost, r.oseba_id,
        sum((nvl(vr_proc_popust_1,0)+nvl(znesek_popust_1,0)+
             nvl(vr_proc_popust_2,0)+nvl(znesek_popust_2,0)+
             nvl(vr_proc_popust_3,0)+nvl(znesek_popust_3,0)+
             nvl(vr_proc_popust_4,0)+nvl(znesek_popust_4,0))) popust,
            r.prostor_id, r.status
from racuni r
where r.obrat_id = :Obrat and
      r.datum_racuna >= :DatumOd and
      r.datum_racuna <= :DatumDo and
      -- nvl(r.Opomba, ' ') not like 'Storno raèun po raèunu:%'  and
      r.status = 3
group by racun_id,r.racun_zap,r.dokument_id,r.prijava_id,r.znesek_racuna,r.datum_racuna,r.hotel_prost,r.oseba_id,r.prostor_id,r.status) s
where r.prijava_id = s.prijava_id
  and (r.znesek_racuna <> s.znesek_racuna or
       (nvl(vr_proc_popust_1,0)+nvl(znesek_popust_1,0)+
        nvl(vr_proc_popust_2,0)+nvl(znesek_popust_2,0)+
        nvl(vr_proc_popust_3,0)+nvl(znesek_popust_3,0)+
        nvl(vr_proc_popust_4,0)+nvl(znesek_popust_4,0)) <> s.popust)
  and r.hotel_prost = s.hotel_prost
  and trunc(r.datum_racuna) = trunc(s.datum_racuna)
  and r.oseba_id = sr.oseba_id
  and s.oseba_id = ss.oseba_id
  and r.prijava_id = k.prijava_id
  and r.status <> 3

---- OLD ----
select s.dokument_id storno, s.znesek_racuna znesek_storno,s.popust popust_s, s.datum_racuna datum_s,
		 r.dokument_id racun, r.znesek_racuna znesek,
         (vr_proc_popust_1+znesek_popust_1+vr_proc_popust_2+znesek_popust_2+vr_proc_popust_3+znesek_popust_3+vr_proc_popust_4+znesek_popust_4) popust,
         r.datum_racuna, r.prijava_id prijava,r.status,
         r.prostor_id,k.imegosta, ss.naziv receptor_s, sr.naziv receptor
from racuni r, osebje sr, osebje ss, kartprij k,
(select r.racun_id, r.racun_zap, r.dokument_id,
        r.prijava_id, r.znesek_racuna, r.datum_racuna, r.hotel_prost, r.oseba_id,
            sum(vr_proc_popust_1+znesek_popust_1+vr_proc_popust_2+znesek_popust_2+vr_proc_popust_3+znesek_popust_3+vr_proc_popust_4+znesek_popust_4) popust,
            r.prostor_id, r.status
from racuni r
where r.obrat_id = :Obrat and
      r.datum_racuna >= :DatumOd and
      r.datum_racuna <= :DatumDo and
      r.status = 3
group by racun_id,r.racun_zap,r.dokument_id,r.prijava_id,r.znesek_racuna,r.datum_racuna,r.hotel_prost,r.oseba_id,r.prostor_id,r.status) s
where r.prijava_id = s.prijava_id
  and r.znesek_racuna <> s.znesek_racuna
  and r.hotel_prost = s.hotel_prost
  and trunc(r.datum_racuna) = trunc(s.datum_racuna)
  and r.oseba_id = sr.oseba_id
  and s.oseba_id = ss.oseba_id
  and r.prijava_id = k.prijava_id
  and r.status <> '3'

}

    if OutputBin_Izp_prm <> 0 then
      QR_RacuniStorno_Vred.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_RacuniStorno_Vred.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//  QRMemo1.Lines.Text := '';
//  DetailBand1.Height := 26;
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

procedure TQR_RacuniStorno_Vred.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_RacuniStorno_Vred.sqlRacuniStornoCalcFields(DataSet: TDataSet);
begin
{  with dmObracun do begin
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
  end;}
end;

end.
