unit FormQR_Stat_rezerv;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBCGrids, Mask, DBCtrls,ComCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;


type
  TQR_Stat_rezerv = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    GroupDatum: TQRGroup;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRDBText11: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel11: TQRLabel;
    QRExpr5: TQRExpr;
    QRDBText7: TQRDBText;
    QRBand2: TQRBand;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRLabel15: TQRLabel;
    sqlStat_rez: TFDQuery;
    sqlStat_rezPARTNER: TStringField;
    sqlStat_rezNAZIV_TG: TStringField;
    sqlStat_rezNAZIV_TP: TStringField;
    sqlStat_rezSTORITEV: TStringField;
    sqlStat_rezDATUM_ZAC: TDateTimeField;
    sqlStat_rezTIP_OBROK_P: TStringField;
    sqlStat_rezKOLIKO_SOB: TFloatField;
    sqlStat_rezKOLIKO_OSEB: TFloatField;
    sqlStat_rezKOLIKO_NOCI: TFloatField;
    QRLabel3: TQRLabel;
    GroupPartner: TQRGroup;
    QRBand3: TQRBand;
    QRDBText9: TQRDBText;
    QRLabel6: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr6: TQRExpr;
    QRShape2: TQRShape;
    QRDBText10: TQRDBText;
    QRShape3: TQRShape;
    QRLabel10: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText12: TQRDBText;
    sqlStat_rezDATUM_KON: TDateTimeField;
    QRLabel16: TQRLabel;
    sqlStat_k: TFDQuery;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private
    ID_oper : byte;
  public

  end;

var
  QR_Stat_rezerv: TQR_Stat_rezerv;

  procedure TiskajStatistikoRezervacij(ID, D_S : byte);


implementation

uses
  DataObracun, Global_params, FormStat_rezerv;


{$R *.DFM}

procedure TiskajStatistikoRezervacij(ID, D_S : byte);
begin
  with QR_Stat_rezerv do begin

  with dmObracun,frmStat_rezerv do begin
    sqlStat_rez.Close;

    if cbVsiObrati.Checked then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := TekociObrat;
      DoObrata := TekociObrat;
    end;


    if ID=1 then
      sqlStat_rez.SQL.Text := sqlStat_k.SQL.Text;


    //if (dsStat_rezerv.GetState(0) = dmOpen) AND (sqlStat_rezerv.Active = true) then begin
    if (sqlStat_rezerv.Active = true) then begin
      if D_S = 1 then
        sqlStat_rez.SQL.Text := sqlStat_rez.SQL.Text +
                                'order by REZERV_DOLOCILA.DATUM_ZAC,TIP_GOST.NAZIV,PARTNER,'+
                                         'TIP_PROGRAM.NAZIV,STORITEV.NAZIV,REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.TIP_OBROK_P'
      else
        sqlStat_rez.SQL.Text := sqlStat_rez.SQL.Text +
                                'order by TIP_GOST.NAZIV,REZERV_DOLOCILA.DATUM_ZAC,PARTNER,'+
                                         'TIP_PROGRAM.NAZIV,STORITEV.NAZIV,REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.TIP_OBROK_P';
      GroupPartner.Expression := 'sqlStat_rez.NAZIV_TG';
      QRDBText9.DataField := 'NAZIV_TG';
      QRDBText4.DataField := 'PARTNER';
      QRLabel2.Caption := 'Skupina';

      QRLabel12.Caption := '-  po tipih gostov';
    end
    //else if (dsStat_rezerv.GetState(1) = dmOpen) AND (sqlStat_rezerv.Active = true) then begin
    else if (sqlStat_rezerv.Active = true) then begin
      if D_S = 1 then
        sqlStat_rez.SQL.Text := sqlStat_rez.SQL.Text +
                                'order by REZERV_DOLOCILA.DATUM_ZAC,TIP_PROGRAM.NAZIV,PARTNER,'+
                                         'TIP_GOST.NAZIV,STORITEV.NAZIV,REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.TIP_OBROK_P'
      else
        sqlStat_rez.SQL.Text := sqlStat_rez.SQL.Text +
                                'order by TIP_PROGRAM.NAZIV,REZERV_DOLOCILA.DATUM_ZAC,PARTNER,'+
                                         'TIP_GOST.NAZIV,STORITEV.NAZIV,REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.TIP_OBROK_P';
      GroupPartner.Expression := 'sqlStat_rez.NAZIV_TP';
      QRDBText9.DataField := 'NAZIV_TP';
      QRDBText4.DataField := 'PARTNER';
      QRLabel2.Caption := 'Skupina';
      QRDBText5.DataField := 'NAZIV_TG';
      QRLabel9.Caption := 'Tip gosta';
      QRLabel12.Caption := '-  po tipih programov';
    end
    else begin
      if D_S = 1 then
        sqlStat_rez.SQL.Text := sqlStat_rez.SQL.Text +
                                'order by REZERV_DOLOCILA.DATUM_ZAC,PARTNER,'+
                                         'TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,STORITEV.NAZIV,REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.TIP_OBROK_P'
      else
        sqlStat_rez.SQL.Text := sqlStat_rez.SQL.Text +
                                'order by PARTNER,REZERV_DOLOCILA.DATUM_ZAC,'+
                                         'TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,STORITEV.NAZIV,REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.TIP_OBROK_P';
      GroupPartner.Expression := 'sqlStat_rez.PARTNER';
      QRDBText9.DataField := 'PARTNER';
      QRLabel12.Caption := '-  po skupinah';
    end;

    sqlStat_rez.ParamByName('ObrOd').AsInteger := OdObrata;
    sqlStat_rez.ParamByName('ObrDo').AsInteger := DoObrata;
    sqlStat_rez.paramByName('DOd').AsDateTime:=DatumOd;
    sqlStat_rez.paramByName('DDo').AsDateTime:=DatumDo;
    if ID=1 then begin
      sqlStat_rez.ParamByName('KATOD').AsInteger := KategorijaOd;
      sqlStat_rez.ParamByName('KATDO').AsInteger := KategorijaDo;
    end;
    sqlStat_rez.Prepare;
    sqlStat_rez.Open;

  end;

  if D_S = 1 then begin
    QRDBText7.Enabled := false;
    QRLabel16.Enabled := false;
  end
  else begin
    GroupDatum.Enabled := false;
    GroupDatum.Expression := '';
    QRBand2.Enabled := false;
  end;


    if OutputBin_Izp_prm <> 0 then
      QR_Stat_rezerv.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Stat_rezerv.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Stat_rezerv.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_Stat_rezerv.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if frmStat_rezerv.cbVsiObrati.Checked then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

end.
