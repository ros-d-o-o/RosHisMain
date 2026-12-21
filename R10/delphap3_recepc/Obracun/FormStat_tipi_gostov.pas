unit FormStat_tipi_gostov;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid;

type
  TfrmStat_tipi_gostov = class(TForm)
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
    SkupPovp_T: TEdit;
    grdPrij_Rez: TwwDBGrid;
    SkupPrij_T: TEdit;
    SkupNoc_T: TEdit;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    SkupPrij: TEdit;
    SkupNoc: TEdit;
    SkupPovp: TEdit;
    SkupPrij_D: TEdit;
    SkupNoc_D: TEdit;
    SkupPovp_D: TEdit;
    Label3: TLabel;
    EditObrat: TEdit;
    cbVsiObrati: TCheckBox;
    BitBtn1: TBitBtn;
    cbKat: TCheckBox;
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
    ID_oper : byte;
    S_Prij_D,S_Prij_T,
    S_Noc_D,S_Noc_T : LongInt;
    OdObrata,DoObrata : LongInt;

    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajStat_tipi_gostov(ID : byte);
  end;

var
  frmStat_tipi_gostov: TfrmStat_tipi_gostov;

implementation

uses
  DataObracun, DataSQL, AppGlob, FormQR_Stat_tipi_gostov, UnitKonvertSQL, 
  Global_params, AsciiStandard, OdjavaGlob, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmStat_tipi_gostov.ObdelajStat_tipi_gostov(ID : byte);
var
  D : TDateTime;

begin
  with dmObracun do begin
    ID_oper := ID;

    case ID_oper of
      1 : begin
            frmStat_tipi_gostov.Caption := 'Statistika - Tipi tostov';
            Panel4.Caption := PrevedenTekst('STATISTIKA PO TIPIH GOSTOV');
            sqlStat_tgTIPGOSTA.DisplayLabel := PrevedenTekst('Tip gosta');
          end;
      2 : begin
            frmStat_tipi_gostov.Caption := 'Statistika - Tipi programov';
            Panel4.Caption := PrevedenTekst('STATISTIKA PO TIPIH PROGRAMOV');
            sqlStat_tgTIPGOSTA.DisplayLabel := PrevedenTekst('Tip programa');
          end;
    end;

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

    cbKat.Visible := VecKategorij_prm;
    cbKat.Checked := VecKategorij_prm;

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    SkupPrij.Text   := '';
    SkupNoc.Text    := '';
    SkupPovp.Text   := '';

    SkupPrij_D.Text := '';
    SkupNoc_D.Text  := '';
    SkupPovp_D.Text := '';

    SkupPrij_T.Text := '';
    SkupNoc_T.Text  := '';
    SkupPovp_T.Text := '';

    ActiveControl := EditDatumOd;

    ShowModal;

    sqlStat_tg.Close;
  end;
end;

