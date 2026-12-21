unit FormStat_rezerv;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, ExtCtrls, DBCGrids, StdCtrls, Mask, DBCtrls,
  //mxstore, mxDB, mxtables, mxpivsrc, mxgrid,
  Grids,  ComCtrls, Buttons, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmStat_rezerv = class(TForm)
    pnlGlava: TPanel;
    sqlStat_rezerv: TFDQuery;
    //dcStat_rezerv: TDecisionCube;
    //dsStat_rezerv: TDecisionSource;
    //DecisionGrid1: TDecisionGrid;
    //DecisionPivot1: TDecisionPivot;
    StatusBar1: TStatusBar;
    Label2: TLabel;
    EditObrat: TEdit;
    Label4: TLabel;
    EditDatumOd: TMaskEdit;
    Label5: TLabel;
    EditDatumDo: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    sqlStat_rezervNAZIV: TStringField;
    sqlStat_rezervNAZIV_TG: TStringField;
    sqlStat_rezervNAZIV_TP: TStringField;
    sqlStat_rezervSTORITEV: TStringField;
    sqlStat_rezervDATUM_ZAC: TDateTimeField;
    sqlStat_rezervKOLIKO_SOB: TFloatField;
    sqlStat_rezervKOLIKO_OSEB: TFloatField;
    sqlStat_rezervPARTNER: TStringField;
    sqlStat_rezervTIP_OBROK_P: TStringField;
    btnTiskaj: TBitBtn;
    btnTiskaj_S: TBitBtn;
    btnPrikaz: TBitBtn;
    sqlStat_kat: TFDQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    DateTimeField1: TDateTimeField;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    StringField5: TStringField;
    StringField6: TStringField;
    sqlStat_rezervCENIK: TStringField;
    sqlStat_rezervNAZIV_OSEBA: TStringField;
    cbVsiObrati: TCheckBox;
    sqlStat_rezervNAZIV_OBR: TStringField;
    sqlStat_rezervNAZIV_DRZ: TStringField;
    BitBtn1: TBitBtn;
    sqlStatExcel: TFDQuery;
    sqlStatExcelNAZIV_OBR: TStringField;
    sqlStatExcelNAZIV_TG: TStringField;
    sqlStatExcelNAZIV_DRZ: TStringField;
    sqlStatExcelDATUM_ZAC: TDateTimeField;
    sqlStatExcelKOLIKO_SOB: TFloatField;
    sqlStatExcelKOLIKO_OSEB: TFloatField;
    Panel4: TPanel;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure DecisionGrid1Enter(Sender: TObject);
    procedure dsStat_rezervLayoutChange(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnTiskaj_SClick(Sender: TObject);
    procedure btnPrikazClick(Sender: TObject);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    ID_oper : byte;
    procedure PostaviPregled;
  public
    { Public declarations }
    OdObrata,DoObrata : LongInt;
    procedure ObdelajStatistiko_rezervacij(ID : byte);
  end;

var
  frmStat_rezerv: TfrmStat_rezerv;

implementation

uses
  DataObracun, FormQR_Stat_rezerv, UnitKonvertSQL, Global_params, AsciiStandard, 
  OdjavaGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmStat_rezerv.ObdelajStatistiko_rezervacij(ID : byte);
begin
  with dmObracun do begin
    if VecObratov_prm then begin
      cbVsiObrati.Visible := true;
      if Recepcija_prm = 'PALACE' then begin
        cbVsiObrati.Checked := false;
        EditObrat.Text := NazivObrata(TekociObrat);
      end
      else begin
        cbVsiObrati.Checked := true;
        EditObrat.Text := NazivObrata(OceObrat);
      end;
    end
    else begin
      cbVsiObrati.Visible := false;
      cbVsiObrati.Checked := false;
      EditObrat.Text := NazivObrata(TekociObrat);
    end;

    ID_oper := ID;

    if ID_oper=1 then begin
    end
    else begin
      DatumOd := Date;
      DatumDo := Date + 7;
    end;

    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    ActiveControl := EditDatumOd;
    {try
      PostaviPregled;
    except
    end;}

    ShowModal;

    if sqlStat_rezerv.Active = true then
      sqlStat_rezerv.Close;
  end;
end;

procedure TfrmStat_rezerv.PostaviPregled;
begin
  with dmObracun do begin
    if cbVsiObrati.Checked then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := TekociObrat;
      DoObrata := TekociObrat;
    end;

    if ID_oper=1 then
      sqlStat_rezerv.SQL.Text := sqlStat_kat.SQL.Text;

    sqlStat_rezerv.Close;
    sqlStat_rezerv.ParamByName('ObrOd').AsInteger := OdObrata;
    sqlStat_rezerv.ParamByName('ObrDo').AsInteger := DoObrata;
    sqlStat_rezerv.paramByName('DOd').AsDateTime:=DatumOd;
    sqlStat_rezerv.paramByName('DDo').AsDateTime:=DatumDo;
    if ID_oper=1 then begin
      sqlStat_rezerv.ParamByName('KATOD').AsInteger := KategorijaOd;
      sqlStat_rezerv.ParamByName('KATDO').AsInteger := KategorijaDo;
    end;

    try
      sqlStat_rezerv.Prepare;
      sqlStat_rezerv.Open;

      //TStringGrid(DecisionGrid1).ColWidths[0] := 150;
    except
      sqlStat_rezerv.Close;
    end;
  end;
end;

procedure TfrmStat_rezerv.dsStat_rezervLayoutChange(Sender: TObject);
var
  I,K : integer;
begin
  K := 0;
  {
  if dsStat_rezerv.GetState(0) = dmOpen then Inc(K);
  if dsStat_rezerv.GetState(1) = dmOpen then Inc(K);
  if dsStat_rezerv.GetState(2) = dmOpen then Inc(K);
  if dsStat_rezerv.GetState(3) = dmOpen then Inc(K);
  }
{  if dsStat_rezerv.GetState(4) = dmOpen then Inc(K);}


  for I:=1 to K do
    //TStringGrid(DecisionGrid1).ColWidths[I-1] := 150;
end;

procedure TfrmStat_rezerv.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmStat_rezerv.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmStat_rezerv.DecisionGrid1Enter(Sender: TObject);
begin
  {PostaviPregled;}
end;

procedure TfrmStat_rezerv.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Stat_rezerv = nil then begin
      QR_Stat_rezerv:=TQR_Stat_rezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Stat_rezerv');
      Prevedi_formo(19, QR_Stat_rezerv);
    end;

    TiskajStatistikoRezervacij(ID_oper,1);
  finally
    QR_Stat_rezerv.Free;
    QR_Stat_rezerv:=Nil;
  end;
end;

procedure TfrmStat_rezerv.btnTiskaj_SClick(Sender: TObject);
begin
  try
    if QR_Stat_rezerv = nil then begin
      QR_Stat_rezerv:=TQR_Stat_rezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Stat_rezerv');
      Prevedi_formo(19, QR_Stat_rezerv);
    end;

    TiskajStatistikoRezervacij(ID_oper,2);
  finally
    QR_Stat_rezerv.Free;
    QR_Stat_rezerv:=Nil;
  end;
end;

procedure TfrmStat_rezerv.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmStat_rezerv.cbVsiObratiClick(Sender: TObject);
begin
  with dmObracun do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
end;

procedure TfrmStat_rezerv.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;

  procedure SproziStavek;
  begin
    with dmObracun do begin
      if cbVsiObrati.Checked then begin
        OdObrata := Integer(SeznamObratov.Objects[0]);
        DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
      end
      else begin
        OdObrata := TekociObrat;
        DoObrata := TekociObrat;
      end;

      if ID_oper=1 then
        sqlStat_rezerv.SQL.Text := sqlStat_kat.SQL.Text;

      sqlStatExcel.SQL.Text := 'select DATUM_ZAC, NAZIV_OBR, NAZIV_TG, NAZIV_DRZ, '+
                                      'SUM(KOLIKO_SOB) as KOLIKO_SOB, '+
                                      'SUM(KOLIKO_OSEB) as KOLIKO_OSEB '+
                               ' from ( '+
                                sqlStat_rezerv.SQL.Text +
                               ' ) where NAZIV_OBR<>'' '' '+
                               ' group by DATUM_ZAC, NAZIV_OBR, NAZIV_TG, NAZIV_DRZ'+
                               ' order by DATUM_ZAC, NAZIV_OBR, NAZIV_TG, NAZIV_DRZ';

      sqlStatExcel.Close;
      sqlStatExcel.ParamByName('ObrOd').AsInteger := OdObrata;
      sqlStatExcel.ParamByName('ObrDo').AsInteger := DoObrata;
      sqlStatExcel.paramByName('DOd').AsDateTime:=DatumOd;
      sqlStatExcel.paramByName('DDo').AsDateTime:=DatumDo;
      if ID_oper=1 then begin
        sqlStatExcel.ParamByName('KATOD').AsInteger := KategorijaOd;
        sqlStatExcel.ParamByName('KATDO').AsInteger := KategorijaDo;
      end;
      sqlStatExcel.Prepare;
      sqlStatExcel.Open;
    end;
  end;

begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'PRIHODI_PO_DNEVIH', ImeDat) then begin
        SproziStavek;
        SaveToAscii(sqlStatExcel,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SproziStavek;
      SaveToAscii(sqlStatExcel,PotGosti_prm+'PRIHODI_PO_DNEVIH.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;
    sqlStatExcel.Close;

  except
  end;
end;

end.
