unit FormStat_starost_skup;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmStat_starost_skupine = class(TForm)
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
    Label6: TLabel;
    Label2: TLabel;
    SkupGosti_T: TEdit;
    grdPrij_Rez: TwwDBGrid;
    SkupPrij_T: TEdit;
    SkupNoc_T: TEdit;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    SkupPrij: TEdit;
    SkupNoc: TEdit;
    SkupGosti: TEdit;
    SkupPrij_D: TEdit;
    SkupNoc_D: TEdit;
    SkupGosti_D: TEdit;
    Label3: TLabel;
    EditObrat: TEdit;
    cbVsiObrati: TCheckBox;
    sqlStatSkup: TFDQuery;
    dsStatSkup: TwwDataSource;
    sqlStatSkupSKUPINA: TStringField;
    sqlStatSkupGOSTOV: TFloatField;
    sqlStatSkupGOSTOV_D: TFloatField;
    sqlStatSkupPRIJAV: TFloatField;
    sqlStatSkupPRIJAV_D: TFloatField;
    sqlStatSkupNOCITEV: TFloatField;
    sqlStatSkupNOCITEV_D: TFloatField;
    sqlStatSkupGostov_T: TIntegerField;
    sqlStatSkupPrijav_T: TIntegerField;
    sqlStatSkupNocitev_T: TIntegerField;
    sqlSS_MS: TFDQuery;
    BitBtn2: TBitBtn;
    sqlSS_rez: TFDQuery;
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
    procedure sqlStatSkupCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    ID_oper : byte;
    S_Prij_D,S_Prij_T,
    S_Gosti_D,S_Gosti_T,
    S_Noc_D,S_Noc_T : LongInt;
    OdObrata,DoObrata : LongInt;
    StavekSkupine : string;

    procedure PostaviPregled;
    procedure PostaviStavekSkupine;
  public
    { Public declarations }
    procedure ObdelajStat_StarostneSkupine;
  end;

var
  frmStat_starost_skupine: TfrmStat_starost_skupine;

implementation

uses
  DataObracun, DataSQL, AppGlob, UnitKonvertSQL, Global_params, AsciiStandard, 
  OdjavaGlob, FormQR_Stat_starost_skup, FormStylesRcp;

{$R *.DFM}

procedure TfrmStat_starost_skupine.ObdelajStat_StarostneSkupine;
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
    EditObrat.Text := NazivObrata(TekociObrat);

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    SkupPrij.Text   := '';
    SkupNoc.Text    := '';
    SkupGosti.Text   := '';

    SkupPrij_D.Text := '';
    SkupNoc_D.Text  := '';
    SkupGosti_D.Text := '';

    SkupPrij_T.Text := '';
    SkupNoc_T.Text  := '';
    SkupGosti_T.Text := '';

    PostaviStavekSkupine;

    ActiveControl := EditDatumOd;

    ShowModal;

    sqlStatSkup.Close;
  end;
end;

procedure TfrmStat_starost_skupine.PostaviStavekSkupine;
var
  N,I : integer;
begin
  StavekSkupine := 'decode(sign(Trunc((Trunc(PRIJAVA.DATUM_PRIHODA)-GOST.DAT_ROJSTVA)/365) - 8), -1, ''Otroci do 7'','+
                          'decode(sign(Trunc((Trunc(PRIJAVA.DATUM_PRIHODA)-GOST.DAT_ROJSTVA)/365) - 19), -1, ''Otroci od 7 do 18'','+
                          '''Odrasli                                 ''))';

  try
    dmSQL.Query('select * from STAROST_SKUPINE order by LETO_OD', 'dbRecepc');

    N := 0;
    StavekSkupine := '';

    if not dmSQL.Prazno then begin

      while not dmSQL.SQL.EOF do begin

        Inc(N);
        StavekSkupine := StavekSkupine +
          'decode(sign(Trunc((Trunc(PRIJAVA.DATUM_PRIHODA)-GOST.DAT_ROJSTVA)/365) - '+
                  IntToStr(dmSQL.SQL.FieldByName('LETO_DO').AsInteger + 1) + ') , -1, ' +
                  ''''+Pad(dmSQL.SQL.FieldByName('NAZIV').AsString,40)+''', ';

        dmSQL.SQL.Next;
      end;

      StavekSkupine := StavekSkupine + '''Ostalo''';

      for I:=1 to N do
        StavekSkupine := StavekSkupine + ')';

    end;

  except
  end;
