unit FormQR_DatumZdravnik;

interface

uses
  Windows, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, ExtCtrls, 
  Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmQR_DatumZdravnik = class(TQuickRep)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel3: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel10: TQRLabel;
    Do_datuma: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    Detail: TQRBand;
    ZaOsebo: TQRDBText;
    St_oseb: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    sqlNapotnice: TFDQuery;
    sqlNapotniceNAPOTNICA_ID: TFloatField;
    sqlNapotniceSTATUS: TStringField;
    sqlNapotniceREZERVACIJA_ID: TFloatField;
    sqlNapotniceIME_GOSTA: TStringField;
    sqlNapotniceDATUM_ZDRAVNIK: TDateTimeField;
    sqlNapotniceAMBULANTA: TStringField;
    QRDBText3: TQRDBText;
    procedure Od_datumaPrint(sender: TObject; var Value: String);
    procedure Do_datumaPrint(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private

  public

  end;

var
  frmQR_DatumZdravnik: TfrmQR_DatumZdravnik;

  procedure TiskajDatumZdravnik;

implementation

uses
  FormPogojiOsnova, Global_params, RecpGlob;

{$R *.DFM}

procedure TiskajDatumZdravnik;
begin
  with frmQR_DatumZdravnik do begin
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


procedure TfrmQR_DatumZdravnik.Od_datumaPrint(sender: TObject;
  var Value: String);
begin
  Value := DateToStr(frmPogojiOsnova.DatumOd);
end;

procedure TfrmQR_DatumZdravnik.Do_datumaPrint(sender: TObject;
  var Value: String);
begin
  Value := DateToStr(frmPogojiOsnova.DatumDo);
end;

procedure TfrmQR_DatumZdravnik.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
  OdObr,DoObr : Integer;
begin
  OdObr := Integer(RecpGlob.SeznamObratov.Objects[0]);
  DoObr := Integer(RecpGlob.SeznamObratov.Objects[SeznamObratov.Count-1]);

  if RecpGlob.KontrolaPogOce_prm then begin
    if (Destinacija_prm<>-1) then
       sqlNapotnice.ParamByName('FilterNap').AsInteger := Destinacija_prm
     else
       sqlNapotnice.ParamByName('FilterNap').AsInteger := RecpGlob.OceObrat;
  end
  else
    sqlNapotnice.ParamByName('FilterNap').AsInteger := 0;

  sqlNapotnice.ParamByName('OdObr').AsInteger := OdObr;
  sqlNapotnice.ParamByName('DoObr').AsInteger := DoObr;
  sqlNapotnice.ParamByName('OdDatum').AsDateTime := frmPogojiOsnova.DatumOd;
  sqlNapotnice.ParamByName('DoDatum').AsDateTime:= frmPogojiOsnova.DatumDo+1;
  sqlNapotnice.Prepare;
  sqlNapotnice.Open;
end;

end.
