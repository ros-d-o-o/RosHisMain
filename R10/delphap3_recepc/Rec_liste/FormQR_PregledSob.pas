unit FormQR_PregledSob;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, MipsComp, StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRPregledSob = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel10: TQRLabel;
    Detail: TQRBand;
    ImeGosta: TQRLabel;
    Storitev: TQRLabel;
    NazivDrz: TQRLabel;
    Prihod: TQRLabel;
    Soba: TQRLabel;
    Odhod: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    Rojstni: TQRLabel;
    Spol: TQRLabel;
    QRLabel3: TQRLabel;
    Status: TQRLabel;
    QRLabel12: TQRLabel;
    QRBand1: TQRBand;
    QRLabel20: TQRLabel;
    SkupSobe: TQRLabel;
    QRLabel19: TQRLabel;
    SkupGosti: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel25: TQRLabel;
    SkupKap: TQRLabel;
    SkupZas: TQRLabel;
    SkupRez: TQRLabel;
    SkupProst: TQRLabel;
    QRShape8: TQRShape;
    QRMemo2: TQRMemo;
    QRShape4: TQRShape;
    Odhaja: TQRLabel;
    StatusS: TQRLabel;
    Otrok: TQRLabel;
    QRBand2: TQRBand;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel7: TQRLabel;
    QRMemo1: TQRMemo;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure DetailAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupSobePrint(sender: TObject; var Value: String);
    procedure SkupGostiPrint(sender: TObject; var Value: String);
    procedure QRLabel23Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    grdPregledSob: TStringGrid;
    Row,CurSoba,ID_oper : LongInt;
    CurRajon : string;
  public
    { Public declarations }
  end;

var
  QRPregledSob: TQRPregledSob;

  procedure TiskajPregledSob(grdSobarice: TStringGrid; ID : integer);


implementation

uses DataListe, FormSobarice, Global_params, AppGlob, DataSQL, StrFunc,
  UnitKonvertSQL, UnitListeREC;

{$R *.DFM}

procedure TiskajPregledSob(grdSobarice: TStringGrid; ID : integer);
begin
  with QRPregledSob do begin
    grdPregledSob := grdSobarice;
    ID_oper := ID;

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

procedure TQRPregledSob.DatumOdPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRPregledSob.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRPregledSob.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRPregledSob.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  Row := 1;
  CurRajon := '';
  CurSoba := 0;

  if Recepcija_prm='DELFIN' then
    QRLabel1.Caption := 'Tip prostora'
  else if (Recepcija_prm='PALACE') OR (Recepcija_prm='HIT') then
    QRLabel1.Caption := 'Skupina';

  if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm = 'DELFIN') OR (Recepcija_prm = 'PALACE') then begin
    Detail.Font.Size := 10;
    Soba.Font.Size := 10;
    Soba.Font.Style :=[fsBold];
  end;

  if (Recepcija_prm = 'PALACE') then
    Detail.Height := 26;

  QRBand2.Enabled := frmSobarice.rgOblika.ItemIndex = 1;
end;

procedure TQRPregledSob.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  if (Row < grdPregledSob.RowCount) AND
     (grdPregledSob.Cells[1,Row] <> '') then begin
    MoreData := true;

    if frmSobarice.rgOblika.ItemIndex = 1 then begin
      if CurRajon <> grdPregledSob.Cells[1,Row] then begin
        {QRGroup1.Expression := CurRajon;
        QRGroup1.Invalidate}
        Detail.ForceNewPage := true;
      end
      else
        Detail.ForceNewPage := false;
      CurRajon := grdPregledSob.Cells[1,Row];
    end;

    QRShape4.Enabled := CurSoba <> StrToInt(grdPregledSob.Cells[2,Row]);
    CurSoba := StrToInt(grdPregledSob.Cells[2,Row]);

  end
  else
    MoreData := false;
end;

procedure TQRPregledSob.QRLabel23Print(sender: TObject; var Value: String);
begin
  Value := CurRajon;
end;

procedure TQRPregledSob.DetailAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  Inc(Row);
end;

