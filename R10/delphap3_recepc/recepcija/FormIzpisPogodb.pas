unit FormIzpisPogodb;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, Db, QRExport, QRPDFFilt;

type
  TfrmIzpisPogodb = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel3: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel10: TQRLabel;
    Do_datuma: TQRLabel;
    QRLabel2: TQRLabel;
    Detail: TQRBand;
    ZaOsebo: TQRDBText;
    ImeSkupine: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    StatusD: TQRDBText;
    QRDBText2: TQRDBText;
    QRBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel23: TQRLabel;
    QRLabel26: TQRLabel;
    QRExpr1: TQRExpr;
    QRShape2: TQRShape;
    QRMemo1: TQRMemo;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Od_datumaPrint(sender: TObject; var Value: string);
    procedure Do_datumaPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmIzpisPogodb: TfrmIzpisPogodb;

  procedure TiskajPogodbe;

implementation

uses
  DataRezervacije, StrFunc, DataSQL, UnitListeREC, Global_params, 
  {DialogKriterijRezervacije,} UnitKonvertSQL, DataTecaji, DataStor_Cenik,
  DataPogodbe, FormPogodbeniCenik, FormRezervacije;

{$R *.DFM}

procedure TiskajPogodbe;
begin
  with frmIzpisPogodb do begin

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

procedure TfrmIzpisPogodb.Od_datumaPrint(sender: TObject;
  var Value: string);
begin
  if frmPogodbeniCenik.CheckBox1.Checked then
    Value := DateToStr(frmPogodbeniCenik.edDatumOd.Date)
  else
    Value := '';
end;

procedure TfrmIzpisPogodb.Do_datumaPrint(sender: TObject;
  var Value: string);
begin
  if frmPogodbeniCenik.CheckBox1.Checked then
    Value := DateToStr(frmPogodbeniCenik.edDatumDo.Date)
  else
    Value := '';
end;

procedure TfrmIzpisPogodb.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  Value := NazivSTR_MEST(frmRezervacije.Obrat);
end;

procedure TfrmIzpisPogodb.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRMemo1.Lines.Text := '';
  Detail.Height := 24;
  with dmPogodbe do
    try
      if (TrimS(sqlPogodbeOPOMBE.AsString,#13#10)<>'') then begin
        Detail.Height := 38;

        QRMemo1.Lines.Text := TrimS(sqlPogodbeOPOMBE.AsString,#13#10);

        if (TrimS(sqlPogodbeOPOMBA2.AsString,#13#10)<>'') then
          QRMemo1.Lines.Text := QRMemo1.Lines.Text + TrimS(sqlPogodbeOPOMBA2.AsString,#13#10);

      end
      else begin
        QRMemo1.Lines.Text := '';
//        Detail.Height := 24;
      end;
    except
    end;
end;

end.

