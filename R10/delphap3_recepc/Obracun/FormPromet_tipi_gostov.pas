unit FormPromet_tipi_gostov;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPromet_tipi_gostov = class(TForm)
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
    dsPromet_tg: TwwDataSource;
    sqlPromet_tg: TFDQuery;
    Label2: TLabel;
    Label3: TLabel;
    SkupNoci: TEdit;
    SkupPromH: TEdit;
    SkupPromD: TEdit;
    SkupDajatv: TEdit;
    SkupZnesek: TEdit;
    SkupPopust: TEdit;
    SkupProcent: TEdit;
    SkupPovp: TEdit;
    EditObrat: TEdit;
    sqlPromet_tg_drz: TFDQuery;
    Label9: TLabel;
    rgOblika: TRadioGroup;
    SkupRacuni: TEdit;
    sqlPromet_tp: TFDQuery;
    sqlPromet_tp_drz: TFDQuery;
    grdPromet_tg: TwwDBGrid;
    sqlPromet: TFDQuery;
    sqlPrometNAZIV: TStringField;
    sqlPrometOZNAKA: TStringField;
    sqlPrometRACUNI: TFloatField;
    sqlPrometNOCITEV: TFloatField;
    sqlPrometZNESEK_H: TFloatField;
    sqlPrometZNESEK_D: TFloatField;
    sqlPrometZNESEK_T: TFloatField;
    sqlPrometPOPUST: TFloatField;
    sqlPrometZnesekRac: TFloatField;
    sqlPrometProcPop: TFloatField;
    sqlPrometPovpProm: TFloatField;
    sqlPrometZNESEK: TFloatField;
    sqlPrometPOPUST_R: TFloatField;
    SkupPromZ: TEdit;
    sqlPrometZNESEK_Z: TFloatField;
    BitBtn1: TBitBtn;
    Panel4: TPanel;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdPromet_tgEnter(Sender: TObject);
    procedure grdPromet_tgCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure sqlPrometCalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    ID_oper : byte;
    S_Rac,S_Noc : LongInt;
    S_PromH,S_PromD,S_PromZ,S_Dajat,S_Popust,S_Znesek : Double;

    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajPromet_tipi_gostov(ID : byte);
  end;

var
  frmPromet_tipi_gostov: TfrmPromet_tipi_gostov;

implementation

uses
  DataObracun, DataSQL, FormQR_Prom_tipi_gostov, Global_params, UnitKonvertSQL, 
  AsciiStandard, OdjavaGlob, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmPromet_tipi_gostov.ObdelajPromet_tipi_gostov(ID : byte);
var
  D : TDateTime;

begin
  ID_oper := ID;

  if ID_oper = 0 then
    Panel4.Caption := PrevedenTekst('PROMET PO TIPIH GOSTOV')
  else
    Panel4.Caption := PrevedenTekst('PROMET PO TIPIH PROGRAMOV');

  with dmObracun do begin
    EditObrat.Text := NazivObrata(TekociObrat);

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    SkupRacuni.Text := '';
    SkupNoci.Text := '';
    SkupPromH.Text := '';
    SkupPromD.Text := '';
    SkupPromZ.Text := '';
    SkupDajatv.Text := '';
    SkupPopust.Text := '';
    SkupZnesek.Text := '';
    SkupProcent.Text := '';
    SkupPovp.Text := '';

    ActiveControl := EditDatumOd;

    rgOblika.ItemIndex := 0;

    ShowModal;

    sqlPromet_tg.Close;
    sqlPromet_tg_drz.Close;
    sqlPromet_tp.Close;
    sqlPromet_tp_drz.Close;
  end;
end;

