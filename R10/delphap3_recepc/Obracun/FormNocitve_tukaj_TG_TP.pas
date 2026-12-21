unit FormNocitve_tukaj_TG_TP;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmNuc_tukaj_TG_TP = class(TForm)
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
    cbVsiObrati: TCheckBox;
    BitBtn1: TBitBtn;
    sqlOsnova: TFDQuery;
    Label7: TLabel;
    Label2: TLabel;
    Skup_D: TEdit;
    Skup_T: TEdit;
    Skup_P: TEdit;
    Skup_R: TEdit;
    Skupaj: TEdit;
    Skup_Proc: TEdit;
    sqlOsn_MsSql: TFDQuery;
    Panel1: TPanel;
    Skup_NR: TEdit;
    Skup_PR: TEdit;
    Skup_UR: TEdit;
    sqlOsn_Prom: TFDQuery;
    Skup_Prom: TEdit;
    Label26: TLabel;
    cbDestinac: TComboBox;
    cbObrat: TComboBox;
    Panel2: TPanel;
    cb_Dest: TCheckBox;
    Panel3: TPanel;
    cb_Obrat: TCheckBox;
    cb_Kat: TCheckBox;
    cbMeseci: TCheckBox;
    cb_TG: TCheckBox;
    cb_TP: TCheckBox;
    cb_PK: TCheckBox;
    cb_Drz: TCheckBox;
    cb_Cenik: TCheckBox;
    cb_Promet: TCheckBox;
    wwQuery1: TFDQuery;
    Label16: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label17: TLabel;
    wwQuery_datum: TFDQuery;
    cb_Reg: TCheckBox;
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
    procedure cbDestinacChange(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    SeznamDestinac, SeznamObratov_plahta : TStringList;
    IzbranaDestinac,IzbraniObrat : Integer;

    Kreditor : LongInt;

    Skupaj_D,Skupaj_T,Skupaj_U,Skupaj_P,Skupaj_R : LongInt;
    SkupProc,SkupProm : Double;
    SkupLezisc : LongInt;
    Operator_str : string;

    procedure PostaviPregled;
    procedure KreirajSeznamDestinac;
    procedure KreirajSeznamObratov_plahta;
  public
    { Public declarations }
    OdObrata,DoObrata : LongInt;
    procedure ObdelajNocitve_tukaj_TG_TP;
  end;

var
  frmNuc_tukaj_TG_TP: TfrmNuc_tukaj_TG_TP;

implementation

uses
  DataObracun, DataSQL, AppGlob, UnitKonvertSQL, Global_params, AsciiStandard,
  OdjavaGlob, FormQR_Nocitve_tukaj_TG_TP, StrFunc, RecpGlob, UnitListeREC, FormStylesRcp;

{$R *.DFM}

function PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to frmNuc_tukaj_TG_TP.SeznamObratov_plahta.Count-1 do
    if Integer(frmNuc_tukaj_TG_TP.SeznamObratov_plahta.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmNuc_tukaj_TG_TP.SeznamObratov_plahta.Count) then
    Pozicija := 0;
  if frmNuc_tukaj_TG_TP.SeznamObratov_plahta.Count=0 then
    Result := 0
  else
    Result := Integer(frmNuc_tukaj_TG_TP.SeznamObratov_plahta.Objects[Pozicija]);
end;

function SifraDestinacIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmNuc_tukaj_TG_TP.SeznamDestinac.Count) then
    Pozicija := 0;
  if frmNuc_tukaj_TG_TP.SeznamDestinac.Count=0 then
    Result := 0
  else
    Result := Integer(frmNuc_tukaj_TG_TP.SeznamDestinac.Objects[Pozicija]);
end;

procedure TfrmNuc_tukaj_TG_TP.KreirajSeznamDestinac;
var
  Stavek : string;
