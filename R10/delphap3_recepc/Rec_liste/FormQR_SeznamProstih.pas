unit FormQR_SeznamProstih;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRSeznamProstih = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    QRLabel3: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    Naslov: TQRLabel;
    Soba: TQRDBText;
    Status: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRBand1: TQRBand;
    QRShape1: TQRShape;
    QRDBText5: TQRDBText;
    QRShape2: TQRShape;
    QRDBText6: TQRDBText;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel25: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel21: TQRLabel;
    SkupKap: TQRLabel;
    SkupZas: TQRLabel;
    SkupRez: TQRLabel;
    SkupProst: TQRLabel;
    QRShape8: TQRShape;
    QRMemo2: TQRMemo;
    QRDBText8: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel18: TQRLabel;
    StevSingle: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure StevSinglePrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRSeznamProstih: TQRSeznamProstih;

  procedure TiskajSeznamProstihSob;

implementation

uses DataListe, DataSQL, Global_params, UnitKonvertSQL, AppGlob, StrFunc,
  UnitListeREC, FormProsteSobe;

{$R *.DFM}

procedure TiskajSeznamProstihSob;
begin
  with QRSeznamProstih do begin

    if Recepcija_prm = 'DELFIN' then begin
      QRLabel7.Caption := 'Opis lege';
      QRDBText4.DataField := 'OPIS_LEGE';
    end;

    if Recepcija_prm = 'OLIMJE' then begin
      QRLabel1.Left := 4;
      QRDBText1.Left := 4;

      QRLabel2.Left := 106;
      Soba.Left := 106;

      QRShape3.Left := 100;
    end
    else begin
      QRLabel2.Left := 4;
      Soba.Left := 4;

      QRLabel1.Left := 46;
      QRDBText1.Left := 46;

      QRShape3.Left := 40;
    end;

    if Recepcija_prm = 'OLIMJE' then begin
      StevSingle.Enabled := true;
      QRLabel18.Enabled := true;
    end
    else begin
      StevSingle.Enabled := false;
      QRLabel18.Enabled := false;
    end;

    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQRSeznamProstih.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRSeznamProstih.Datum_odhodaPrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRSeznamProstih.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Kap, Zas, Rez, Prost : Integer;
  dmSQL1 : TdmSql;
begin
  {PodajKapacitete(dmListe.TekociObrat,dmListe.DatumOd, Kap,Zas);
  QRSkupSobe.Caption := IntToStr(Kap);
  QRSkupZased.Caption := IntToStr(Zas);
  QRSkupProste.Caption := IntToStr(Kap - Zas);}

  QRMemo2.Lines.Text := '';
  Kap:=0; Zas:=0; Rez:=0; Prost:=0;

  dmSQL1:=TdmSql.Create(self);
  dmSQL1.Query(KonvertSQL.Prevedi_SQL(
              'SELECT  INVERTI.TIP_PROSTOR_ID, INVERTI.KAPACITETA, '+
                      '(INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / INVERTI.KAPACITETA_L)) AS ZASEDENO, '+
                      '((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) + '+
                      ' (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / INVERTI.KAPACITETA_L))) AS REZERVIRANO, '+
                      '(INVERTI.KAPACITETA - '+
                      ' ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / INVERTI.KAPACITETA_L)) + '+
                      '  (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) + '+
                      '  (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / INVERTI.KAPACITETA_L)))) AS PROSTO '+
              'FROM INVERTI '+
              'WHERE INVERTI.PROSTOR_ID=0 '+
               ' AND INVERTI.DATUM = '+FormatSQLDate(dmListe.DatumOd)+
               ' AND INVERTI.OBRAT_ID = '+IntToStr(dmListe.TekociObrat)), 'dbRecepc');

  while not dmSQL1.SQL.EOF do begin
    Kap  := Kap  + dmSQL1.SQL.FieldByName('KAPACITETA').AsInteger;
    Zas  := Zas  + dmSQL1.SQL.FieldByName('ZASEDENO').AsInteger;
    Rez  := Rez  + dmSQL1.SQL.FieldByName('REZERVIRANO').AsInteger;
    Prost:= Prost+ dmSQL1.SQL.FieldByName('PROSTO').AsInteger;

    QRMemo2.Lines.Text := QRMemo2.Lines.Text +
          RPad(NazivTipaSobe(dmSQL1.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger),22) +
          RPad(IntToStr(dmSQL1.SQL.FieldByName('KAPACITETA').AsInteger),10)+
          RPad(IntToStr(dmSQL1.SQL.FieldByName('ZASEDENO').AsInteger),10)+
          RPad(IntToStr(dmSQL1.SQL.FieldByName('REZERVIRANO').AsInteger),10)+
          RPad(IntToStr(dmSQL1.SQL.FieldByName('PROSTO').AsInteger),6)+#13;

    dmSQL1.SQL.Next;
  end;

  SkupKap.Caption := IntToStr(Kap);
  SkupZas.Caption := IntToStr(Zas);
  SkupRez.Caption := IntToStr(Rez);
  SkupProst.Caption := IntToStr(Prost);
end;

procedure TQRSeznamProstih.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if AnsiUpperCase(dmListe.tblProstor_LStatus.AsString) = AnsiUpperCase(Odhod_Stat_str) then begin
    QRDBText5.Enabled := false;
    QRDBText6.Enabled := false;
  end
  else begin
    QRDBText5.Enabled := true;
    QRDBText6.Enabled := true;
  end
end;

procedure TQRSeznamProstih.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if DefaultZaseda_prm = '' then begin
    QRDBText7.Enabled := false;
    QRLabel6.Enabled := false;
    QRDBText8.Enabled := false;
  end
  else begin
    QRDBText7.Enabled := true;
    QRLabel6.Enabled := true;
    QRDBText8.Enabled := true;
  end;
end;

procedure TQRSeznamProstih.StevSinglePrint(sender: TObject;
  var Value: String);
begin
  Value := frmProsteSobe.StSingle.Text;
end;

end.
