unit FormGosti_kreditor;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmGosti_kreditor = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    sqlRez_kred: TFDQuery;
    edOdKred: TEdit;
    Label3: TLabel;
    NazivOdKred: TEdit;
    Label7: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label2: TLabel;
    SkupPromet: TEdit;
    SkupNocitev: TEdit;
    Label8: TLabel;
    grdRez_kred: TDBGrid;
    dsRez_kred: TDataSource;
    Skup_D: TEdit;
    Skup_T: TEdit;
    Skup_H: TEdit;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    sqlRez_kredPRIJAVA_ID: TFloatField;
    sqlRez_kredGOST_ID: TFloatField;
    sqlRez_kredIME_GOSTA: TStringField;
    sqlRez_kredSOBA: TFloatField;
    sqlRez_kredPRIHOD: TDateTimeField;
    sqlRez_kredODHOD: TDateTimeField;
    sqlRez_kredTIP_GOST_ID: TFloatField;
    sqlRez_kredTIP_GOSTA: TStringField;
    sqlRez_kredTIP_PROGRAM_ID: TFloatField;
    sqlRez_kredTIP_PROGRAMA: TStringField;
    sqlRez_kredPOGODBA_ID: TFloatField;
    sqlRez_kredPARTNER_ID: TFloatField;
    sqlRez_kredPARTNER: TStringField;
    sqlRez_kredPLACNIK_ID: TFloatField;
    sqlRez_kredPLACNIK: TStringField;
    sqlRez_kredPROMET_H: TFloatField;
    sqlRez_kredPROMET_T: TFloatField;
    sqlRez_kredPROMET_D: TFloatField;
    sqlRez_kredOBRAT_ID: TFloatField;
    sqlRez_kredPromet_skup: TFloatField;
    sql_osn: TFDQuery;
    Label9: TLabel;
    edPog: TEdit;
    Label15: TLabel;
    EditObrat: TEdit;
    cbVsiObrati: TCheckBox;
    sql_osn_period: TFDQuery;
    sqlRez_kredNOCITEV: TFloatField;
    Label16: TLabel;
    rgPromet: TRadioGroup;
    sql_MS_period: TFDQuery;
    sql_MS: TFDQuery;
    BitBtn1: TBitBtn;
    sqlRez_kredDRZAVA: TStringField;
    Label17: TLabel;
    SkupSob: TEdit;
    Panel4: TPanel;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdRez_kredEnter(Sender: TObject);
    procedure sqlRez_kredCalcFields(DataSet: TDataSet);
    procedure edPogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    PogID, OdKreditor,DoKreditor : LongInt;
    S_H,S_D,S_T,S_Promet : Double;
    S_Nocitev,S_sob : LongInt;

    procedure PostaviPregled;
  public
    { Public declarations }
    OdObrat,DoObrat : LongInt;
    procedure ObdelajSeznamGostovPoPogodbi;
  end;

var
  frmGosti_kreditor: TfrmGosti_kreditor;

implementation

uses
  DataObracun, DataSQL, UnitListeREC, FormQR_Prom_kreditor, Global_params, 
  UnitKonvertSQL, FormQR_Gosti_kreditor, AppGlob, AsciiStandard, RecpGlob, 
  OdjavaGlob, StrFunc, FormStylesRcp;

{$R *.DFM}

procedure TfrmGosti_kreditor.ObdelajSeznamGostovPoPogodbi;
var
  D : TDateTime;

  procedure InitOdDoKreditor;
  begin
    PogID := 0;

    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';
    edPog.Text := '';

   { try
      dmSQL.Query('select PARTNER_ID,NAZIV from PARTNER where PARTNER_ID = ' +
                  '(select Min(PARTNER_ID) from PARTNER where TIP_PARTNER<10)', 'dbRecepc');
      if not dmSQL.Prazno then begin
        OdKreditor := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        edOdKred.Text := IntToStr(OdKreditor);
        NazivOdKred.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
      end;
    except
    end;

    try
      dmSQL.Query('select PARTNER_ID,NAZIV from PARTNER where PARTNER_ID = ' +
                  '(select Max(PARTNER_ID) from PARTNER where TIP_PARTNER<10)', 'dbRecepc');
      if not dmSQL.Prazno then begin
        DoKreditor := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        edDoKred.Text := IntToStr(DoKreditor);
        NazivDoKred.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
      end;
    except
    end;  }
  end;

  procedure InitOdDoObrat;
  begin
    OdObrat:=0;
    DoObrat:=999999999;

    with dmObracun do
      try
        OdObrat := Integer(SeznamObratov.Objects[0]);
        DoObrat := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
      except
      end;
  end;

