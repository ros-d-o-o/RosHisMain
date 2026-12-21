unit FormLetoIndeksi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  StdCtrls, DBCtrls, MipsComp, Mask, ExtCtrls, Grids, DBGrids, Buttons, 
  ComCtrls, Wwdatsrc, Wwquery, Wwdbspin, wwdbedit, Wwdotdot, Wwdbcomb, wwdblook, 
  wwdbdatetimepicker, Series, TeEngine, TeeProcs, TeePrevi, Chart, DBChart, 
  Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmLetoIndeksi = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdGosti: TwwDBGrid;
    pnlGlava: TPanel;
    dsNoc_index: TwwDataSource;
    sqlNoc_index: TFDQuery;
    sqlNoc_indexOBRAT: TStringField;
    sqlNoc_indexN_LETOS: TFloatField;
    sqlNoc_indexN_LANI: TFloatField;
    sqlNoc_indexINDEKS: TFloatField;
    Chart: TDBChart;
    Series2: TBarSeries;
    Series1: TBarSeries;
    Series4: TLineSeries;
    sqlNoc_indexOS: TFloatField;
    Series3: TLineSeries;
    Series5: TPointSeries;
    Label3: TLabel;
    rgOblika: TRadioGroup;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    Label1: TLabel;
    sqlNoc_indexDAN: TStringField;
    sqlNoc_indexMESEC: TStringField;
    sqlJedro_noc: TFDQuery;
    Label2: TLabel;
    rgObrat: TRadioGroup;
    cbObrat: TComboBox;
    EditObrat: TEdit;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    btnPrikaz: TBitBtn;
    sqlJedro_prom: TFDQuery;
    rgPodatki: TRadioGroup;
    Label4: TLabel;
    btnTiskajG: TBitBtn;
    procedure grdGostiEnter(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure rgObratClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure btnPrikazClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure btnTiskajGClick(Sender: TObject);
  private
    { Private declarations }
    Stavek : string;
    procedure PostaviPregled;
    procedure PostaviStavek;
  public
    { Public declarations }
    DatumOd,DatumDo : TDateTime;
    IzbraniObrat : integer;
    procedure ObdelajLetnoPrimerjavoNocitev;
  end;

var
  frmLetoIndeksi: TfrmLetoIndeksi;

implementation

uses
  DataSQL, UnitKonvertSQL, AppGlob, StrFunc, FormPogoji, FormQR_LetoIndeksi, 
  UnitPrevod, Global_params;

{$R *.DFM}

{select DAN,MESEC,OBRAT,
       sum(DECODE(LETO,2000,NOCITVE,0)) as N_Letos,
       sum(DECODE(LETO,2000,0,NOCITVE)) as N_Lani,
       (decode(sum(DECODE(LETO,2000,0,nvl(NOCITVE,0))),0,0,
        	  sum(DECODE(LETO,2000,nvl(NOCITVE,0),0))*100/sum(DECODE(LETO,2000,0,nvl(NOCITVE,0)))))/100 as Indeks,
       1 as OS
from (
SELECT DATUM,
       TO_CHAR(DATUM,'YYYY') as LETO,
       TO_CHAR(DATUM,'DD.MM') as DAN,
       TO_CHAR(DATUM,'MM')||'-'||DECODE(TO_CHAR(DATUM,'MM'),
                                        '01','JANUAR',
                                        '02','FEBRUAR',
                                        '03','MAREC',
                                        '04','APRIL',
                                        '05','MAJ',
                                        '06','JUNIJ',
                                        '07','JULIJ',
                                        '08','AVGUST',
                                        '09','SEPTEMBER',
                                        '10','OKTOBER',
                                        '11','NOVEMBER',
                                        'DECEMBER') as MESEC,
       STR_MESTO.NAZIV as OBRAT,
       SUM( STEV_NOCITEV ) NOCITVE
FROM SINT_GOSTI,TIP_GOST,TIP_PROGRAM,DRZAVA,STR_MESTO
WHERE SINT_GOSTI.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) AND
      SINT_GOSTI.PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND
      SINT_GOSTI.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND
      SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID and
      DATUM BETWEEN :DatOd AND :DatDo
GROUP BY DATUM,STR_MESTO.NAZIV
UNION all
SELECT DATUM,
       TO_CHAR(DATUM,'YYYY') as LETO,
       TO_CHAR(DATUM,'DD.MM') as DAN,
       TO_CHAR(DATUM,'MM')||'-'||DECODE(TO_CHAR(DATUM,'MM'),
                                        '01','JANUAR',
                                        '02','FEBRUAR',
                                        '03','MAREC',
                                        '04','APRIL',
                                        '05','MAJ',
                                        '06','JUNIJ',
                                        '07','JULIJ',
                                        '08','AVGUST',
                                        '09','SEPTEMBER',
                                        '10','OKTOBER',
                                        '11','NOVEMBER',
                                        'DECEMBER') as MESEC,
       STR_MESTO.NAZIV as OBRAT,
       SUM( STEV_NOCITEV ) NOCITVE
FROM SINT_GOSTI,TIP_GOST,TIP_PROGRAM,DRZAVA,STR_MESTO
WHERE SINT_GOSTI.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) AND
      SINT_GOSTI.PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND
      SINT_GOSTI.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND
      SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID and
      DATUM BETWEEN :DatOdL AND :DatDoL
GROUP BY DATUM,STR_MESTO.NAZIV)
GROUP BY OBRAT,MESEC,DAN


