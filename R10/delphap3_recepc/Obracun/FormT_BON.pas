unit FormT_BON;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FormEmpty, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.Mask, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmT_BON = class(TfrmEmpty)
    sqlT_BON: TFDQuery;
    sqlT_BONOpis_zapored: TStringField;
    dsT_BON: TDataSource;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    pnlGlava: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    EditDatumOd: TMaskEdit;
    BitBtn1: TBitBtn;
    btnTiskaj: TBitBtn;
    sqlT_BONOBRAT_ID: TFloatField;
    sqlT_BONOBRAT: TStringField;
    sqlT_BONPROSTOR_ID: TFloatField;
    sqlT_BONPRIJAVA: TFloatField;
    sqlT_BONPRIHOD: TDateTimeField;
    sqlT_BONODHOD: TDateTimeField;
    sqlT_BONPRIIMEK: TStringField;
    sqlT_BONIME: TStringField;
    sqlT_BONDONATOR_EMSO: TStringField;
    sqlT_BONDONATOR_PRIMEK: TStringField;
    sqlT_BONDONATOR_IME: TStringField;
    sqlT_BONZNESEK: TFloatField;
    sqlT_BONSTEVILKA: TStringField;
    sqlT_BONDATUM_REZERVACIJE: TDateTimeField;
    sqlT_BONDOKUMENT: TStringField;
    sqlT_BONRACUN_ID: TFloatField;
    sqlT_BONRACUN_ZAP: TFloatField;
    sqlT_BONDATUM_UNOVCITVE: TDateTimeField;
    sqlT_BONTIP_PLACILO_ID: TFloatField;
    sqlT_BONTIP_PLACILO: TStringField;
    sqlT_BONTB_DN_R: TStringField;
    sqlT_BONTB_DN_D: TStringField;
    sqlT_BONNOSILEC: TFloatField;
    sqlT_BONDONATOR: TFloatField;
    Label5: TLabel;
    cbObrat: TComboBox;
    cbVsiVezaniObrati: TCheckBox;
    lblVezaniObrati: TLabel;
    Panel1: TPanel;
    cxGrid2DBTableView1OBRAT_ID: TcxGridDBColumn;
    cxGrid2DBTableView1OBRAT: TcxGridDBColumn;
    cxGrid2DBTableView1PROSTOR_ID: TcxGridDBColumn;
    cxGrid2DBTableView1PRIJAVA: TcxGridDBColumn;
    cxGrid2DBTableView1PRIHOD: TcxGridDBColumn;
    cxGrid2DBTableView1ODHOD: TcxGridDBColumn;
    cxGrid2DBTableView1PRIIMEK: TcxGridDBColumn;
    cxGrid2DBTableView1IME: TcxGridDBColumn;
    cxGrid2DBTableView1DONATOR_EMSO: TcxGridDBColumn;
    cxGrid2DBTableView1DONATOR_PRIMEK: TcxGridDBColumn;
    cxGrid2DBTableView1DONATOR_IME: TcxGridDBColumn;
    cxGrid2DBTableView1ZNESEK: TcxGridDBColumn;
    cxGrid2DBTableView1STEVILKA: TcxGridDBColumn;
    cxGrid2DBTableView1DATUM_REZERVACIJE: TcxGridDBColumn;
    cxGrid2DBTableView1DOKUMENT: TcxGridDBColumn;
    cxGrid2DBTableView1RACUN_ID: TcxGridDBColumn;
    cxGrid2DBTableView1RACUN_ZAP: TcxGridDBColumn;
    cxGrid2DBTableView1Opis_zapored: TcxGridDBColumn;
    cxGrid2DBTableView1DATUM_UNOVCITVE: TcxGridDBColumn;
    cxGrid2DBTableView1TIP_PLACILO_ID: TcxGridDBColumn;
    cxGrid2DBTableView1TIP_PLACILO: TcxGridDBColumn;
    cxGrid2DBTableView1TB_DN_R: TcxGridDBColumn;
    cxGrid2DBTableView1TB_DN_D: TcxGridDBColumn;
    cxGrid2DBTableView1NOSILEC: TcxGridDBColumn;
    cxGrid2DBTableView1DONATOR: TcxGridDBColumn;
    Label6: TLabel;
    rgIzbira: TRadioGroup;
    sqlOsn: TFDQuery;
    FloatField1: TFloatField;
    StringField1: TStringField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    FloatField4: TFloatField;
    StringField7: TStringField;
    DateTimeField3: TDateTimeField;
    StringField8: TStringField;
    FloatField5: TFloatField;
    FloatField6: TFloatField;
    StringField9: TStringField;
    DateTimeField4: TDateTimeField;
    FloatField7: TFloatField;
    StringField10: TStringField;
    StringField11: TStringField;
    StringField12: TStringField;
    FloatField8: TFloatField;
    FloatField9: TFloatField;
    sqlOsn_ms: TFDQuery;
    FloatField10: TFloatField;
    StringField13: TStringField;
    FloatField11: TFloatField;
    FloatField12: TFloatField;
    DateTimeField5: TDateTimeField;
    DateTimeField6: TDateTimeField;
    StringField14: TStringField;
    StringField15: TStringField;
    StringField16: TStringField;
    StringField17: TStringField;
    StringField18: TStringField;
    FloatField13: TFloatField;
    StringField19: TStringField;
    DateTimeField7: TDateTimeField;
    StringField20: TStringField;
    FloatField14: TFloatField;
    FloatField15: TFloatField;
    StringField21: TStringField;
    DateTimeField8: TDateTimeField;
    FloatField16: TFloatField;
    StringField22: TStringField;
    StringField23: TStringField;
    StringField24: TStringField;
    FloatField17: TFloatField;
    FloatField18: TFloatField;
    procedure EditDatumOdExit(Sender: TObject);
    procedure cxGrid2Enter(Sender: TObject);
    procedure sqlT_BONBeforePost(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure sqlT_BONCalcFields(DataSet: TDataSet);
    procedure cbVsiVezaniObratiClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
  private
    { Private declarations }
    procedure PostaviPregled;
  public
    { Public declarations }
    IzbraniObrat : Integer;
    procedure ObdelajT_BON;
  end;

var
  frmT_BON: TfrmT_BON;

implementation

{$R *.dfm}

uses DataObracun, Global_params, AsciiStandard, OdjavaGlob,
  UnitKonvertSQL, UnitListeREC, StrFunc, Appglob;

procedure TfrmT_BON.ObdelajT_BON;
var
  D : TDateTime;
begin
  with dmObracun do begin

    with cbObrat do begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
      IzbraniObrat := TekociObrat;
    end;


    cbObrat.Enabled := VecObratov_prm;
    if not cbObrat.Enabled then
      cbObrat.Style := csSimple;


    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);


    cbVsiVezaniObrati.Visible := VezaniObrati_prm;
    lblVezaniObrati.Visible := VezaniObrati_prm;
    cbVsiVezaniObratiClick(Self);


    ActiveControl := EditDatumOd;

    {PostaviPregled(Self);}

    ShowModal;

    sqlT_BON.Close;

  end;
