unit FormQR_NapotniceRez;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmQR_NapotniceRez = class(TForm)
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
    QRLabel12: TQRLabel;
    Detail: TQRBand;
    ZaOsebo: TQRDBText;
    Op_1: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    St_oseb: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRDBText6: TQRDBText;
    QRExpr2: TQRExpr;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel11: TQRLabel;
    QRDBText4: TQRDBText;
    Op_2: TQRDBText;
    QRLabel14: TQRLabel;
    sqlNapotnice: TFDQuery;
    sqlNapotniceREZERVACIJA_ID: TFloatField;
    sqlNapotniceDATUM_IZDAJE: TDateTimeField;
    sqlNapotniceDATUM_PREJEMA: TDateTimeField;
    sqlNapotniceNAZIV_OSEBA: TStringField;
    sqlNapotniceDOKUMENT: TStringField;
    sqlNapotniceDAT_ZDRAVNIK: TDateTimeField;
    sqlNapotniceAMBULANTA: TStringField;
    sqlNapotniceOPOMBA1: TMemoField;
    sqlNapotniceDATUM_ZAC: TDateTimeField;
    sqlNapotniceDATUM_KON: TDateTimeField;
    sqlNapotniceTIP_PROSTORA: TFloatField;
    sqlNapotniceOPOMBA2: TStringField;
    sqlOsn_1: TFDQuery;
    sqlOsn_2: TFDQuery;
    procedure Od_datumaPrint(sender: TObject; var Value: string);
    procedure Do_datumaPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TQuickRep;
      var PrintReport: Boolean);
    procedure PageHeaderBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    ID_operac : byte;
  public
    { Public declarations }
  end;

var
  frmQR_NapotniceRez: TfrmQR_NapotniceRez;

  procedure TiskajNapotnice(Id : byte);

implementation

uses
  DataSQL, UnitListeREC, Global_params, UnitKonvertSQL, DataNapotnice, 
  FormNapotnice, FormPogojiOsnova;

{$R *.DFM}

procedure TiskajNapotnice(Id : byte);
begin
  with frmQR_NapotniceRez do begin
    ID_operac := Id;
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

procedure TfrmQR_NapotniceRez.Od_datumaPrint(sender: TObject;
  var Value: string);
begin
  Value := DateToStr(frmPogojiOsnova.DatumOd);
end;

procedure TfrmQR_NapotniceRez.Do_datumaPrint(sender: TObject;
  var Value: string);
begin
  Value := DateToStr(frmPogojiOsnova.DatumDo);
end;

procedure TfrmQR_NapotniceRez.QuickReportBeforePrint(Sender: TQuickRep;
  var PrintReport: Boolean);
begin
  if ID_operac = 1 then
    sqlNapotnice.SQL.Text := sqlOsn_1.SQL.Text
  else
    sqlNapotnice.SQL.Text := sqlOsn_2.SQL.Text;

  sqlNapotnice.ParamByName('OdDatum').AsDateTime := frmPogojiOsnova.DatumOd;
  sqlNapotnice.ParamByName('DoDatum').AsDateTime:= frmPogojiOsnova.DatumDo;
  sqlNapotnice.Prepare;
  sqlNapotnice.Open;

  QRLabel11.Enabled := ID_operac = 2;
  QRDBText1.Enabled := ID_operac = 2;
  QRDBText2.Enabled := ID_operac = 2;
  Op_1.Enabled := ID_operac = 2;
  Op_2.Enabled := ID_operac = 2;

  if ID_operac = 1 then begin
    Naslov.Caption := 'SEZNAM NAPOTNIC - po izdaji';
//    QRLabel14.Caption := 'Datum rezerv.';
//    QRLabel6.Caption := 'Datum opcije';
    Detail.Height := 24;
  end
  else begin
    Naslov.Caption := 'SEZNAM NAPOTNIC - po prihodih';
//    QRLabel14.Caption := 'Datum izdaje';
//    QRLabel6.Caption := 'Datum prejema';
    Detail.Height := 38;
  end;
end;

procedure TfrmQR_NapotniceRez.PageHeaderBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if ID_operac = 1 then
    QRLabel3.Caption := 'Od datuma izdaje:'
  else
    QRLabel3.Caption := 'Od datuma prihoda:'
end;

end.
