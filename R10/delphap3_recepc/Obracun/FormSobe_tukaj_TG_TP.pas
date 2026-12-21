unit FormSobe_tukaj_TG_TP;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmSobe_tukaj_TG_TP = class(TForm)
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
    grdPrij_Rez: TwwDBGrid;
    Label3: TLabel;
    EditObrat: TEdit;
    cbVsiObrati: TCheckBox;
    BitBtn1: TBitBtn;
    sqlOsnova: TFDQuery;
    Label7: TLabel;
    Label2: TLabel;
    Skup_Z: TEdit;
    Skup_R: TEdit;
    Skupaj: TEdit;
    Skup_Proc: TEdit;
    sqlOsn_MsSql: TFDQuery;
    Panel1: TPanel;
    cb_TG: TCheckBox;
    cb_TP: TCheckBox;
    cb_Drz: TCheckBox;
    cb_PK: TCheckBox;
    cb_Obrat: TCheckBox;
    cb_Kat: TCheckBox;
    Skup_NR: TEdit;
    Skup_PR: TEdit;
    Skup_UR: TEdit;
    cb_Cenik: TCheckBox;
    cbMeseci: TCheckBox;
    sqlOsn_Prom: TFDQuery;
    cb_Promet: TCheckBox;
    Skup_Prom: TEdit;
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
    Skupaj_Z,Skupaj_U,Skupaj_P,Skupaj_R : LongInt;
    SkupProc,SkupProm: Double;
    SkupLezisc : LongInt;
    Operator_str : string;

    procedure PostaviPregled;
  public
    { Public declarations }
    OdObrata,DoObrata : LongInt;
    procedure ObdelajSobe_tukaj_TG_TP;
  end;

var
  frmSobe_tukaj_TG_TP: TfrmSobe_tukaj_TG_TP;

implementation

uses
  DataObracun, DataSQL, AppGlob, UnitKonvertSQL, Global_params, AsciiStandard, 
  OdjavaGlob, StrFunc, FormQR_Sobe_tukaj_TG_TP, FormStylesRcp;

{$R *.DFM}

procedure TfrmSobe_tukaj_TG_TP.ObdelajSobe_tukaj_TG_TP;
var
  D1,D2 : TDateTime;
  Y,M,D : word;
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

    cb_PK.Checked := false;
    if not TipProdKanal_prm then begin
      cb_PK.Visible := false;
      cb_Drz.Left := cb_Drz.Left - 80;
      cb_Cenik.Left := cb_Cenik.Left - 80;
      cb_Promet.Left := cb_Promet.Left - 80;
      Panel1.Width := Panel1.Width - 80;
    end;

    if not VecKategorij_prm then begin
      cb_Kat.Visible := false;
      cbMeseci.Left := cbMeseci.Left - 80;
      cb_TG.Left := cb_TG.Left - 80;
      cb_TP.Left := cb_TP.Left - 80;
      cb_PK.Left := cb_PK.Left - 80;
      cb_Drz.Left := cb_Drz.Left - 80;
      cb_Cenik.Left := cb_Cenik.Left - 80;
      cb_Promet.Left := cb_Promet.Left - 80;
      Panel1.Width := Panel1.Width - 80;
    end;

    cb_Promet.Visible := not MsSQL;
    cb_Promet.Checked := false;

    D1 := Date;

    DecodeDate(D1, Y,M,D);
    if M=12 then
      D2 := EncodeDate(Y+1,1,1) - 1
    else
      D2 := EncodeDate(Y,M+1,1) - 1;

    EditDatumOd.Text := DateToStr(D1);
    EditDatumDo.Text := DateToStr(D2);

    DatumOd := Int(D1);
    DatumDo := Int(D2);

    Skup_Z.Text := '';
    Skup_UR.Text:= '';
    Skup_NR.Text:= '';
    Skup_PR.Text:= '';
    Skup_R.Text := '';
    Skupaj.Text := '';

    Skup_Proc.Text := '';
    Skup_Prom.Text := '';

    ActiveControl := EditDatumOd;

    ShowModal;

    sqlSobe_tukajTG_TP.Close;
  end;
end;