begin
  with dmObracun do begin
    if VecObratov_prm then begin
      cbVsiObrati.Visible := true;
      cbVsiObrati.Checked := true;
      EditObrat.Text := NazivObrata(TekociObrat);
    end
    else begin
      cbVsiObrati.Visible := false;
      cbVsiObrati.Checked := false;
      EditObrat.Text := NazivObrata(TekociObrat);
    end;


    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    InitOdDoKreditor;
    InitOdDoObrat;


    SkupSob.Text := '';
    SkupNocitev.Text := '';
    Skup_H.Text := '';
    Skup_D.Text := '';
    Skup_T.Text := '';
    SkupPromet.Text := '';

    ActiveControl := EditDatumOd;

    ShowModal;

    sqlRez_kred.Close;
  end;
end;

procedure TfrmGosti_kreditor.PostaviPregled;
var
  OdK,DoK : LongInt;

  procedure DolociSkupneVrednosti;
  var
    Stavek : string;
  begin
    S_H := 0;
    S_D := 0;
    S_T := 0;
    S_Nocitev := 0;
    S_Promet := 0;
    S_sob := 0;

    sqlRez_kred.DisableControls;
    sqlRez_kred.First;
    while not sqlRez_kred.Eof do begin

      S_H  := S_H + sqlRez_kredPROMET_H.AsFloat;
      S_D  := S_D + sqlRez_kredPROMET_D.AsFloat;
      S_T  := S_T + sqlRez_kredPROMET_T.AsFloat;
      S_Nocitev := S_Nocitev + sqlRez_kredNOCITEV.AsInteger;
      S_Promet  := S_Promet + sqlRez_kredPromet_skup.AsFloat;

      sqlRez_kred.Next;
    end;
    sqlRez_kred.First;
    sqlRez_kred.EnableControls;

    Skup_H.Text := FormatFloat('###,###,##0.00',S_H);
    Skup_D.Text := FormatFloat('###,###,##0.00',S_D);
    Skup_T.Text := FormatFloat('###,###,##0.00',S_T);
    SkupNocitev.Text := IntToStr(S_Nocitev);
    SkupPromet.Text := FormatFloat('###,###,##0.00',S_Promet);

    try
      Stavek := sqlRez_kred.SQL.Text;
      Stavek := Replace(Stavek, ':Tec_prm', IntToStr(SrednjiTecaj_prm), False);
      Stavek := Replace(Stavek, ':Danes', FormatSQLDate(Date), False);
      Stavek := Replace(Stavek, ':OdObr', IntToStr(OdObrat), False);
      Stavek := Replace(Stavek, ':DoObr', IntToStr(DoObrat), False);
      Stavek := Replace(Stavek, ':DatOd', FormatSQLDate(dmObracun.DatumOd), False);
      Stavek := Replace(Stavek, ':DatDo', FormatSQLDate(dmObracun.DatumDo+1), False);

      dmSQL.Query('select count(distinct soba) stev_sob, count(1) prod_sob from ( '+
                  ' select distinct p.soba, datum.datum from ( '+
                     Stavek +
                  ') p, datum '+
                  'where datum.datum between p.prihod and p.odhod-1 '+
                  ' and datum.datum between '+FormatSQLDate(dmObracun.DatumOd)+
                                      ' and '+FormatSQLDate(dmObracun.DatumDo)+')', 'dbRecepc');
      if not dmSQL.Prazno then begin
        S_sob := dmSQL.SQL.FieldByName('prod_sob').AsInteger;
        SkupSob.Text := IntToStr(S_sob);
      end;
    except
    end;

  end;

