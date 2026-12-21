unit FormStat_TG_TP;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmStat_TG_TP = class(TForm)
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
    cbMeseci: TCheckBox;
    Panel4: TPanel;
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
  Global_params, AsciiStandard, OdjavaGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmStat_TG_TP.ObdelajStat_TG_TP;
var
  D : TDateTime;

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

// Igor 10.06.2013 >> ok
    if MsSql then
      sqlStatTG_TPDRZAVA.DisplayWidth := 30;
// Igor 10.06.2013 <<

    ActiveControl := EditDatumOd;

    ShowModal;

    sqlStatTG_TP.Close;
  end;
end;

procedure TfrmStat_TG_TP.PostaviPregled;
var
  GlavaStr,NogaStr : string;

  procedure DolociSkupajNocitve;
  begin
    with dmObracun do begin
      Sum_Noci := 0;

      try
        if Kriterij_prm AND (Recepcija_prm<>'PALACE') AND (not MsSQL) then
          dmSQL.Query('select sum(SINT_STORITVE.KOLICINA) as Nocitve ' +
                        'from SINT_STORITVE ' +
                       'where SINT_STORITVE.VRSTA_STORITVE = 1 '+
                        ' and SINT_STORITVE.OBRAT_ID>=' + IntToStr(OdObrata)+
                        ' and SINT_STORITVE.OBRAT_ID<=' + IntToStr(DoObrata)+
                        ' and SINT_STORITVE.DATUM>='+FormatSQLDate(DatumOd) +
                        ' and SINT_STORITVE.DATUM<='+FormatSQLDate(DatumDo), 'dbRecepc')
        else
          dmSQL.Query('select sum(SINT_GOSTI.STEV_NOCITEV) as Nocitve ' +
                        'from SINT_GOSTI ' +
                       'where SINT_GOSTI.OBRAT_ID>=' + IntToStr(OdObrata)+
                        ' and SINT_GOSTI.OBRAT_ID<=' + IntToStr(DoObrata)+
                        ' and SINT_GOSTI.DATUM>='+FormatSQLDate(DatumOd) +
                        ' and SINT_GOSTI.DATUM<='+FormatSQLDate(DatumDo), 'dbRecepc');

        if not dmSQL.Prazno then
          Sum_Noci := dmSQL.SQL.FieldByName('Nocitve').AsInteger;
      except
      end;
    end;
  end;

  procedure DolociSkupneVrednosti;
  begin
    with dmObracun do begin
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
  with dmObracun do begin
    if cbVsiObrati.Checked then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := TekociObrat;
      DoObrata := TekociObrat;
    end;

    DolociSkupajNocitve;

    if MsSql then
      GlavaStr := 'SELECT '
    else
      GlavaStr := 'SELECT /*+ cursor_sharing_exact */ ';


    if cb_Obrat.Checked then
      GlavaStr := GlavaStr + 'STR_MESTO.NAZIV as StrMesto,'
    else
      GlavaStr := GlavaStr + '''O                             '' as StrMesto,';

    if MsSQL then begin
      if cbMeseci.Checked then
        GlavaStr := GlavaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,SINT_GOSTI.DATUM))),2)+''-''+DATENAME(month,SINT_GOSTI.DATUM),1,6)) as Mesec, '
      else
        GlavaStr := GlavaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,GETDATE()))),2)+''-''+DATENAME(month,GETDATE()),1,6)) as Mesec, ';
    end
    else if Kriterij_prm AND (Recepcija_prm<>'PALACE')then begin
      if cbMeseci.Checked then
        GlavaStr := GlavaStr + 'RPAD(SUBSTR(TO_CHAR(SS.DATUM,''MM'')||''-''||TO_CHAR(SS.DATUM,''MON''),1,6),6) as Mesec, '
      else
        GlavaStr := GlavaStr + 'RPAD(SUBSTR(TO_CHAR(SysDate,''MM'')||''-''||TO_CHAR(SysDate,''MON''),1,6),6) as Mesec, ';
    end
    else begin
      if cbMeseci.Checked then
        GlavaStr := GlavaStr + 'RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,''MM'')||''-''||TO_CHAR(SINT_GOSTI.DATUM,''MON''),1,6),6) as Mesec, '
      else
        GlavaStr := GlavaStr + 'RPAD(SUBSTR(TO_CHAR(SysDate,''MM'')||''-''||TO_CHAR(SysDate,''MON''),1,6),6) as Mesec, ';
    end;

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

// Igor 10.06.2013 >> ok
    if cb_Drz.Checked then begin
      if MsSql then
        GlavaStr := GlavaStr + 'SubString(DRZAVA.NAZIV,1,30) as Drzava,'
      else
        GlavaStr := GlavaStr + 'Rpad(DRZAVA.OZNAKA,30) as Drzava,';
    end
// Igor 10.06.2013 <<
    else
      GlavaStr := GlavaStr + '''D                             '' as Drzava,';


    if cb_Obrat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
      NogaStr :=  ' GROUP BY ';


    if Kriterij_prm AND (Recepcija_prm<>'PALACE') AND (not MsSQL) then begin

      if cb_Obrat.Checked then
        NogaStr := NogaStr + 'STR_MESTO.NAZIV, ';

      if cbMeseci.Checked then begin
        if MsSQL then
          NogaStr := NogaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,SS.DATUM))),2)+''-''+DATENAME(month,SS.DATUM),1,6)), '
        else
          NogaStr := NogaStr + 'RPAD(SUBSTR(TO_CHAR(SS.DATUM,''MM'')||''-''||TO_CHAR(SS.DATUM,''MON''),1,6),6), ';
      end;

      if cb_TG.Checked then
        NogaStr := NogaStr + 'SS.TIP_GOST_ID,TIP_GOST.NAZIV, ';

      if cb_TP.Checked then
        NogaStr := NogaStr + 'SS.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV, ';

      if cb_PK.Checked then
        NogaStr := NogaStr + 'SS.TIP_PK_ID,TIP_PRODKANAL.NAZIV, ';

      if cb_Drz.Checked then
