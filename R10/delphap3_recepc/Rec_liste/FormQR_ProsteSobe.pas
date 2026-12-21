unit FormQR_ProsteSobe;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, quickrpt, Qrctrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQRListProsteSobe = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel3: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    Soba: TQRDBText;
    Status: TQRDBText;
    ImeGosta: TQRDBText;
    Oznaka: TQRDBText;
    ZasedenaDo: TQRDBText;
    QRLabel4: TQRLabel;
    sqlGostjeVSobi: TFDQuery;
    QRSubDetail1: TQRSubDetail;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText9: TQRDBText;
    QRGroup1: TQRGroup;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRDBText8: TQRDBText;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText10: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRBand3: TQRBand;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel21: TQRLabel;
    SkupKap: TQRLabel;
    SkupZas: TQRLabel;
    SkupRez: TQRLabel;
    SkupProst: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape8: TQRShape;
    QRMemo2: TQRMemo;
    QRDBText11: TQRDBText;
    QRLabel14: TQRLabel;
    QRLabel18: TQRLabel;
    StevSingle: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Datum_odhodaPrint(sender: TObject; var Value: String);
    procedure StatusPrint(sender: TObject; var Value: String);
    procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure StevSinglePrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRListProsteSobe: TQRListProsteSobe;

  procedure TiskajListoProstihSob;

implementation

uses
  DataListe, Global_params, DataSQL, UnitKonvertSQL, AppGlob, UnitListeREC, 
  StrFunc, FormProsteSobe;

{$R *.DFM}

procedure TiskajListoProstihSob;
begin
  with QRListProsteSobe do begin
    sqlGostjeVSobi.Open;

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

procedure TQRListProsteSobe.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRListProsteSobe.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmListe do begin
    QRLabel5.Enabled := (tblProstor_L['Status'] <> 'Zasedena') OR
                        (tblProstor_L['Odhod']);

    QRSubDetail1.Enabled := (not tblProstor_L['Odhod']) OR
                            (Recepcija_prm <> 'DOBRNA');
  end;
 { with dmListe do
    PrintBand := tblProstor_L['Prosta'];  }
end;

procedure TQRListProsteSobe.Datum_odhodaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRListProsteSobe.StatusPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    if Recepcija_prm = 'DOBRNA' then
      if tblProstor_L['Odhod'] then
        Value := 'odhodi'
      else
        Value := '';
end;

procedure TQRListProsteSobe.QRSubDetail1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Aktiven : boolean;
begin
  Aktiven := (Int(sqlGostjeVSobi['DAT_ODH']) > Date) OR
             (Recepcija_prm <> 'DOBRNA');

  QRDBText1.Enabled := Aktiven;
  QRDBText2.Enabled := Aktiven;
  QRDBText3.Enabled := Aktiven;
  QRDBText4.Enabled := Aktiven;
  QRDBText5.Enabled := Aktiven;
  QRDBText6.Enabled := Aktiven;
  QRDBText7.Enabled := Aktiven;
  QRDBText10.Enabled := Aktiven;

  QRLabel13.Enabled := not Aktiven;
end;

procedure TQRListProsteSobe.QRBand3BeforePrint(Sender: TQRCustomBand;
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

procedure TQRListProsteSobe.StevSinglePrint(sender: TObject;
  var Value: String);
begin
  Value := frmProsteSobe.StSingle.Text;
end;

end.
