unit FormQR_Povezave;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_Povezave = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    QRShape1: TQRShape;
    QRBand1: TQRBand;
    Naslov: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel8: TQRLabel;
    sqlGosti: TFDQuery;
    sqlGostiIMEGOSTA: TStringField;
    sqlGostiOZNAKA: TStringField;
    sqlGostiSTATUS: TStringField;
    sqlGostiPROSTOR_ID: TFloatField;
    sqlGostiDAT_PRI: TDateTimeField;
    sqlGostiDAT_ODH: TDateTimeField;
    sqlGostiDAT_ROJSTVA: TDateTimeField;
    sqlGostiPRIJAVA_ID: TFloatField;
    dsGosti: TDataSource;
    ImeGosta: TQRDBText;
    Drzava: TQRDBText;
    SobaGosta: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    QRDBText1: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRExpr1: TQRExpr;
    QRShape2: TQRShape;
    sqlStoritve: TFDQuery;
    QRSubDetail1: TQRSubDetail;
    sqlStoritvePRIJAVA_ID: TFloatField;
    sqlStoritveDAT_ZAC: TDateTimeField;
    sqlStoritveDAT_KON: TDateTimeField;
    sqlStoritveVRSTA_STORITVE: TFloatField;
    sqlStoritveSTORITEV_ID: TFloatField;
    sqlStoritveNAZIV: TStringField;
    sqlStoritveVALUTA_ID: TFloatField;
    sqlStoritveOZNAKA: TStringField;
    sqlStoritveCENA_SIT: TFloatField;
    sqlStoritveCENA_VLT: TFloatField;
    sqlStoritvePOPUST_ODS: TFloatField;
    sqlStoritveKOLICINA: TFloatField;
    sqlStoritveVRED_SIT: TFloatField;
    sqlStoritveVRED_VLT: TFloatField;
    sqlStoritveRACUN_ID_PLACILO: TFloatField;
    sqlStoritveRACUN_ZAP_PLACILO: TFloatField;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel12: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    GroupFooterBand1: TQRBand;
    QRShape4: TQRShape;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    GroupHeaderBand1: TQRBand;
    QRDBText11: TQRDBText;
    QRLabel13: TQRLabel;
    QRExpr4: TQRExpr;
    QRLabel14: TQRLabel;
    QRExpr5: TQRExpr;
    QRDBText12: TQRDBText;
    ChildBand1: TQRChildBand;
    QRShape3: TQRShape;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    sqlStoritveOBLIKA_STORITVE: TFloatField;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    sqlGosti_old: TFDQuery;
    sqlStoritve_old: TFDQuery;
    procedure QR_PovezaveBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure GroupFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel12Print(sender: TObject; var Value: String);
  private
    Rac_id,Rac_zap,NacObr,ID_oper : Integer;
  public
    procedure TiskajPovezave(R_id,R_zap,N_O,Id : Integer);
  end;

var
  QR_Povezave: TQR_Povezave;


implementation

uses
  Global_params, DataSQL, AppGlob, UnitKonvertSQL, DataStor_Cenik;


{$R *.DFM}

procedure TQR_Povezave.TiskajPovezave(R_id,R_zap,N_O,Id : Integer);
begin
  Rac_id := R_id;
  Rac_zap := R_zap;
  NacObr := N_O;
  ID_oper := ID;

  if MsSql then
    sqlStoritve.SQL.Text := KonvertSQL.Prevedi_SQL(sqlStoritve.SQL.Text);

  if OutputBin_Izp_prm <> 0 then
    QR_Povezave.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

  try
    Preview;

  except
    QRPrinter.Free;
    QRPrinter := nil;
  end;
end;

procedure TQR_Povezave.QR_PovezaveBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  sqlGosti.Close;
//  sqlGosti.SQL.Text := KonvertSQL.Prevedi_SQL(sqlGosti.SQL.Text);
  sqlGosti.paramByName('RACUN_ID').AsInteger:=Rac_id;
  sqlGosti.paramByName('RACUN_ZAP').AsInteger:=Rac_zap;
  sqlGosti.Open;

  if ID_oper = 2 then begin
    sqlStoritve.Close;
