unit FormPromet_TG_TP;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPromet_TG_TP = class(TForm)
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
    SkupPrij: TEdit;
    cb_Obrat: TCheckBox;
    cb_Kat: TCheckBox;
    SkupProcent: TEdit;
    SkupPovp: TEdit;
    SkupPopust: TEdit;
    SkupCena: TEdit;
    sqlOsnova_MS: TFDQuery;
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
    S_Prom_H,S_Prom_D,S_Prom_Z,S_Prom_T,S_Popust,S_Promet : Double;
    OdObrata,DoObrata : LongInt;

    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajPromet_TG_TP;
  end;

var
  frmPromet_TG_TP: TfrmPromet_TG_TP;

implementation

uses
  DataObracun, DataSQL, AppGlob, UnitKonvertSQL, FormQR_Promet_TG_TP, 
  Global_params, AsciiStandard, OdjavaGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmPromet_TG_TP.ObdelajPromet_TG_TP;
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

    cb_Kat.Checked := false;
    cb_TP.Checked := TipPrograma_prm;
    cb_Drz.Checked := false;

    cb_PK.Checked := false;
    if not TipProdKanal_prm then begin
      cb_PK.Visible := false;
      cb_Drz.Left := cb_Drz.Left - 80;
      Panel1.Width := Panel1.Width - 80;
    end;

    if not VecKategorij_prm then begin
      cb_Kat.Visible := false;
      cbMeseci.Left := cbMeseci.Left - 80;
      cb_TG.Left := cb_TG.Left - 80;
      cb_TP.Left := cb_TP.Left - 80;
      cb_PK.Left := cb_PK.Left - 80;
      cb_Drz.Left := cb_Drz.Left - 80;
      Panel1.Width := Panel1.Width - 80;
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
    SkupPopust.Text := '';
    SkupProcent.Text := '';
    SkupPovp.Text := '';
    SkupCena.Text := '';


    ActiveControl := EditDatumOd;

    ShowModal;

    sqlPrometTG_TP.Close;
  end;
end;

