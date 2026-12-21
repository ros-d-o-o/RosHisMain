unit FormQR_Prijava_popusti;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_Prijava_popusti = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRExpr3: TQRExpr;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    sqlPrijava_popusti: TFDQuery;
    QRLabel8: TQRLabel;
    DatumUraOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumUraDo: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    sqlPrijava_popustiPOPUST_ID: TFloatField;
    sqlPrijava_popustiPOPUST: TStringField;
    sqlPrijava_popustiPOPUST_ODS: TFloatField;
    sqlPrijava_popustiSTORITEV: TStringField;
    sqlPrijava_popustiVRSTA: TStringField;
    sqlPrijava_popustiDAT_ZAC: TDateTimeField;
    sqlPrijava_popustiDAT_KON: TDateTimeField;
    sqlPrijava_popustiKOLICINA: TFloatField;
    sqlPrijava_popustiCENA_SIT: TFloatField;
    sqlPrijava_popustiCENA_VLT: TFloatField;
    sqlPrijava_popustiVALUTA_ID: TFloatField;
    sqlPrijava_popustiVRSTA_STORITVE: TFloatField;
    sqlPrijava_popustiSTORITEV_ID: TFloatField;
    sqlPrijava_popustiOBLIKA_STORITVE: TFloatField;
    grpPopust: TQRGroup;
    grpStoritev: TQRGroup;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel16: TQRLabel;
    SkupStoritev: TQRBand;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    SkupPopust: TQRBand;
    QRLabel17: TQRLabel;
    sqlPrijava_popustiKoliko: TFloatField;
    sqlPrijava_popustiCenaB: TFloatField;
    sqlPrijava_popustiCenaN: TFloatField;
    sqlPrijava_popustiVredB: TFloatField;
    sqlPrijava_popustiVredN: TFloatField;
    sqlPrijava_popustiVredPop: TFloatField;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText1: TQRDBText;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    sqlPrijava_popustiCENIK_AI: TFloatField;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure sqlPrijava_popustiCalcFields(DataSet: TDataSet);
    procedure DatumUraOdPrint(sender: TObject; var Value: String);
    procedure DatumUraDoPrint(sender: TObject; var Value: String);
  private

  public

  end;

var
  QR_Prijava_popusti: TQR_Prijava_popusti;

  procedure TiskajPrijava_popusti;


implementation

uses
  DataObracun, Global_params, UnitKonvertSQL, DataStor_Cenik;


{$R *.DFM}

procedure TiskajPrijava_popusti;
begin
  with dmObracun,QR_Prijava_popusti do begin

{  NOVI KOMPLETNI SQL - ne potrebije CalcFields

select POPUST_ID, POPUST, POPUST_ODS, 
       STORITEV, VRSTA,
	   SUM(KOLICINA) KOLICINA,
	   SUM(KOLICINA * CENA_B) / SUM(KOLICINA) B_CENA,  
	   SUM(KOLICINA * CENA_SIT) / SUM(KOLICINA) N_CENA,  
	   SUM(KOLICINA * CENA_B) B_VREDNOST,  
	   SUM(KOLICINA * CENA_SIT) N_VREDNOST,  
	   SUM(KOLICINA * CENA_B) - SUM(KOLICINA * CENA_SIT) VRED_POPUSTA,  
       VRSTA_STORITVE,STORITEV_ID
from (
select PREMESTITEV.POPUST_ID, POPUST.NAZIV as Popust, PREMESTITEV.POPUST_ODS, 
       PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,
       STORITEV.NAZIV AS STORITEV, VRSTA_STORITVE.NAZIV AS VRSTA, 
	   case
	   when (PREMESTITEV.VRSTA_STORITVE = 3) OR (PREMESTITEV.OBLIKA_STORITVE = 1) then
  	     least(:DatDo,trunc(PREMESTITEV.DAT_KON))- 
         greatest(:DatOd,trunc(PREMESTITEV.DAT_ZAC)) 
	   else PREMESTITEV.KOLICINA 
	   end as KOLICINA, 
	   PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID, 
	   case PREMESTITEV.VRSTA_STORITVE when 5 then CENIK_S.CENA when 9 then CENIK_P.CENA else CENIK_B.CENA end CENA_B 
from PREMESTITEV,POPUST,STORITEV,VRSTA_STORITVE, 
     (select CENIK_SEST.CENIK_AI,CENIK_SESTAV_VR.VALUTA_ID, SUM(CENIK_SESTAV_VR.CENA) as CENA 
        from CENIK_SESTAV_VR,CENIK_SEST 
       where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI
         and CENIK_SEST.VRSTA_STORITVE < 5
	  group by CENIK_SEST.CENIK_AI,CENIK_SESTAV_VR.VALUTA_ID) CENIK_B, 
     (select SES_CENIK_AI as CENIK_AI, VALUTA_ID, CENA 
        from CENIK_SESTAV_VR ) CENIK_S, 
     (select CENIK_SEST.CENIK_AI,CENIK_SEST.OBLIKA_STORITVE, CENIK_SESTAV_VR.VALUTA_ID, 
	         SUM(case CENIK_SEST.OBLIKA_STORITVE when 0 then CENIK_SEST.KOLICINA else 1 end * CENIK_SESTAV_VR.CENA) as CENA 
        from CENIK_SESTAV_VR,CENIK_SEST 
       where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI
	  group by CENIK_SEST.CENIK_AI,CENIK_SESTAV_VR.VALUTA_ID,CENIK_SEST.OBLIKA_STORITVE) CENIK_P
where PREMESTITEV.CENIK_AI = CENIK_B.CENIK_AI(+)
  and PREMESTITEV.VALUTA_ID = CENIK_B.VALUTA_ID(+)
  and PREMESTITEV.CENIK_AI = CENIK_S.CENIK_AI(+)
  and PREMESTITEV.VALUTA_ID = CENIK_S.VALUTA_ID(+) 
  and PREMESTITEV.CENIK_AI = CENIK_P.CENIK_AI(+)
  and PREMESTITEV.VALUTA_ID = CENIK_P.VALUTA_ID(+) 
  and PREMESTITEV.OBLIKA_STORITVE = CENIK_P.OBLIKA_STORITVE(+)
  and PREMESTITEV.POPUST_ID = POPUST.POPUST_ID 
  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE 
  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID 
  and PREMESTITEV.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE and 
((	  ((PREMESTITEV.VRSTA_STORITVE = 3) OR 
       (PREMESTITEV.VRSTA_STORITVE > 4 and PREMESTITEV.OBLIKA_STORITVE = 1)) 
  and PREMESTITEV.DAT_KON >  :DatOd 
  and PREMESTITEV.DAT_ZAC <= :DatDo 
 ) 
OR 
(     PREMESTITEV.VRSTA_STORITVE > 4 and PREMESTITEV.OBLIKA_STORITVE = 0 
  and PREMESTITEV.DAT_ZAC >= :DatOd 
  and PREMESTITEV.DAT_ZAC <= :DatDo 
 )) 
  and PREMESTITEV.POPUST_ID <> 0 
  and PREMESTITEV.OBRAT_ID = :Obr 
)
group by POPUST_ID, POPUST, POPUST_ODS,
         VRSTA_STORITVE,STORITEV_ID,
         STORITEV, VRSTA
order by POPUST_ID, 
         VRSTA_STORITVE,STORITEV_ID


}

    sqlPrijava_popusti.Close;
    sqlPrijava_popusti.SQL.Text := KonvertSQL.Prevedi_SQL(sqlPrijava_popusti.SQL.Text);
    sqlPrijava_popusti.ParamByName('Obr').AsInteger := TekociObrat;
    sqlPrijava_popusti.ParamByName('DatOd').AsDateTime := DatumOd;
    sqlPrijava_popusti.ParamByName('DatDo').AsDateTime := DatumDo;
    sqlPrijava_popusti.Open;

    if OutputBin_Izp_prm <> 0 then
      QR_Prijava_popusti.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Prijava_popusti.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//  PrintBand := false;
