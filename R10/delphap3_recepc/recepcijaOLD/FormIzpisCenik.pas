unit FormIzpisCenik;

// QuickReport Master/detail
// - Connect a datasource to the QuickReport component
// - Connect a datasource to the DetailLink component
// - Make sure a master/detail relationship is set up between the two tables
// - Put QRDBText components on the bands

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, Db, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmQRIzpisCenik = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    Master: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRLabel1: TQRLabel;
    DetailFooter: TQRBand;
    NazivStoritve: TQRDBText;
    NazivVrste: TQRDBText;
    Storitev_id: TQRDBText;
    CenaStoritve: TQRDBText;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel8: TQRLabel;
    Datum_odhoda: TQRLabel;
    sqlCenik: TFDQuery;
    sqlCenikNAZIV: TStringField;
    sqlCenikSTORITEV_ID: TFloatField;
    sqlCenikVRSTA_STORITVE: TFloatField;
    sqlCenikCENIK_AI: TFloatField;
    sqlCenikNAZIVVRSTE: TStringField;
    sqlCenikCENASTORITVE: TFloatField;
    sqlCenikOZNAKA: TStringField;
    QRLabel10: TQRLabel;
    QRDBText1: TQRDBText;
    sqlCenik_sest: TFDQuery;
    dsCenik: TDataSource;
    SubDetail_sest: TQRSubDetail;
    NazivVrste_ses: TQRDBText;
    Storitev_id_ses: TQRDBText;
    NazivStoriteve_ses: TQRDBText;
    Cena_ses: TQRDBText;
    Kolicina: TQRDBText;
    PolnaCena: TQRDBText;
    QRDBText2: TQRDBText;
    sqlCenik_sestVRSTA_STORITVE: TFloatField;
    sqlCenik_sestSTORITEV_ID: TFloatField;
    sqlCenik_sestNAZIVVRSTE: TStringField;
    sqlCenik_sestNAZIVSTORITVE: TStringField;
    sqlCenik_sestKOLICINA: TFloatField;
    sqlCenik_sestIZPIS_DANE: TFloatField;
    sqlCenik_sestCENASTORITVE: TFloatField;
    sqlCenik_sestOZNAKA: TStringField;
    sqlCenik_sestPolnaCena: TFloatField;
    QRExpr1: TQRExpr;
    QRLabel12: TQRLabel;
    QRDBText3: TQRDBText;
    sqlCenik_sestDAVEK_PROC: TFloatField;
    QRDBText4: TQRDBText;
    sqlCenikDAVEK_PROC: TFloatField;
    sqlCenikVALUTA_ID: TFloatField;
    QRDBText5: TQRDBText;
    NetoCenaSt: TQRLabel;
    NetoCena: TQRLabel;
    QRLabel11: TQRLabel;
    sqlCenik_sest_biv: TFDQuery;
    sqlCenik_sest_ss: TFDQuery;
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure sqlCenik_sestCalcFields(DataSet: TDataSet);
    procedure NetoCenaStPrint(sender: TObject; var Value: String);
    procedure NetoCenaPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    Obrat_id : LongInt;
    DatumCenika : TDateTime;
  public
    { Public declarations }
    procedure IzpisCenika(Pogodba,Obrat : LongInt;
                          Datum : TDateTime; ID : Integer);
  end;

var
  frmQRIzpisCenik: TfrmQRIzpisCenik;


implementation

uses
  RecpGlob, FormIzbiraCenika;


{$R *.DFM}


