unit FormStat_TG_TP;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, MipsComp, 
  Wwquery, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmStat_TG_TP = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label1: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    Label6: TLabel;
    Label2: TLabel;
    SkupPromet: TEdit;
    grdPrij_Rez: TwwDBGrid;
    SkupProm_Z: TEdit;
    SkupProm_T: TEdit;
    SkupNoc: TEdit;
    SkupProm_H: TEdit;
    SkupProm_D: TEdit;
    Label3: TLabel;
    EditObrat: TEdit;
    cbVsiObrati: TCheckBox;
    BitBtn1: TBitBtn;
    sqlOsnova: TFDQuery;
    Label7: TLabel;
    Panel1: TPanel;
    cb_TG: TCheckBox;
    cb_TP: TCheckBox;
    cb_Drz: TCheckBox;
    cb_PK: TCheckBox;
    sqlOsnovaSinS: TFDQuery;
    sqlOnsSinS_Olimje: TFDQuery;
    SkupPrij: TEdit;
    cb_Obrat: TCheckBox;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdPrij_RezEnter(Sender: TObject);
    procedure grdPrij_RezCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    S_Noc,S_Prij : LongInt;
    S_Prom_H,S_Prom_D,S_Prom_Z,S_Prom_T,S_Promet : Double;
    OdObrata,DoObrata : LongInt;

    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajStat_TG_TP;
  end;

var
  frmStat_TG_TP: TfrmStat_TG_TP;

implementation

uses
  DataObracun, DataSQL, AppGlob, UnitKonvertSQL, FormQR_Stat_TG_TP, 
  Global_params, AsciiStandard, OdjavaGlob, DataZased;

{$R *.DFM}

procedure TfrmStat_TG_TP.ObdelajStat_TG_TP;
var
  D : TDateTime;

begin
  with dmZased do begin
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

    cb_TP.Checked := TipPrograma_prm;

    cb_PK.Checked := false;
    if not TipProdKanal_prm then begin
      cb_PK.Visible := false;
      cb_Drz.Left := cb_PK.Left;
      Panel1.Width := 344;
    end;


    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    SkupPrij.Text   := '';
    SkupNoc.Text    := '';
    SkupProm_H.Text := '';
    SkupProm_D.Text := '';
    SkupProm_Z.Text := '';
    SkupProm_T.Text := '';
    SkupPromet.Text := '';


    ActiveControl := EditDatumOd;

    ShowModal;

    sqlStatTG_TP.Close;
  end;
end;

procedure TfrmStat_TG_TP.PostaviPregled;
var
  GlavaStr,NogaStr : string;

  procedure DolociSkupneVrednosti;
  begin
    with dmZased do begin
      S_Prij := 0;
      S_Noc := 0;
      S_Prom_H := 0;
      S_Prom_D := 0;
      S_Prom_Z := 0;
      S_Prom_T := 0;
      S_Promet := 0;

      sqlStatTG_TP.DisableControls;
      sqlStatTG_TP.First;

      while not sqlStatTG_TP.Eof do begin

        S_Prij := S_Prij + sqlStatTG_TPPRIJAVE.AsInteger;
        S_Noc  := S_Noc  + sqlStatTG_TPNOCITVE.AsInteger;
        S_Prom_H := S_Prom_H + sqlStatTG_TPPROMET_H.AsFloat;
        S_Prom_D := S_Prom_D + sqlStatTG_TPPROMET_D.AsFloat;
        S_Prom_Z := S_Prom_Z + sqlStatTG_TPPROMET_Z.AsFloat;
        S_Prom_T := S_Prom_T + sqlStatTG_TPPROMET_T.AsFloat;
        S_Promet := S_Promet + sqlStatTG_TPPROMET.AsFloat;

        sqlStatTG_TP.Next;
      end;

      sqlStatTG_TP.First;
      sqlStatTG_TP.EnableControls;


      SkupPrij.Text := IntToStr(S_Prij);
      SkupNoc.Text  := IntToStr(S_Noc);

      SkupProm_H.Text := FormatFloat('###,###,##0.00',S_Prom_H);
      SkupProm_D.Text := FormatFloat('###,###,##0.00',S_Prom_D);
      SkupProm_Z.Text := FormatFloat('###,###,##0.00',S_Prom_Z);
      SkupProm_T.Text := FormatFloat('###,###,##0.00',S_Prom_T);
      SkupPromet.Text := FormatFloat('###,###,##0.00',S_Promet);

    end;
  end;