end;

procedure TfrmStat_starost_skupine.PostaviPregled;

  procedure DolociSkupneVrednosti;
  begin
    with dmObracun do begin
      S_Prij_D := 0;
      S_Prij_T := 0;
      S_Gosti_D:= 0;
      S_Gosti_T:= 0;
      S_Noc_D  := 0;
      S_Noc_T  := 0;

      sqlStatSkup.DisableControls;
      sqlStatSkup.First;

      while not sqlStatSkup.Eof do begin

        S_Prij_D := S_Prij_D + sqlStatSkupPRIJAV_D.AsInteger;
        S_Noc_D  := S_Noc_D  + sqlStatSkupNOCITEV_D.AsInteger;
        S_Gosti_D:= S_Gosti_D+ sqlStatSkupGOSTOV_D.AsInteger;
        S_Gosti_T:= S_Gosti_T+ sqlStatSkupGOSTOV_T.AsInteger;
        S_Prij_T := S_Prij_T + sqlStatSkupPRIJAV_T.AsInteger;
        S_Noc_T  := S_Noc_T  + sqlStatSkupNOCITEV_T.AsInteger;

        sqlStatSkup.Next;
      end;

      sqlStatSkup.First;
      sqlStatSkup.EnableControls;

      SkupGosti.Text  := IntToStr(S_Gosti_D + S_Gosti_T);
      SkupPrij.Text   := IntToStr(S_Prij_D + S_Prij_T);
      SkupNoc.Text    := IntToStr(S_Noc_D + S_Noc_T);

      SkupGosti_D.Text:= IntToStr(S_Gosti_D);
      SkupPrij_D.Text := IntToStr(S_Prij_D);
      SkupNoc_D.Text  := IntToStr(S_Noc_D);

      SkupGosti_T.Text:= IntToStr(S_Gosti_T);
      SkupPrij_T.Text := IntToStr(S_Prij_T);
      SkupNoc_T.Text  := IntToStr(S_Noc_T);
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

    sqlStatSkup.Close;
    sqlStatSkup.SQL.Clear;

    if MsSQL then
      sqlStatSkup.SQL.Add(
      'select STAROST_SKUPINE.NAZIV as Skupina, '+
      '      CAST(COUNT(PRIJAVA.PRIJAVA_ID) AS FLOAT ) as Gostov, '+
      '      sum(CASE GOST.DRZAVA_ID WHEN '+IntToStr(DrzavaDomaci_prm)+'  THEN 1.0  ELSE 0.0 END ) as Gostov_D, '+
      '      sum(CASE sign( CAST(ROUND(CAST(PRIJAVA.DATUM_PRIHODA AS FLOAT),0,1) AS int) - cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumOd)+''',104) as int) ) '+
      '                WHEN  -1 '+
      '                THEN  0.0 '+
      '                ELSE CASE sign( CAST(ROUND(CAST(PRIJAVA.DATUM_PRIHODA AS FLOAT),0,1) AS int) - cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumDo+1)+''',104) as int) ) '+
      '                     WHEN  -1  THEN  1.0 '+
      '                     ELSE  0.0 '+
      '                     END '+
      '                END)  as Prijav, '+
      '      sum( case gost.drzava_id '+
      '                when '+IntToStr(DrzavaDomaci_prm)+' '+
      '                then CASE sign( CAST(ROUND(CAST(PRIJAVA.DATUM_PRIHODA AS FLOAT),0,1) AS int) - cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumOd)+''',104) as int) ) '+
      '                     WHEN  -1 '+
      '                     THEN  0.0 '+
      '                     ELSE CASE sign( CAST(ROUND(CAST(PRIJAVA.DATUM_PRIHODA AS FLOAT),0,1) AS int) - cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumDo+1)+''',104) as int) ) '+
      '                          WHEN  -1  THEN  1.0 '+
      '                          ELSE  0.0 '+
      '                          END '+
      '                     end '+
      '                end) as Prijav_d, '+
      '      sum ((case sign( cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumDo+1)+''',104) as int) - CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS int)) '+
      '                when -1 '+
      '                then cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumDo+1)+''',104) as FLOAT) '+
      '                else CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS FLOAT) '+
      '             end) - '+
      '            (case sign( cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumOd)+''',104) as int) - CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS int)) '+
      '                when 1 '+
      '                then cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumOd)+''',104) as FLOAT) '+
      '                else CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS FLOAT) '+
      '             end)) as Nocitev, '+
      '      sum(case gost.drzava_id when '+IntToStr(DrzavaDomaci_prm)+' then '+
      '            (case sign( cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumDo+1)+''',104) as int) - CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS int)) '+
      '                when -1 '+
      '                then cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumDo+1)+''',104) as FLOAT) '+
      '                else CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS FLOAT) '+
      '             end) - '+
      '            (case sign( cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumOd)+''',104) as int) - CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS int)) '+
      '                when 1 '+
      '                then cast(CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumOd)+''',104) as FLOAT) '+
      '                else CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS FLOAT) '+
      '             end) '+
      '        end) as Nocitev_d '+
      'from prijava left outer join gost on prijava.gost_id = gost.gost_id, drzava, starost_skupine '+
      'where gost.drzava_id = drzava.drzava_id and prijava.prijavljen<>''S'''+
      '        and PRIJAVA.OBRAT_ID>=' + IntToStr(OdObrata)+
      '        and PRIJAVA.OBRAT_ID<=' + IntToStr(DoObrata)+
      '        and PRIJAVA.DAT_PRI < CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumDo+1)+''',104) '+
      '        and PRIJAVA.DAT_ODH > CONVERT(datetime,'''+FormatDateTime('dd.mm.yyyy',DatumOd)+''',104) '+
      '        and cast((round(cast(PRIJAVA.DAT_PRI as int),0,1)-cast(GOST.DAT_ROJSTVA as int))/365 as int) '+
      '                BETWEEN STAROST_SKUPINE.LETO_OD AND STAROST_SKUPINE.LETO_DO '+
      'group by STAROST_SKUPINE.SKUPINA_ID, STAROST_SKUPINE.NAZIV '+
      'order by STAROST_SKUPINE.SKUPINA_ID ')

    else

      sqlStatSkup.SQL.Add(
    'select '+StavekSkupine+' as Skupina,'+
           'count(PRIJAVA.PRIJAVA_ID) as Gostov,'+
           'sum(decode(GOST.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+',1,0)) as Gostov_D,'+
           'sum(decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-'+FormatSQLDate(DatumOd)+'), -1, 0,'+
                          'decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-'+FormatSQLDate(DatumDo+1)+'), -1, 1, 0 )'+
                                      ')) as Prijav,'+
           'sum(decode(GOST.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+','+
                   'decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-'+FormatSQLDate(DatumOd)+'), -1, 0,'+
                          'decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-'+FormatSQLDate(DatumDo+1)+'), -1, 1, 0 )'+
                                      '),0)) as Prijav_D,'+
           'sum(least('+FormatSQLDate(DatumDo+1)+',PRIJAVA.DAT_ODH)-'+
               'greatest('+FormatSQLDate(DatumOd)+',trunc(PRIJAVA.DAT_PRI))) as Nocitev,'+
           'sum(decode(GOST.DRZAVA_ID,'+IntToStr(DrzavaDomaci_prm)+','+
                   'least('+FormatSQLDate(DatumDo+1)+',PRIJAVA.DAT_ODH)-'+
               'greatest('+FormatSQLDate(DatumOd)+',trunc(PRIJAVA.DAT_PRI)), 0)) as Nocitev_D '+
    'from PRIJAVA,GOST,DRZAVA,'+
    '( select PREMESTITEV.PRIJAVA_ID,min(PREMESTITEV.DAT_ZAC) Zacetek,max(PREMESTITEV.DAT_KON) Konec '+
    'from PREMESTITEV '+
    'where VRSTA_STORITVE=3 and PREMESTITEV.PRIJAVLJEN<>''S'''+
    ' and PREMESTITEV.OBRAT_ID>=' + IntToStr(OdObrata)+
    ' and PREMESTITEV.OBRAT_ID<=' + IntToStr(DoObrata)+
    ' and PREMESTITEV.VRSTA_PROSTORA = 0 '+
    ' and PREMESTITEV.STATUS <> ''S'' and PREMESTITEV.DAT_ZAC < '+FormatSQLDate(DatumDo+1)+
    ' and PREMESTITEV.DAT_KON > '+FormatSQLDate(DatumOd)+
    ' group by PREMESTITEV.PRIJAVA_ID) BIVANJE '+
    ' where GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID'+
     ' and PRIJAVA.GOST_ID=GOST.GOST_ID(+)'+
     ' and PRIJAVA.PRIJAVA_ID = BIVANJE.PRIJAVA_ID '+
    ' group by '+StavekSkupine);