// Igor 10.06.2013 >> ok
        NogaStr := NogaStr + 'SS.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV, ';
// Igor 10.06.2013 <<

      if cb_Obrat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
        NogaStr := copy(NogaStr,1,Length(NogaStr)-2);

      if cb_Obrat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
        NogaStr := NogaStr + ' ORDER BY ';

      if cb_Obrat.Checked then
        NogaStr := NogaStr + 'STR_MESTO.NAZIV, ';

      if cbMeseci.Checked then begin
        if MsSQL then
          NogaStr := NogaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,SS.DATUM))),2)+''-''+DATENAME(month,SS.DATUM),1,6)), '
        else
          NogaStr := NogaStr + 'RPAD(SUBSTR(TO_CHAR(SS.DATUM,''MM'')||''-''||TO_CHAR(SS.DATUM,''MON''),1,6),6), ';
      end;

      if cb_TG.Checked then
        NogaStr := NogaStr + 'SS.TIP_GOST_ID, ';

      if cb_TP.Checked then
        NogaStr := NogaStr + 'SS.TIP_PROGRAM_ID, ';

      if cb_PK.Checked then
        NogaStr := NogaStr + 'SS.TIP_PK_ID, ';

      if cb_Drz.Checked then
        NogaStr := NogaStr + 'SS.DRZAVA_ID, ';

      if cb_Obrat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
        NogaStr := copy(NogaStr,1,Length(NogaStr)-2);


    end
    else begin

      if cb_Obrat.Checked then
        NogaStr := NogaStr + 'STR_MESTO.NAZIV, ';

      if cbMeseci.Checked then begin
        if MsSQL then
          NogaStr := NogaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,SINT_GOSTI.DATUM))),2)+''-''+DATENAME(month,SINT_GOSTI.DATUM),1,6)), '
        else
          NogaStr := NogaStr + 'RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,''MM'')||''-''||TO_CHAR(SINT_GOSTI.DATUM,''MON''),1,6),6), ';
      end;

      if cb_TG.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.TIP_GOST_ID,TIP_GOST.NAZIV, ';

      if cb_TP.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.PROGRAM_ID,TIP_PROGRAM.NAZIV, ';

      if cb_PK.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.TIP_PK_ID,TIP_PRODKANAL.NAZIV, ';

      if cb_Drz.Checked then
// Igor 10.06.2013 >> ok
        NogaStr := NogaStr + 'SINT_GOSTI.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV, ';
// Igor 10.06.2013 <<


      if cb_Obrat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
        NogaStr := copy(NogaStr,1,Length(NogaStr)-2);

      if cb_Obrat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
        NogaStr := NogaStr + ' ORDER BY ';

      if cb_Obrat.Checked then
        NogaStr := NogaStr + 'STR_MESTO.NAZIV, ';

      if cbMeseci.Checked then begin
        if MsSQL then
          NogaStr := NogaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,SINT_GOSTI.DATUM))),2)+''-''+DATENAME(month,SINT_GOSTI.DATUM),1,6)), '
        else
          NogaStr := NogaStr + 'RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,''MM'')||''-''||TO_CHAR(SINT_GOSTI.DATUM,''MON''),1,6),6), ';
      end;

      if cb_TG.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.TIP_GOST_ID, ';

      if cb_TP.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.PROGRAM_ID, ';

      if cb_PK.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.TIP_PK_ID, ';

      if cb_Drz.Checked then
        NogaStr := NogaStr + 'SINT_GOSTI.DRZAVA_ID, ';

      if cb_Obrat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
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
    sqlStatTG_TPMESEC.Visible := cbMeseci.Checked;
    sqlStatTG_TPTIPGOSTA.Visible := cb_TG.Checked;
    sqlStatTG_TPTIPPROGRAMA.Visible := cb_TP.Checked;
    sqlStatTG_TPPRODKANAL.Visible := cb_PK.Checked;
    sqlStatTG_TPDRZAVA.Visible := cb_Drz.Checked;

  end;

  DolociSkupneVrednosti;
end;

procedure TfrmStat_TG_TP.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmStat_TG_TP.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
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
  with dmObracun do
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
      if dmObracun.PodajImeExcel(PotGosti_prm, 'STATISTIKA_TG_TP', ImeDat) then begin
        SaveToAscii(dmObracun.sqlStatTG_TP,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(dmObracun.sqlStatTG_TP,PotGosti_prm+'STATISTIKA_TG_TP.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