end;

procedure TfrmT_BON.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'TURISTICNI_BONI', ImeDat) then begin
        SaveToAscii(sqlT_BON,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlT_BON,PotGosti_prm+'TURISTICNI_BONI.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmT_BON.btnTiskajClick(Sender: TObject);
begin
//  try
//    if QR_Racuni_TBON = nil then begin
//      QR_Racuni_TBON:=TQR_Racuni_TBON.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Racuni_TBON');
//      Prevedi_formo(19, QR_Racuni_TBON);
//    end;
//
//    TiskajRacune_TBON;
//  finally
//    QR_Racuni_TBON.Free;
//    QR_Racuni_TBON:=Nil;
//  end;
end;

procedure TfrmT_BON.cbObratChange(Sender: TObject);
begin
  try
    with dmObracun do begin
      IzbraniObrat := dmObracun.SifraObrataIzPozicije(cbObrat.ItemIndex);
    end;

    cbVsiVezaniObratiClick(Self);
  except
  end;
end;

procedure TfrmT_BON.cbVsiVezaniObratiClick(Sender: TObject);
begin
  if cbVsiVezaniObrati.Checked then
    lblVezaniObrati.Caption := SeznamVezanihObratov(IzbraniObrat)
  else
    lblVezaniObrati.Caption := '';
  PostaviPregled;
end;

procedure TfrmT_BON.cxGrid2Enter(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;

  PostaviPregled;
end;

procedure TfrmT_BON.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;
end;

procedure TfrmT_BON.PostaviPregled;
var
  Stavek : string;
begin
  inherited;
  with dmObracun do begin
    sqlT_BON.Close;

    if MsSql then
      Stavek := sqlOsn_ms.SQL.Text
    else
      Stavek := sqlOsn.SQL.Text;

    if rgIzbira.ItemIndex = 0 then
      Stavek := Stavek + ' and coalesce(RP.DATUM_UPDATE, RP.DATUM_PLAC) >= :DatumOd ' +
                         ' and coalesce(RP.DATUM_UPDATE, RP.DATUM_PLAC) <= :DatumDo '
    else
      Stavek := Stavek + ' and R.DATUM_RACUNA >= :DatumOd ' +
                         ' and R.DATUM_RACUNA <= :DatumDo ';

    Stavek := Stavek + ' and RP.OBRAT_ID :VezaniObrazi_replace ';

    Stavek := Stavek + ' order by PRIJAVA, DONATOR';

    Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);

    sqlT_BON.SQL.Text := Stavek;

    sqlT_BON.ParamByName('Obrat').AsInteger := IzbraniObrat;
    sqlT_BON.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlT_BON.ParamByName('DatumDo').AsDateTime := DatumDo+1;
    sqlT_BON.Open;

//    cxGrid2DBTableView1.Controller.FocusedColumnIndex := 7;
  end;

end;

procedure TfrmT_BON.sqlT_BONBeforePost(DataSet: TDataSet);
begin
//  if (sqlT_BON.State in [dsEdit, dsInsert]) then
//  begin
//    if MessageDlg('Ali jih želite shraniti spremembe?', mtConfirmation, [mbYes, mbNo], -1) = mrNo then
//    begin
////      sqlRacuni_TBON.CancelUpdates;
////      Abort;
//      sqlT_BON.Cancel;
//
//    end;
//  end;
end;

procedure TfrmT_BON.sqlT_BONCalcFields(DataSet: TDataSet);
begin
  with dmObracun do begin
    if sqlT_BONRACUN_ID.AsInteger<>0 then
      case sqlT_BONRACUN_ZAP.AsInteger of
        0 :  sqlT_BON['Opis_zapored'] := Koncni_str
        else sqlT_BON['Opis_zapored'] := IntToStr(sqlT_BON['RACUN_ZAP']) + Vmesni_str;
      end;

  end;
end;

end.