(*
select decode(STATUS,'U', 'Ponudbe',
                     'I', 'Ponudbe',
					 'N', 'Nepotrjene',
					      'Potrjene') || ' - ' ||
	   decode(O_O, 1, 'otroci', 'odrasli') as SKUPINA,
	   sum(OSEB) as GOSTOV,
	   sum(decode(D_T, 1,OSEB, 0)) as GOSTOV_D,
	   sum(OSEB) as PRIJAV,
	   sum(decode(D_T, 1,OSEB, 0)) as PRIJAV_D,
	   sum(OSEB*DNI) as NOCITEV,
	   sum(decode(D_T, 1,OSEB*DNI, 0)) as NOCITEV_D
from (
select REZERVACIJA.STATUS, 0 as O_O,
       decode(REZERV_DOLOCILA.DRZAVA_ID, 1, 1, 0) as D_T,
       least(:DoDatum,REZERV_DOLOCILA.DATUM_KON)-
       greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC) as Dni,
	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB),
                  -1,0,
                  REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) as Oseb
from REZERV_DOLOCILA, REZERVACIJA
where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and
      nvl(REZERV_DOLOCILA.STATUS,' ') <> 'S' and
      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and
      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and
      REZERV_DOLOCILA.DATUM_KON > :OdDatum and
      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and
      REZERV_DOLOCILA.DATUM_ZAC >= :Danes