end;

procedure TQR_Prijava_popusti.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_Prijava_popusti.sqlPrijava_popustiCalcFields(
  DataSet: TDataSet);
var
  CenaN,CenaB : Double;

  function KolicinaStoritve : Integer;
  var
    D1,D2 : TDateTime;
  begin
    with dmObracun do begin
      if Int(sqlPrijava_popustiDAT_ZAC.AsDateTime) < Int(DatumOd) then
        D1 := Int(DatumOd)
      else
        D1 := Int(sqlPrijava_popustiDAT_ZAC.AsDateTime);

      if Int(sqlPrijava_popustiDAT_KON.AsDateTime) > Int(DatumDo) then
        D2 := Int(DatumDo)
      else
        D2 := Int(sqlPrijava_popustiDAT_KON.AsDateTime);

      Result := Trunc(D2 - D1);
    end;
  end;

begin
  with dmObracun do begin
    if (sqlPrijava_popustiVRSTA_STORITVE.AsInteger < 5) OR
       (sqlPrijava_popustiOBLIKA_STORITVE.AsInteger = 1) then
      sqlPrijava_popustiKoliko.AsFloat  := KolicinaStoritve

    else
      sqlPrijava_popustiKoliko.AsFloat := sqlPrijava_popustiKOLICINA.AsFloat;

    CenaN := Tolarska_Cena(sqlPrijava_popustiCENA_SIT.AsFloat,
                           sqlPrijava_popustiCENA_VLT.AsFloat,
                           sqlPrijava_popustiVALUTA_ID.AsInteger,
                           Date);

    if sqlPrijava_popustiPOPUST_ODS.AsFloat=100 then begin
      if sqlPrijava_popustiVRSTA_STORITVE.AsInteger = 3 then
        CenaB := OsnovnaCenaBivanja(sqlPrijava_popustiCENIK_AI.AsInteger,sqlPrijava_popustiVALUTA_ID.AsInteger)
      else
        CenaB := CenaSestavine(sqlPrijava_popustiCENIK_AI.AsInteger,sqlPrijava_popustiVALUTA_ID.AsInteger);

      if sqlPrijava_popustiVALUTA_ID.AsInteger <> VodilnaValuta_prm then
        CenaB := Tolarska_Cena(0, CenaB, sqlPrijava_popustiVALUTA_ID.AsInteger, Date);

      sqlPrijava_popustiCenaB.AsFloat := CenaB;
    end
    else
      sqlPrijava_popustiCenaB.AsFloat := (CenaN * 100) / (100 - sqlPrijava_popustiPOPUST_ODS.AsFloat);

    sqlPrijava_popustiCenaN.AsFloat   := CenaN;
    sqlPrijava_popustiVredB.AsFloat   := sqlPrijava_popustiCenaB.AsFloat * sqlPrijava_popustiKoliko.AsFloat;
    sqlPrijava_popustiVredN.AsFloat   := sqlPrijava_popustiCenaN.AsFloat * sqlPrijava_popustiKoliko.AsFloat;
    sqlPrijava_popustiVredPop.AsFloat := sqlPrijava_popustiVredB.AsFloat - sqlPrijava_popustiVredN.AsFloat;
  end;
end;

procedure TQR_Prijava_popusti.DatumUraOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumGlavaOd));
end;

procedure TQR_Prijava_popusti.DatumUraDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumGlavaDo));
end;

end.
