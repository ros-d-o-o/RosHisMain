unit FormQR_SeznamSob;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_SeznamSob = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    Soba_1: TQRLabel;
    Soba_2: TQRLabel;
    Soba_3: TQRLabel;
    Soba_4: TQRLabel;
    Soba_5: TQRLabel;
    Soba_6: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel10: TQRLabel;
    sqlProstor_L: TFDQuery;
    sqlProstor_LPROSTOR_ID: TFloatField;
    sqlProstor_LSTATUS_PROSTOR: TFloatField;
    Group_status: TQRGroup;
    NazivStatus: TQRLabel;
    QRLabel1: TQRLabel;
    Datum_odhoda: TQRLabel;
    sqlProstor_LTIP_PROSTOR_ID: TFloatField;
    QRBand1: TQRBand;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure NazivStatusPrint(sender: TObject; var Value: string);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Datum_odhodaPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_SeznamSob: TQR_SeznamSob;

  procedure TiskajSeznamSob;

implementation

uses
  DataListe, Global_params, UnitPrevod;

{$R *.DFM}

{
select PROSTOR_ID,STATUS_PROSTOR
from PROSTOR
where OBRAT_ID = :Obrat and
      VRSTA_PROSTORA = 0 and
      STATUS_PROSTOR < 3
order by decode(STATUS_PROSTOR,1,0,0,1,STATUS_PROSTOR) asc, PROSTOR_ID
}

procedure TiskajSeznamSob;
begin
  with QR_SeznamSob,dmListe do begin
    sqlProstor_L.Close;
    sqlProstor_L.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlProstor_L.paramByName('Datum').AsDateTime:= DatumOd;
    sqlProstor_L.Open;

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

procedure TQR_SeznamSob.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_SeznamSob.NazivStatusPrint(sender: TObject;
  var Value: string);
begin
  if Prevedi_prm then
    case sqlProstor_LSTATUS_PROSTOR.AsInteger of
      0 : Value := PrevedenTekst('Zauzete sobe');
      1 : Value := PrevedenTekst('Sobu u odasku');
      2 : Value := PrevedenTekst('Slobodne sobe');
      3 : Value := PrevedenTekst('Neèiste sobe');
      else Value := PrevedenTekst('Neopotrebljive sobe');
    end
  else
    case sqlProstor_LSTATUS_PROSTOR.AsInteger of
      0 : Value := PrevedenTekst('Zasedene sobe');
      1 : Value := PrevedenTekst('Sobe v odhodu');
      2 : Value := PrevedenTekst('Proste sobe');
      3 : Value := PrevedenTekst('Neoèišèene sobe');
      else Value := PrevedenTekst('Neuporabne sobe');
    end;
end;

procedure TQR_SeznamSob.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  I,Status : Integer;
begin
  Soba_1.Caption := '';
  Soba_2.Caption := '';
  Soba_3.Caption := '';
  Soba_4.Caption := '';
  Soba_5.Caption := '';
  Soba_6.Caption := '';

  Soba_1.Font.Style := [];
  Soba_2.Font.Style := [];
  Soba_3.Font.Style := [];
  Soba_4.Font.Style := [];
  Soba_5.Font.Style := [];
  Soba_6.Font.Style := [];

  Status := sqlProstor_LSTATUS_PROSTOR.AsInteger;

  with dmListe do begin
    Soba_1.Caption := IntToStr(sqlProstor_LPROSTOR_ID.AsInteger);

    if Recepcija_prm='CATEZ' then begin
      if sqlProstor_LTIP_PROSTOR_ID.AsInteger in [6,7] then
        Soba_1.Font.Style := [fsBold];
    end;

    for I:=1 to 5 do begin
      sqlProstor_L.Next;
      if (not sqlProstor_L.Eof) AND
         (Status = sqlProstor_LSTATUS_PROSTOR.AsInteger) then begin

        case I of
          1 : Soba_2.Caption := IntToStr(sqlProstor_LPROSTOR_ID.AsInteger);
          2 : Soba_3.Caption := IntToStr(sqlProstor_LPROSTOR_ID.AsInteger);
          3 : Soba_4.Caption := IntToStr(sqlProstor_LPROSTOR_ID.AsInteger);
          4 : Soba_5.Caption := IntToStr(sqlProstor_LPROSTOR_ID.AsInteger);
          5 : Soba_6.Caption := IntToStr(sqlProstor_LPROSTOR_ID.AsInteger);
        end;

        if Recepcija_prm='CATEZ' then begin
          if sqlProstor_LTIP_PROSTOR_ID.AsInteger in [6,7] then
            case I of
              1 : Soba_2.Font.Style := [fsBold];
              2 : Soba_3.Font.Style := [fsBold];
              3 : Soba_4.Font.Style := [fsBold];
              4 : Soba_5.Font.Style := [fsBold];
              5 : Soba_6.Font.Style := [fsBold];
            end;
        end;
      end
      else if (not sqlProstor_L.Eof) AND
              (Status <> sqlProstor_LSTATUS_PROSTOR.AsInteger) then begin
        sqlProstor_L.Prior;
      end;
    end;
  end;
end;

procedure TQR_SeznamSob.Datum_odhodaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

end.