union all
select REZERVACIJA.STATUS, 1 as O_O,
       decode(REZERV_DOLOCILA.DRZAVA_ID, 1, 1, 0) as D_T,
       least(:DoDatum,REZERV_DOLOCILA.DATUM_KON)-
       greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC) as Dni,
	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),
                  -1,0,
                  REZERV_DOLOCILA.KOLIKO_OTROK) as Oseb
from REZERV_DOLOCILA, REZERVACIJA
where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and
      REZERV_DOLOCILA.KOLIKO_OTROK <> 0 and
      nvl(REZERV_DOLOCILA.STATUS,' ') <> 'S' and
      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and
      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and
      REZERV_DOLOCILA.DATUM_KON > :OdDatum and
      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and
      REZERV_DOLOCILA.DATUM_ZAC >= :Danes
)
group by decode(STATUS,'U', 'Ponudbe',
                     'I', 'Ponudbe',
					 'N', 'Nepotrjene',
					      'Potrjene') || ' - ' ||
	   decode(O_O, 1, 'otroci', 'odrasli')
*)


(*    'select '+StavekSkupine+' as Skupina,'+
           'count(PRIJAVA.PRIJAVA_ID) as Gostov,'+
           'sum(decode(GOST.DRZAVA_ID,1,1,0)) as Gostov_D,'+
           'sum(decode(sign(Trunc(BIVANJE.ZACETEK)-'+FormatSQLDate(DatumOd)+'), -1, 0,'+
                          'decode(sign(Trunc(BIVANJE.ZACETEK)-'+FormatSQLDate(DatumDo+1)+'), -1, 1, 0 )'+
                                      ')) as Prijav,'+
           'sum(decode(GOST.DRZAVA_ID,1,'+
                   'decode(sign(Trunc(BIVANJE.ZACETEK)-'+FormatSQLDate(DatumOd)+'), -1, 0,'+
                          'decode(sign(Trunc(BIVANJE.ZACETEK)-'+FormatSQLDate(DatumDo+1)+'), -1, 1, 0 )'+
                                      '),0)) as Prijav_D,'+
           'sum(least('+FormatSQLDate(DatumDo+1)+',BIVANJE.KONEC)-'+
               'greatest('+FormatSQLDate(DatumOd)+',trunc(BIVANJE.ZACETEK))) as Nocitev,'+
           'sum(decode(GOST.DRZAVA_ID,1,'+
                   'least('+FormatSQLDate(DatumDo+1)+',BIVANJE.KONEC)-'+
               'greatest('+FormatSQLDate(DatumOd)+',trunc(BIVANJE.ZACETEK)), 0)) as Nocitev_D '+
    'from PRIJAVA,GOST,DRZAVA,'+
    '( select PREMESTITEV.PRIJAVA_ID,min(PREMESTITEV.DAT_ZAC) Zacetek,max(PREMESTITEV.DAT_KON) Konec '+
    'from PREMESTITEV '+
    'where VRSTA_STORITVE=3 and PREMESTITEV.PRIJAVLJEN<>''S'' and PREMESTITEV.OBRAT_ID =' + IntToStr(TekociObrat)+
    ' and PREMESTITEV.VRSTA_PROSTORA = 0 '+
    ' and PREMESTITEV.STATUS <> ''S'' and PREMESTITEV.DAT_ZAC < '+FormatSQLDate(DatumDo+1)+
    ' and PREMESTITEV.DAT_KON > '+FormatSQLDate(DatumOd)+
    ' group by PREMESTITEV.PRIJAVA_ID) BIVANJE '+
    ' where GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID'+
     ' and PRIJAVA.GOST_ID=GOST.GOST_ID(+)'+
     ' and PRIJAVA.PRIJAVA_ID = BIVANJE.PRIJAVA_ID '+
    ' group by '+StavekSkupine);  *)