SELECT TO_CHAR(DATUM,'YYYY') as LETO,
       TO_CHAR(DATUM,'DD.MM') as DAN,
       TO_CHAR(DATUM,'MM')||'-'||DECODE(TO_CHAR(DATUM,'MM'),
                                        '01','JANUAR',
                                        '02','FEBRUAR',
                                        '03','MAREC',
                                        '04','APRIL',
                                        '05','MAJ',
                                        '06','JUNIJ',
                                        '07','JULIJ',
                                        '08','AVGUST',
                                        '09','SEPTEMBER',
                                        '10','OKTOBER',
                                        '11','NOVEMBER',
                                        'DECEMBER') as MESEC,
       STR_MESTO.NAZIV as OBRAT,
       sum(DECODE(TO_CHAR(DATUM,'YYYY'),2000,NOCITVE,0)) as N_Letos,
       sum(DECODE(TO_CHAR(DATUM,'YYYY'),2000,0,NOCITVE)) as N_Lani,
       (decode(sum(DECODE(TO_CHAR(DATUM,'YYYY'),2000,0,nvl(NOCITVE,0))),0,0,
        	  sum(DECODE(TO_CHAR(DATUM,'YYYY'),2000,nvl(NOCITVE,0),0))*100/sum(DECODE(TO_CHAR(DATUM,'YYYY'),2000,0,nvl(NOCITVE,0)))))/100 as Indeks,
       1 as OS
FROM SINT_GOSTI,TIP_GOST,TIP_PROGRAM,DRZAVA,STR_MESTO
WHERE SINT_GOSTI.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) AND
      SINT_GOSTI.PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND
      SINT_GOSTI.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND
      SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID and
      ((DATUM BETWEEN :DatOd AND :DatDo) OR
       (DATUM BETWEEN :DatOdL AND :DatDoL))
GROUP BY TO_CHAR(DATUM,'YYYY'),TO_CHAR(DATUM,'DD.MM'),
       TO_CHAR(DATUM,'MM')||'-'||DECODE(TO_CHAR(DATUM,'MM'),
                                        '01','JANUAR',
                                        '02','FEBRUAR',
                                        '03','MAREC',
                                        '04','APRIL',
                                        '05','MAJ',
                                        '06','JUNIJ',
                                        '07','JULIJ',
                                        '08','AVGUST',
                                        '09','SEPTEMBER',
                                        '10','OKTOBER',
                                        '11','NOVEMBER',
                                        'DECEMBER'),
       STR_MESTO.NAZIV }