procedure TfrmSobe_tukaj_TG_TP.PostaviPregled;
var
  GlavaStr,NogaStr, Stavek,
  Statusi_str : string;

  function KapacitetaLezisc : LongInt;
  begin
    with dmObracun do begin
      Result := 0;

      try
        dmSQL.Query('select sum(KAPACITETA) as Kapaciteta from INVERTI ' +
                    ' where PROSTOR_ID = 0' +
                      ' and OBRAT_ID >= ' + IntToStr(OdObrata)+
                      ' and OBRAT_ID <= ' + IntToStr(DoObrata)+
                      ' and DATUM >= '+FormatSQLDate(DatumOd) +
                      ' and DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc');

        if not dmSQL.Prazno then
          Result := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
      except
      end;

      {Result := Result * ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1);}

    end;
  end;

  procedure DolociSkupneVrednosti;
  begin
    with dmObracun do begin
      Skupaj_Z := 0;
      Skupaj_U := 0;
      Skupaj_R := 0;
      Skupaj_P := 0;
      SkupProm := 0;

      sqlSobe_tukajTG_TP.DisableControls;
      sqlSobe_tukajTG_TP.First;

      while not sqlSobe_tukajTG_TP.Eof do begin

        Skupaj_Z  := Skupaj_Z  + sqlSobe_tukajTG_TPSOB_Z.AsInteger;
        Skupaj_U  := Skupaj_U  + sqlSobe_tukajTG_TPSOB_U.AsInteger;
        Skupaj_P  := Skupaj_P  + sqlSobe_tukajTG_TPSOB_P.AsInteger;
        Skupaj_R  := Skupaj_R  + sqlSobe_tukajTG_TPSOB_R.AsInteger;
        SkupProm  := SkupProm  + sqlSobe_tukajTG_TPPROM.AsFloat;

        sqlSobe_tukajTG_TP.Next;
      end;

      sqlSobe_tukajTG_TP.First;
      sqlSobe_tukajTG_TP.EnableControls;

      Skup_Z.Text   := IntToStr(Skupaj_Z);
      Skup_UR.Text  := IntToStr(Skupaj_U);
      Skup_NR.Text  := IntToStr(Skupaj_R{-Skupaj_U}-Skupaj_P);
      Skup_PR.Text  := IntToStr(Skupaj_P);
      Skup_R.Text   := IntToStr(Skupaj_R);
      Skupaj.Text   := IntToStr(Skupaj_Z + Skupaj_R);

      SkupLezisc := KapacitetaLezisc;

      if SkupLezisc <> 0 then begin
        if Recepcija_prm = 'PALACE' then
          SkupProc := (Skupaj_Z + Skupaj_P) / SkupLezisc * 100   // samo potrjene rezervacije
        else
          SkupProc := (Skupaj_Z + Skupaj_R {- Skupaj_U}) / SkupLezisc * 100;
      end
      else
        SkupProc := 0;

      Skup_Proc.Text := FormatFloat('####0.00',SkupProc) + ' %';

      Skup_Prom.Text := FormatFloat('###,###,##0.00',SkupProm);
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


    if MsSql then
      GlavaStr := 'SELECT '
    else
      GlavaStr := 'SELECT /*+ cursor_sharing_exact */ ';

    if cb_Obrat.Checked then
      GlavaStr := GlavaStr + 'OBRAT_ID, StrMesto,'
    else
      GlavaStr := GlavaStr + '0.0 as OBRAT_ID, '+
                             '''O                             '' as StrMesto,';

    if cb_Kat.Checked then
      GlavaStr := GlavaStr + 'KATEGORIJA_ID, Kategorija,'
    else
      GlavaStr := GlavaStr + '0.0 as KATEGORIJA_ID, '+
                             '''K                             '' as Kategorija,';

    if MsSQL then begin
      if cbMeseci.Checked then
        GlavaStr := GlavaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,DATUM))),2)+''-''+DATENAME(month,DATUM),1,6)) as Mesec, '
      else
        GlavaStr := GlavaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,GETDATE()))),2)+''-''+DATENAME(month,GETDATE()),1,6)) as Mesec, ';
    end
    else begin
      if cbMeseci.Checked then
        GlavaStr := GlavaStr + 'RPAD(SUBSTR(TO_CHAR(DATUM,''MM'')||''-''||TO_CHAR(DATUM,''MON''),1,6),6) as Mesec, '
      else
        GlavaStr := GlavaStr + 'RPAD(SUBSTR(TO_CHAR(SysDate,''MM'')||''-''||TO_CHAR(SysDate,''MON''),1,6),6) as Mesec, ';
    end;

    if cb_TG.Checked then
      GlavaStr := GlavaStr + 'TipGosta,'
    else
      GlavaStr := GlavaStr + '''G                             '' as TipGosta,';

    if cb_TP.Checked then
      GlavaStr := GlavaStr + 'TipPrograma,'
    else
      GlavaStr := GlavaStr + '''P                             '' as TipPrograma,';

    if cb_PK.Checked then
      GlavaStr := GlavaStr + 'ProdKanal,'
    else
      GlavaStr := GlavaStr + '''K                             '' as ProdKanal,';

    if cb_Drz.Checked then
      GlavaStr := GlavaStr + 'Drzava,'
    else
      GlavaStr := GlavaStr + '''D    '' as Drzava,';

    if cb_Cenik.Checked then
      GlavaStr := GlavaStr + 'Cenik,'
    else
      GlavaStr := GlavaStr + '''C                             '' as Cenik,';


    if cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked OR cb_Cenik.Checked then
      NogaStr :=  ' GROUP BY ';

    if cb_Obrat.Checked then
      NogaStr := NogaStr + 'OBRAT_ID, StrMesto, ';

    if cb_Kat.Checked then
      NogaStr := NogaStr + 'KATEGORIJA_ID,KATEGORIJA, ';

    if cbMeseci.Checked then begin
      if MsSQL then
        NogaStr := NogaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,DATUM))),2)+''-''+DATENAME(month,DATUM),1,6)), '
      else
        NogaStr := NogaStr + 'RPAD(SUBSTR(TO_CHAR(DATUM,''MM'')||''-''||TO_CHAR(DATUM,''MON''),1,6),6), ';
    end;

    if cb_TG.Checked then
      NogaStr := NogaStr + 'TIP_GOST_ID, TipGosta, ';

    if cb_TP.Checked then
      NogaStr := NogaStr + 'TIP_PROGRAM_ID, TipPrograma, ';

    if cb_PK.Checked then
      NogaStr := NogaStr + 'TIP_PK_ID, ProdKanal, ';

    if cb_Drz.Checked then
      NogaStr := NogaStr + 'DRZAVA_ID, Drzava, ';

    if cb_Cenik.Checked then
      NogaStr := NogaStr + 'Cenik, ';


    if cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked OR cb_Cenik.Checked then
      NogaStr := copy(NogaStr,1,Length(NogaStr)-2);

    NogaStr := NogaStr +
              ' having sum(Sob_Z) <> 0 or sum(Sob_U) <> 0 or sum(Sob_P) <> 0 or  sum(Sob_R) <> 0 ';



    if cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked OR cb_Cenik.Checked then
      NogaStr := NogaStr + ' ORDER BY ';

    if cb_Obrat.Checked then
      NogaStr := NogaStr + 'StrMesto, ';

    if cb_Kat.Checked then
      NogaStr := NogaStr + 'KATEGORIJA, ';

    if cbMeseci.Checked then begin
      if MsSQL then
        NogaStr := NogaStr + 'CONVERT(VARCHAR(6),SUBSTRING(RIGHT(''0''+LTRIM(STR(DATEPART(MM,DATUM))),2)+''-''+DATENAME(month,DATUM),1,6)), '
      else
        NogaStr := NogaStr + 'RPAD(SUBSTR(TO_CHAR(DATUM,''MM'')||''-''||TO_CHAR(DATUM,''MON''),1,6),6), ';
    end;

    if cb_TG.Checked then
      NogaStr := NogaStr + 'TIP_GOST_ID, ';

    if cb_TP.Checked then
      NogaStr := NogaStr + 'TIP_PROGRAM_ID, ';

    if cb_PK.Checked then
      NogaStr := NogaStr + 'TIP_PK_ID, ';

    if cb_Drz.Checked then
      NogaStr := NogaStr + 'DRZAVA_ID, ';

    if cb_Cenik.Checked then
      NogaStr := NogaStr + 'Cenik, ';

    if cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Drz.Checked OR cb_Cenik.Checked then
      NogaStr := copy(NogaStr,1,Length(NogaStr)-2);


    sqlSobe_tukajTG_TP.Close;

    if MsSQL then
      sqlSobe_tukajTG_TP.SQL.Text := GlavaStr + sqlOsn_MsSql.SQL.Text + NogaStr

    else begin
      if cb_Promet.Checked then
        sqlSobe_tukajTG_TP.SQL.Text := GlavaStr + sqlOsn_prom.SQL.Text + NogaStr
      else
        sqlSobe_tukajTG_TP.SQL.Text := GlavaStr + sqlOsnova.SQL.Text + NogaStr;

     {if Recepcija_prm = 'BLED_GHT' then
        Statusi_str := '''U'',S_oseb+P_oseb-O_oseb,''V'',S_oseb+P_oseb-O_oseb,''I'',S_oseb+P_oseb-O_oseb'
      else
        Statusi_str :=  '''U'',S_oseb+P_oseb-O_oseb,''V'',S_oseb+P_oseb-O_oseb';

      Stavek := sqlSobe_tukajTG_TP.SQL.Text;
      sqlSobe_tukajTG_TP.SQL.Text := Replace(Stavek, 'prm_statusi', Statusi_str, false); }
    end;

    if cb_Promet.Checked then begin
      if EuroAktiven_prm then { euro - teèajnica }
        Operator_str := '/'
      else
        Operator_str := '*';
      Stavek := sqlSobe_tukajTG_TP.SQL.Text;
      sqlSobe_tukajTG_TP.SQL.Text := Replace(Stavek, 'OperatorReplace', Operator_str, false);
    end;

    sqlSobe_tukajTG_TP.ParamByName('OdObrat').AsInteger := OdObrata;
    sqlSobe_tukajTG_TP.ParamByName('DoObrat').AsInteger := DoObrata;
    sqlSobe_tukajTG_TP.ParamByName('OdDatum').AsDateTime := DatumOd;
    {if MsSQL then begin
      sqlSobe_tukajTG_TP.ParamByName('DoDatum').AsDateTime:= DatumDo+1;
      sqlSobe_tukajTG_TP.ParamByName('DoDatumR').AsDateTime:= DatumDo;
    end
    else}
      sqlSobe_tukajTG_TP.ParamByName('DoDatum').AsDateTime:= DatumDo;
    sqlSobe_tukajTG_TP.ParamByName('Danes').AsDateTime:= Date;
    sqlSobe_tukajTG_TP.ParamByName('MaxPogCenik').AsInteger := MAX_POG_CENIK;
    if cb_Promet.Checked then begin
      sqlSobe_tukajTG_TP.ParamByName('Tec_prm').AsInteger := 3;
      sqlSobe_tukajTG_TP.ParamByName('VodilnaValuta').AsInteger := VodilnaValuta_prm;
    end;


    sqlSobe_tukajTG_TP.Prepare;
    sqlSobe_tukajTG_TP.Open;

    sqlSobe_tukajTG_TPSTRMESTO.Visible := cbVsiObrati.Checked AND cb_Obrat.Checked;
    sqlSobe_tukajTG_TPKATEGORIJA.Visible := cb_Kat.Checked;
    sqlSobe_tukajTG_TPMESEC.Visible := cbMeseci.Checked;
    sqlSobe_tukajTG_TPTIPGOSTA.Visible := cb_TG.Checked;
    sqlSobe_tukajTG_TPTIPPROGRAMA.Visible := cb_TP.Checked;
    sqlSobe_tukajTG_TPPRODKANAL.Visible := cb_PK.Checked;
    sqlSobe_tukajTG_TPDRZAVA.Visible := cb_Drz.Checked;
    sqlSobe_tukajTG_TPCENIK.Visible := cb_Cenik.Checked;

    sqlSobe_tukajTG_TPPROM.Visible := cb_Promet.Checked;
//Igor 18.02.2013 >> ok
    sqlSobe_tukajTG_TPIztrzenaCena.Visible := cb_Promet.Checked;
//Igor 18.02.2013 <<
    Skup_Prom.Visible := cb_Promet.Checked;
  end;

  DolociSkupneVrednosti;
end;

procedure TfrmSobe_tukaj_TG_TP.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmSobe_tukaj_TG_TP.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmSobe_tukaj_TG_TP.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Sobe_tukaj_TG_TP = nil then begin
      QR_Sobe_tukaj_TG_TP:=TQR_Sobe_tukaj_TG_TP.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Sobe_tukaj_TG_TP');
      Prevedi_formo(19, QR_Sobe_tukaj_TG_TP);
    end;

    TiskajSobe_tukaj_TG_TP;
  finally
    QR_Sobe_tukaj_TG_TP.Free;
    QR_Sobe_tukaj_TG_TP:=Nil;
  end;
end;

procedure TfrmSobe_tukaj_TG_TP.grdPrij_RezEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmSobe_tukaj_TG_TP.grdPrij_RezCalcCellColors(Sender: TObject;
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

procedure TfrmSobe_tukaj_TG_TP.cbVsiObratiClick(Sender: TObject);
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

procedure TfrmSobe_tukaj_TG_TP.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'NACRTOVANE_SOBE_TG_TP', ImeDat) then begin
        SaveToAscii(dmObracun.sqlSobe_tukajTG_TP,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(dmObracun.sqlSobe_tukajTG_TP,PotGosti_prm+'NACRTOVANE_SOBE_TG_TP.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