(*      sqlStatSkup.SQL.Add(
    'select '+StavekSkupine+' as Skupina,'+
           'count(PRIJAVA.PRIJAVA_ID) as Gostov,'+
           'sum(decode(GOST.DRZAVA_ID,1,1,0)) as Gostov_D,'+
           'sum(decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-'+FormatSQLDate(DatumOd)+'), -1, 0,'+
                          'decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-'+FormatSQLDate(DatumDo+1)+'), -1, 1, 0 )'+
                                      ')) as Prijav,'+
           'sum(decode(GOST.DRZAVA_ID,1,'+
                   'decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-'+FormatSQLDate(DatumOd)+'), -1, 0,'+
                          'decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-'+FormatSQLDate(DatumDo+1)+'), -1, 1, 0 )'+
                                      '),0)) as Prijav_D,'+
           'sum(least('+FormatSQLDate(DatumDo+1)+',PRIJAVA.DAT_ODH)-'+
               'greatest('+FormatSQLDate(DatumOd)+',trunc(PRIJAVA.DAT_PRI))) as Nocitev,'+
           'sum(decode(GOST.DRZAVA_ID,1,'+
                   'least('+FormatSQLDate(DatumDo+1)+',PRIJAVA.DAT_ODH)-'+
               'greatest('+FormatSQLDate(DatumOd)+',trunc(PRIJAVA.DAT_PRI)), 0)) as Nocitev_D '+
    'from PRIJAVA,PREMESTITEV,GOST,DRZAVA '+
    'where GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID'+
     ' and PRIJAVA.GOST_ID=GOST.GOST_ID(+)'+
     ' and PREMESTITEV.VRSTA_PROSTORA = 0 '+
     ' and PREMESTITEV.STATUS = ''A'''+
     ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
     ' and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
     ' and PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID '+
     ' and PRIJAVA.PRIJAVLJEN<>''S'''+
     ' and PRIJAVA.OBRAT_ID=' + IntToStr(TekociObrat)+
     ' and PRIJAVA.DAT_PRI < '+FormatSQLDate(DatumDo+1)+
     ' and PRIJAVA.DAT_ODH > '+FormatSQLDate(DatumOd)+
    ' group by '+StavekSkupine); *)

    {sqlStatSkup.ParamByName('OdObrat').AsInteger := OdObrata;
     sqlStatSkup.ParamByName('DoObrat').AsInteger := DoObrata;
     sqlStatSkup.ParamByName('OdDatum').AsDateTime := DatumOd;
     sqlStatSkup.ParamByName('DoDatum').AsDateTime:= DatumDo;}


    if not MsSQL then begin
      sqlStatSkup.SQL.Text := sqlStatSkup.SQL.Text +
                              ' union all ' +
                              sqlSS_rez.SQL.Text +
                              ' order by SKUPINA';


      sqlStatSkup.ParamByName('Dom_Drzava').AsInteger := DrzavaDomaci_prm;
      sqlStatSkup.ParamByName('OdObrat').AsInteger := OdObrata;
      sqlStatSkup.ParamByName('DoObrat').AsInteger := DoObrata;
      sqlStatSkup.ParamByName('OdDatum').AsDateTime := DatumOd;
      sqlStatSkup.ParamByName('DoDatum').AsDateTime:= DatumDo+1;
      sqlStatSkup.ParamByName('DoDatumR').AsDateTime:= DatumDo;
      sqlStatSkup.ParamByName('Danes').AsDateTime:= Date;
    end;

    sqlStatSkup.Prepare;
    sqlStatSkup.Open;

  end;

  DolociSkupneVrednosti;
