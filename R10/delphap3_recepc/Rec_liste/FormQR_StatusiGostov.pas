unit FormQR_StatusiGostov;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRStatusiGostov = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    ImeGosta: TQRDBText;
    DatumRojstva: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    DrzavaGosta: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel3: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel10: TQRLabel;
    Do_datuma: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel11: TQRLabel;
    QRBand1: TQRBand;
    QRLabel13: TQRLabel;
    QRExpr1: TQRExpr;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRBand2: TQRBand;
    QRLabel7: TQRLabel;
    QRExpr2: TQRExpr;
    QRShape2: TQRShape;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel8: TQRLabel;
    QRLabel12: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    QRDBText6: TQRDBText;
    QRLabel14: TQRLabel;
    QRMemo1: TQRMemo;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Od_datumaPrint(sender: TObject; var Value: String);
    procedure Do_datumaPrint(sender: TObject; var Value: String);
    procedure DetailBeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRStatusiGostov: TQRStatusiGostov;

  procedure TiskajStatuseGostov;

implementation

uses DataListe, Global_params, FormStatusiGostov;

{$R *.DFM}

procedure TiskajStatuseGostov;
begin
  with QRStatusiGostov do begin

    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    if SAVA_Tocka_prm then begin
      QRDBText1.DataField := 'PZ_STATUS';
//      QRDBText5.DataField := 'PZ_STATUS';
      QRGroup1.Expression := 'sqlStatusiG.PZ_STATUS';
      QRGroup1.Enabled := frmStatusiGostov.OrderBy = 'PZ_STATUS';
      QRBand2.Enabled := frmStatusiGostov.OrderBy = 'PZ_STATUS';
//      QRDBText5.Enabled := frmStatusiGostov.OrderBy <> 'PZ_STATUS';
    end
    else begin
      QRGroup1.Enabled := frmStatusiGostov.OrderBy = 'STATUS';
      QRBand2.Enabled := frmStatusiGostov.OrderBy = 'STATUS';
      QRDBText5.Enabled := frmStatusiGostov.OrderBy <> 'STATUS';
    end;

    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQRStatusiGostov.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    if frmStatusiGostov.cbVsiObrati.Checked then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQRStatusiGostov.Od_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRStatusiGostov.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if ((frmStatusiGostov.sqlStatusiG['OPOMBA_R']<>'') AND (frmStatusiGostov.sqlStatusiG['OPOMBA_R']<>Null)) OR
     ((frmStatusiGostov.sqlStatusiG['OPOMBA_G']<>'') AND (frmStatusiGostov.sqlStatusiG['OPOMBA_G']<>Null)) OR
     ((frmStatusiGostov.sqlStatusiG['OPOMBA_Z']<>'') AND (frmStatusiGostov.sqlStatusiG['OPOMBA_Z']<>Null)) then begin
    Detail.Height := 36;

    QRMemo1.Lines.Text := '';
    if (frmStatusiGostov.sqlStatusiG['OPOMBA_R']<>'') AND (frmStatusiGostov.sqlStatusiG['OPOMBA_R']<>Null) then
      QRMemo1.Lines.Text := QRMemo1.Lines.Text +
                            '-- OPOMBA RECEPCIJE' +#13#10+
                            frmStatusiGostov.sqlStatusiG['OPOMBA_R'] +#13#10+#13#10;

    if (frmStatusiGostov.sqlStatusiG['OPOMBA_G']<>'') AND (frmStatusiGostov.sqlStatusiG['OPOMBA_G']<>Null) then
      QRMemo1.Lines.Text := QRMemo1.Lines.Text +
                            '-- OPOMBA GOSPODINJSTVO' +#13#10+
                            frmStatusiGostov.sqlStatusiG['OPOMBA_G'] +#13#10+#13#10;

    if (frmStatusiGostov.sqlStatusiG['OPOMBA_Z']<>'') AND (frmStatusiGostov.sqlStatusiG['OPOMBA_Z']<>Null) then
      QRMemo1.Lines.Text := QRMemo1.Lines.Text +
                            '-- OPOMBA GOSTINSTVO' +#13#10+
                            frmStatusiGostov.sqlStatusiG['OPOMBA_Z'] +#13#10+#13#10;

//      QRMemo1.Lines.Text := Trim(QRMemo1.Lines.Text);

//    QRMemo1.Lines.Text := frmStatusiGostov.sqlStatusiG['OPOMBA_R'];
    QRMemo1.Enabled := true;
  end
  else begin
    Detail.Height := 24;
    QRMemo1.Lines.Text := '';
    QRMemo1.Enabled := false;
  end;

end;

procedure TQRStatusiGostov.Do_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

end.