procedure TfrmLetoIndeksi.ObdelajLetnoPrimerjavoNocitev;
begin
  rgPodatki.ItemIndex :=0;
  rgOblika.ItemIndex :=0;
  rgObrat.ItemIndex :=0;

  DatumOd := Date-1;
  DatumDo := Date-1;
  edDatumOd.date := DatumOd;
  edDatumDo.date := DatumDo;

  EditObrat.Text := frmPogoji.NazivObrata(frmPogoji.OceObrat);

  with cbObrat do
    begin
      Items.Assign(frmPogoji.SeznamObratov);
      cbObrat.ItemIndex := frmPogoji.PozicijaObrata(frmPogoji.Obrat);
      IzbraniObrat := frmPogoji.Obrat;
    end;

  ActiveControl := rgOblika;

  ShowModal;

  sqlNoc_index.Close;
end;


procedure TfrmLetoIndeksi.PostaviStavek;
var
  Jedro : string;
  ObratOd,ObratDo : integer;
  Leto,L,M,D : word;
  LaniOd,LaniDo : TDateTime;
begin
  DecodeDate(DatumOd, L,M,D);
  if (M=2) AND (D=29) AND IsLeapYear(L) then begin
    M := 3;
    D := 1;
  end;
  LaniOd := EncodeDate(L-1,M,D);

  DecodeDate(DatumDo, L,M,D);
  if (M=2) AND (D=29) AND IsLeapYear(L) then
    D := 28;
  LaniDo := EncodeDate(L-1,M,D);

  Leto := L;

  case rgObrat.ItemIndex of
    0  : begin
           ObratOd := 1;
           ObratDo := 999999999;
         end
    else begin
           ObratOd := IzbraniObrat;
           ObratDo := IzbraniObrat;
         end;
  end;

  case rgPodatki.ItemIndex of
    0 : Jedro := sqlJedro_noc.SQL.Text;
    1 : Jedro := sqlJedro_prom.SQL.Text;
  end;

  Jedro := Replace(Jedro,':ObrOd',IntToStr(ObratOd),false);
  Jedro := Replace(Jedro,':ObrDo',IntToStr(ObratDo),false);
  Jedro := Replace(Jedro,':DatOd',FormatSQLDate(DatumOd),false);
  Jedro := Replace(Jedro,':DatDo',FormatSQLDate(DatumDo),false);
  Jedro := Replace(Jedro,':DatLOd',FormatSQLDate(LaniOd),false);
  Jedro := Replace(Jedro,':DatLDo',FormatSQLDate(LaniDo),false);

  if MSSql then
    Stavek := 'select  '
  else
    Stavek := 'select /*+ cursor_sharing_exact */ ';


  case rgOblika.ItemIndex of
    0 : Stavek := Stavek +
                  'DAN, MESEC, RPAD(TO_CHAR(0),30) as OBRAT, '+
                  'sum(DECODE(LETO,'+IntToStr(Leto)+',NOCITVE,0)) as N_Letos, '+
                  'sum(DECODE(LETO,'+IntToStr(Leto)+',0,NOCITVE)) as N_Lani, '+
                  '(decode(sum(DECODE(LETO,'+IntToStr(Leto)+',0,nvl(NOCITVE,0))),0,0, '+
                          'sum(DECODE(LETO,'+IntToStr(Leto)+',nvl(NOCITVE,0),0))*100/sum(DECODE(LETO,'+IntToStr(Leto)+',0,nvl(NOCITVE,0)))))/100 as Indeks, '+
                  '1 as OS '+
                  'from ('+
                  Jedro +
                  ') GROUP BY MESEC,DAN ORDER BY MESEC,DAN';
    1 : Stavek := Stavek +
                  'RPAD(TO_CHAR(0),6) as DAN, MESEC, RPAD(TO_CHAR(0),30) as OBRAT, '+
                  'sum(DECODE(LETO,'+IntToStr(Leto)+',NOCITVE,0)) as N_Letos, '+
                  'sum(DECODE(LETO,'+IntToStr(Leto)+',0,NOCITVE)) as N_Lani, '+
                  '(decode(sum(DECODE(LETO,'+IntToStr(Leto)+',0,nvl(NOCITVE,0))),0,0, '+
                          'sum(DECODE(LETO,'+IntToStr(Leto)+',nvl(NOCITVE,0),0))*100/sum(DECODE(LETO,'+IntToStr(Leto)+',0,nvl(NOCITVE,0)))))/100 as Indeks, '+
                  '1 as OS '+
                  'from ('+
                  Jedro +
                  ') GROUP BY MESEC ORDER BY MESEC';
    2 : Stavek := Stavek +
                  'RPAD(TO_CHAR(0),6) as DAN, RPAD(TO_CHAR(0),15) as MESEC, OBRAT, '+
                  'sum(DECODE(LETO,'+IntToStr(Leto)+',NOCITVE,0)) as N_Letos, '+
                  'sum(DECODE(LETO,'+IntToStr(Leto)+',0,NOCITVE)) as N_Lani, '+
                  '(decode(sum(DECODE(LETO,'+IntToStr(Leto)+',0,nvl(NOCITVE,0))),0,0, '+
                          'sum(DECODE(LETO,'+IntToStr(Leto)+',nvl(NOCITVE,0),0))*100/sum(DECODE(LETO,'+IntToStr(Leto)+',0,nvl(NOCITVE,0)))))/100 as Indeks, '+
                  '1 as OS '+
                  'from ('+
                  Jedro +
                  ') GROUP BY OBRAT ORDER BY OBRAT';
  end;


  Stavek := KonvertSQL.Prevedi_SQL(Stavek);
