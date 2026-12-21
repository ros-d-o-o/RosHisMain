unit FormIzpisPogodba;

// QuickReport Master/detail
// - Connect a datasource to the QuickReport component
// - Connect a datasource to the DetailLink component
// - Make sure a master/detail relationship is set up between the two tables
// - Put QRDBText components on the bands

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, Db, quickrpt, Qrctrls, Variants, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TfrmQRIzpisPogodba = class(TForm)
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
    Naziv_part: TQRLabel;
    QRLabel8: TQRLabel;
    sqlCenik: TFDQuery;
    sqlCenikNAZIV: TStringField;
    sqlCenikSTORITEV_ID: TFloatField;
    sqlCenikVRSTA_STORITVE: TFloatField;
    sqlCenikCENIK_AI: TFloatField;
    sqlCenikNAZIVVRSTE: TStringField;
    sqlCenikCENASTORITVE: TFloatField;
    sqlCenikOZNAKA: TStringField;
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
    QRDBText3: TQRDBText;
    sqlCenik_sestDAVEK_PROC: TFloatField;
    QRDBText4: TQRDBText;
    sqlCenikDAVEK_PROC: TFloatField;
    sqlCenikVALUTA_ID: TFloatField;
    QRDBText5: TQRDBText;
    NetoCenaSt: TQRLabel;
    NetoCena: TQRLabel;
    sqlCenikDAT_VELJ_OD: TDateTimeField;
    sqlCenikDAT_VELJ_DO: TDateTimeField;
    QRGroup1: TQRGroup;
    QRDBText6: TQRDBText;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText7: TQRDBText;
    QRBand1: TQRBand;
    QRShape3: TQRShape;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel15: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel9: TQRLabel;
    sqlCenikOBRAT_ID: TFloatField;
    sqlCenikOBRAT: TStringField;
    QRDBText12: TQRDBText;
    sqlCenikSKUPINA: TStringField;
    QRBand2: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape2: TQRShape;
    QRLabel17: TQRLabel;
    QRDBText13: TQRDBText;
    QRBand3: TQRBand;
    QRLabel16: TQRLabel;
    QRMemo1: TQRMemo;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_partPrint(sender: TObject; var Value: string);
    procedure sqlCenik_sestCalcFields(DataSet: TDataSet);
    procedure NetoCenaStPrint(sender: TObject; var Value: String);
    procedure NetoCenaPrint(sender: TObject; var Value: String);
    procedure QRBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    Obrat_id : LongInt;
    DatumCenika : TDateTime;
  public
    { Public declarations }
    procedure IzpisPogodba(Pogodba,Obrat : LongInt;
                          Datum : TDateTime; ID : Integer);
  end;

var
  frmQRIzpisPogodba: TfrmQRIzpisPogodba;


implementation

uses
  RecpGlob, StrFunc, DataPogodbe, UnitListeREC;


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

procedure TfrmQRIzpisPogodba.IzpisPogodba(Pogodba,Obrat : LongInt;
                                       Datum : TDateTime; ID : Integer);
begin
  Obrat_id := Obrat;
  DatumCenika := Datum;

  sqlCenik.Close;
  sqlCenik.ParamByName('Pogodba').AsInteger := Pogodba;
  {sqlCenik.ParamByName('Obrat').AsInteger := Obrat;}
  sqlCenik.ParamByName('Datum').AsDateTime := Datum;
  {sqlCenik.ParamByName('Valuta').AsInteger := 705;}

  if ID=0 then begin
     sqlCenik.ParamByName('OdVrste').AsInteger := 0;
     sqlCenik.ParamByName('DoVrste').AsInteger := 999;

     SubDetail_sest.Enabled := false;
     DetailFooter.Enabled := false;
     Master.Font.Style := [];
     QRBand3.Enabled := true;
     QRLabel16.Enabled := true;
     QRMemo1.Enabled := true;
  end
  else begin
     sqlCenik.ParamByName('OdVrste').AsInteger := 3;
     sqlCenik.ParamByName('DoVrste').AsInteger := 3;

     SubDetail_sest.Enabled := true;
     DetailFooter.Enabled := true;
     Master.Font.Style := [fsBold];
     QRBand3.Enabled := false;
     QRLabel16.Enabled := false;
     QRMemo1.Enabled := false;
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

procedure TfrmQRIzpisPogodba.Naziv_partPrint(sender: TObject;
  var Value: string);
begin
  Value := NazivPartnerja(dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger);
end;

procedure TfrmQRIzpisPogodba.sqlCenik_sestCalcFields(DataSet: TDataSet);
begin
  sqlCenik_sest['PolnaCena'] := sqlCenik_sestCENASTORITVE.AsFloat *
                                sqlCenik_sestKOLICINA.AsFloat;
end;

procedure TfrmQRIzpisPogodba.NetoCenaStPrint(sender: TObject;
  var Value: String);
begin
  if sqlCenik['CENASTORITVE'] <> null then
    value := FormatFloat('###,###,##0.00',(sqlCenikCENASTORITVE.AsFloat /
             ((sqlCenikDAVEK_PROC.AsFloat / 100) + 1)))
  else
    value := '';
end;

procedure TfrmQRIzpisPogodba.NetoCenaPrint(sender: TObject;
  var Value: String);
begin
  value := FormatFloat('###,###,##0.00',(sqlCenik_sestPOLNACENA.AsFloat /
           ((sqlCenik_sestDAVEK_PROC.AsFloat / 100) + 1)));
end;

procedure TfrmQRIzpisPogodba.QRBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRMemo1.Lines.Text := '';
  if QRMemo1.Enabled then
    with dmPogodbe do
      try
        if (TrimS(tblPogodbeOPOMBE.AsString,#13#10)<>'') then begin

          QRMemo1.Lines.Text := TrimS(tblPogodbeOPOMBE.AsString,#13#10);

          if (TrimS(tblPogodbeOPOMBA2.AsString,#13#10)<>'') then
            QRMemo1.Lines.Text := QRMemo1.Lines.Text + TrimS(tblPogodbeOPOMBA2.AsString,#13#10);

        end
        else begin
          QRMemo1.Lines.Text := '';
        end;
      except
      end;
end;

end.