procedure TQRPregledSob.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  Soba.Caption := grdPregledSob.Cells[2,Row];
  StatusS.Caption := grdPregledSob.Cells[3,Row];
  if ID_oper<>1 then begin
    ImeGosta.Caption := grdPregledSob.Cells[4,Row];
    Status.Caption := grdPregledSob.Cells[5,Row];
  end
  else begin
    ImeGosta.Caption := '';
    Status.Caption := grdPregledSob.Cells[5,Row];
  end;

  if Recepcija_prm='DELFIN' then
    Storitev.Caption := grdPregledSob.Cells[14,Row]
  else if (Recepcija_prm='PALACE') OR (Recepcija_prm='HIT') then
    Storitev.Caption := grdPregledSob.Cells[16,Row]
  else
    Storitev.Caption := grdPregledSob.Cells[6,Row];
  NazivDrz.Caption := grdPregledSob.Cells[7,Row];

  if (SobaricaPozorCistiNaDan_prm<>0) {AND (dmListe.DatumOd=Date)} AND (grdPregledSob.Cells[9,Row]='') AND (grdPregledSob.Cells[8,Row]<>'') then
    Prihod.Caption := grdPregledSob.Cells[8,Row]
  else
    Prihod.Caption := grdPregledSob.Cells[9,Row];
  Odhod.Caption := grdPregledSob.Cells[10,Row];

  Odhaja.Enabled := grdPregledSob.Cells[10,Row] = DateTimeToStr(Int(dmListe.DatumDo));
  Odhaja.Caption := 'Odhod';
  if (SobaricaPozorCistiNaDan_prm<>0) {AND (dmListe.DatumOd=Date)} AND (not Odhaja.Enabled) AND
     (grdPregledSob.Cells[9,Row]<>'') AND (grdPregledSob.Cells[8,Row].Contains('POSTELJNINA')) then begin
    Odhaja.Enabled := true;
    Odhaja.Caption := 'Posteljnina';
  end;

  Rojstni.Caption := grdPregledSob.Cells[11,Row];
  Spol.Caption := grdPregledSob.Cells[12,Row];
  Otrok.Caption := grdPregledSob.Cells[13,Row];

  if (Recepcija_prm='HIT') AND (grdPregledSob.Cells[16,Row]<>'') then begin
    Detail.Height := 36;
    QRMemo1.Lines.Text := grdPregledSob.Cells[15,Row];
  end
  else begin
    QRMemo1.Lines.Text := '';
    Detail.Height := 26;
  end;
end;

procedure TQRPregledSob.QRBand1BeforePrint(Sender: TQRCustomBand;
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

  if frmSobarice.IzbranaKat <> 0 then
    dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                'SELECT  INVERTI.TIP_PROSTOR_ID, INVERTI.KAPACITETA, '+
                        '(INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / INVERTI.KAPACITETA_L)) AS ZASEDENO, '+
                        '((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) + '+
                        ' (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / INVERTI.KAPACITETA_L))) AS REZERVIRANO, '+
                        '(INVERTI.KAPACITETA - '+
                        ' ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / INVERTI.KAPACITETA_L)) + '+
                        '  (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) + '+
                        '  (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / INVERTI.KAPACITETA_L)))) AS PROSTO '+
                'FROM INVERTI , TIP_PROSTOR '+
                'WHERE TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(frmSobarice.IzbranaKat)+
		 ' AND INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                 ' AND INVERTI.PROSTOR_ID=0 '+
                 ' AND INVERTI.DATUM = '+FormatSQLDate(dmListe.DatumOd)+
                 ' AND INVERTI.OBRAT_ID = '+IntToStr(dmListe.TekociObrat)), 'dbRecepc')
  else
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

procedure TQRPregledSob.SkupSobePrint(sender: TObject; var Value: String);
begin
  Value := frmSobarice.S_Sobe.Text;
end;

procedure TQRPregledSob.SkupGostiPrint(sender: TObject; var Value: String);
begin
  Value := frmSobarice.S_Osebe.Text;
end;

end.
