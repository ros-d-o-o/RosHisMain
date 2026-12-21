unit FormQR_Statist_SURS;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TfrmQRStat_SURS = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRShape2: TQRShape;
    QuickReport: TQuickRep;
    SQL_Stat_SURS: TFDQuery;
    Drzava: TQRDBText;
    Naziv: TQRDBText;
    Priave: TQRDBText;
    Nocitve: TQRDBText;
    SQL_Stat_SURSDRZAVA_ID_SURS: TFloatField;
    SQL_Stat_SURSNAZIV_SURS: TStringField;
    SQL_Stat_SURSSTEV_PRIJAV: TFloatField;
    SQL_Stat_SURSSTEV_NOCITEV: TFloatField;
    SQL_Stat_SURSKATEGORIJA_ID: TFloatField;
    GroupKategorija: TQRGroup;
    NogaKategorije: TQRBand;
    QRLabel1: TQRLabel;
    NazivKat: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure NazivKatPrint(sender: TObject; var Value: string);
  private
    { Private declarations }
    ID_oper : byte;
    OdObrata,DoObrata : LongInt;
    SkupPrij,SkupNoci : LongInt;
  public
    { Public declarations }
  end;

var
  frmQRStat_SURS: TfrmQRStat_SURS;

  procedure TiskajStatistika_SURS(ID : byte);


implementation

uses
  DataObracun, Global_params, UnitKonvertSQL;

{$R *.DFM}

procedure TiskajStatistika_SURS(ID : byte);

  procedure DolociSkupajVrednosti;
  begin
    with frmQRStat_SURS,dmObracun do begin
      SkupPrij := 0;
      SkupNoci := 0;

      SQL_Stat_SURS.First;
      while not SQL_Stat_SURS.Eof do begin

        SkupPrij := SkupPrij + SQL_Stat_SURSSTEV_PRIJAV.AsInteger;
        SkupNoci := SkupNoci + SQL_Stat_SURSSTEV_NOCITEV.AsInteger;

        SQL_Stat_SURS.Next;
      end;
    end;
  end;

begin
  with frmQRStat_SURS,dmObracun do begin
    ID_oper := ID;

    if ID_oper = 0 then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := TekociObrat;
      DoObrata := TekociObrat;
    end;


    SkupPrij := 0;
    SkupNoci := 0;
    SQL_Stat_SURS.Close;

    if ID=2 then
      SQL_Stat_SURS.SQL.Text := 'SELECT DRZAVA.DRZAVA_ID_SURS, DRZAVA.NAZIV_SURS,SINT_GOSTI.KATEGORIJA_ID, '+
                                       'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                                       'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev '+
                                'FROM SINT_GOSTI, DRZAVA '+
                                'WHERE SINT_GOSTI.OBRAT_ID>=:OdObr AND '+
                                      'SINT_GOSTI.OBRAT_ID<=:DoObr AND '+
                                      'SINT_GOSTI.KATEGORIJA_ID>=:KatOd AND '+
                                      'SINT_GOSTI.KATEGORIJA_ID<=:KatDo AND '+
                                      'SINT_GOSTI.DATUM>=:OdDatum AND '+
                                      'SINT_GOSTI.DATUM<=:DoDatum AND '+
                                      'SINT_GOSTI.DRZAVA_ID=DRZAVA.DRZAVA_ID(+) '+
                                'GROUP BY DRZAVA.DRZAVA_ID_SURS, '+
                                      'DRZAVA.NAZIV_SURS, '+
                                      'SINT_GOSTI.KATEGORIJA_ID '+
                                'ORDER BY SINT_GOSTI.KATEGORIJA_ID,DRZAVA.DRZAVA_ID_SURS'
    else
      SQL_Stat_SURS.SQL.Text := 'SELECT DRZAVA.DRZAVA_ID_SURS, DRZAVA.NAZIV_SURS, 0.0 as KATEGORIJA_ID, '+
                                       'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, '+
                                       'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev '+
                                'FROM SINT_GOSTI, DRZAVA '+
                                'WHERE SINT_GOSTI.OBRAT_ID>=:OdObr AND '+
                                      'SINT_GOSTI.OBRAT_ID<=:DoObr AND '+
                                      'SINT_GOSTI.DATUM>=:OdDatum AND '+
                                      'SINT_GOSTI.DATUM<=:DoDatum AND '+
                                      'SINT_GOSTI.DRZAVA_ID=DRZAVA.DRZAVA_ID(+) '+
                                'GROUP BY DRZAVA.DRZAVA_ID_SURS, '+
                                      'DRZAVA.NAZIV_SURS '+
                                'ORDER BY DRZAVA.DRZAVA_ID_SURS';


    SQL_Stat_SURS.SQL.Text := KonvertSQL.Prevedi_SQL(SQL_Stat_SURS.SQL.Text);

    SQL_Stat_SURS.ParamByName('OdObr').AsInteger := OdObrata;
    SQL_Stat_SURS.ParamByName('DoObr').AsInteger := DoObrata;
    if ID=2 then begin
      SQL_Stat_SURS.ParamByName('KATOD').AsInteger := KategorijaOd;
      SQL_Stat_SURS.ParamByName('KATDO').AsInteger := KategorijaDo;
    end;
    SQL_Stat_SURS.ParamByName('OdDatum').AsDateTime := DatumOd;
    SQL_Stat_SURS.ParamByName('DoDatum').AsDateTime:= DatumDo;
    SQL_Stat_SURS.Prepare;
    SQL_Stat_SURS.Open;

    {DolociSkupajVrednosti;}

    GroupKategorija.Enabled := ID=2;
    NogaKategorije.Enabled := ID=2;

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

procedure TfrmQRStat_SURS.DatumOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TfrmQRStat_SURS.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TfrmQRStat_SURS.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    if ID_oper=0 then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TfrmQRStat_SURS.NazivKatPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivKategorije(SQL_Stat_SURSKATEGORIJA_ID.AsInteger);
end;

end.