end;

procedure TfrmStat_starost_skupine.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmStat_starost_skupine.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmStat_starost_skupine.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Stat_starost_skup = nil then begin
      QR_Stat_starost_skup:=TQR_Stat_starost_skup.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Stat_starost_skup');
      Prevedi_formo(19, QR_Stat_starost_skup);
    end;

    TiskajStatistiko_StarostneSkupine;
  finally
    QR_Stat_starost_skup.Free;
    QR_Stat_starost_skup:=Nil;
  end;
end;

procedure TfrmStat_starost_skupine.grdPrij_RezEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmStat_starost_skupine.grdPrij_RezCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if Field.Index in [1,2,3] then begin
    AFont.Color := clBlue;
  end
  else if Field.Index in [7,8,9] then begin
    AFont.Style := [fsBold];
  end;
{  if Field.Index in [1,2,3] then begin
    AFont.Color := clBlue;
  end
  else if Field.Index in [7,8,9,10] then begin
    AFont.Style := [fsBold];
  end;}
end;

procedure TfrmStat_starost_skupine.cbVsiObratiClick(Sender: TObject);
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

procedure TfrmStat_starost_skupine.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'STAT_STAROST_SKUPINE', ImeDat) then begin
        SaveToAscii(sqlStatSkup,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlStatSkup,PotGosti_prm+'STAT_STAROST_SKUPINE.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmStat_starost_skupine.sqlStatSkupCalcFields(
  DataSet: TDataSet);
begin
  sqlStatSkupGostov_T.AsInteger := sqlStatSkupGOSTOV.AsInteger - sqlStatSkupGOSTOV_D.AsInteger;
  sqlStatSkupPrijav_T.AsInteger := sqlStatSkupPRIJAV.AsInteger - sqlStatSkupPRIJAV_D.AsInteger;
  sqlStatSkupNocitev_T.AsInteger := sqlStatSkupNOCITEV.AsInteger - sqlStatSkupNOCITEV_D.AsInteger;
end;

end.