procedure TfrmPromet_tipi_gostov.PostaviPregled;

  procedure DolociSkupneVrednosti;
  begin
    S_Rac := 0;
    S_Noc := 0;
    S_PromH := 0;
    S_PromD := 0;
    S_PromZ := 0;
    S_Dajat := 0;
    S_Popust := 0;
    S_Znesek := 0;

    sqlPromet.DisableControls;
    sqlPromet.First;

    while not sqlPromet.Eof do begin

      S_Rac := S_Rac + sqlPrometRACUNI.AsInteger;
      S_Noc := S_Noc + sqlPrometNOCITEV.AsInteger;
      S_PromH := S_PromH + sqlPrometZNESEK_H.AsFloat;
      S_PromD := S_PromD + sqlPrometZNESEK_D.AsFloat;
      S_PromZ := S_PromZ + sqlPrometZNESEK_Z.AsFloat;
      S_Dajat := S_Dajat + sqlPrometZNESEK_T.AsFloat;
      S_Popust := S_Popust + sqlPrometPopust.AsFloat;
      S_Znesek := S_Znesek + sqlPrometZnesekRac.AsFloat;

      sqlPromet.Next;
    end;

    sqlPromet.First;
    sqlPromet.EnableControls;

    SkupRacuni.Text := IntToStr(S_Rac);
    SkupNoci.Text := IntToStr(S_Noc);
    SkupPromH.Text := FormatFloat('###,###,##0.00',S_PromH);
    SkupPromD.Text := FormatFloat('###,###,##0.00',S_PromD);
    SkupPromZ.Text := FormatFloat('###,###,##0.00',S_PromZ);
    SkupDajatv.Text := FormatFloat('###,###,##0.00',S_Dajat);
    SkupPopust.Text := FormatFloat('###,###,##0.00',S_Popust);
    SkupZnesek.Text := FormatFloat('###,###,##0.00',S_Znesek);

    if (S_Znesek+S_Popust-S_Dajat) <> 0 then
      SkupProcent.Text := FormatFloat('###,###,##0.00',
                          (S_Popust * 100 / (S_Znesek+S_Popust-S_Dajat)))
    else
      SkupProcent.Text := '';

    if S_Noc <> 0 then
      SkupPovp.Text := FormatFloat('###,###,##0.00',
                       ((S_Znesek-S_Dajat)/S_Noc))
    else
      SkupPovp.Text := '';
  end;

begin
  {DolociSkupajNocitve;}

  with dmObracun do begin
    if ID_oper = 0 then begin
      if rgOblika.ItemIndex = 0 then
        sqlPromet.SQL.Text :=  sqlPromet_tg.SQL.Text
      else
        sqlPromet.SQL.Text :=  sqlPromet_tg_drz.SQL.Text;
    end
    else begin
      if rgOblika.ItemIndex = 0 then
        sqlPromet.SQL.Text :=  sqlPromet_tp.SQL.Text
      else
        sqlPromet.SQL.Text :=  sqlPromet_tp_drz.SQL.Text;
    end;


    sqlPromet.Close;
    sqlPromet.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlPromet.ParamByName('OdDatum').AsDateTime := DatumOd;
    sqlPromet.ParamByName('DoDatum').AsDateTime:= DatumDo+1;
    sqlPromet.Prepare;
    sqlPromet.Open;
  end;

  DolociSkupneVrednosti;
end;

procedure TfrmPromet_tipi_gostov.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmPromet_tipi_gostov.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmPromet_tipi_gostov.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Prom_tipi_gostov = nil then begin
      QR_Prom_tipi_gostov:=TQR_Prom_tipi_gostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Prom_tipi_gostov');
      Prevedi_formo(19, QR_Prom_tipi_gostov);
    end;

    TiskajPromet_tipi_gostov(ID_oper);
  finally
    QR_Prom_tipi_gostov.Free;
    QR_Prom_tipi_gostov:=Nil;
  end;
end;

procedure TfrmPromet_tipi_gostov.grdPromet_tgEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPromet_tipi_gostov.grdPromet_tgCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  {if Field.Index in [1,2,3] then begin
    AFont.Color := clBlue;
  end
  else if Field.Index in [7,8,9,10] then begin
    AFont.Style := [fsBold];
  end;}
end;

procedure TfrmPromet_tipi_gostov.sqlPrometCalcFields(DataSet: TDataSet);
begin
  sqlPromet['ZnesekRac'] := sqlPrometZNESEK.AsFloat - sqlPrometPOPUST.AsFloat;

  if (sqlPrometZNESEK.AsFloat-sqlPrometZNESEK_T.AsFloat) <> 0 then
    sqlPromet['ProcPop'] := sqlPrometPOPUST.AsFloat * 100 /
                               (sqlPrometZNESEK.AsFloat-sqlPrometZNESEK_T.AsFloat)
  else
    sqlPromet['ProcPop'] := 0;


  if sqlPrometNOCITEV.AsInteger <> 0 then
    sqlPromet['PovpProm'] := (sqlPrometZnesekRac.AsFloat-sqlPrometZNESEK_T.AsFloat)
                                / sqlPrometNOCITEV.AsInteger
  else
    sqlPromet['PovpProm'] := 0;
end;

procedure TfrmPromet_tipi_gostov.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if ID_oper = 0 then
        ImeDat := 'PROMET_TG'
      else
        ImeDat := 'PROMET_TP';

      if dmObracun.PodajImeExcel(PotGosti_prm, ImeDat, ImeDat) then begin
        SaveToAscii(sqlPromet,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      if ID_oper = 0 then
        SaveToAscii(sqlPromet,PotGosti_prm+'PROMET_TG.CSV',true,true)
      else
        SaveToAscii(sqlPromet,PotGosti_prm+'PROMET_TP.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
