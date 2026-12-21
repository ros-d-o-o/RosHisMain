unit FormProsteKapacitete;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc, mxarrays, 
  ExtCtrls, StdCtrls, Buttons, ComCtrls, Db, mxDB, mxstore, wwdbdatetimepicker, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProsteKapacitete = class(TForm)
    Panel1: TPanel;
    dpProsteKap: TDecisionPivot;
    grdProsteKap: TDecisionGrid;
    BitBtn1: TBitBtn;
    StatusBar1: TStatusBar;
    btnTiskaj: TBitBtn;
    dcProsteKap: TDecisionCube;
    dsProsteKap: TDecisionSource;
    sqlProsteKap: TFDQuery;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    EditObrat: TEdit;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    sqlOsnova: TFDQuery;
    sqlZakup: TFDQuery;
    cbZakup: TCheckBox;
    sqlProsteKap_excel: TFDQuery;
    BitBtn2: TBitBtn;
    sqlProsteKap_excel_NiZ: TFDQuery;
    sqlProsteKap_excel_Z: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure grdProsteKapEnter(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure dsProsteKapLayoutChange(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdProsteKapDecisionDrawCell(Sender: TObject; Col,
      Row: Integer; var Value: String; var aFont: TFont;
      var aColor: TColor; AState: TGridDrawState;
      FDrawState: TDecisionDrawState);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
    procedure PostaviPregled;
    function PostaviTipProstora : integer;
  public
    { Public declarations }
    TipProstora : integer;
    OdObr,DoObr : Integer;
  end;

var
  frmProsteKapacitete: TfrmProsteKapacitete;

implementation

uses
  AppGlob, FormPogoji, FormQR_ProsteKapacitete, RecpGlob, DataSQL, 
  Global_params, UnitKonvertSQL, DataListe, AsciiStandard, OdjavaGlob;

{$R *.DFM}


function TfrmProsteKapacitete.PostaviTipProstora : integer;
begin
  Result := 1;
  try
    dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                'where inverti.prostor_id=0 '+
                 ' and inverti.OBRAT_ID = '+IntToStr(frmPogoji.Obrat)+
                 ' and inverti.datum >= '+FormatSQLDate(frmPogoji.DatumOd)+
                 ' and inverti.datum <= '+FormatSQLDate(frmPogoji.DatumDo), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('TIP').AsInteger;
  except
  end;
end;

procedure TfrmProsteKapacitete.FormShow(Sender: TObject);
begin
  EditObrat.Text := frmPogoji.NazivObrata(frmPogoji.OceObrat);

  frmPogoji.DatumOd := Date;
  frmPogoji.DatumDo := Date+14;

  edDatumOd.date := frmPogoji.DatumOd;
  edDatumDo.date := frmPogoji.DatumDo;

  TipProstora := PostaviTipProstora;

  cbZakup.Visible := ObdelajZakup_prm;
  if (Recepcija_prm='HIT') and ObdelajZakup_prm and ZakupChecked_prm then
    cbZakup.Checked := true
  else
    cbZakup.Checked := false;

  ActiveControl := edDatumOd;

  PostaviPregled;
end;

procedure TfrmProsteKapacitete.dsProsteKapLayoutChange(Sender: TObject);
begin
  TStringGrid(grdProsteKap).ColWidths[0] := 90;
//  TStringGrid(grdProsteKap).ColWidths[0] := 65;
end;

procedure TfrmProsteKapacitete.PostaviPregled;

  function StavekZaZakup : string;
  begin
    Result := '';
    try
      if ObdelajZakupBrezChechTP_prm then
        Result :=
          'select R.OBRAT_ID, R.DATUM, nvl(T.TIP,1) as TIP_PROSTOR_ID, '+ //  '+IntToStr(TipProstora)+' as TIP_PROSTOR_ID, '+
                 'Decode(Sign(sum(R.KOLIKO_S)),1,sum(R.KOLIKO_S),0) KOLIKO from ( '#13+
              'select * from ( '#13+
              'select OBRAT_ID, DATUM, PARTNER_ID, '+//TIP_PROSTOR_ID, KATEGORIJA_ID, '+
                     'sum(KOLIKO_S) KOLIKO_S from ( '#13+
              'select * from ( '#13+
              'select ZAKUP.OBRAT_ID, DATUM.DATUM, ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
              'from ZAKUP,TIP_PROSTOR,DATUM '#13+
              'where DATUM.DATUM >= :DAT_OD AND '+
              '      DATUM.DATUM <= :DAT_DO AND '+
              '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 AND '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
              '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '#13+
              '      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      ZAKUP.DATUM_DO > :DAT_OD AND '#13+
              '      ZAKUP.DATUM_OD <= :DAT_DO AND '#13+
              '      ZAKUP.OBRAT_ID >= :ObrOd AND '#13+
              '      ZAKUP.OBRAT_ID <= :ObrDo '#13+
              'group by ZAKUP.OBRAT_ID, ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM '#13+
              ') where KOLIKO_S>0 '#13+
              'union all '#13+
              'SELECT R.OBRAT_ID, I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S '#13+
              'FROM ( '#13+
              'select OBRAT_ID, POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID, '#13+
              '       DATUM_ZAC,DATUM_KON, '#13+
              '       -sum(KOLIKO_S) as KOLIKO_S '#13+
              'from ( '#13+
              'select REZERV_DOLOCILA.OBRAT_ID, REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, '#13+
              '       trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB) * '#13+
              '              REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DOLOCILA.KOLIKO_OSEB '#13+
              '             ) as KOLIKO_S '#13+
              'from TIP_PROSTOR,REZERVACIJA,REZERV_DOLOCILA '#13+
              'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
              '      REZERVACIJA.POGODBA_ID<>0 and '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
              '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '#13+
              '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      REZERV_DOLOCILA.DATUM_KON > :DAT_OD AND '#13+
              '      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_DO AND '#13+
              '      REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AND '#13+
              '      REZERV_DOLOCILA.OBRAT_ID >= :ObrOd  AND '#13+
              '      REZERV_DOLOCILA.OBRAT_ID <= :ObrDo  AND '#13+
              '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
              'group by OBRAT_ID,POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_ZAC,DATUM_KON '#13+
              ' union all '#13+
              'select PREMESTITEV.OBRAT_ID,REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID PARTNER_ID, PREMESTITEV.TIP_PROSTOR_ID TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       trunc(PREMESTITEV.DAT_ZAC) DATUM_ZAC,PREMESTITEV.DAT_KON DATUM_KON, '#13+
              '       -count(distinct PROSTOR_ID) as KOLIKO_S '#13+
              'from TIP_PROSTOR,PRIJAVA,PREMESTITEV,REZERVACIJA '#13+
              'where REZERVACIJA.POGODBA_ID<>0 and '#13+
              '      PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
              '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
              '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '#13+
              '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      PREMESTITEV.DAT_KON > :DAT_OD AND '#13+
              '      trunc(PREMESTITEV.DAT_ZAC) <= :DAT_DO AND '#13+
              '      PREMESTITEV.VRSTA_STORITVE=3 AND '#13+
              '      PREMESTITEV.STATUS=''A'' AND '#13+
              '      PREMESTITEV.OBRAT_ID >= :ObrOd  AND '#13+
              '      PREMESTITEV.OBRAT_ID <= :ObrDo  AND '#13+
              '      PREMESTITEV.PRIJAVLJEN=''D'' '#13+
              'group by PREMESTITEV.OBRAT_ID,REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID, PREMESTITEV.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON '#13+
              ') R, ( '#13+
              'SELECT DATUM '#13+
              'FROM DATUM '#13+
              'where DATUM >= :DAT_OD AND '#13+
              '      DATUM <= :DAT_DO '#13+
              ') I '#13+
              'WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1 '#13+
              'GROUP BY R.OBRAT_ID,I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID '#13+
              ') '#13+
              'group by OBRAT_ID, DATUM, POGODBA_ID,PARTNER_ID '+//, TIP_PROSTOR_ID, KATEGORIJA_ID '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
//              '  and TIP_PROSTOR_ID >= :TIP_OD '#13+
//              '  and TIP_PROSTOR_ID <= :TIP_DO '#13+
              ' )R, '#13+
              ' (select OBRAT_ID, Min(TIP_PROSTOR_ID) as Tip from inverti '+
                ' where INVERTI.PROSTOR_ID=0 '+
                  ' and INVERTI.DATUM >= :DAT_OD '+
                  ' and INVERTI.DATUM <= :DAT_DO '+
                  ' and INVERTI.OBRAT_ID >= :ObrOd '+
                  ' and INVERTI.OBRAT_ID <= :ObrDo '#13+
                ' group by OBRAT_ID ) T '+
              ' where R.OBRAT_ID = T.OBRAT_ID(+) '+
          'GROUP BY R.OBRAT_ID, R.DATUM, nvl(T.TIP,1) '+
//          'group by OBRAT_ID,DATUM '+//, TIP_PROSTOR_ID '#13+
          ') ZAK  '#13+
          'where INV.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+) '#13+
          '  and INV.OBRAT_ID = ZAK.OBRAT_ID(+) '+
          '  and INV.DATUM = ZAK.DATUM(+) '+
          ' ORDER BY INV.TIP_PROSTOR_ID, INV.DATUM '
      else
        Result :=
          'select OBRAT_ID, DATUM, TIP_PROSTOR_ID, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
              'select * from ( '#13+
              'select OBRAT_ID, DATUM, PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID, sum(KOLIKO_S) KOLIKO_S from ( '#13+
              'select * from ( '#13+
              'select ZAKUP.OBRAT_ID,DATUM.DATUM, ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
              'from ZAKUP,TIP_PROSTOR,DATUM '#13+
              'where DATUM.DATUM >= :DAT_OD AND '+
              '      DATUM.DATUM <= :DAT_DO AND '+
              '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 AND '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
              '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '#13+
              '      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      ZAKUP.DATUM_DO > :DAT_OD AND '#13+
              '      ZAKUP.DATUM_OD <= :DAT_DO AND '#13+
              '      ZAKUP.OBRAT_ID >= :ObrOd AND '#13+
              '      ZAKUP.OBRAT_ID <= :ObrDo '#13+
              'group by ZAKUP.OBRAT_ID,ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM '#13+
              ') where KOLIKO_S>0 '#13+
              'union all '#13+
              'SELECT R.OBRAT_ID,I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S '#13+
              'FROM ( '#13+
              'select OBRAT_ID,POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID, '#13+
              '       DATUM_ZAC,DATUM_KON, '#13+
              '       -sum(KOLIKO_S) as KOLIKO_S '#13+
              'from ( '#13+
              'select REZERV_DOLOCILA.OBRAT_ID, REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, '#13+
              '       trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB) * '#13+
              '              REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DOLOCILA.KOLIKO_OSEB '#13+
              '             ) as KOLIKO_S '#13+
              'from TIP_PROSTOR,REZERVACIJA,REZERV_DOLOCILA '#13+
              'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
              '      REZERVACIJA.POGODBA_ID<>0 and '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
              '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '#13+
              '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      REZERV_DOLOCILA.DATUM_KON > :DAT_OD AND '#13+
              '      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_DO AND '#13+
              '      REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AND '#13+
              '      REZERV_DOLOCILA.OBRAT_ID >= :ObrOd  AND '#13+
              '      REZERV_DOLOCILA.OBRAT_ID <= :ObrDo  AND '#13+
              '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
              'group by OBRAT_ID,POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_ZAC,DATUM_KON '#13+
              ' union all '#13+
              'select PREMESTITEV.OBRAT_ID, REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       trunc(PREMESTITEV.DAT_ZAC) DATUM_ZAC,PREMESTITEV.DAT_KON DATUM_KON, '#13+
              '       -count(distinct PROSTOR_ID) as KOLIKO_S '#13+
              'from TIP_PROSTOR,PRIJAVA,PREMESTITEV,REZERVACIJA,REZERV_DOLOCILA '#13+
              'where REZERVACIJA.POGODBA_ID<>0 and '#13+
              '      PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
              '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
//              '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '#13+
//              '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '#13+
              '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      PRIJAVA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID and '#13+
              '      PRIJAVA.POSTAVKA_ID = REZERV_DOLOCILA.DOLOCILO_ID and '#13+
              '      PREMESTITEV.DAT_KON > :DAT_OD AND '#13+
              '      trunc(PREMESTITEV.DAT_ZAC) <= :DAT_DO AND '#13+
              '      PREMESTITEV.VRSTA_STORITVE=3 AND '#13+
              '      PREMESTITEV.STATUS=''A'' AND '#13+
              '      PREMESTITEV.OBRAT_ID >= :ObrOd  AND '#13+
              '      PREMESTITEV.OBRAT_ID <= :ObrDo  AND '#13+
              '      PREMESTITEV.PRIJAVLJEN=''D'' '#13+
              'group by PREMESTITEV.OBRAT_ID,REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON '#13+
              ') R, ( '#13+
              'SELECT DATUM '#13+
              'FROM DATUM '#13+
              'where DATUM >= :DAT_OD AND '#13+
              '      DATUM <= :DAT_DO '#13+
              ') I '#13+
              'WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1 '#13+
              'GROUP BY R.OBRAT_ID,I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID '#13+
              ') '#13+
              'group by OBRAT_ID,DATUM, POGODBA_ID,PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
//              '  and TIP_PROSTOR_ID >= :TIP_OD '#13+
//              '  and TIP_PROSTOR_ID <= :TIP_DO '#13+
              ' ) '#13+
          'group by OBRAT_ID, DATUM, TIP_PROSTOR_ID '#13+
          ') ZAK  '#13+
          'where INV.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+) '#13+
          '  and INV.OBRAT_ID = ZAK.OBRAT_ID(+) '+
          '  and INV.DATUM = ZAK.DATUM(+) '+
          ' ORDER BY INV.TIP_PROSTOR_ID, INV.DATUM ';
// Igor 28.10.2013 >>



(*
      Result :=
        'select OBRAT_ID, DATUM, TIP_PROSTOR_ID, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
        'select * from ( '#13+
        'select ZAKUP.OBRAT_ID,INVERTI.DATUM, ZAKUP.TIP_PROSTOR_ID, '#13+
        '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
        'from ZAKUP,INVERTI '#13+
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = :OBRAT AND '#13+
        '      inverti.datum >= :DatOd AND '#13+
        '      inverti.datum <= :DatDo AND '#13+
        '      ZAKUP.DATUM_DO >= :DatOd AND '#13+
        '      ZAKUP.DATUM_OD <= :DatDo AND '#13+
//        '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
//        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.OBRAT_ID,ZAKUP.TIP_PROSTOR_ID,INVERTI.DATUM '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select REZERV_DOLOCILA.OBRAT_ID, INVERTI.DATUM, REZERV_DOLOCILA.TIP_PROSTORA, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,INVERTI '#13+
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = :OBRAT AND '#13+
        '      inverti.datum >= :DatOd AND '#13+
        '      inverti.datum <= :DatDo AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
        '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '#13+
//        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.TIP_PROSTORA,INVERTI.DATUM '#13+
        ') '#13+
        'group by OBRAT_ID, DATUM, TIP_PROSTOR_ID '#13+
        ') ZAK  '#13+
        'where INV.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+) '#13+
        '  and INV.OBRAT_ID = ZAK.OBRAT_ID(+) '+
        '  and INV.DATUM = ZAK.DATUM(+) '+
        ' ORDER BY INV.DATUM,INV.OBRAT_ID,INV.TIP_PROSTOR_ID';
*)
    except
    end;
  end;

begin
  OdObr := Integer(SeznamObratov.Objects[0]);
  DoObr := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);

  if (Destinacija_prm=0) AND (not KontrolaOce_prm) AND (not KontrolaFirma_prm) then begin
    try
      dmSQL.Query('select Min(STR_MESTO_ID) as MinSM, '+
                         'Max(STR_MESTO_ID) as MaxSM '+
                   ' from STR_MESTO '+
                  ' where TIP_STR_MESTO = 14 '+
                    ' and FIRMA = '+IntToStr(FirmaObrat), 'dbRecepc');
      if not dmSQL.Prazno AND (dmSQL.SQL.FieldByName('MinSM').AsInteger<>0) AND (dmSQL.SQL.FieldByName('MaxSM').AsInteger<>0) then begin
        OdObr := dmSQL.SQL.FieldByName('MinSM').AsInteger;
        DoObr := dmSQL.SQL.FieldByName('MaxSM').AsInteger;
      end;
    except
    end;
  end;


  sqlProsteKap.close;

  sqlProsteKap.SQL.Text := sqlOsnova.SQL.Text +
             ' WHERE INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND '+
             '       TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '+
             '       INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
             '       INVERTI.PROSTOR_ID = 0 AND '+
             '       INVERTI.OBRAT_ID >= :ObrOd AND '+
             '       INVERTI.OBRAT_ID <= :ObrDo AND '+
             '       INVERTI.DATUM >= :DAT_OD AND '+
             '       INVERTI.DATUM <= :DAT_DO '+
             ' GROUP BY INVERTI.DATUM, '+
             '          INVERTI.OBRAT_ID,STR_MESTO.NAZIV, '+
             '          INVERTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV ';

  if cbZakup.Checked then
    sqlProsteKap.SQL.Text := 'select INV.DATUM,'+
                                    'INV.OBRAT_ID, INV.Obrat, INV.TIP_PROSTOR_ID, INV.TipProstor,'+
                                    'INV.PROSTO - nvl(ZAK.KOLIKO,0) as PROSTO,'+
                                    'INV.KAPACITETA,INV.ZASEDENO,INV.POTRJENO,INV.REZERVIRANO,'+
                                    'INV.ZASEDPOT,INV.ZASREZPOT from ( '+
                             sqlProsteKap.SQL.Text +
                             ') INV, ( '+
                             {sqlZakup.SQL.Text}
                             StavekZaZakup
  else
    sqlProsteKap.SQL.Text := sqlProsteKap.SQL.Text +
                 ' ORDER BY INVERTI.DATUM,INVERTI.OBRAT_ID,INVERTI.TIP_PROSTOR_ID';

  sqlProsteKap.ParamByName('ObrOd').AsInteger := OdObr;
  sqlProsteKap.ParamByName('ObrDo').AsInteger := DoObr;

{  if ZakupChecked_prm then
    sqlProsteKap.ParamByName('OBRAT').AsInteger := frmPogoji.Obrat;}

  sqlProsteKap.ParamByName('DAT_OD').AsDateTime := frmPogoji.DatumOd;
  sqlProsteKap.ParamByName('DAT_DO').AsDateTime := frmPogoji.DatumDo;
  sqlProsteKap.open;



(*
  if KontrolaFirma_prm then
    sqlProsteKap.SQL.Text := sqlOsnova.SQL.Text +
               ' WHERE INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND '+
               '       TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '+
               '       INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
               '       INVERTI.PROSTOR_ID = 0 AND '+
               '       INVERTI.OBRAT_ID >= :ObrOd AND '+
               '       INVERTI.OBRAT_ID <= :ObrDo AND '+
               '       INVERTI.DATUM >= :DatOd AND '+
               '       INVERTI.DATUM <= :DatDo '+
               ' GROUP BY INVERTI.DATUM, '+
               '          INVERTI.OBRAT_ID,STR_MESTO.NAZIV, '+
               '          INVERTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV '
//               ' ORDER BY INVERTI.DATUM,INVERTI.OBRAT_ID,INVERTI.TIP_PROSTOR_ID'
  else if KontrolaOce_prm then
    sqlProsteKap.SQL.Text := sqlOsnova.SQL.Text +
               ' WHERE STR_MESTO.TIP_STR_MESTO=14 and STR_MESTO.OCE_STR_MESTO_ID=:OceObrat AND '+
               '       INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND '+
               '       TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '+
               '       INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
               '       INVERTI.PROSTOR_ID = 0 AND '+
               '       INVERTI.DATUM >= :DatOd AND '+
               '       INVERTI.DATUM <= :DatDo '+
               ' GROUP BY INVERTI.DATUM, '+
               '          INVERTI.OBRAT_ID,STR_MESTO.NAZIV, '+
               '          INVERTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV '
//               ' ORDER BY INVERTI.DATUM,INVERTI.OBRAT_ID,INVERTI.TIP_PROSTOR_ID'
  else
    sqlProsteKap.SQL.Text := sqlOsnova.SQL.Text +
               ' WHERE INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND '+
               '       TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '+
               '       INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
               '       INVERTI.PROSTOR_ID = 0 AND '+
               '       INVERTI.DATUM >= :DatOd AND '+
               '       INVERTI.DATUM <= :DatDo '+
               ' GROUP BY INVERTI.DATUM, '+
               '          INVERTI.OBRAT_ID,STR_MESTO.NAZIV, '+
               '          INVERTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV ';
//               ' ORDER BY INVERTI.DATUM,INVERTI.OBRAT_ID,INVERTI.TIP_PROSTOR_ID';


  if ZakupChecked_prm then
    sqlProsteKap.SQL.Text := 'select INV.DATUM,'+
                                    'INV.OBRAT_ID, INV.Obrat, INV.TIP_PROSTOR_ID, INV.TipProstor,'+
                                    'INV.PROSTO - nvl(ZAK.KOLIKO,0) as PROSTO,'+
                                    'INV.KAPACITETA,INV.ZASEDENO,INV.POTRJENO,INV.REZERVIRANO,'+
                                    'INV.ZASEDPOT,INV.ZASREZPOT from ( '+
                             sqlProsteKap.SQL.Text +
                             ') INV, ( '+
                             StavekZaZakup
  else
    sqlProsteKap.SQL.Text := sqlProsteKap.SQL.Text +
                 ' ORDER BY INVERTI.DATUM,INVERTI.OBRAT_ID,INVERTI.TIP_PROSTOR_ID';

  if KontrolaFirma_prm then begin
    sqlProsteKap.ParamByName('ObrOd').AsInteger := OdObr;
    sqlProsteKap.ParamByName('ObrDo').AsInteger := DoObr;
  end
  else if KontrolaOce_prm then
    sqlProsteKap.ParamByName('OceObrat').AsInteger := frmPogoji.OceObrat;

  if ZakupChecked_prm then
    sqlProsteKap.ParamByName('OBRAT').AsInteger := frmPogoji.Obrat;

  sqlProsteKap.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
  sqlProsteKap.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo;
  sqlProsteKap.open;
*)


  dsProsteKap.SparseCols := True;
  dsProsteKap.SparseRows := True;
  TStringGrid(grdProsteKap).ColWidths[0] := 90;
//  TStringGrid(grdProsteKap).ColWidths[0] := 65;
end;


procedure TfrmProsteKapacitete.grdProsteKapEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmProsteKapacitete.edDatumOdExit(Sender: TObject);
begin
  frmPogoji.DatumOd := edDatumOd.Date;
end;

procedure TfrmProsteKapacitete.edDatumDoExit(Sender: TObject);
begin
  frmPogoji.DatumDo := edDatumDo.Date;
end;

procedure TfrmProsteKapacitete.btnTiskajClick(Sender: TObject);
begin
  try
    if QRProsteKapacitete = nil then begin
      QRProsteKapacitete:=TQRProsteKapacitete.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRProsteKapacitete');
      Prevedi_formo(15, QRProsteKapacitete);
    end;

    if Recepcija_prm='BLED_GHT' then
      TiskajKapacitetePoObratih(1)
    else
      TiskajKapacitetePoObratih(0);

  finally
    QRProsteKapacitete.Free;
    QRProsteKapacitete:=Nil;
  end;
end;

procedure TfrmProsteKapacitete.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  ActiveControl := edDatumOd;
  sqlProsteKap.close;
end;

procedure TfrmProsteKapacitete.grdProsteKapDecisionDrawCell(
  Sender: TObject; Col, Row: Integer; var Value: String; var aFont: TFont;
  var aColor: TColor; AState: TGridDrawState;
  FDrawState: TDecisionDrawState);

  procedure Barvaj;
  var
    Datum : TDateTime;
    Ind : integer;
    ValueArray: TSmallIntArray;
  begin
    ValueArray := TSmallIntArray.Create(0,0);
    if dsProsteKap.GetValueArray(Col,Row,ValueArray) then begin

      Ind := ValueArray.Items[0];
      ValueArray.Free;

      if Ind<0 then
        Exit;

      Datum := dsProsteKap.GetMemberAsVariant(0,Ind);
      if DayOfWeek(Datum) in [1,7] then
        aColor := clBtnFace {clSilver};
    end;
  end;

begin
   if (not (gdFocused in AState)) AND (dsData in FDrawState) AND (not (dsSum in FDrawState)) then
     Barvaj;
end;

procedure TfrmProsteKapacitete.FormCreate(Sender: TObject);
begin
  if FormatDatum_prm<>'' then
    dcProsteKap.DimensionMap.Items[0].Format := FormatDatum_prm;
end;

// Igor 13.05.2013 >>
procedure TfrmProsteKapacitete.BitBtn2Click(Sender: TObject);
var
  ImeDat : string;
begin
  try
    if cbZakup.Checked then
      sqlProsteKap_excel.SQL.Text := sqlProsteKap_excel_Z.SQL.Text
    else
      sqlProsteKap_excel.SQL.Text := sqlProsteKap_excel_NiZ.SQL.Text;

    sqlProsteKap_excel.Close;
    sqlProsteKap_excel.ParamByName('ObrOd').AsInteger := OdObr;
    sqlProsteKap_excel.ParamByName('ObrDo').AsInteger := DoObr;
    sqlProsteKap_excel.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
    sqlProsteKap_excel.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo;
    sqlProsteKap_excel.open;


    if IzbiraPoti_prm then begin
      if dmListe.PodajImeExcel(PotGosti_prm, 'PROSTE_KAPACITETE', ImeDat) then begin
        SaveToAscii(sqlProsteKap_excel,ImeDat,true,false);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlProsteKap_excel,PotGosti_prm+'PROSTE_KAPACITETE.CSV',true,false);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;
// Igor 13.05.2013 <<

end.