end;

procedure TfrmLetoIndeksi.PostaviPregled;
begin
  PostaviStavek;


  sqlNoc_index.Close;
  sqlNoc_index.SQL.Clear;
  sqlNoc_index.SQL.Add(Stavek);
  {sqlNoc_index.ParamByName('DatOd').AsDateTime := DatumOd;
  sqlNoc_index.ParamByName('DatDo').AsDateTime := DatumDo;
  sqlNoc_index.ParamByName('DatOdL').AsDateTime := DatumOd-365;
  sqlNoc_index.ParamByName('DatDoL').AsDateTime := DatumDo-365;}
  sqlNoc_index.Open;

  case rgOblika.ItemIndex of
    0 : begin
          sqlNoc_indexOBRAT.Visible := false;
          sqlNoc_indexMESEC.Visible := true;
          sqlNoc_indexDAN.Visible := true;
          sqlNoc_indexOS.Visible := false;

          Series2.XLabelsSource := 'DAN';
          Series4.Active := true;
          Series5.Active := false;
        end;
    1 : begin
          sqlNoc_indexOBRAT.Visible := false;
          sqlNoc_indexMESEC.Visible := true;
          sqlNoc_indexDAN.Visible := false;
          sqlNoc_indexOS.Visible := false;

          Series2.XLabelsSource := 'MESEC';
          Series4.Active := true;
          Series5.Active := false;
        end;
    2 : begin
          sqlNoc_indexOBRAT.Visible := true;
          sqlNoc_indexDAN.Visible := false;
          sqlNoc_indexMESEC.Visible := false;
          sqlNoc_indexOS.Visible := false;

          Series2.XLabelsSource := 'OBRAT';
          Series4.Active := false;
          Series5.Active := true;
        end;
  end;

  Chart.Title.Text.Clear;
  case rgPodatki.ItemIndex of
    0 : begin
          Chart.Title.Text.Add(PrevedenTekst('PRIMERJAVA NOÈITEV'));
          Series1.Title := PrevedenTekst('Noèitve letos');
          Series2.Title := PrevedenTekst('Noèitve lani');