begin
  with dmObracun do begin
    if cbVsiObrati.Checked then begin
      try
        OdObrat := Integer(SeznamObratov.Objects[0]);
        DoObrat := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
      except
      end;
    end
    else begin
      OdObrat:=TekociObrat;
      DoObrat:=TekociObrat;
    end;

    if (OdKreditor<>0) OR (DoKreditor<>0) then begin
      if (OdKreditor<>0) then
        OdK := OdKreditor
      else
        OdK := DoKreditor;
      if (DoKreditor<>0) then
        DoK := DoKreditor
      else
        DoK := OdKreditor;
    end
    else begin
      OdK := 1;
      DoK := 99999999;
    end;


    sqlRez_kred.Close;
    sqlRez_kred.SQL.Clear;
    if rgPromet.ItemIndex = 1 then begin
      if MsSQL then
        sqlRez_kred.SQL.Text := sql_MS.SQL.Text
      else
        sqlRez_kred.SQL.Text := sql_osn.SQL.Text
    end
    else begin
      if MsSQL then
        sqlRez_kred.SQL.Text := sql_MS_period.SQL.Text
      else
        sqlRez_kred.SQL.Text := sql_osn_period.SQL.Text;
    end;

    if PogID <> 0 then
      sqlRez_kred.SQL.Text := sqlRez_kred.SQL.Text + ' and REZERVACIJA.POGODBA_ID = '+ IntToStr(PogID)
    else if OdKreditor <> 0 then
      sqlRez_kred.SQL.Text := sqlRez_kred.SQL.Text + ' and REZERVACIJA.PARTNER_ID = '+ IntToStr(OdK);

    sqlRez_kred.SQL.Text := sqlRez_kred.SQL.Text + ' and PRIJAVA.DAT_PRI <= :DatDo '+
                                                   ' and PRIJAVA.DAT_ODH > :DatOd';


    sqlRez_kred.ParamByName('Tec_prm').AsInteger := SrednjiTecaj_prm;
    sqlRez_kred.ParamByName('Danes').AsDateTime:= Date;
    sqlRez_kred.ParamByName('OdObr').AsInteger := OdObrat;
    sqlRez_kred.ParamByName('DoObr').AsInteger := DoObrat;
    sqlRez_kred.ParamByName('DatOd').AsDateTime := DatumOd;
    sqlRez_kred.ParamByName('DatDo').AsDateTime := DatumDo+1;


    sqlRez_kred.Prepare;
    sqlRez_kred.Open;
  end;

  DolociSkupneVrednosti;
end;

procedure TfrmGosti_kreditor.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmGosti_kreditor.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmGosti_kreditor.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  OdKreditor := SifK;
                  edOdKred.Text := IntToStr(SifK);
                  NazivOdKred.Text := NazK;
                end;
    VK_BACK   : begin
                  OdKreditor := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end;
end;

procedure TfrmGosti_kreditor.edDoKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  DoKreditor := SifK;
                  edDoKred.Text := IntToStr(SifK);
                  NazivDoKred.Text := NazK;
                end;
    VK_BACK   : begin
                  DoKreditor := 0;
                  edDoKred.Text := '';
                  NazivDoKred.Text := '';
                end;
  end;
end;

procedure TfrmGosti_kreditor.edPogKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Pogodba,Partner : LongInt;
  Naziv : string;
begin
  case Key of
    VK_F2     : if ListaPogodb(OdKreditor, Pogodba,Partner,Naziv) then begin
                  edPog.Text := IntToStr(Pogodba);
                  PogID := Pogodba;
                  OdKreditor := Partner;
                  edOdKred.Text := IntToStr(OdKreditor);
                  NazivOdKred.Text := NazivPartnerja(OdKreditor);
                end;
    VK_BACK   : begin
                  PogID := 0;
                  edPog.Text := '';
                end;
  end;
end;

procedure TfrmGosti_kreditor.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Gosti_kreditor = nil then begin
      QR_Gosti_kreditor:=TQR_Gosti_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Gosti_kreditor');
      Prevedi_formo(19, QR_Gosti_kreditor);
    end;

    TiskajSeznamGostiKreditorjev;
  finally
    QR_Gosti_kreditor.Free;
    QR_Gosti_kreditor:=Nil;
  end;
end;

procedure TfrmGosti_kreditor.grdRez_kredEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmGosti_kreditor.sqlRez_kredCalcFields(DataSet: TDataSet);
begin
//  sqlRez_kredNocitev.AsInteger := Trunc(sqlRez_kredODHOD.AsDateTime) - Trunc(sqlRez_kredPRIHOD.AsDateTime);

  sqlRez_kredPromet_skup.AsFloat := sqlRez_kredPROMET_H.AsFloat +
                                    sqlRez_kredPROMET_T.AsFloat +
                                    sqlRez_kredPROMET_D.AsFloat;
end;

procedure TfrmGosti_kreditor.cbVsiObratiClick(Sender: TObject);
begin
  with dmObracun do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
end;

// Igor 22.11.2013 >>
procedure TfrmGosti_kreditor.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try
    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'KREDITORJI_POGODBA', ImeDat) then begin
        SaveToAscii(sqlRez_kred,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlRez_kred ,PotGosti_prm+'KREDITORJI_POGODBA.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;
// Igor 22.11.2013 <<

end.