procedure TfrmPromet_TG_TP.PostaviPregled;
var
  GlavaStr,NogaStr : string;

  procedure DolociSkupneVrednosti;
  begin
    with dmObracun do begin
      S_Prij := 0;
      S_Noc := 0;
      S_Prom_H := 0;
      S_Prom_D := 0;
      S_Prom_Z := 0;
      S_Prom_T := 0;
      S_Popust := 0;
      S_Promet := 0;

      sqlPrometTG_TP.DisableControls;
      sqlPrometTG_TP.First;

      while not sqlPrometTG_TP.Eof do begin

        S_Prij := S_Prij + sqlPrometTG_TPRACUNI.AsInteger;
        S_Noc  := S_Noc  + sqlPrometTG_TPNOCITVE.AsInteger;
        S_Prom_H := S_Prom_H + sqlPrometTG_TPPROMET_H.AsFloat;
        S_Prom_D := S_Prom_D + sqlPrometTG_TPPROMET_D.AsFloat;
        S_Prom_Z := S_Prom_Z + sqlPrometTG_TPPROMET_Z.AsFloat;
        S_Prom_T := S_Prom_T + sqlPrometTG_TPPROMET_T.AsFloat;
        S_Popust := S_Popust + sqlPrometTG_TPPopust.AsFloat;
        S_Promet := S_Promet + sqlPrometTG_TPZnesekRac.AsFloat;


        sqlPrometTG_TP.Next;
      end;

      sqlPrometTG_TP.First;
      sqlPrometTG_TP.EnableControls;


      SkupPrij.Text := IntToStr(S_Prij);
      SkupNoc.Text  := IntToStr(S_Noc);

      SkupProm_H.Text := FormatFloat('###,###,##0.00',S_Prom_H);
      SkupProm_D.Text := FormatFloat('###,###,##0.00',S_Prom_D);
      SkupProm_Z.Text := FormatFloat('###,###,##0.00',S_Prom_Z);
      SkupProm_T.Text := FormatFloat('###,###,##0.00',S_Prom_T);
      SkupPopust.Text := FormatFloat('###,###,##0.00',S_Popust);
      SkupPromet.Text := FormatFloat('###,###,##0.00',S_Promet);

      if (S_Promet+S_Popust-S_Prom_T) <> 0 then
        SkupProcent.Text := FormatFloat('###,###,##0.00',
                            (S_Popust * 100 / (S_Promet+S_Popust-S_Prom_T)))
      else
        SkupProcent.Text := '';

      if S_Noc <> 0 then
        SkupPovp.Text := FormatFloat('###,###,##0.00',
                         ((S_Promet-S_Prom_T)/S_Noc))
      else
        SkupPovp.Text := '';


      if S_Noc <> 0 then
        SkupCena.Text := FormatFloat('###,###,##0.00',
                         ((S_Prom_H-S_Popust)/S_Noc))
      else
        SkupCena.Text := '';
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


    GlavaStr := 'SELECT ';

    if cb_Obrat.Checked then
      GlavaStr := GlavaStr + 'STR_MESTO.NAZIV as StrMesto,'
    else
      GlavaStr := GlavaStr + '''O                             '' as StrMesto,';

    if cb_Kat.Checked then
      GlavaStr := GlavaStr + 'decode(KATEGORIJA.NAZIV,null,''Zunanji gost'',KATEGORIJA.NAZIV) as Kategorija,'
    else
      GlavaStr := GlavaStr + '''K                             '' as Kategorija,';

    if MsSQL then begin
      if cbMeseci.Checked then
        GlavaStr := GlavaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,RACUNI.DATUM_RACUNA))),2)+''-''+DATENAME(month,RACUNI.DATUM_RACUNA),1,6)) as Mesec, '
      else
        GlavaStr := GlavaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,GETDATE()))),2)+''-''+DATENAME(month,GETDATE()),1,6)) as Mesec, ';
    end
    else begin
      if cbMeseci.Checked then
        GlavaStr := GlavaStr + 'RPAD(SUBSTR(TO_CHAR(RACUNI.DATUM_RACUNA,''MM'')||''-''||TO_CHAR(RACUNI.DATUM_RACUNA,''MON''),1,6),6) as Mesec, '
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

    if cb_Drz.Checked then
      GlavaStr := GlavaStr + 'DRZAVA.OZNAKA as Drzava,'
    else
      GlavaStr := GlavaStr + '''D    '' as Drzava,';


    if cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
      NogaStr :=  ' GROUP BY ';

    if cb_Obrat.Checked then
      NogaStr := NogaStr + 'STR_MESTO.NAZIV, ';

    if cb_Kat.Checked then
      NogaStr := NogaStr + 'KATEGORIJA.NAZIV, ';

    if cbMeseci.Checked then begin
      if MsSQL then
        NogaStr := NogaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,RACUNI.DATUM_RACUNA))),2)+''-''+DATENAME(month,RACUNI.DATUM_RACUNA),1,6)), '
      else
        NogaStr := NogaStr + 'RPAD(SUBSTR(TO_CHAR(RACUNI.DATUM_RACUNA,''MM'')||''-''||TO_CHAR(RACUNI.DATUM_RACUNA,''MON''),1,6),6), ';
    end;

    if cb_TG.Checked then
      NogaStr := NogaStr + 'nvl(PRIJAVA.TIP_GOST_ID,'+IntToStr(TG_ProstiRac_prm)+'),TIP_GOST.NAZIV, ';

    if cb_TP.Checked then
      NogaStr := NogaStr + 'nvl(PRIJAVA.TIP_PROGRAM_ID,'+IntToStr(TP_ProstiRac_prm)+'),TIP_PROGRAM.NAZIV, ';

    if cb_PK.Checked then
      NogaStr := NogaStr + 'nvl(PRIJAVA.TIP_PK_ID,'+IntToStr(PK_ProstiRac_prm)+'),TIP_PRODKANAL.NAZIV, ';

    if cb_Drz.Checked then
      NogaStr := NogaStr + 'GOST.DRZAVA_ID,DRZAVA.OZNAKA, ';


    if cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
      NogaStr := copy(NogaStr,1,Length(NogaStr)-2);

    if cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
      NogaStr := NogaStr + ' ORDER BY ';

    if cb_Obrat.Checked then
      NogaStr := NogaStr + 'STR_MESTO.NAZIV, ';

    if cb_Kat.Checked then
      NogaStr := NogaStr + 'KATEGORIJA.NAZIV, ';

    if cbMeseci.Checked then begin
      if MsSQL then
        NogaStr := NogaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,RACUNI.DATUM_RACUNA))),2)+''-''+DATENAME(month,RACUNI.DATUM_RACUNA),1,6)), '
      else
        NogaStr := NogaStr + 'RPAD(SUBSTR(TO_CHAR(RACUNI.DATUM_RACUNA,''MM'')||''-''||TO_CHAR(RACUNI.DATUM_RACUNA,''MON''),1,6),6), ';
    end;

    if cb_TG.Checked then
      NogaStr := NogaStr + 'nvl(PRIJAVA.TIP_GOST_ID,'+IntToStr(TG_ProstiRac_prm)+'), ';

    if cb_TP.Checked then
      NogaStr := NogaStr + 'nvl(PRIJAVA.TIP_PROGRAM_ID,'+IntToStr(TP_ProstiRac_prm)+'), ';

    if cb_PK.Checked then
      NogaStr := NogaStr + 'nvl(PRIJAVA.TIP_PK_ID,'+IntToStr(PK_ProstiRac_prm)+'), ';

    if cb_Drz.Checked then
      NogaStr := NogaStr + 'GOST.DRZAVA_ID, ';

    if cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked then
      NogaStr := copy(NogaStr,1,Length(NogaStr)-2);


    sqlPrometTG_TP.Close;

    if MsSql then
      sqlPrometTG_TP.SQL.Text := KonvertSQL.Prevedi_SQL(GlavaStr +
                                                        sqlOsnova_MS.SQL.Text +
                                                        NogaStr)
    else
      sqlPrometTG_TP.SQL.Text := GlavaStr +
                                 sqlOsnova.SQL.Text +
                                 NogaStr;

    sqlPrometTG_TP.ParamByName('OdObrat').AsInteger := OdObrata;
    sqlPrometTG_TP.ParamByName('DoObrat').AsInteger := DoObrata;
    sqlPrometTG_TP.ParamByName('OdDatum').AsDateTime := DatumOd;
    sqlPrometTG_TP.ParamByName('DoDatum').AsDateTime:= DatumDo+1;
    if not MsSql then begin
      sqlPrometTG_TP.ParamByName('Def_TG').AsInteger := TG_ProstiRac_prm;
      sqlPrometTG_TP.ParamByName('Def_TP').AsInteger := TP_ProstiRac_prm;
      sqlPrometTG_TP.ParamByName('Def_PK').AsInteger := PK_ProstiRac_prm;
    end;


    sqlPrometTG_TP.Prepare;
    sqlPrometTG_TP.Open;

    sqlPrometTG_TPSTRMESTO.Visible := cbVsiObrati.Checked AND cb_Obrat.Checked;
    sqlPrometTG_TPMESEC.Visible := cbMeseci.Checked;
    sqlPrometTG_TPKATEGORIJA.Visible := cb_Kat.Checked;
    sqlPrometTG_TPTIPGOSTA.Visible := cb_TG.Checked;
    sqlPrometTG_TPTIPPROGRAMA.Visible := cb_TP.Checked;
    sqlPrometTG_TPPRODKANAL.Visible := cb_PK.Checked;
    sqlPrometTG_TPDRZAVA.Visible := cb_Drz.Checked;

  end;

  DolociSkupneVrednosti;
end;

procedure TfrmPromet_TG_TP.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmPromet_TG_TP.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmPromet_TG_TP.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Promet_TG_TP = nil then begin
      QR_Promet_TG_TP:=TQR_Promet_TG_TP.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Promet_TG_TP');
      Prevedi_formo(19, QR_Promet_TG_TP);
    end;

    TiskajPromet_TG_TP;
  finally
    QR_Promet_TG_TP.Free;
    QR_Promet_TG_TP:=Nil;
  end;
end;

procedure TfrmPromet_TG_TP.grdPrij_RezEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPromet_TG_TP.grdPrij_RezCalcCellColors(Sender: TObject;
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

procedure TfrmPromet_TG_TP.cbVsiObratiClick(Sender: TObject);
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

procedure TfrmPromet_TG_TP.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'PROMET_TG_TP', ImeDat) then begin
        SaveToAscii(dmObracun.sqlPrometTG_TP,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(dmObracun.sqlPrometTG_TP,PotGosti_prm+'PROMET_TG_TP.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