procedure TfrmStat_tipi_gostov.PostaviPregled;

  procedure DolociSkupajNocitve;
  begin
    with dmObracun do begin
      Sum_Noci := 0;

      try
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
      S_Prij_D := 0;
      S_Prij_T := 0;
      S_Noc_D  := 0;
      S_Noc_T  := 0;

      sqlStat_tg.DisableControls;
      sqlStat_tg.First;

      while not sqlStat_tg.Eof do begin

        S_Prij_D := S_Prij_D + sqlStat_tgPRIJAVE_D.AsInteger;
        S_Noc_D  := S_Noc_D  + sqlStat_tgNOCITVE_D.AsInteger;
        S_Prij_T := S_Prij_T + sqlStat_tgPRIJAVE_T.AsInteger;
        S_Noc_T  := S_Noc_T  + sqlStat_tgNOCITVE_T.AsInteger;

        sqlStat_tg.Next;
      end;

      sqlStat_tg.First;
      sqlStat_tg.EnableControls;

      SkupPrij.Text   := IntToStr(S_Prij_D + S_Prij_T);
      SkupNoc.Text    := IntToStr(S_Noc_D + S_Noc_T);
      if (S_Prij_D+S_Prij_T) <> 0 then
        SkupPovp.Text := FormatFloat('###,###,##0.00',(S_Noc_D+S_Noc_T) / (S_Prij_D+S_Prij_T))
      else
        SkupPovp.Text := FormatFloat('###,###,##0.00',0);

      SkupPrij_D.Text := IntToStr(S_Prij_D);
      SkupNoc_D.Text  := IntToStr(S_Noc_D);
      if S_Prij_D <> 0 then
        SkupPovp_D.Text := FormatFloat('###,###,##0.00',S_Noc_D / S_Prij_D)
      else
        SkupPovp_D.Text := FormatFloat('###,###,##0.00',0);

      SkupPrij_T.Text := IntToStr(S_Prij_T);
      SkupNoc_T.Text  := IntToStr(S_Noc_T);
      if S_Prij_T <> 0 then
        SkupPovp_T.Text := FormatFloat('###,###,##0.00',S_Noc_T / S_Prij_T)
      else
        SkupPovp_T.Text := FormatFloat('###,###,##0.00',0);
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

    sqlStat_tg.Close;
    sqlStat_tg.SQL.Clear;
    if cbKat.Checked then begin
      if ID_oper = 1 then
        sqlStat_tg.SQL.Add(KonvertSQL.Prevedi_SQL(
            'SELECT STR_MESTO.NAZIV as StrMesto, SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV, '+
                   'SINT_GOSTI.TIP_GOST_ID as TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta, '+
                   'SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave, '+
                   'SUM(decode(SINT_GOSTI.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+',SINT_GOSTI.STEV_PRIJAV,0)) as Prijave_D, '+
                   'SUM(SINT_GOSTI.STEV_NOCITEV) as Nocitve, '+
                   'SUM(decode(SINT_GOSTI.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+',SINT_GOSTI.STEV_NOCITEV,0)) as Nocitve_D '+
            'FROM SINT_GOSTI, STR_MESTO, KATEGORIJA, TIP_GOST '+
            'WHERE SINT_GOSTI.OBRAT_ID>=' + IntToStr(OdObrata)+
             ' AND SINT_GOSTI.OBRAT_ID<=' + IntToStr(DoObrata)+
             ' AND SINT_GOSTI.DATUM>=' + FormatSQLDate(DatumOd) +
             ' AND SINT_GOSTI.DATUM<=' + FormatSQLDate(DatumDo) +
	     ' AND SINT_GOSTI.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID ' +
             ' AND SINT_GOSTI.OBRAT_ID=STR_MESTO.STR_MESTO_ID ' +
             ' AND SINT_GOSTI.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) '+
            'GROUP BY STR_MESTO.NAZIV,SINT_GOSTI.KATEGORIJA_ID,KATEGORIJA.NAZIV,SINT_GOSTI.TIP_GOST_ID, TIP_GOST.NAZIV '+
            'ORDER BY STR_MESTO.NAZIV,SINT_GOSTI.KATEGORIJA_ID,SINT_GOSTI.TIP_GOST_ID'))
      else
        sqlStat_tg.SQL.Add(KonvertSQL.Prevedi_SQL(
            'SELECT STR_MESTO.NAZIV as StrMesto, SINT_GOSTI.KATEGORIJA_ID, KATEGORIJA.NAZIV, '+
                   'SINT_GOSTI.PROGRAM_ID as TIP_GOST_ID, TIP_PROGRAM.NAZIV as TipGosta, '+
                   'SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave, '+
                   'SUM(decode(SINT_GOSTI.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+',SINT_GOSTI.STEV_PRIJAV,0)) as Prijave_D, '+
                   'SUM(SINT_GOSTI.STEV_NOCITEV) as Nocitve, '+
                   'SUM(decode(SINT_GOSTI.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+',SINT_GOSTI.STEV_NOCITEV,0)) as Nocitve_D '+
            'FROM SINT_GOSTI, STR_MESTO, KATEGORIJA, TIP_PROGRAM '+
            'WHERE SINT_GOSTI.OBRAT_ID>=' + IntToStr(OdObrata)+
             ' AND SINT_GOSTI.OBRAT_ID<=' + IntToStr(DoObrata)+
             ' AND SINT_GOSTI.DATUM>=' + FormatSQLDate(DatumOd) +
             ' AND SINT_GOSTI.DATUM<=' + FormatSQLDate(DatumDo) +
	     ' AND SINT_GOSTI.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID ' +
             ' AND SINT_GOSTI.OBRAT_ID=STR_MESTO.STR_MESTO_ID ' +
             ' AND SINT_GOSTI.PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) '+
            'GROUP BY STR_MESTO.NAZIV,SINT_GOSTI.KATEGORIJA_ID,KATEGORIJA.NAZIV,SINT_GOSTI.PROGRAM_ID,TIP_PROGRAM.NAZIV '+
            'ORDER BY STR_MESTO.NAZIV,SINT_GOSTI.KATEGORIJA_ID,SINT_GOSTI.PROGRAM_ID'));
    end
    else begin
      if ID_oper = 1 then
        sqlStat_tg.SQL.Add(KonvertSQL.Prevedi_SQL(
            'SELECT STR_MESTO.NAZIV as StrMesto, 1.0 as KATEGORIJA_ID,  ''                              '' as NAZIV, '+
                   'SINT_GOSTI.TIP_GOST_ID as TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta, '+
                   'SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave, '+
                   'SUM(decode(SINT_GOSTI.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+',SINT_GOSTI.STEV_PRIJAV,0)) as Prijave_D, '+
                   'SUM(SINT_GOSTI.STEV_NOCITEV) as Nocitve, '+
                   'SUM(decode(SINT_GOSTI.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+',SINT_GOSTI.STEV_NOCITEV,0)) as Nocitve_D '+
            'FROM SINT_GOSTI, STR_MESTO, TIP_GOST '+
            'WHERE SINT_GOSTI.OBRAT_ID>=' + IntToStr(OdObrata)+
             ' AND SINT_GOSTI.OBRAT_ID<=' + IntToStr(DoObrata)+
             ' AND SINT_GOSTI.DATUM>=' + FormatSQLDate(DatumOd) +
             ' AND SINT_GOSTI.DATUM<=' + FormatSQLDate(DatumDo) +
             ' AND SINT_GOSTI.OBRAT_ID=STR_MESTO.STR_MESTO_ID ' +
             ' AND SINT_GOSTI.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) '+
            'GROUP BY STR_MESTO.NAZIV,SINT_GOSTI.TIP_GOST_ID, TIP_GOST.NAZIV '+
            'ORDER BY STR_MESTO.NAZIV,SINT_GOSTI.TIP_GOST_ID'))
      else
        sqlStat_tg.SQL.Add(KonvertSQL.Prevedi_SQL(
            'SELECT STR_MESTO.NAZIV as StrMesto, 1.0 as KATEGORIJA_ID,  ''                              '' as NAZIV, '+
                   'SINT_GOSTI.PROGRAM_ID as TIP_GOST_ID, TIP_PROGRAM.NAZIV as TipGosta, '+
                   'SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave, '+
                   'SUM(decode(SINT_GOSTI.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+',SINT_GOSTI.STEV_PRIJAV,0)) as Prijave_D, '+
                   'SUM(SINT_GOSTI.STEV_NOCITEV) as Nocitve, '+
                   'SUM(decode(SINT_GOSTI.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+',SINT_GOSTI.STEV_NOCITEV,0)) as Nocitve_D '+
            'FROM SINT_GOSTI, STR_MESTO, TIP_PROGRAM '+
            'WHERE SINT_GOSTI.OBRAT_ID>=' + IntToStr(OdObrata)+
             ' AND SINT_GOSTI.OBRAT_ID<=' + IntToStr(DoObrata)+
             ' AND SINT_GOSTI.DATUM>=' + FormatSQLDate(DatumOd) +
             ' AND SINT_GOSTI.DATUM<=' + FormatSQLDate(DatumDo) +
             ' AND SINT_GOSTI.OBRAT_ID=STR_MESTO.STR_MESTO_ID ' +
             ' AND SINT_GOSTI.PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) '+
            'GROUP BY STR_MESTO.NAZIV,SINT_GOSTI.PROGRAM_ID,TIP_PROGRAM.NAZIV '+
            'ORDER BY STR_MESTO.NAZIV,SINT_GOSTI.PROGRAM_ID'));
    end;

    {sqlStat_tg.ParamByName('OdObrat').AsInteger := OdObrata;
     sqlStat_tg.ParamByName('DoObrat').AsInteger := DoObrata;
     sqlStat_tg.ParamByName('OdDatum').AsDateTime := DatumOd;
     sqlStat_tg.ParamByName('DoDatum').AsDateTime:= DatumDo;}

    sqlStat_tg.Prepare;
    sqlStat_tg.Open;

    sqlStat_tgSTRMESTO.Visible := cbVsiObrati.Checked;
    sqlStat_tgNAZIV.Visible := cbKat.Checked;

  end;

  DolociSkupneVrednosti;
