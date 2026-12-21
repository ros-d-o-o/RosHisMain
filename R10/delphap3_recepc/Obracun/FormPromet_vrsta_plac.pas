unit FormPromet_vrsta_plac;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPromet_vrsta_plac = class(TForm)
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
    Label2: TLabel;
    Label3: TLabel;
    SkupNoci: TEdit;
    SkupPromH: TEdit;
    SkupCena_S: TEdit;
    EditObrat: TEdit;
    SkupSob: TEdit;
    grdPromet_tg: TwwDBGrid;
    sqlPromet: TFDQuery;
    SkupCena_N: TEdit;
    BitBtn1: TBitBtn;
    sqlPrometST_SOB: TFloatField;
    sqlPrometST_NOCI: TFloatField;
    sqlPrometZNESEK: TFloatField;
    sqlPrometPOPUST: TFloatField;
    SkupPopust: TEdit;
    SkupPromet: TEdit;
    sqlPrometCena_S: TFloatField;
    sqlPrometCena_N: TFloatField;
    sqlPrometPromet: TFloatField;
    sqlPrometVRSTA_PLACILA: TFloatField;
    sql_osn_biv: TFDQuery;
    sql_osn_noc: TFDQuery;
    Label9: TLabel;
    rgOblika: TRadioGroup;
    sqlPrometVrsta_pl: TStringField;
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
    S_Sob,S_Noc,
    S_PromH,S_Popust : Double;

    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajPromet_vrsta_plac;
  end;

var
  frmPromet_vrsta_plac: TfrmPromet_vrsta_plac;

implementation

uses
  DataObracun, DataSQL, Global_params, UnitKonvertSQL, AsciiStandard, 
  OdjavaGlob, UnitPrevod, FormQR_Prom_vrsta_plac, FormStylesRcp;

{$R *.DFM}

procedure TfrmPromet_vrsta_plac.ObdelajPromet_vrsta_plac;
var
  D : TDateTime;

begin
  with dmObracun do begin
    EditObrat.Text := NazivObrata(TekociObrat);

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    SkupSob.Text := '';
    SkupNoci.Text := '';
    SkupPromH.Text := '';
    SkupPopust.Text := '';
    SkupPromet.Text := '';
    SkupCena_S.Text := '';
    SkupCena_N.Text := '';

    rgOblika.ItemIndex := 1;

    ActiveControl := EditDatumOd;


    ShowModal;

    sqlPromet.Close;
  end;
end;

procedure TfrmPromet_vrsta_plac.PostaviPregled;

  procedure DolociSkupneVrednosti;
  begin
    S_Sob := 0;
    S_Noc := 0;
    S_PromH := 0;
    S_Popust := 0;

    sqlPromet.DisableControls;
    sqlPromet.First;

    while not sqlPromet.Eof do begin

      S_Sob := S_Sob + sqlPrometST_SOB.AsFloat;
      S_Noc := S_Noc + sqlPrometST_NOCI.AsFloat;
      S_PromH := S_PromH + sqlPrometZNESEK.AsFloat;
      S_Popust := S_Popust + sqlPrometPOPUST.AsFloat;

      sqlPromet.Next;
    end;

    sqlPromet.First;
    sqlPromet.EnableControls;

    SkupSob.Text := FormatFloat('###,###,##0',S_Sob);
    SkupNoci.Text := FormatFloat('###,###,##0',S_Noc);
    SkupPromH.Text := FormatFloat('###,###,##0.00',S_PromH);
    SkupPopust.Text := FormatFloat('###,###,##0.00',S_Popust);
    SkupPromet.Text := FormatFloat('###,###,##0.00',S_PromH - S_Popust);

    if S_Sob <> 0 then
      SkupCena_S.Text := FormatFloat('###,###,##0.00',((S_PromH-S_Popust)/S_Sob))
    else
      SkupCena_N.Text := '';

    if S_Noc <> 0 then
      SkupCena_N.Text := FormatFloat('###,###,##0.00',((S_PromH-S_Popust)/S_Noc))
    else
      SkupCena_N.Text := '';
  end;