begin
  if Assigned(SeznamDestinac) then
    SeznamDestinac.free;

  SeznamDestinac := TStringList.Create;
  SeznamDestinac.Clear;

  if Prevedi_prm then
    SeznamDestinac.AddObject('Sve destinacije', Pointer(0))
  else
    SeznamDestinac.AddObject('Vse destinacije', Pointer(0));

  Stavek := 'select DESTINACIJA_ID, NAZIV from DESTINACIJE ';
  if NaborDestinacija_prm<>'' then
    Stavek := Stavek + ' where DESTINACIJA_ID in ('+NaborDestinacija_prm+')';
  Stavek := Stavek + ' order by DESTINACIJA_ID';
  dmSQL.Query(Stavek, 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamDestinac.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;


procedure TfrmNuc_tukaj_TG_TP.KreirajSeznamObratov_plahta;
var
  Stavek : string;
begin
  if Assigned(SeznamObratov_plahta) then
    SeznamObratov_plahta.free;

  SeznamObratov_plahta := TStringList.Create;
  SeznamObratov_plahta.Clear;

  if Prevedi_prm then
    SeznamObratov_plahta.AddObject('Svi obrati', Pointer(0))
  else
    SeznamObratov_plahta.AddObject('Vsi obrati', Pointer(0));

  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
               ' from DESTINACIJE D, STR_MESTO SM '+
              ' where SM.STR_MESTO_ID between D.STRM_ID_OD and D.STRM_ID_DO '+
                ' and SM.TIP_STR_MESTO = 14 '+
                ' and (D.DESTINACIJA_ID = '+IntToStr(IzbranaDestinac)+
                     ' or 0 = '+IntToStr(IzbranaDestinac)+')';
  if NaborDestinacija_prm<>'' then
    Stavek := Stavek + ' and D.DESTINACIJA_ID in ('+NaborDestinacija_prm+')';

  if Recepcija_prm = 'KRKA_ZDR' then
    Stavek := Stavek + ' order by SM.STR_MESTO_ID'
  else
    Stavek := Stavek + ' order by D.DESTINACIJA_ID,SM.STR_MESTO_ID';

  dmSQL.Query(Stavek, 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamObratov_plahta.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                                     Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;

procedure TfrmNuc_tukaj_TG_TP.ObdelajNocitve_tukaj_TG_TP;
var
  D1,D2 : TDateTime;
  Y,M,D : word;
begin
  with dmObracun do begin

    IzbranaDestinac := 0;
    cbDestinac.Visible := RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm=0);
    Label26.Visible := cbDestinac.Visible;
    Panel2.Visible := cbDestinac.Visible;
    if cbDestinac.Visible then begin
      KreirajSeznamDestinac;
      with cbDestinac do begin
        Items.Assign(SeznamDestinac);
        ItemIndex := 0;
      end;
    end;

    with cbObrat do begin
      if cbDestinac.Visible then begin
        KreirajSeznamObratov_plahta;
        DropDownCount := 45;
        Items.Assign(SeznamObratov_plahta);
        cbObrat.ItemIndex := 0;
        IzbraniObrat := 0;
        cbVsiObrati.Checked := IzbraniObrat = 0;
      end
      else begin
        SeznamObratov_plahta := SeznamObratov;
        Items.Assign(SeznamObratov_plahta);
        cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
        IzbraniObrat := TekociObrat;
      end;
    end;

    if VecObratov_prm then begin
      if cbDestinac.Visible then
        cbVsiObrati.Visible := false
      else begin
        cbVsiObrati.Visible := true;
        if Recepcija_prm = 'PALACE' then
          cbVsiObrati.Checked := false
        else
          cbVsiObrati.Checked := true;
      end;
    end
    else begin
      cbVsiObrati.Visible := false;
      cbVsiObrati.Checked := false;
    end;
    if not cbObrat.Visible then
      cbObrat.Style := csSimple;

    Kreditor := 0;
    edOdKred.Text := '';
    NazivOdKred.Text := '';

    cb_Kat.Checked := false;
    cb_TP.Checked := TipPrograma_prm;

    cb_PK.Checked := false;
    if not TipProdKanal_prm then begin
      cb_PK.Visible := false;
      cb_Reg.Left := cb_Reg.Left - 80;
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
      cb_Reg.Left := cb_Reg.Left - 80;
      cb_Drz.Left := cb_Drz.Left - 80;
      cb_Cenik.Left := cb_Cenik.Left - 80;
      cb_Promet.Left := cb_Promet.Left - 80;
      Panel1.Width := Panel1.Width - 80;
    end;

    cb_Reg.Checked := false;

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

    Skup_D.Text := '';
    Skup_T.Text := '';
    Skup_P.Text := '';
    Skup_UR.Text:= '';
    Skup_NR.Text:= '';
    Skup_PR.Text:= '';
    Skup_R.Text := '';
    Skupaj.Text := '';

    Skup_Proc.Text := '';
    Skup_Prom.Text := '';

    ActiveControl := EditDatumOd;

    ShowModal;

    sqlNoci_tukajTG_TP.Close;
  end;
end;

procedure TfrmNuc_tukaj_TG_TP.PostaviPregled;
var
  GlavaStr,NogaStr, Stavek, Stavek_Destinacija,
  Statusi_str : string;

  function KapacitetaLezisc : LongInt;
  begin
    with dmObracun do begin
      Result := 0;

      try
        dmSQL.Query('select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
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
      Skupaj_D := 0;
      Skupaj_T := 0;
      Skupaj_U := 0;
      Skupaj_R := 0;
      Skupaj_P := 0;
      SkupProm := 0;

      sqlNoci_tukajTG_TP.DisableControls;
      sqlNoci_tukajTG_TP.First;

      while not sqlNoci_tukajTG_TP.Eof do begin

        Skupaj_D  := Skupaj_D  + sqlNoci_tukajTG_TPNOC_D.AsInteger;
        Skupaj_T  := Skupaj_T  + sqlNoci_tukajTG_TPNOC_T.AsInteger;
        Skupaj_U  := Skupaj_U  + sqlNoci_tukajTG_TPNOC_U.AsInteger;
        Skupaj_P  := Skupaj_P  + sqlNoci_tukajTG_TPNOC_P.AsInteger;
        Skupaj_R  := Skupaj_R  + sqlNoci_tukajTG_TPNOC_R.AsInteger;
        SkupProm  := SkupProm  + sqlNoci_tukajTG_TPPROM.AsFloat;

        sqlNoci_tukajTG_TP.Next;
      end;

      sqlNoci_tukajTG_TP.First;
      sqlNoci_tukajTG_TP.EnableControls;

      Skup_D.Text   := IntToStr(Skupaj_D);
      Skup_T.Text   := IntToStr(Skupaj_T);
      Skup_P.Text   := IntToStr(Skupaj_D + Skupaj_T);
      Skup_UR.Text  := IntToStr(Skupaj_U);
      Skup_NR.Text  := IntToStr(Skupaj_R{-Skupaj_U}-Skupaj_P);
      Skup_PR.Text  := IntToStr(Skupaj_P);
      Skup_R.Text   := IntToStr(Skupaj_R);
      Skupaj.Text   := IntToStr(Skupaj_D + Skupaj_T + Skupaj_R);


      SkupLezisc := KapacitetaLezisc;

      if SkupLezisc <> 0 then begin
        if Recepcija_prm = 'PALACE' then
          SkupProc := (Skupaj_D + Skupaj_T + Skupaj_P) / SkupLezisc * 100   // samo potrjene rezervacije
        else
          SkupProc := (Skupaj_D + Skupaj_T + Skupaj_R {- Skupaj_U}) / SkupLezisc * 100;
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
      if cbDestinac.Visible then
        OdObrata := Integer(SeznamObratov_plahta.Objects[1])
      else
        OdObrata := Integer(SeznamObratov_plahta.Objects[0]);
      DoObrata := Integer(SeznamObratov_plahta.Objects[SeznamObratov_plahta.Count-1]);
    end
    else begin
      OdObrata := IzbraniObrat;
      DoObrata := IzbraniObrat;
    end;

    if MsSql then
      GlavaStr := 'SELECT '
    else
      GlavaStr := 'SELECT /*+ cursor_sharing_exact */ ';

    if cb_Dest.Checked then
      GlavaStr := GlavaStr + 'DESTINACIJE.DESTINACIJA_ID, DESTINACIJE.NAZIV as DESTINACIJA,'
    else
      GlavaStr := GlavaStr + '0.0 as DESTINACIJA_ID, '+
                             '''O                                                 '' as DESTINACIJA,';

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
    else begin     { !!! èe je mesec, mora biti posebej SQL - DATUM = MESEC }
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

    if cb_Reg.Checked then
      GlavaStr := GlavaStr + 'Regija,'
    else
      GlavaStr := GlavaStr + '''R                                       '' as Regija,';

    if cb_Drz.Checked then
      GlavaStr := GlavaStr + 'Drzava,'
    else
      GlavaStr := GlavaStr + '''D    '' as Drzava,';

    if cb_Cenik.Checked then
      GlavaStr := GlavaStr + 'Cenik,'
    else
      GlavaStr := GlavaStr + '''C                             '' as Cenik,';


    if cb_Dest.Checked OR cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Reg.Checked OR cb_Drz.Checked OR cb_Cenik.Checked then
      NogaStr :=  ' GROUP BY ';

    if cb_Dest.Checked then
      NogaStr := NogaStr + 'DESTINACIJE.DESTINACIJA_ID, DESTINACIJE.NAZIV, ';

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

    if cb_Reg.Checked then
      NogaStr := NogaStr + 'Regija, ';

    if cb_Drz.Checked then
      NogaStr := NogaStr + 'DRZAVA_ID, Drzava, ';

    if cb_Cenik.Checked then
      NogaStr := NogaStr + 'Cenik, ';


    if cb_Dest.Checked OR cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Reg.Checked OR cb_Drz.Checked OR cb_Cenik.Checked then
      NogaStr := copy(NogaStr,1,Length(NogaStr)-2);

    NogaStr := NogaStr +
              ' having sum(Noc_D) <> 0 or sum(Noc_T) <> 0 or sum(Noc_U) <> 0 or sum(Noc_P) <> 0 or  sum(Noc_R) <> 0 ';



    if cb_Dest.Checked OR cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Reg.Checked OR cb_Drz.Checked OR cb_Cenik.Checked then
      NogaStr := NogaStr + ' ORDER BY ';

    if cb_Dest.Checked then
      NogaStr := NogaStr + 'DESTINACIJE.DESTINACIJA_ID, DESTINACIJE.NAZIV, ';

    if cb_Obrat.Checked then
      NogaStr := NogaStr + 'OBRAT_ID, StrMesto, ';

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

    if cb_Reg.Checked then
      NogaStr := NogaStr + 'Regija, ';

    if cb_Drz.Checked then
      NogaStr := NogaStr + 'DRZAVA_ID, ';

    if cb_Cenik.Checked then
      NogaStr := NogaStr + 'Cenik, ';

    if cb_Dest.Checked OR cb_Obrat.Checked OR cb_Kat.Checked OR cbMeseci.Checked OR cb_TG.Checked OR cb_TP.Checked OR cb_PK.Checked OR cb_Reg.Checked OR cb_Drz.Checked OR cb_Cenik.Checked then
      NogaStr := copy(NogaStr,1,Length(NogaStr)-2);


    sqlNoci_tukajTG_TP.Close;

    if cb_Dest.Checked then
      Stavek_Destinacija := ', DESTINACIJE where N.OBRAT_ID between DESTINACIJE.STRM_ID_OD and DESTINACIJE.STRM_ID_DO '
    else
      Stavek_Destinacija := '';



{
(select REZERVACIJA_ID, DOLOCILO_ID, Min(POGODBA_ID) POGODBA_ID from REZERV_STORITVE where REZERV_STORITVE.VRSTA_STORITVE = 3
group by REZERVACIJA_ID, DOLOCILO_ID) REZERV_STORITVE

PREVERI ŠE PROMET REZERV.: v primeru veè storitev na doloèilu in kombinacije cena_na_sobo 0/1
}
    if MsSQL then
      sqlNoci_tukajTG_TP.SQL.Text := GlavaStr + sqlOsn_MsSql.SQL.Text + Stavek_Destinacija + NogaStr

    else begin
      if cb_Promet.Checked then
        sqlNoci_tukajTG_TP.SQL.Text := GlavaStr + sqlOsn_Prom.SQL.Text + Stavek_Destinacija + NogaStr
      else
        sqlNoci_tukajTG_TP.SQL.Text := GlavaStr + sqlOsnova.SQL.Text + Stavek_Destinacija + NogaStr;

     {if Recepcija_prm = 'BLED_GHT' then
        Statusi_str := '''U'',S_oseb+P_oseb-O_oseb,''V'',S_oseb+P_oseb-O_oseb,''I'',S_oseb+P_oseb-O_oseb'
      else
        Statusi_str :=  '''U'',S_oseb+P_oseb-O_oseb,''V'',S_oseb+P_oseb-O_oseb';

      Stavek := sqlNoci_tukajTG_TP.SQL.Text;
      sqlNoci_tukajTG_TP.SQL.Text := Replace(Stavek, 'prm_statusi', Statusi_str, false); }
    end;

    if cb_Promet.Checked then begin
      if EuroAktiven_prm then { euro - teèajnica }
        Operator_str := '/'
      else
        Operator_str := '*';
      Stavek := sqlNoci_tukajTG_TP.SQL.Text;
      sqlNoci_tukajTG_TP.SQL.Text := Replace(Stavek, 'OperatorReplace', Operator_str, false);
    end;


    sqlNoci_tukajTG_TP.ParamByName('OdObrat').AsInteger := OdObrata;
    sqlNoci_tukajTG_TP.ParamByName('DoObrat').AsInteger := DoObrata;
    sqlNoci_tukajTG_TP.ParamByName('Kred').AsInteger:=Kreditor;
    sqlNoci_tukajTG_TP.ParamByName('OdDatum').AsDateTime := DatumOd;
    {if MsSQL then begin
      sqlNoci_tukajTG_TP.ParamByName('DoDatum').AsDateTime:= DatumDo+1;
      sqlNoci_tukajTG_TP.ParamByName('DoDatumR').AsDateTime:= DatumDo;
    end
    else}
      sqlNoci_tukajTG_TP.ParamByName('DoDatum').AsDateTime:= DatumDo;
    sqlNoci_tukajTG_TP.ParamByName('Danes').AsDateTime:= Date;
    sqlNoci_tukajTG_TP.ParamByName('MaxPogCenik').AsInteger := MAX_POG_CENIK;
    if cb_Promet.Checked then begin
      sqlNoci_tukajTG_TP.ParamByName('Tec_prm').AsInteger := 3;
      sqlNoci_tukajTG_TP.ParamByName('VodilnaValuta').AsInteger := VodilnaValuta_prm;
    end;


    sqlNoci_tukajTG_TP.Prepare;
    sqlNoci_tukajTG_TP.Open;

    sqlNoci_tukajTG_TPDESTINACIJA.Visible := cb_Dest.Checked;
    sqlNoci_tukajTG_TPSTRMESTO.Visible := cbVsiObrati.Checked AND cb_Obrat.Checked;
    sqlNoci_tukajTG_TPKATEGORIJA.Visible := cb_Kat.Checked;
    sqlNoci_tukajTG_TPMESEC.Visible := cbMeseci.Checked;
    sqlNoci_tukajTG_TPTIPGOSTA.Visible := cb_TG.Checked;
    sqlNoci_tukajTG_TPTIPPROGRAMA.Visible := cb_TP.Checked;
    sqlNoci_tukajTG_TPPRODKANAL.Visible := cb_PK.Checked;
    sqlNoci_tukajTG_TPREGIJA.Visible := cb_Reg.Checked;
    sqlNoci_tukajTG_TPDRZAVA.Visible := cb_Drz.Checked;
    sqlNoci_tukajTG_TPCENIK.Visible := cb_Cenik.Checked;

    sqlNoci_tukajTG_TPPROM.Visible := cb_Promet.Checked;
    sqlNoci_tukajTG_TPIztrzenaCena.Visible := cb_Promet.Checked;
    Skup_Prom.Visible := cb_Promet.Checked;

  end;

  DolociSkupneVrednosti;
end;

procedure TfrmNuc_tukaj_TG_TP.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmNuc_tukaj_TG_TP.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmNuc_tukaj_TG_TP.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Noc_tukaj_TG_TP = nil then begin
      QR_Noc_tukaj_TG_TP:=TQR_Noc_tukaj_TG_TP.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Noc_tukaj_TG_TP');
      Prevedi_formo(19, QR_Noc_tukaj_TG_TP);
    end;

    TiskajNocitve_tukaj_TG_TP;
  finally
    QR_Noc_tukaj_TG_TP.Free;
    QR_Noc_tukaj_TG_TP:=Nil;
  end;
end;

procedure TfrmNuc_tukaj_TG_TP.grdPrij_RezEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmNuc_tukaj_TG_TP.grdPrij_RezCalcCellColors(Sender: TObject;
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

procedure TfrmNuc_tukaj_TG_TP.cbVsiObratiClick(Sender: TObject);
begin
  if cbVsiObrati.Visible then
    ActiveControl := grdPrij_Rez;
end;

procedure TfrmNuc_tukaj_TG_TP.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'NACRTOVANE_NOC_TG_TP', ImeDat) then begin
        SaveToAscii(dmObracun.sqlNoci_tukajTG_TP,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(dmObracun.sqlNoci_tukajTG_TP,PotGosti_prm+'NACRTOVANE_NOC_TG_TP.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmNuc_tukaj_TG_TP.cbDestinacChange(Sender: TObject);
begin
  IzbranaDestinac := SifraDestinacIzPozicije(cbDestinac.ItemIndex);
  KreirajSeznamObratov_plahta;
  cbObrat.Items.Assign(SeznamObratov_plahta);

  cbObrat.ItemIndex := 0;
  cbObratChange(Self);
end;

procedure TfrmNuc_tukaj_TG_TP.cbObratChange(Sender: TObject);
begin
  IzbraniObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  if cbDestinac.Visible then
    cbVsiObrati.Checked := IzbraniObrat = 0;
end;

procedure TfrmNuc_tukaj_TG_TP.edOdKredKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  Kreditor := SifK;
                  edOdKred.Text := IntToStr(SifK);
                  NazivOdKred.Text := NazK;
                end;
    VK_BACK   : begin
                  Kreditor := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end;
end;

end.