begin
  with dmZased do begin
    if cbVsiObrati.Checked then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := TekociObrat;
      DoObrata := TekociObrat;
    end;


    GlavaStr := 'SELECT ';

    if cb_Obrat.Checked then
      GlavaStr := GlavaStr + 'STR_MESTO.NAZIV as StrMesto,'
    else
      GlavaStr := GlavaStr + '''O                             '' as StrMesto,';

    if cb_TG.Checked then
      GlavaStr := GlavaStr + 'TIP_GOST.NAZIV as TipGosta,'
    else
      GlavaStr := GlavaStr + '''G                             '' as TipGosta,';

    if cb_TP.Checked then
      GlavaStr := GlavaStr + 'TIP_PROGRAM.NAZIV as TipPrograma,'
    else
      GlavaStr := GlavaStr + '''P                             '' as TipPrograma,';

    if cb_PK.Checked then
      GlavaStr := GlavaStr + 'TIP_PRODKANAL.NAZIV as ProdKanal,'
    else
      GlavaStr := GlavaStr + '''K                             '' as ProdKanal,';

    if cb_Drz.Checked then
      GlavaStr := GlavaStr + 'DRZAVA.OZNAKA as Drzava,'
    else
      GlavaStr := GlavaStr + '''D    '' as Drzava,';


    if cb_Obrat.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
      NogaStr :=  ' GROUP BY ';


    if Kriterij_prm AND (Recepcija_prm<>'PALACE') AND (not MsSQL) then begin

      if cb_Obrat.Checked then
        NogaStr := NogaStr + 'STR_MESTO.NAZIV, ';

      if cb_TG.Checked then
        NogaStr := NogaStr + 'SS.TIP_GOST_ID,TIP_GOST.NAZIV, ';

      if cb_TP.Checked then
        NogaStr := NogaStr + 'SS.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV, ';

      if cb_PK.Checked then
        NogaStr := NogaStr + 'SS.TIP_PK_ID,TIP_PRODKANAL.NAZIV, ';

      if cb_Drz.Checked then
        NogaStr := NogaStr + 'SS.DRZAVA_ID,DRZAVA.OZNAKA, ';

      if cb_Obrat.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
        NogaStr := copy(NogaStr,1,Length(NogaStr)-2);

      if cb_Obrat.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
        NogaStr := NogaStr + ' ORDER BY ';

      if cb_Obrat.Checked then
        NogaStr := NogaStr + 'STR_MESTO.NAZIV, ';

      if cb_TG.Checked then
        NogaStr := NogaStr + 'SS.TIP_GOST_ID, ';

      if cb_TP.Checked then
        NogaStr := NogaStr + 'SS.TIP_PROGRAM_ID, ';

      if cb_PK.Checked then
        NogaStr := NogaStr + 'SS.TIP_PK_ID, ';

      if cb_Drz.Checked then
        NogaStr := NogaStr + 'SS.DRZAVA_ID, ';

      if cb_Obrat.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
        NogaStr := copy(NogaStr,1,Length(NogaStr)-2);


    end
    else begin

      if cb_Obrat.Checked then
        NogaStr := NogaStr + 'STR_MESTO.NAZIV, ';

      if cb_TG.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.TIP_GOST_ID,TIP_GOST.NAZIV, ';

      if cb_TP.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.PROGRAM_ID,TIP_PROGRAM.NAZIV, ';

      if cb_PK.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.TIP_PK_ID,TIP_PRODKANAL.NAZIV, ';

      if cb_Drz.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.DRZAVA_ID,DRZAVA.OZNAKA, ';


      if cb_Obrat.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
        NogaStr := copy(NogaStr,1,Length(NogaStr)-2);

      if cb_Obrat.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
        NogaStr := NogaStr + ' ORDER BY ';

      if cb_Obrat.Checked then
        NogaStr := NogaStr + 'STR_MESTO.NAZIV, ';

      if cb_TG.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.TIP_GOST_ID, ';

      if cb_TP.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.PROGRAM_ID, ';

      if cb_PK.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.TIP_PK_ID, ';

      if cb_Drz.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.DRZAVA_ID, ';

      if cb_Obrat.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
        NogaStr := copy(NogaStr,1,Length(NogaStr)-2);

    end;

    sqlStatTG_TP.Close;

    if Kriterij_prm AND (Recepcija_prm='OLIMJE') AND (not MsSQL) then
      sqlStatTG_TP.SQL.Text := GlavaStr +
                               sqlOnsSinS_Olimje.SQL.Text +
                               NogaStr

    else if Kriterij_prm AND (Recepcija_prm<>'PALACE') AND (not MsSQL) then
      sqlStatTG_TP.SQL.Text := GlavaStr +
                               sqlOsnovaSinS.SQL.Text +
                               NogaStr

    else
      sqlStatTG_TP.SQL.Text := GlavaStr +
                               sqlOsnova.SQL.Text +
                               NogaStr;

    sqlStatTG_TP.ParamByName('OdObrat').AsInteger := OdObrata;
    sqlStatTG_TP.ParamByName('DoObrat').AsInteger := DoObrata;
    sqlStatTG_TP.ParamByName('OdDatum').AsDateTime := DatumOd;
    sqlStatTG_TP.ParamByName('DoDatum').AsDateTime:= DatumDo;

    sqlStatTG_TP.Prepare;
    sqlStatTG_TP.Open;

    sqlStatTG_TPSTRMESTO.Visible := cbVsiObrati.Checked AND cb_Obrat.Checked;
    sqlStatTG_TPTIPGOSTA.Visible := cb_TG.Checked;
    sqlStatTG_TPTIPPROGRAMA.Visible := cb_TP.Checked;
    sqlStatTG_TPPRODKANAL.Visible := cb_PK.Checked;
    sqlStatTG_TPDRZAVA.Visible := cb_Drz.Checked;

  end;

  DolociSkupneVrednosti;
end;

procedure TfrmStat_TG_TP.EditDatumOdExit(Sender: TObject);
begin
  with dmZased do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmStat_TG_TP.EditDatumDoExit(Sender: TObject);
begin
  with dmZased do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmStat_TG_TP.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Stat_tipi_TG_TP = nil then begin
      QR_Stat_tipi_TG_TP:=TQR_Stat_tipi_TG_TP.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Stat_tipi_TG_TP');
      Prevedi_formo(19, QR_Stat_tipi_TG_TP);
    end;

    TiskajStatistiko_TG_TP;
  finally
    QR_Stat_tipi_TG_TP.Free;
    QR_Stat_tipi_TG_TP:=Nil;
  end;
end;

procedure TfrmStat_TG_TP.grdPrij_RezEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmStat_TG_TP.grdPrij_RezCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
 { if Field.Index in [2,3,4] then begin
    AFont.Color := clBlue;
  end
  else if Field.Index in [8,9,10,11] then begin
    AFont.Style := [fsBold];
  end;
{  if Field.Index in [1,2,3] then begin
    AFont.Color := clBlue;
  end
  else if Field.Index in [7,8,9,10] then begin
    AFont.Style := [fsBold];
  end;}
end;

procedure TfrmStat_TG_TP.cbVsiObratiClick(Sender: TObject);
begin
  with dmZased do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
  ActiveControl := grdPrij_Rez;
end;

procedure TfrmStat_TG_TP.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmZased.PodajImeExcel(PotGosti_prm, 'STATISTIKA_TG_TP', ImeDat) then begin
        SaveToAscii(dmZased.sqlStatTG_TP,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(dmZased.sqlStatTG_TP,PotGosti_prm+'STATISTIKA_TG_TP.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