//          Series3.Title := PrevedenTekst('Indeks');

          sqlNoc_indexN_LANI.DisplayLabel := PrevedenTekst('Noèitve lani');
          sqlNoc_indexN_LETOS.DisplayLabel := PrevedenTekst('Noèitve letos');
          sqlNoc_indexINDEKS.DisplayLabel := PrevedenTekst('Indeks');
          sqlNoc_indexN_LANI.DisplayFormat := '';
          sqlNoc_indexN_LETOS.DisplayFormat := '';
        end;
    1 : begin
          Chart.Title.Text.Add(PrevedenTekst('PRIMERJAVA PROMETA'));
          Series1.Title := PrevedenTekst('Promet letos');
          Series2.Title := PrevedenTekst('Promet lani');
//          Series3.Title := PrevedenTekst('Indeks');

          sqlNoc_indexN_LANI.DisplayLabel := PrevedenTekst('Promet lani');
          sqlNoc_indexN_LETOS.DisplayLabel := PrevedenTekst('Promet letos');
          sqlNoc_indexINDEKS.DisplayLabel := PrevedenTekst('Indeks');
          sqlNoc_indexN_LANI.DisplayFormat := '##,###,##0.00';
          sqlNoc_indexN_LETOS.DisplayFormat := '##,###,##0.00';
        end;
  end;

  case rgObrat.ItemIndex of
    0  : Chart.Title.Text.Add(PrevedenTekst('Obrat: ') + frmPogoji.NazivObrata(frmPogoji.OceObrat) +
                              PrevedenTekst('  - za obdobje od: ') + DateToStr(DatumOd) +
                              PrevedenTekst(' do: ') + DateToStr(DatumDo));
    1  : Chart.Title.Text.Add(PrevedenTekst('Obrat: ') + frmPogoji.NazivObrata(IzbraniObrat) +
                              PrevedenTekst('  - za obdobje od: ') + DateToStr(DatumOd) +
                              PrevedenTekst(' do: ') + DateToStr(DatumDo));
  end;
  {Chart.Title.Text.Add(' ');}
end;

procedure TfrmLetoIndeksi.grdGostiEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmLetoIndeksi.btnTiskajClick(Sender: TObject);
begin
  try
    if frmQR_LetoIndeksi = nil then begin
      frmQR_LetoIndeksi:=TfrmQR_LetoIndeksi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_LetoIndeksi');
      Prevedi_formo(15, frmQR_LetoIndeksi);
    end;

    TiskajLetnoPrimerjavo;
  finally
    frmQR_LetoIndeksi.Free;
    frmQR_LetoIndeksi:=Nil;
  end;
end;

procedure TfrmLetoIndeksi.edDatumOdExit(Sender: TObject);
begin
  DatumOd := edDatumOd.date;
end;

procedure TfrmLetoIndeksi.edDatumDoExit(Sender: TObject);
begin
  DatumDo := edDatumDo.date;
end;

procedure TfrmLetoIndeksi.rgObratClick(Sender: TObject);
begin
  if rgObrat.ItemIndex = 0 then begin
    cbObrat.Visible := false;
    EditObrat.Visible := true;
  end
  else begin
    cbObrat.Visible := true;
    EditObrat.Visible := false;
  end;
end;

procedure TfrmLetoIndeksi.SpeedButton1Click(Sender: TObject);
var
  L,M,D : word;
begin
  DecodeDate(Date, L,M,D);
  DatumOd := EncodeDate(L,1,1);
  DatumDo := Date-1;
  edDatumOd.date := DatumOd;
  edDatumDo.date := DatumDo;

  PostaviPregled;
  ActiveControl := grdGosti;
end;

procedure TfrmLetoIndeksi.SpeedButton2Click(Sender: TObject);
begin
  DatumOd := Date-1;
  DatumDo := Date-1;
  edDatumOd.date := DatumOd;
  edDatumDo.date := DatumDo;

  PostaviPregled;
  ActiveControl := grdGosti;
end;

procedure TfrmLetoIndeksi.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
  ActiveControl := grdGosti;
end;

procedure TfrmLetoIndeksi.cbObratChange(Sender: TObject);
begin
  IzbraniObrat := frmPogoji.SifraObrataIzPozicije(cbObrat.ItemIndex);
end;

procedure TfrmLetoIndeksi.btnTiskajGClick(Sender: TObject);
begin
  TeePreview(Self,Chart);
end;

end.