//    sqlStoritve.SQL.Text := KonvertSQL.Prevedi_SQL(sqlStoritve.SQL.Text);
//    sqlStoritve.paramByName('NacObr').AsInteger:=NacObr;

    sqlStoritve.paramByName('Racun_id').AsInteger:=Rac_id;
    sqlStoritve.paramByName('Racun_zap').AsInteger:=Rac_zap;

    if Recepcija_prm='CATEZ' then
      sqlStoritve.paramByName('Stor_id').AsInteger:=SifChipKart_prm
    else
      sqlStoritve.paramByName('Stor_id').AsInteger:=0;
    sqlStoritve.Open;

    ImeGosta.Font.Style := [fsBold];
    QRSubDetail1.Enabled := true;
    QRShape2.Enabled := false;
    QRExpr4.Enabled := true;
    QRLabel14.Enabled := true;
    QRExpr5.Enabled := true;
    QRDBText12.Enabled := true;
    PageHeaderBand1.HasChild := true;
    QRShape1.Enabled := false;
  end
  else begin
    ImeGosta.Font.Style := [];
    QRSubDetail1.Enabled := false;
    QRShape2.Enabled := true;
    QRExpr4.Enabled := false;
    QRLabel14.Enabled := false;
    QRExpr5.Enabled := false;
    QRDBText12.Enabled := false;
    PageHeaderBand1.HasChild := false;
    QRShape1.Enabled := true;
  end;


  dmSQL.Query(KonvertSQL.Prevedi_SQL(
              'select RACUNI.DOKUMENT_ID, RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, '+
                     'RACUNI.NAZIV_PARTNER, PARTNER.NAZIV '+
               ' from RACUNI,PARTNER '+
              ' where RACUNI.SKUPINA_ID = PARTNER.PARTNER_ID(+) '+
                ' and RACUNI.RACUN_ID = '+IntToStr(Rac_id)), 'dbRecepc');

  if (not dmSQL.Prazno) then begin
    if Dokument_id_prm then
      QRLabel9.Caption := dmSQL.SQL.FieldByName('DOKUMENT_ID').AsString + ' - ' +
                          dmSQL.SQL.FieldByName('RACUN_ID').AsString
    else
      QRLabel9.Caption := dmSQL.SQL.FieldByName('RACUN_ID').AsString;

    if dmSQL.SQL.FieldByName('NAZIV').AsString = '' then
      QRLabel10.Caption := dmSQL.SQL.FieldByName('NAZIV_PARTNER').AsString
    else
      QRLabel10.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
  end
  else begin
    QRLabel9.Caption := IntToStr(Rac_id);
    QRLabel10.Caption := '';
  end;
end;

procedure TQR_Povezave.QRSubDetail1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRDBText8.Enabled := sqlStoritveVALUTA_ID.AsInteger <> VodilnaValuta_prm;
  QRDBText9.Enabled := sqlStoritveVALUTA_ID.AsInteger <> VodilnaValuta_prm;
  QRDBText10.Enabled := sqlStoritveVALUTA_ID.AsInteger <> VodilnaValuta_prm;

  QRDBText4.Enabled := not ((sqlStoritveVRSTA_STORITVE.AsInteger >=4) AND (sqlStoritveOBLIKA_STORITVE.AsInteger = 0));
end;

procedure TQR_Povezave.GroupFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRExpr3.Enabled := sqlStoritveVALUTA_ID.AsInteger <> VodilnaValuta_prm;
  QRDBText11.Enabled := sqlStoritveVALUTA_ID.AsInteger <> VodilnaValuta_prm;
  QRExpr5.Enabled := (sqlStoritveVALUTA_ID.AsInteger <> VodilnaValuta_prm) AND (ID_oper = 2);
  QRDBText12.Enabled := (sqlStoritveVALUTA_ID.AsInteger <> VodilnaValuta_prm) AND (ID_oper = 2);
end;

procedure TQR_Povezave.QRLabel12Print(sender: TObject; var Value: String);
begin
  Value := SIT_str;
end;

end.
