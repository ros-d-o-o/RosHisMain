unit FormZpoTipih;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc, mxarrays, 
  ExtCtrls, StdCtrls, Buttons, ComCtrls, wwdbdatetimepicker, Db, cxGraphics, 
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxClasses, cxCustomData, 
  cxStyles, cxEdit, cxCustomPivotGrid, cxDBPivotGrid, cxTextEdit, cxMaskEdit, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrmZpoTipih = class(TForm)
    Panel1: TPanel;
    dpZpoZipih: TDecisionPivot;
    grdZpoTipih: TDecisionGrid;
    BitBtn1: TBitBtn;
    StatusBar1: TStatusBar;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    cbObrat: TComboBox;
    btnTistaj_dnevi: TBitBtn;
    sqlOsnZ_tip: TFDQuery;
    sqlOsn_tip: TFDQuery;
    sqlOsn_sort: TFDQuery;
    sqlOsnZ_sort: TFDQuery;
    cbZakup: TCheckBox;
    sqlZasedenost: TFDQuery;
    dsZasedenost: TDataSource;
    sqlZasedenostTIP_PROSTOR_ID: TFloatField;
    sqlZasedenostDATUM: TDateTimeField;
    sqlZasedenostREZERVIRANO: TFloatField;
    sqlZasedenostZASEDENO: TFloatField;
    sqlZasedenostPOTRJENO: TFloatField;
    sqlZasedenostZASEDPOT: TFloatField;
    sqlZasedenostZASREZPOT: TFloatField;
    sqlZasedenostKAPACITETA: TFloatField;
    sqlZasedenostPROSTO: TFloatField;
    cxDBPivotGrid2: TcxDBPivotGrid;
    cxDBPivotGrid1NAZIV_TIP: TcxDBPivotGridField;
    cxDBPivotGrid1DATUM: TcxDBPivotGridField;
    cxDBPivotGrid1PROSTO: TcxDBPivotGridField;
    sqlZasedenostNAZIV_TIP: TStringField;
    sqlZas_osn_ms: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure grdZpoTipihDecisionDrawCell(Sender: TObject; Col,
      Row: Integer; var Value: String; var aFont: TFont;
      var aColor: TColor; AState: TGridDrawState;
      FDrawState: TDecisionDrawState);
    procedure btnTiskajClick(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure grdZpoTipihEnter(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure btnTistaj_dneviClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure cxDBPivotGrid2CustomDrawCell(Sender: TcxCustomPivotGrid;
      ACanvas: TcxCanvas; AViewInfo: TcxPivotGridDataCellViewInfo;
      var FDone: Boolean);
    procedure cxDBPivotGrid2CustomDrawRowHeader(Sender: TcxCustomPivotGrid;
      ACanvas: TcxCanvas; AViewInfo: TcxPivotGridHeaderCellViewInfo;
      var FDone: Boolean);
    procedure cxDBPivotGrid2CustomDrawColumnHeader(Sender: TcxCustomPivotGrid;
      ACanvas: TcxCanvas; AViewInfo: TcxPivotGridHeaderCellViewInfo;
      var FDone: Boolean);
    procedure cxDBPivotGrid2Enter(Sender: TObject);
  private
    { Private declarations }
    TipProstora : integer;
    procedure PostaviPregled;
  public
    { Public declarations }
    function PostaviTipProstora : integer;
  end;

var
  FrmZpoTipih: TFrmZpoTipih;
implementation

uses
  DataDQInverti, AppGlob, DataTipiProstorovOsnova, FormQR_ZasedPoTipi, 
  FormPogoji, FormPrintZasedPoTipih, DataSQL, Global_params, UnitKonvertSQL;

{$R *.DFM}


function TFrmZpoTipih.PostaviTipProstora : integer;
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

procedure TFrmZpoTipih.FormShow(Sender: TObject);
begin
  cbObrat.Items.Assign(frmPogoji.SeznamObratov);
  cbObrat.ItemIndex := frmPogoji.PozicijaObrata(frmPogoji.Obrat);

  {frmPogoji.DatumOd := Date;
  frmPogoji.DatumDo := Date+14;}

  edDatumOd.date := frmPogoji.DatumOd;
  edDatumDo.date := frmPogoji.DatumDo;

  TipProstora := PostaviTipProstora;

  cbZakup.Visible := ObdelajZakup_prm;
  if (Recepcija_prm='HIT') and ObdelajZakup_prm and ZakupChecked_prm then
    cbZakup.Checked := true
  else
    cbZakup.Checked := false;


  ActiveControl := cxDBPivotGrid2;

//  PostaviPregled;
end;

procedure TFrmZpoTipih.PostaviPregled;

  function StavekZaZakup : string;
  begin
    Result := '';
    try
// Igor 28.10.2013 >>
      if ObdelajZakupBrezChechTP_prm then
        Result :=
          'select DATUM, '+IntToStr(TipProstora)+' as TIP_PROSTOR_ID, '+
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
              '      ZAKUP.OBRAT_ID = :Obrat '#13+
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
              '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '#13+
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
              '      PREMESTITEV.OBRAT_ID = :Obrat AND '#13+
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
          ') ZAK  '#13+
          'where INV.TIP_PROSTOR_ORG=ZAK.TIP_PROSTOR_ID(+) '#13+
          '  and INV.DATUM = ZAK.DATUM(+) '+
          ' ORDER BY INV.TIP_PROSTOR_ID, INV.DATUM '
      else
        Result :=
          'select DATUM, TIP_PROSTOR_ID, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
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
              '      ZAKUP.OBRAT_ID = :Obrat '#13+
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
              '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '#13+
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
              '      PREMESTITEV.OBRAT_ID = :Obrat AND '#13+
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
          'group by DATUM, TIP_PROSTOR_ID '#13+
          ') ZAK  '#13+
          'where INV.TIP_PROSTOR_ORG=ZAK.TIP_PROSTOR_ID(+) '#13+
          '  and INV.DATUM = ZAK.DATUM(+) '+
          ' ORDER BY INV.TIP_PROSTOR_ID, INV.DATUM ';
// Igor 28.10.2013 >>


{
      Result :=
        'select DATUM, TIP_PROSTOR_ID, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
        'select * from ( '#13+
        'select INVERTI.DATUM, ZAKUP.TIP_PROSTOR_ID, '#13+
        '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
        'from ZAKUP,INVERTI '#13+
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = :OBRAT AND '#13+
        '      inverti.datum >= :DAT_OD AND '#13+
        '      inverti.datum <= :DAT_DO AND '#13+
        '      ZAKUP.DATUM_DO >= :DAT_OD AND '#13+
        '      ZAKUP.DATUM_OD <= :DAT_DO AND '#13+
//        '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.TIP_PROSTOR_ID,INVERTI.DATUM '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select INVERTI.DATUM, REZERV_DOLOCILA.TIP_PROSTORA, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,INVERTI '#13+
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = :OBRAT AND '#13+
        '      inverti.datum >= :DAT_OD AND '#13+
        '      inverti.datum <= :DAT_DO AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
        '      REZERV_DOLOCILA.DATUM_KON >= :DAT_OD AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_DO AND '#13+
        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.TIP_PROSTORA,INVERTI.DATUM '#13+
        ') '#13+
        'group by DATUM, TIP_PROSTOR_ID '#13+
        ') ZAK  '#13+
        'where INV.TIP_PROSTOR_ORG=ZAK.TIP_PROSTOR_ID(+) '#13+
        '  and INV.DATUM = ZAK.DATUM(+) '+
        ' ORDER BY INV.TIP_PROSTOR_ID, INV.DATUM ';
 }
    except
    end;
  end;

begin
{  dmDQInverti.dqInvertiLezisca.close;

  if cbZakup.Checked then begin
    dmDQInverti.dqInvertiLezisca.SQL.Text := 'select INV.TIP_PROSTOR_ID, INV.DATUM,'+
                                                    'INV.REZERVIRANO,INV.ZASEDENO,INV.POTRJENO,INV.ZASEDPOT,'+
                                                    'INV.ZASREZPOT,INV.KAPACITETA,'+
                                                    'INV.PROSTO - nvl(ZAK.KOLIKO,0) as PROSTO from ( ';
    if Tip_prostor_sort_prm then
      dmDQInverti.dqInvertiLezisca.SQL.Text := dmDQInverti.dqInvertiLezisca.SQL.Text + sqlOsnZ_sort.SQL.Text
    else
      dmDQInverti.dqInvertiLezisca.SQL.Text := dmDQInverti.dqInvertiLezisca.SQL.Text + sqlOsnZ_tip.SQL.Text;

    dmDQInverti.dqInvertiLezisca.SQL.Text := dmDQInverti.dqInvertiLezisca.SQL.Text +
                                             ') INV, ( '+
                                             StavekZaZakup;
  end
  else begin
    if Tip_prostor_sort_prm then
      dmDQInverti.dqInvertiLezisca.SQL.Text :=   sqlOsn_sort.SQL.Text
    else
      dmDQInverti.dqInvertiLezisca.SQL.Text :=   sqlOsn_tip.SQL.Text;
  end;

  dmDQInverti.dqInvertiLezisca.paramByName('DAT_OD').AsDateTime := frmPogoji.DatumOd;
  dmDQInverti.dqInvertiLezisca.paramByName('DAT_DO').AsDateTime := frmPogoji.DatumDo;
  dmDQInverti.dqInvertiLezisca.paramByName('OBRAT').AsInteger := frmPogoji.Obrat;

  dmDQInverti.dqInvertiLezisca.open;
  dmDQInverti.dsDInverti.SparseCols := True;
  dmDQInverti.dsDInverti.SparseRows := True;

  TStringGrid(grdZpoTipih).ColWidths[0] := 90;}


  if MsSql then
    sqlZasedenost.SQL.Text := sqlZas_osn_ms.SQL.Text;

  sqlZasedenost.Close;
  sqlZasedenost.paramByName('DAT_OD').AsDateTime := frmPogoji.DatumOd;
  sqlZasedenost.paramByName('DAT_DO').AsDateTime := frmPogoji.DatumDo;
  sqlZasedenost.paramByName('OBRAT').AsInteger := frmPogoji.Obrat;

  sqlZasedenost.open;


end;

procedure TFrmZpoTipih.grdZpoTipihDecisionDrawCell(Sender: TObject; Col,
  Row: Integer; var Value: String; var aFont: TFont; var aColor: TColor;
  AState: TGridDrawState; FDrawState: TDecisionDrawState);
var
  Sifra : Integer;

  procedure Barvaj;
  var
    Datum : TDateTime;
    IndD,IndT, Tip : integer;
    ValueArray: TSmallIntArray;
  begin
    ValueArray := TSmallIntArray.Create(0,0);
    if dmDQInverti.dsDInverti.GetValueArray(Col,Row,ValueArray) then begin

      IndD := ValueArray.Items[1];
      IndT := ValueArray.Items[0];
      ValueArray.Free;

      if IndD<0 then
        Exit;

      Datum := dmDQInverti.dsDInverti.GetMemberAsVariant(1,IndD);
      if DayOfWeek(Datum) in [1,7] then begin
        aColor := clBtnFace;
        Exit;
      end;

      if IndT<0 then
        Exit;

      if (not Tip_prostor_sort_prm) then begin
        Tip := dmDQInverti.dsDInverti.GetMemberAsVariant(0,IndT);
        if not Odd(Tip DIV 100)  then
          aColor := clWhite;
      end;
    end;
  end;

begin
  if Trim(Value)='' then Exit;
  if not IsNumber(Trim(Value)) then Exit;
  if (dsColValue in FDrawState) (*and (Length(Value)<4{3})*) then
    begin
      Sifra := StrToIntDef(Value,0);
      Sifra := Sifra MOD 100;
      Value := dmTipiProstorovOsnova.NazivTipaProstora(Sifra);
    end
  else if dsRowValue in FDrawState then
    begin
      Sifra := StrToIntDef(Value,0);
      Sifra := Sifra MOD 100;
      Value := dmTipiProstorovOsnova.NazivTipaProstora(Sifra);
      {Value := frmPogoji.NazivObrata(Sifra);}
    end;

   if (not (gdFocused in AState)) AND (dsData in FDrawState) AND (not (dsSum in FDrawState)) then
     Barvaj;

end;

procedure TFrmZpoTipih.btnTiskajClick(Sender: TObject);
begin
  try
    if QRZasedTipi = nil then begin
      QRZasedTipi:=TQRZasedTipi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRZasedTipi');
      Prevedi_formo(15, QRZasedTipi);
    end;

    TiskajZasedenostTipi;
  finally
    QRZasedTipi.Free;
    QRZasedTipi:=Nil;
  end;
end;

procedure TFrmZpoTipih.edDatumOdExit(Sender: TObject);
begin
  frmPogoji.DatumOd := edDatumOd.Date;
end;

procedure TFrmZpoTipih.edDatumDoExit(Sender: TObject);
begin
  frmPogoji.DatumDo := edDatumDo.Date;
end;

procedure TFrmZpoTipih.grdZpoTipihEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TFrmZpoTipih.cbObratChange(Sender: TObject);
begin
  frmPogoji.SetObrat(frmPogoji.SifraObrataIzPozicije(cbObrat.ItemIndex));

  TipProstora := PostaviTipProstora;
end;

procedure TFrmZpoTipih.cxDBPivotGrid2CustomDrawCell(Sender: TcxCustomPivotGrid;
  ACanvas: TcxCanvas; AViewInfo: TcxPivotGridDataCellViewInfo;
  var FDone: Boolean);
var
  I : Integer;
  Datum : TDateTime;
begin
  if (not AViewInfo.Selected) then begin
    if (Pos('Total',AViewInfo.Column.GetDisplayText) = 0) AND
       (Pos('Total',AViewInfo.Row.GetDisplayText) = 0) then begin
     // 7 – Sobota, 1 - Nedelja
      Datum := 0;

      if AViewInfo.Column.GroupItem.Field.Caption = 'Datum' then
        Datum := StrToDateTime(AViewInfo.Column.GetDisplayText)
      else if AViewInfo.Row.GroupItem.Field.Caption = 'Datum' then
        Datum := StrToDateTime(AViewInfo.Row.GetDisplayText);

      if (Datum<>0) AND(DayOfWeek(Datum) in [1,7]) then begin
        ACanvas.Brush.Color := clMoneyGreen;
        //ACanvas.Brush.Color := clInfoBk; // clBtnFace;// clInfoBk;// clGreen //Barva Poljubna
      end;

    end
    else if AViewInfo.IsTotal AND (not AViewInfo.IsGrandTotal) then begin
      if (Pos('(REC)',AViewInfo.Row.GetDisplayText) <> 0) then
        ACanvas.Brush.Color := clMoneyGreen
      else
        ACanvas.Brush.Color := clSkyBlue;
    end;
  end;

end;

procedure TFrmZpoTipih.cxDBPivotGrid2CustomDrawColumnHeader(
  Sender: TcxCustomPivotGrid; ACanvas: TcxCanvas;
  AViewInfo: TcxPivotGridHeaderCellViewInfo; var FDone: Boolean);
begin
  if Pos('Total',AViewInfo.DisplayText) = 0 then
    try
      AViewInfo.DisplayText := FormatDateTime('ddd dd.mm',StrToDateTime(AViewInfo.DisplayText));
    except
      if IsNumeric(Trim(Copy(AViewInfo.DisplayText,1, Pos(' ',AViewInfo.DisplayText)))) then
        AViewInfo.DisplayText := Copy(AViewInfo.DisplayText,Pos(' ',AViewInfo.DisplayText),Length(AViewInfo.DisplayText));
    end;
end;

procedure TFrmZpoTipih.cxDBPivotGrid2CustomDrawRowHeader(
  Sender: TcxCustomPivotGrid; ACanvas: TcxCanvas;
  AViewInfo: TcxPivotGridHeaderCellViewInfo; var FDone: Boolean);
begin
  if Pos('Total',AViewInfo.DisplayText) = 0 then
    try
      AViewInfo.DisplayText := FormatDateTime('ddd dd.mm',StrToDateTime(AViewInfo.DisplayText));
    except
      if IsNumeric(Trim(Copy(AViewInfo.DisplayText,1, Pos(' ',AViewInfo.DisplayText)))) then
        AViewInfo.DisplayText := Copy(AViewInfo.DisplayText,Pos(' ',AViewInfo.DisplayText),Length(AViewInfo.DisplayText));
    end;
end;

procedure TFrmZpoTipih.cxDBPivotGrid2Enter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TFrmZpoTipih.btnTistaj_dneviClick(Sender: TObject);
begin
  try
    if FrmPrintZasedPoTipih = nil then begin
      FrmPrintZasedPoTipih:=TFrmPrintZasedPoTipih.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('FrmPrintZasedPoTipih');
      Prevedi_formo(15, FrmPrintZasedPoTipih);
    end;

    FrmPrintZasedPoTipih.TiskajZasedenostTipiDnevi
  finally
    FrmPrintZasedPoTipih.Free;
    FrmPrintZasedPoTipih:=Nil;
  end;
end;

procedure TFrmZpoTipih.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  ActiveControl := cbObrat;
  dmDQInverti.dqInvertiLezisca.close;
end;

procedure TFrmZpoTipih.FormCreate(Sender: TObject);
begin
  if not ZasedPoTP_DatTP_prm then begin
    cxDBPivotGrid1DATUM.Area := faRow;
    cxDBPivotGrid1NAZIV_TIP.Area := faColumn;
  end;

//  if FormatDatum_prm<>'' then
//    dmDQInverti.dcInvertiLezisca.DimensionMap.Items[1].Format := FormatDatum_prm;
end;

end.