end;

procedure TfrmStat_tipi_gostov.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmStat_tipi_gostov.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmStat_tipi_gostov.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Stat_tipi_gostov = nil then begin
      QR_Stat_tipi_gostov:=TQR_Stat_tipi_gostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Stat_tipi_gostov');
      Prevedi_formo(19, QR_Stat_tipi_gostov);
    end;

    TiskajStatistikoTipovGostov(ID_oper);
  finally
    QR_Stat_tipi_gostov.Free;
    QR_Stat_tipi_gostov:=Nil;
  end;
end;

procedure TfrmStat_tipi_gostov.grdPrij_RezEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmStat_tipi_gostov.grdPrij_RezCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if Field.Index in [2,3,4] then begin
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

procedure TfrmStat_tipi_gostov.cbVsiObratiClick(Sender: TObject);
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

procedure TfrmStat_tipi_gostov.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if ID_oper = 0 then
        ImeDat := 'STATISTIKA_TG'
      else
        ImeDat := 'STATISTIKA_TP';

      if dmObracun.PodajImeExcel(PotGosti_prm, ImeDat, ImeDat) then begin
        SaveToAscii(dmObracun.sqlStat_tg,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      if ID_oper = 0 then
        SaveToAscii(dmObracun.sqlStat_tg,PotGosti_prm+'STATISTIKA_TG.CSV',true,true)
      else
        SaveToAscii(dmObracun.sqlStat_tg,PotGosti_prm+'STATISTIKA_TP.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
