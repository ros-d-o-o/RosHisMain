unit FormProsteKapacKategorije;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc, mxarrays, 
  ExtCtrls, StdCtrls, Buttons, ComCtrls, Db, mxDB, mxstore, wwdbdatetimepicker, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProsteKapacKategor = class(TForm)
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
    procedure FormShow(Sender: TObject);
    procedure grdProsteKapEnter(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure dsProsteKapLayoutChange(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdProsteKapDecisionDrawCell(Sender: TObject; Col,
      Row: Integer; var Value: String; var aFont: TFont;
      var aColor: TColor; AState: TGridDrawState;
      FDrawState: TDecisionDrawState);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    procedure PostaviPregled;
  public
    { Public declarations }
  end;

var
  frmProsteKapacKategor: TfrmProsteKapacKategor;

implementation

uses
  AppGlob, FormPogoji, FormQR_ProsteKapacKategorije, RecpGlob, UnitKonvertSQL, 
  Global_params;

{$R *.DFM}


procedure TfrmProsteKapacKategor.FormShow(Sender: TObject);
begin
  EditObrat.Text := frmPogoji.NazivObrata(frmPogoji.OceObrat);

  frmPogoji.DatumOd := Date;
  frmPogoji.DatumDo := Date+14;

  edDatumOd.date := frmPogoji.DatumOd;
  edDatumDo.date := frmPogoji.DatumDo;

  ActiveControl := edDatumOd;

  PostaviPregled;
end;

procedure TfrmProsteKapacKategor.dsProsteKapLayoutChange(Sender: TObject);
begin
  TStringGrid(grdProsteKap).ColWidths[0] := 90;
end;

procedure TfrmProsteKapacKategor.PostaviPregled;
var
  OdObr,DoObr : Integer;

  function StavekZaZakup : string;
  begin
    Result := '';
    try
// Igor 28.10.2013 >>
      if ObdelajZakupBrezChechTP_prm then
        Result :=
          'select DATUM, '+
                 'Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
              'select * from ( '#13+
              'select DATUM, PARTNER_ID, '+//TIP_PROSTOR_ID, KATEGORIJA_ID, '+
                     'sum(KOLIKO_S) KOLIKO_S from ( '#13+
              'select * from ( '#13+
              'select DATUM.DATUM, ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID, '#13+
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
              '      ZAKUP.OBRAT_ID >= :ObrOd AND '+
              '      ZAKUP.OBRAT_ID <= :ObrDo '#13+
              'group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM '#13+
              ') where KOLIKO_S>0 '#13+
              'union all '#13+
              'SELECT I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S '#13+
              'FROM ( '#13+
              'select POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID, '#13+
              '       DATUM_ZAC,DATUM_KON, '#13+
              '       -sum(KOLIKO_S) as KOLIKO_S '#13+
              'from ( '#13+
              'select REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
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
              '      REZERV_DOLOCILA.OBRAT_ID >= :ObrOd AND '+
              '      REZERV_DOLOCILA.OBRAT_ID <= :ObrDo AND '+
              '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
              'group by POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_ZAC,DATUM_KON '#13+
              ' union all '#13+
              'select REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID PARTNER_ID, PREMESTITEV.TIP_PROSTOR_ID TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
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
              '      PREMESTITEV.OBRAT_ID >= :ObrOd AND '+
              '      PREMESTITEV.OBRAT_ID <= :ObrDo AND '+
              '      PREMESTITEV.PRIJAVLJEN=''D'' '#13+
              'group by REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID, PREMESTITEV.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON '#13+
              ') R, ( '#13+
              'SELECT DATUM '#13+
              'FROM DATUM '#13+
              'where DATUM >= :DAT_OD AND '#13+
              '      DATUM <= :DAT_DO '#13+
              ') I '#13+
              'WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1 '#13+
              'GROUP BY I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID '#13+
              ') '#13+
              'group by DATUM, POGODBA_ID,PARTNER_ID '+//, TIP_PROSTOR_ID, KATEGORIJA_ID '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
//              '  and TIP_PROSTOR_ID >= :TIP_OD '#13+
//              '  and TIP_PROSTOR_ID <= :TIP_DO '#13+
              ' ) '#13+
          'group by DATUM '+//, TIP_PROSTOR_ID '#13+
          ') ZAK  '
      else
        Result :=
          'select DATUM, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
              'select * from ( '#13+
              'select DATUM, PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID, sum(KOLIKO_S) KOLIKO_S from ( '#13+
              'select * from ( '#13+
              'select DATUM.DATUM, ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID, '#13+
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
              '      ZAKUP.OBRAT_ID >= :ObrOd AND '+
              '      ZAKUP.OBRAT_ID <= :ObrDo '#13+
              'group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM '#13+
              ') where KOLIKO_S>0 '#13+
              'union all '#13+
              'SELECT I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S '#13+
              'FROM ( '#13+
              'select POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID, '#13+
              '       DATUM_ZAC,DATUM_KON, '#13+
              '       -sum(KOLIKO_S) as KOLIKO_S '#13+
              'from ( '#13+
              'select REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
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
              '      REZERV_DOLOCILA.OBRAT_ID >= :ObrOd AND '+
              '      REZERV_DOLOCILA.OBRAT_ID <= :ObrDo AND '+
              '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
              'group by POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_ZAC,DATUM_KON '#13+
              ' union all '#13+
              'select REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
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
              '      PREMESTITEV.OBRAT_ID >= :ObrOd AND '+
              '      PREMESTITEV.OBRAT_ID <= :ObrDo AND '+
              '      PREMESTITEV.PRIJAVLJEN=''D'' '#13+
              'group by REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON '#13+
              ') R, ( '#13+
              'SELECT DATUM '#13+
              'FROM DATUM '#13+
              'where DATUM >= :DAT_OD AND '#13+
              '      DATUM <= :DAT_DO '#13+
              ') I '#13+
              'WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1 '#13+
              'GROUP BY I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID '#13+
              ') '#13+
              'group by DATUM, POGODBA_ID,PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
//              '  and TIP_PROSTOR_ID >= :TIP_OD '#13+
//              '  and TIP_PROSTOR_ID <= :TIP_DO '#13+
              ' ) '#13+
          'group by DATUM '#13+
          ') ZAK  ';
// Igor 28.10.2013 >>

    except
    end;
  end;



begin
  OdObr := Integer(SeznamObratov.Objects[0]);
  DoObr := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);

  sqlProsteKap.close;

(*  if cbZakup.Checked then begin

    sqlProsteKap.SQL.Text := 'select INV.DATUM,'+
                                    'INV.OBRAT_ID, INV.Obrat '+
                                    'INV.NAZIV, '+
                                    'INV.PROSTO - nvl(ZAK.KOLIKO,0) as PROSTO , '+
                                    'INV.KAPACITETA,'+
                                    'INV.ZASEDENO,INV.POTRJENO,INV.REZERVIRANO,INV.ZASEDPOT,'+
                                    'INV.ZASREZPOT from ( ';

    sqlProsteKap.SQL.Text := sqlProsteKap.SQL.Text + sqlOsnova.SQL.Text +
               ' WHERE INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND '+
               '       TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND '+
               '       TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '+
               '       INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
               '       INVERTI.PROSTOR_ID = 0 AND '+
               '       INVERTI.OBRAT_ID >= :ObrOd AND '+
               '       INVERTI.OBRAT_ID <= :ObrDo AND '+
               '       INVERTI.DATUM >= :DatOd AND '+
               '       INVERTI.DATUM <= :DatDo '+
               ' GROUP BY INVERTI.DATUM, '+
               '          INVERTI.OBRAT_ID,STR_MESTO.NAZIV, '+
               '          TIP_PROSTOR.KATEGORIJA_ID,KATEGORIJA.NAZIV '+
               ') INV, ( '+ StavekZaZakup +
               ' where INV.DATUM = ZAK.DATUM(+) AND '+
               ' ORDER BY INV.DATUM,INV.OBRAT_ID,INV.NAZIV';
  end
  else *)
    sqlProsteKap.SQL.Text := sqlOsnova.SQL.Text +
               ' WHERE INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND '+
               '       TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND '+
               '       TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '+
               '       INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
               '       INVERTI.PROSTOR_ID = 0 AND '+
               '       INVERTI.OBRAT_ID >= :ObrOd AND '+
               '       INVERTI.OBRAT_ID <= :ObrDo AND '+
               '       INVERTI.DATUM >= :DatOd AND '+
               '       INVERTI.DATUM <= :DatDo '+
               ' GROUP BY INVERTI.DATUM, '+
               '          INVERTI.OBRAT_ID,STR_MESTO.NAZIV, '+
               '          TIP_PROSTOR.KATEGORIJA_ID,KATEGORIJA.NAZIV '+
               ' ORDER BY INVERTI.DATUM,INVERTI.OBRAT_ID,TIP_PROSTOR.KATEGORIJA_ID';

  {if KontrolaOce_prm then
    sqlProsteKap.ParamByName('OceObrat').AsInteger := frmPogoji.OceObrat;}

  sqlProsteKap.ParamByName('ObrOd').AsInteger := OdObr;
  sqlProsteKap.ParamByName('ObrDo').AsInteger := DoObr;
  sqlProsteKap.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
  sqlProsteKap.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo;
  sqlProsteKap.open;

  dsProsteKap.SparseCols := True;
  dsProsteKap.SparseRows := True;
  TStringGrid(grdProsteKap).ColWidths[0] := 90;
end;


procedure TfrmProsteKapacKategor.grdProsteKapEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmProsteKapacKategor.edDatumOdExit(Sender: TObject);
begin
  frmPogoji.DatumOd := edDatumOd.Date;
end;

procedure TfrmProsteKapacKategor.edDatumDoExit(Sender: TObject);
begin
  frmPogoji.DatumDo := edDatumDo.Date;
end;

procedure TfrmProsteKapacKategor.btnTiskajClick(Sender: TObject);
begin
  try
    if QRProsteKapacKategor = nil then begin
      QRProsteKapacKategor:=TQRProsteKapacKategor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRProsteKapacKategor');
      Prevedi_formo(15, QRProsteKapacKategor);
    end;

    TiskajKapacitetePoObratihInKategorijah;
  finally
    QRProsteKapacKategor.Free;
    QRProsteKapacKategor:=Nil;
  end;
end;

procedure TfrmProsteKapacKategor.grdProsteKapDecisionDrawCell(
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
        aColor := clBtnFace;
    end;
  end;

begin
   if (not (gdFocused in AState)) AND (dsData in FDrawState) AND (not (dsSum in FDrawState)) then
     Barvaj;
end;

procedure TfrmProsteKapacKategor.FormCreate(Sender: TObject);
begin
  if FormatDatum_prm<>'' then
    dcProsteKap.DimensionMap.Items[0].Format := FormatDatum_prm;
end;

end.