begin
  {DolociSkupajNocitve;}

  if rgOblika.ItemIndex = 0 then
    sqlPromet.SQL.Text :=  sql_osn_biv.SQL.Text
  else
    sqlPromet.SQL.Text :=  sql_osn_noc.SQL.Text;


  with dmObracun do begin
    sqlPromet.Close;
    sqlPromet.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlPromet.ParamByName('OdDatum').AsDateTime := DatumOd;
    if rgOblika.ItemIndex = 0 then
      sqlPromet.ParamByName('DoDatum').AsDateTime:= DatumDo+1
    else
      sqlPromet.ParamByName('DoDatum').AsDateTime:= DatumDo;
    sqlPromet.Prepare;
    sqlPromet.Open;
  end;

  DolociSkupneVrednosti;
end;

procedure TfrmPromet_vrsta_plac.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmPromet_vrsta_plac.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmPromet_vrsta_plac.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Prom_vrsta_plac = nil then begin
      QR_Prom_vrsta_plac:=TQR_Prom_vrsta_plac.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Prom_vrsta_plac');
      Prevedi_formo(19, QR_Prom_vrsta_plac);
    end;

    TiskajPromet_vrsta_plac;
  finally
    QR_Prom_vrsta_plac.Free;
    QR_Prom_vrsta_plac:=Nil;
  end;
end;

procedure TfrmPromet_vrsta_plac.grdPromet_tgEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPromet_vrsta_plac.grdPromet_tgCalcCellColors(Sender: TObject;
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

procedure TfrmPromet_vrsta_plac.sqlPrometCalcFields(DataSet: TDataSet);
begin
  if sqlPromet['VRSTA_PLACILA'] = 0 then
    sqlPromet['VRSTA_PL'] := PrevedenTekst('Eksterno plaèilo')
  else if sqlPromet['VRSTA_PLACILA'] = 1 then
    sqlPromet['VRSTA_PL'] := PrevedenTekst('Interno plaèilo')
  else if sqlPromet['VRSTA_PLACILA'] = 2 then
    sqlPromet['VRSTA_PL'] := PrevedenTekst('Evidenèni voucher')
  else
    sqlPromet['VRSTA_PL'] := '?';

  sqlPromet['Promet'] := (sqlPrometZNESEK.AsFloat-sqlPrometPOPUST.AsFloat);

  if sqlPrometST_SOB.AsFloat <> 0 then begin
    if sqlPromet['VRSTA_PLACILA'] = 2 then
      sqlPromet['Cena_S'] := sqlPrometZNESEK.AsFloat / sqlPrometST_SOB.AsFloat
    else
      sqlPromet['Cena_S'] := (sqlPrometZNESEK.AsFloat-sqlPrometPOPUST.AsFloat) / sqlPrometST_SOB.AsFloat;
  end
  else
    sqlPromet['Cena_S'] := 0;


  if sqlPrometST_NOCI.AsFloat <> 0 then begin
    if sqlPromet['VRSTA_PLACILA'] = 2 then
      sqlPromet['Cena_N'] := sqlPrometZNESEK.AsFloat / sqlPrometST_NOCI.AsFloat
    else
      sqlPromet['Cena_N'] := (sqlPrometZNESEK.AsFloat-sqlPrometPOPUST.AsFloat) / sqlPrometST_NOCI.AsFloat;
  end
  else
    sqlPromet['Cena_N'] := 0;
end;

procedure TfrmPromet_vrsta_plac.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      ImeDat := 'PROMET_VP';

      if dmObracun.PodajImeExcel(PotGosti_prm, ImeDat, ImeDat) then begin
        SaveToAscii(sqlPromet,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlPromet,PotGosti_prm+'PROMET_VP.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