(*

-- sqlCenik
select CENIK.NAZIV,CENIK.STORITEV_ID,CENIK.VRSTA_STORITVE,CENIK.CENIK_AI,TARIFA.DAVEK_PROC,
       VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA
from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE, STORITEV, TARIFA
where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI(+) and
      CENIK_VR.VALUTA_ID(+) = :Valuta and
      VALUTA.VALUTA_ID = :Valuta and
      STORITEV.TARIFA_ID = TARIFA.TARIFA_ID(+) and
      CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and
      CENIK.STORITEV_ID = STORITEV.STORITEV_ID(+) and
      CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE(+) and
      CENIK.POGODBA_ID = :Pogodba and
      CENIK.OBRAT_ID = :Obrat and
      CENIK.DAT_VELJ_OD = :Datum and
      CENIK.VRSTA_STORITVE >= :OdVrste and
      CENIK.VRSTA_STORITVE <= :DoVrste
order by CENIK.VRSTA_STORITVE,CENIK.STORITEV_ID

-- sqlCenik_sest
select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID,
       VRSTA_STORITVE.NAZIV as NazivVrste,STORITEV.NAZIV as NazivStoritve,
       TARIFA.DAVEK_PROC,CENIK_SEST.KOLICINA,CENIK_SEST.IZPIS_DANE,
       CENIK_SESTAV_VR.CENA as CenaStoritve, VALUTA.OZNAKA
from CENIK_SEST,VRSTA_STORITVE,STORITEV,TARIFA,VALUTA,CENIK_SESTAV_VR
where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI(+) and
      CENIK_SESTAV_VR.VALUTA_ID(+) = 705 and
      VALUTA.VALUTA_ID = 705 and
      STORITEV.TARIFA_ID=TARIFA.TARIFA_ID(+) and
      CENIK_SEST.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE(+) and
      CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and
      CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID(+) and
      CENIK_SEST.CENIK_AI = :CENIK_AI



*)

procedure TfrmQRIzpisCenik.IzpisCenika(Pogodba,Obrat : LongInt;
                                       Datum : TDateTime; ID : Integer);
begin
  Obrat_id := Obrat;
  DatumCenika := Datum;

  sqlCenik_sest.Close;

  sqlCenik.Close;
  sqlCenik.ParamByName('Pogodba').AsInteger := Pogodba;
  sqlCenik.ParamByName('Obrat').AsInteger := Obrat;
  sqlCenik.ParamByName('Datum').AsDateTime := Datum;
  {sqlCenik.ParamByName('Valuta').AsInteger := 705;}

  if ID=0 then begin
     sqlCenik.ParamByName('OdVrste').AsInteger := 0;
     sqlCenik.ParamByName('DoVrste').AsInteger := 999;

     SubDetail_sest.Enabled := false;
     DetailFooter.Enabled := false;
  end
  else if ID=2 then begin
     sqlCenik.ParamByName('OdVrste').AsInteger := 5;
     sqlCenik.ParamByName('DoVrste').AsInteger := 999;

     SubDetail_sest.Enabled := true;
     DetailFooter.Enabled := true;

     sqlCenik_sest.SQL.Text := sqlCenik_sest_ss.SQL.Text;
  end
  else begin
     sqlCenik.ParamByName('OdVrste').AsInteger := 3;
     sqlCenik.ParamByName('DoVrste').AsInteger := 3;

     SubDetail_sest.Enabled := true;
     DetailFooter.Enabled := true;

     sqlCenik_sest.SQL.Text := sqlCenik_sest_biv.SQL.Text;
  end;

  sqlCenik.Open;

  sqlCenik_sest.Open;

  try
    QuickReport.Preview;
    {QuickReport.Print;}

  except
    QuickReport.QRPrinter.Free;
    QuickReport.QRPrinter := nil;
  end;
end;

procedure TfrmQRIzpisCenik.Datum_odhodaPrint(sender: TObject;
  var Value: string);
begin
  Value := DateToStr(DatumCenika);
end;

procedure TfrmQRIzpisCenik.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  {Value := NazivObrata(Obrat_id);}
  Value := frmIzbiraCenika.cbObrat.Text;
end;

procedure TfrmQRIzpisCenik.sqlCenik_sestCalcFields(DataSet: TDataSet);
begin
  if sqlCenik_sestOZNAKA.AsString <> '' then
    sqlCenik_sest['PolnaCena'] := sqlCenik_sestCENASTORITVE.AsFloat *
                                  sqlCenik_sestKOLICINA.AsFloat;
end;

procedure TfrmQRIzpisCenik.NetoCenaStPrint(sender: TObject;
  var Value: String);
begin
  value := FormatFloat('###,###,##0.00',(sqlCenikCENASTORITVE.AsFloat /
           ((sqlCenikDAVEK_PROC.AsFloat / 100) + 1)));
end;

procedure TfrmQRIzpisCenik.NetoCenaPrint(sender: TObject;
  var Value: String);
begin
  if sqlCenik_sestOZNAKA.AsString <> '' then
    value := FormatFloat('###,###,##0.00',(sqlCenik_sestPOLNACENA.AsFloat /
             ((sqlCenik_sestDAVEK_PROC.AsFloat / 100) + 1)))
  else
    value := '';
end;

end.
