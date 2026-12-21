unit DialogPlahtaKreditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db,
  ExtCtrls, DBCGrids, StdCtrls, Mask, DBCtrls, Grids,
  ComCtrls, Buttons, wwdbdatetimepicker, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxClasses, cxCustomData, cxStyles,
  cxEdit, dxSkinsCore, cxCustomPivotGrid, cxDBPivotGrid, Variants,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxBarBuiltInMenu;


type
  TfrmPlahtaKreditor = class(TForm)
    pnlGlava: TPanel;
    sqlPlanKreditor: TFDQuery;
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    Label1: TLabel;
    btnGraf: TBitBtn;
    Label3: TLabel;
    BitBtn1: TBitBtn;
    cbBarvaj: TCheckBox;
    btnTiskaj: TBitBtn;
    Query1: TFDQuery;
    Label2: TLabel;
    cbObrat: TComboBox;
    Label4: TLabel;
    edDatumOd: TwwDBDateTimePicker;
    Label5: TLabel;
    edDatumDo: TwwDBDateTimePicker;
    btnPrikaz: TBitBtn;
    Label6: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label7: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label8: TLabel;
    sqlPlanKreditorPARTNER_ID: TFloatField;
    sqlPlanKreditorNAZIVPARTNER: TStringField;
    sqlPlanKreditorTIP_PROSTOR_ID: TFloatField;
    sqlPlanKreditorNAZIV: TStringField;
    sqlPlanKreditorOZNAKA: TStringField;
    sqlPlanKreditorDATUM: TDateTimeField;
    sqlPlanKreditorKOLIKO_S: TFloatField;
    sqlPlanKreditorKOLIKO_O: TFloatField;
    Label9: TLabel;
    rgOblika: TRadioGroup;
    BitBtn2: TBitBtn;
    sqlPlanKreditorKATEGORIJA_ID: TFloatField;
    sqlPlanKreditorKATEGORIJA: TStringField;
    sqlPlanKreditorOBRAT_ID: TFloatField;
    sqlPlanKreditorNAZIVOBRAT: TStringField;
    cbVsiObrati: TCheckBox;
    cxDBPivotGrid1: TcxDBPivotGrid;
    dsPlanKred: TDataSource;
    cxDBPivotGrid1KATEGORIJA: TcxDBPivotGridField;
    cxDBPivotGrid1NAZIVPARTNER: TcxDBPivotGridField;
    cxDBPivotGrid1OZNAKA: TcxDBPivotGridField;
    cxDBPivotGrid1DATUM: TcxDBPivotGridField;
    cxDBPivotGrid1KOLIKO_S: TcxDBPivotGridField;
    sqlPK_HIT: TFDQuery;
    sqlPlan_save: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure btnGrafClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure btnPrikazClick(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbObratExit(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxDBPivotGrid1CustomDrawCell(Sender: TcxCustomPivotGrid;
      ACanvas: TcxCanvas; AViewInfo: TcxPivotGridDataCellViewInfo;
      var FDone: Boolean);
    procedure cxDBPivotGrid1CustomDrawColumnHeader(Sender: TcxCustomPivotGrid;
      ACanvas: TcxCanvas; AViewInfo: TcxPivotGridHeaderCellViewInfo;
      var FDone: Boolean);
    procedure cxDBPivotGrid1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure cxDBPivotGrid1DblClick(Sender: TObject);
    procedure cxDBPivotGrid1Enter(Sender: TObject);
  private
    { Private declarations }
    DatumOd,DatumDo : TDateTime;
    OdKreditor,DoKreditor : LongInt;
    function SifraIzNazivaPartner(Partner:string) : Integer;
    function SifraIzNazivaTipProstor(NazivTip:string) : Integer;
    procedure PrikaziPodatkePlana(Datum:TDateTime;
                                  P_od_id,P_do_id,
                                  T_od_id,T_do_id:Integer;
                                  Oznaka:string);
    procedure PostaviPregled;
  public
    { Public declarations }
    StavekPK : string;
    TipProstora : LongInt;
    Obrat, OdObrata,DoObrata : integer;
    OdK,DoK : LongInt;
  end;

var
  frmPlahtaKreditor: TfrmPlahtaKreditor;

implementation

uses
  UnitKonvertSQL,
//  FormGrafKreditor, FormZaPrikaz, FormPrintPlahtaKreditor,
  UnitListeREC, DataSQL, AppGlob, UnitPrevod,
  Global_params, RecpGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmPlahtaKreditor.FormShow(Sender: TObject);
begin
  cbObrat.Items.Assign(RecpGlob.SeznamObratov);
  cbObrat.ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
  Obrat := RecpGlob.TekociObrat;

  TipProstora := 1;
  if MSSql then begin
    try
      dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                  'where inverti.prostor_id=0 '+
                   ' and inverti.OBRAT_ID = '+IntToStr(RecpGlob.TekociObrat)+
                   ' and inverti.datum >= '+FormatSQLDate(DatumOd)+
                   ' and inverti.datum <= '+FormatSQLDate(DatumDo), 'dbRecepc');
      if not dmSQL.Prazno then
        TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
    except
    end;
  end;

  DatumOd := Date;
  DatumDo := Date + 30;

  edDatumOd.date := DatumOd;
  edDatumDo.date := DatumDo;

  OdKreditor := 0;
  DoKreditor := 0;
  edOdKred.Text := '';
  edDoKred.Text := '';
  NazivOdKred.Text := '';
  NazivDoKred.Text := '';

  rgOblika.ItemIndex := 0;

  cbBarvaj.Checked := true;

  ActiveControl := edDatumOd;
//  ActiveControl := cxDBPivotGrid1;

  {PostaviPregled;}
end;


procedure TfrmPlahtaKreditor.PostaviPregled;
const
  StavekVsi =
     'select A.PARTNER_ID, SUBSTR(NVL(PARTNER.NAZIV,'''+'ÿINDIVIDUALNI'+'''),1,40) as NazivPartner, '+
     '       A.TIP_PROSTOR_ID, A.NAZIV, '+
     '       A.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija, '+
     '       OZNAKA, DATUM, '+
     '       SUM(KOLIKO_S) as KOLIKO_S, SUM(KOLIKO_O) as KOLIKO_O '+
     'from ( '+
     '  select INVERTI.DATUM, ZAKUP.PARTNER_ID, '+
     '         ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV, TIP_PROSTOR.KATEGORIJA_ID, '+
     '         '''+' Z    '+''' as OZNAKA, '+
     '         sum(ZAKUP.STEVILO) as KOLIKO_S, '+
     '         sum(ZAKUP.STEVILO * TIP_PROSTOR.ST_LEZISC) as KOLIKO_O '+
     '  from ZAKUP,INVERTI,TIP_PROSTOR '+
     '  where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = ZAKUP.OBRAT_ID AND '+
     '        inverti.datum >= :DOd AND '+
     '        inverti.datum <= :DDo AND '+
     '        ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '        TIP_PROSTOR.VRSTA_PROSTORA = 0 and '+
     '        ZAKUP.PARTNER_ID >= :OdKred and '+
     '        ZAKUP.PARTNER_ID <= :DoKred and '+
     '        ZAKUP.DATUM_DO >= :DOd AND '+
     '        ZAKUP.DATUM_OD <= :DDo AND '+
     '        ZAKUP.OBRAT_ID = :Obr AND '+
     '        INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '+
     '  group by ZAKUP.PARTNER_ID, '+
     '           ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,TIP_PROSTOR.KATEGORIJA_ID, '+
     '           INVERTI.DATUM '+
     'union all '+
     '  select INVERTI.DATUM, REZERV_DOLOCILA.PARTNER_ID, '+
     '         REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV as NAZIV, TIP_PROSTOR.KATEGORIJA_ID, '+
     '         Decode(REZERVACIJA.STATUS,'''+'A'+''','''+'A     '+''','''+'P'+''','''+'P     '+''','''+'n     '+''') as OZNAKA, '+
     '         sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S, '+
     '         sum(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_O '+
     '  from REZERV_DOLOCILA,REZERVACIJA,INVERTI,TIP_PROSTOR '+
     '  where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
     '        inverti.datum >= :DOd AND '+
     '        inverti.datum <= :DDo AND '+
     '        REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '        TIP_PROSTOR.VRSTA_PROSTORA = 0 and '+
     '        REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '+
     '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) >= :OdKred and '+
     '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) <= :DoKred and '+
     '        REZERV_DOLOCILA.DATUM_KON >= :DOd AND '+
     '        REZERV_DOLOCILA.DATUM_ZAC <= :DDo AND '+
     '        REZERV_DOLOCILA.OBRAT_ID = :Obr AND '+
     '        nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
     '        INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '+
     '  group by REZERV_DOLOCILA.PARTNER_ID, '+
     '           Decode(REZERVACIJA.STATUS,'''+'A'+''','''+'A     '+''','''+'P'+''','''+'P     '+''','''+'n     '+'''), '+
     '           REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV,TIP_PROSTOR.KATEGORIJA_ID,'+
     '           INVERTI.DATUM '+
(**)     'union all '+
     '  select DATUM, PARTNER_ID, TIP_PROSTOR_ID, NAZIV, KATEGORIJA_ID, '+
     '         '''+'Prosto'+''' as OZNAKA, '+
     '         Sum(Decode(ZAK_S,0,0,-1,500-REZ_S,ZAK_S-REZ_S)) as KOLIKO_S, '+
     '         Sum(Decode(ZAK_O,0,0,-1,500-REZ_O,ZAK_O-REZ_O)) as KOLIKO_O  '+
     '  from ( '+
     '    select ZAK.DATUM, ZAK.POGODBA_ID, ZAK.PARTNER_ID, '+
     '           ZAK.TIP_PROSTOR_ID,ZAK.NAZIV,ZAK.KATEGORIJA_ID,'+
     '           ZAK.OPCIJA, '+
     '           sum(Decode(ZAK.OPCIJA,-1,-1, Decode(Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO,0))) AS ZAK_S, '+
     '           sum(Decode(ZAK.OPCIJA,-1,-1, Decode(Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO*ZAK.ST_LEZISC,0))) AS ZAK_O, '+
     '           sum(nvl(REZ.REZ_S,0)) as REZ_S, sum(nvl(REZ.REZ_O,0)) as REZ_O '+
     '    from (select INVERTI.DATUM, ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, '+
     '                 ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV, TIP_PROSTOR.KATEGORIJA_ID, '+
     '                 ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC, '+
     '                 sum(ZAKUP.STEVILO) as STEVILO '+
     '	  from ZAKUP,INVERTI,TIP_PROSTOR '+
     '	  where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = ZAKUP.OBRAT_ID AND '+
     '                inverti.datum >= :DOd AND '+
     '                inverti.datum <= :DDo AND '+
     '                ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '                TIP_PROSTOR.VRSTA_PROSTORA = 0 and '+
     '                ZAKUP.PARTNER_ID >= :OdKred and '+
     '                ZAKUP.PARTNER_ID <= :DoKred and '+
     '                ZAKUP.DATUM_DO >= :DOd AND '+
     '                ZAKUP.DATUM_OD <= :DDo AND '+
     '                ZAKUP.OBRAT_ID = :Obr AND '+
     '                INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '+
     '          group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID, '+
     '                   ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV, TIP_PROSTOR.KATEGORIJA_ID, INVERTI.DATUM, '+
     '                   ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC) ZAK, '+
     '         (select INVERTI.DATUM, REZERVACIJA.POGODBA_ID, REZERV_DOLOCILA.PARTNER_ID, '+
     '                 REZERV_DOLOCILA.TIP_PROSTORA, '+
     '                 sum(REZERV_DOLOCILA.KOLIKO_SOB) as REZ_S, '+
     '                 sum(REZERV_DOLOCILA.KOLIKO_OSEB) as REZ_O '+
     '          from REZERV_DOLOCILA,REZERVACIJA,INVERTI '+
     '          where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
     '                inverti.datum >= :DOd AND '+
     '                inverti.datum <= :DDo AND '+
     '                REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '+
     '                REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '+
     '                REZERV_DOLOCILA.PARTNER_ID >= :OdKred and '+
     '        	      REZERV_DOLOCILA.PARTNER_ID <= :DoKred and '+
     '                REZERV_DOLOCILA.DATUM_KON >= :DOd AND '+
     '                REZERV_DOLOCILA.DATUM_ZAC <= :DDo AND '+
     '                REZERV_DOLOCILA.OBRAT_ID = :Obr AND '+
     '                nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
     '                INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '+
     '          group by REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, '+
     '                   REZERV_DOLOCILA.TIP_PROSTORA, INVERTI.DATUM) REZ '+
     '    where ZAK.DATUM = REZ.DATUM(+) AND '+
     '          ZAK.PARTNER_ID = REZ.PARTNER_ID(+) AND '+
     '          ZAK.TIP_PROSTOR_ID = REZ.TIP_PROSTORA(+) AND '+
     '          ZAK.POGODBA_ID = REZ.POGODBA_ID(+) '+
     '    group by ZAK.POGODBA_ID,ZAK.PARTNER_ID, '+
     '             ZAK.TIP_PROSTOR_ID,ZAK.NAZIV,ZAK.KATEGORIJA_ID,'+
     '             ZAK.OPCIJA, ZAK.DATUM '+
     '  union '+
     '    select REZ.DATUM, REZ.POGODBA_ID, REZ.PARTNER_ID, '+
     '           REZ.TIP_PROSTORA,REZ.NAZIV, REZ.KATEGORIJA_ID, '+
     '           nvl(ZAK.OPCIJA,-1) as OPCIJA, '+
     '           sum(Decode(nvl(ZAK.OPCIJA,-1),-1,-1, Decode(Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO,0))) AS ZAK_S, '+
     '           sum(Decode(nvl(ZAK.OPCIJA,-1),-1,-1, Decode(Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO*ZAK.ST_LEZISC,0))) AS ZAK_O, '+
     '           sum(nvl(REZ.REZ_S,0)) as REZ_S, sum(nvl(REZ.REZ_O,0)) as REZ_O '+
     '        from (select INVERTI.DATUM, REZERVACIJA.POGODBA_ID, REZERV_DOLOCILA.PARTNER_ID, '+
     '                 REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV as NAZIV, TIP_PROSTOR.KATEGORIJA_ID, '+
     '                 sum(REZERV_DOLOCILA.KOLIKO_SOB) as REZ_S, '+
     '                 sum(REZERV_DOLOCILA.KOLIKO_OSEB) as REZ_O '+
     '          from REZERV_DOLOCILA,REZERVACIJA,INVERTI,TIP_PROSTOR '+
     '          where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
     '                inverti.datum >= :DOd AND '+
     '                inverti.datum <= :DDo AND '+
     '                REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '                TIP_PROSTOR.VRSTA_PROSTORA = 0 and '+
     '                REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '+
     '                REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '+
     '                REZERV_DOLOCILA.PARTNER_ID >= :OdKred and '+
     '                REZERV_DOLOCILA.PARTNER_ID <= :DoKred and '+
     '                REZERV_DOLOCILA.DATUM_KON >= :DOd AND '+
     '                REZERV_DOLOCILA.DATUM_ZAC <= :DDo AND '+
     '                REZERV_DOLOCILA.OBRAT_ID = :Obr AND '+
     '                nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
     '                INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '+
     '          group by REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, '+
     '                   REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV,TIP_PROSTOR.KATEGORIJA_ID,INVERTI.DATUM) REZ, '+
     '             (select INVERTI.DATUM, ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, '+
     '                 ZAKUP.TIP_PROSTOR_ID, '+
     '                 ZAKUP.OPCIJA, TIP_PROSTOR.ST_LEZISC, '+
     '                 sum(ZAKUP.STEVILO) as STEVILO '+
     '              from ZAKUP,INVERTI,TIP_PROSTOR '+
     '              where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = ZAKUP.OBRAT_ID AND '+
     '                inverti.datum >= :DOd AND '+
     '                inverti.datum <= :DDo AND '+
     '                ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '                TIP_PROSTOR.VRSTA_PROSTORA = 0 and '+
     '                ZAKUP.PARTNER_ID >= :OdKred and '+
     '                ZAKUP.PARTNER_ID <= :DoKred and '+
     '                ZAKUP.DATUM_DO >= :DOd AND '+
     '                ZAKUP.DATUM_OD <= :DDo AND '+
     '                ZAKUP.OBRAT_ID = :Obr AND '+
     '                INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '+
     '          group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID, '+
     '                   ZAKUP.TIP_PROSTOR_ID, INVERTI.DATUM, '+
     '                   ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC) ZAK '+
     '    where REZ.DATUM = ZAK.DATUM(+) AND '+
     '          REZ.PARTNER_ID = ZAK.PARTNER_ID(+) AND '+
     '          REZ.TIP_PROSTORA = ZAK.TIP_PROSTOR_ID(+) AND '+
     '          REZ.POGODBA_ID = ZAK.POGODBA_ID(+) '+
     '        group by REZ.POGODBA_ID,REZ.PARTNER_ID, '+
     '             REZ.TIP_PROSTORA,REZ.NAZIV,REZ.KATEGORIJA_ID, '+
     '             ZAK.OPCIJA, REZ.DATUM '+
     '  ) group by DATUM, PARTNER_ID, TIP_PROSTOR_ID, NAZIV, KATEGORIJA_ID '+   (**)
     ') A, PARTNER, KATEGORIJA '+
     'where '+
     '  A.PARTNER_ID = PARTNER.PARTNER_ID(+) AND '+
     '  A.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) '+
     'group by A.KATEGORIJA_ID, KATEGORIJA.NAZIV, A.PARTNER_ID, SUBSTR(NVL(PARTNER.NAZIV,'''+'ÿINDIVIDUALNI'+'''),1,40), '+
     '         A.TIP_PROSTOR_ID, A.NAZIV, OZNAKA, DATUM ';

  StavekAlotma =
     'select A.PARTNER_ID, SUBSTR(NVL(PARTNER.NAZIV,'''+'ÿINDIVIDUALNI'+'''),1,40) as NazivPartner, '+
     '       A.TIP_PROSTOR_ID, A.NAZIV, '+
     '       A.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija, '+
     '       OZNAKA, DATUM, '+
     '       SUM(KOLIKO_S) as KOLIKO_S, SUM(KOLIKO_O) as KOLIKO_O '+
     'from ( '+
     '  select INVERTI.DATUM, ZAKUP.PARTNER_ID, '+
     '         ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV,TIP_PROSTOR.KATEGORIJA_ID, '+
     '         '''+' Z    '+''' as OZNAKA, '+
     '         sum(ZAKUP.STEVILO) as KOLIKO_S, '+
     '         sum(ZAKUP.STEVILO * TIP_PROSTOR.ST_LEZISC) as KOLIKO_O '+
     '  from ZAKUP,INVERTI,TIP_PROSTOR '+
     '  where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = ZAKUP.OBRAT_ID AND '+
     '        inverti.datum >= :DOd AND '+
     '        inverti.datum <= :DDo AND '+
     '        ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '        TIP_PROSTOR.VRSTA_PROSTORA = 0 and '+
     '        ZAKUP.PARTNER_ID >= :OdKred and '+
     '        ZAKUP.PARTNER_ID <= :DoKred and '+
     '        ZAKUP.DATUM_DO >= :DOd AND '+
     '        ZAKUP.DATUM_OD <= :DDo AND '+
     '        ZAKUP.OBRAT_ID = :Obr AND '+
     '        INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '+
     '  group by ZAKUP.PARTNER_ID, '+
     '           ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,TIP_PROSTOR.KATEGORIJA_ID, '+
     '           INVERTI.DATUM '+
     'union all '+
     '  select INVERTI.DATUM, REZERV_DOLOCILA.PARTNER_ID, '+
     '         REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV as NAZIV,TIP_PROSTOR.KATEGORIJA_ID, '+
     '         Decode(REZERVACIJA.STATUS,'''+'A'+''','''+'A     '+''','''+'P'+''','''+'P     '+''','''+'n     '+''') as OZNAKA, '+
     '         sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S, '+
     '         sum(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_O '+
     '  from REZERV_DOLOCILA,REZERVACIJA,INVERTI,TIP_PROSTOR '+
     '  where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
     '        inverti.datum >= :DOd AND '+
     '        inverti.datum <= :DDo AND '+
     '        REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '        TIP_PROSTOR.VRSTA_PROSTORA = 0 and '+
     '        REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '+
     '        REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '+
     '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) >= :OdKred and '+
     '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) <= :DoKred and '+
     '        REZERV_DOLOCILA.DATUM_KON >= :DOd AND '+
     '        REZERV_DOLOCILA.DATUM_ZAC <= :DDo AND '+
     '        REZERV_DOLOCILA.OBRAT_ID = :Obr AND '+
     '        nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
     '        INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '+
     '  group by REZERV_DOLOCILA.PARTNER_ID, '+
     '           Decode(REZERVACIJA.STATUS,'''+'A'+''','''+'A     '+''','''+'P'+''','''+'P     '+''','''+'n     '+'''), '+
     '           REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV,TIP_PROSTOR.KATEGORIJA_ID, '+
     '           INVERTI.DATUM '+
     'union all '+
     '  select DATUM, PARTNER_ID, TIP_PROSTOR_ID, NAZIV, KATEGORIJA_ID, '+
     '         '''+'Prosto'+''' as OZNAKA, '+
     '         Sum(Decode(ZAK_S,0,0,-1,500-REZ_S,ZAK_S-REZ_S)) as KOLIKO_S, '+
     '         Sum(Decode(ZAK_O,0,0,-1,500-REZ_O,ZAK_O-REZ_O)) as KOLIKO_O  '+
     '  from ( '+
     '    select ZAK.DATUM, ZAK.POGODBA_ID, ZAK.PARTNER_ID, '+
     '           ZAK.TIP_PROSTOR_ID,ZAK.NAZIV,ZAK.KATEGORIJA_ID, '+
     '           ZAK.OPCIJA, '+
     '           sum(Decode(ZAK.OPCIJA,-1,-1, Decode(Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO,0))) AS ZAK_S, '+
     '           sum(Decode(ZAK.OPCIJA,-1,-1, Decode(Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO*ZAK.ST_LEZISC,0))) AS ZAK_O, '+
     '           sum(nvl(REZ.REZ_S,0)) as REZ_S, sum(nvl(REZ.REZ_O,0)) as REZ_O '+
     '    from (select INVERTI.DATUM, ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, '+
     '                 ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV,TIP_PROSTOR.KATEGORIJA_ID, '+
     '                 ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC, '+
     '                 sum(ZAKUP.STEVILO) as STEVILO '+
     '	  from ZAKUP,INVERTI,TIP_PROSTOR '+
     '	  where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = ZAKUP.OBRAT_ID AND '+
     '                inverti.datum >= :DOd AND '+
     '                inverti.datum <= :DDo AND '+
     '                ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '                TIP_PROSTOR.VRSTA_PROSTORA = 0 and '+
     '                ZAKUP.PARTNER_ID >= :OdKred and '+
     '                ZAKUP.PARTNER_ID <= :DoKred and '+
     '                ZAKUP.DATUM_DO >= :DOd AND '+
     '                ZAKUP.DATUM_OD <= :DDo AND '+
     '                ZAKUP.OBRAT_ID = :Obr AND '+
     '                INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '+
     '          group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID, '+
     '                   ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,TIP_PROSTOR.KATEGORIJA_ID, INVERTI.DATUM, '+
     '                   ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC) ZAK, '+
     '         (select INVERTI.DATUM, REZERVACIJA.POGODBA_ID, REZERV_DOLOCILA.PARTNER_ID, '+
     '                 REZERV_DOLOCILA.TIP_PROSTORA, '+
     '                 sum(REZERV_DOLOCILA.KOLIKO_SOB) as REZ_S, '+
     '                 sum(REZERV_DOLOCILA.KOLIKO_OSEB) as REZ_O '+
     '          from REZERV_DOLOCILA,REZERVACIJA,INVERTI '+
     '          where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
     '                inverti.datum >= :DOd AND '+
     '                inverti.datum <= :DDo AND '+
     '                REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '+
     '                REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '+
     '                REZERV_DOLOCILA.PARTNER_ID >= :OdKred and '+
     '        	      REZERV_DOLOCILA.PARTNER_ID <= :DoKred and '+
     '                REZERV_DOLOCILA.DATUM_KON >= :DOd AND '+
     '                REZERV_DOLOCILA.DATUM_ZAC <= :DDo AND '+
     '                REZERV_DOLOCILA.OBRAT_ID = :Obr AND '+
     '                nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
     '                INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '+
     '          group by REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, '+
     '                   REZERV_DOLOCILA.TIP_PROSTORA, INVERTI.DATUM) REZ '+
     '    where ZAK.DATUM = REZ.DATUM(+) AND '+
     '          ZAK.PARTNER_ID = REZ.PARTNER_ID(+) AND '+
     '          ZAK.TIP_PROSTOR_ID = REZ.TIP_PROSTORA(+) AND '+
     '          ZAK.POGODBA_ID = REZ.POGODBA_ID(+) '+
     '    group by ZAK.POGODBA_ID,ZAK.PARTNER_ID, '+
     '             ZAK.TIP_PROSTOR_ID,ZAK.NAZIV,ZAK.KATEGORIJA_ID, '+
     '             ZAK.OPCIJA, ZAK.DATUM '+
     '  union '+
     '    select REZ.DATUM, REZ.POGODBA_ID, REZ.PARTNER_ID, '+
     '           REZ.TIP_PROSTORA,REZ.NAZIV,REZ.KATEGORIJA_ID, '+
     '           nvl(ZAK.OPCIJA,-1) as OPCIJA, '+
     '           sum(Decode(nvl(ZAK.OPCIJA,-1),-1,-1, Decode(Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO,0))) AS ZAK_S, '+
     '           sum(Decode(nvl(ZAK.OPCIJA,-1),-1,-1, Decode(Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO*ZAK.ST_LEZISC,0))) AS ZAK_O, '+
     '           sum(nvl(REZ.REZ_S,0)) as REZ_S, sum(nvl(REZ.REZ_O,0)) as REZ_O '+
     '        from (select INVERTI.DATUM, REZERVACIJA.POGODBA_ID, REZERV_DOLOCILA.PARTNER_ID, '+
     '                     REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV as NAZIV,TIP_PROSTOR.KATEGORIJA_ID, '+
     '                 sum(REZERV_DOLOCILA.KOLIKO_SOB) as REZ_S, '+
     '                 sum(REZERV_DOLOCILA.KOLIKO_OSEB) as REZ_O '+
     '          from REZERV_DOLOCILA,REZERVACIJA,INVERTI,TIP_PROSTOR '+
     '          where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
     '                inverti.datum >= :DOd AND '+
     '                inverti.datum <= :DDo AND '+
     '                REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '                TIP_PROSTOR.VRSTA_PROSTORA = 0 and '+
     '                REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '+
     '                REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '+
     '                REZERV_DOLOCILA.PARTNER_ID >= :OdKred and '+
     '                REZERV_DOLOCILA.PARTNER_ID <= :DoKred and '+
     '                REZERV_DOLOCILA.DATUM_KON >= :DOd AND '+
     '                REZERV_DOLOCILA.DATUM_ZAC <= :DDo AND '+
     '                REZERV_DOLOCILA.OBRAT_ID = :Obr AND '+
     '                nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
     '                INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '+
     '          group by REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, '+
     '                   REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV,TIP_PROSTOR.KATEGORIJA_ID,INVERTI.DATUM) REZ, '+
     '             (select INVERTI.DATUM, ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, '+
     '                 ZAKUP.TIP_PROSTOR_ID, '+
     '                 ZAKUP.OPCIJA, TIP_PROSTOR.ST_LEZISC, '+
     '                 sum(ZAKUP.STEVILO) as STEVILO '+
     '              from ZAKUP,INVERTI,TIP_PROSTOR '+
     '              where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = ZAKUP.OBRAT_ID AND '+
     '                inverti.datum >= :DOd AND '+
     '                inverti.datum <= :DDo AND '+
     '                ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '                TIP_PROSTOR.VRSTA_PROSTORA = 0 and '+
     '                ZAKUP.PARTNER_ID >= :OdKred and '+
     '                ZAKUP.PARTNER_ID <= :DoKred and '+
     '                ZAKUP.DATUM_DO >= :DOd AND '+
     '                ZAKUP.DATUM_OD <= :DDo AND '+
     '                ZAKUP.OBRAT_ID = :Obr AND '+
     '                INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '+
     '          group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID, '+
     '                   ZAKUP.TIP_PROSTOR_ID, INVERTI.DATUM, '+
     '                   ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC) ZAK '+
     '    where REZ.DATUM = ZAK.DATUM(+) AND '+
     '          REZ.PARTNER_ID = ZAK.PARTNER_ID(+) AND '+
     '          REZ.TIP_PROSTORA = ZAK.TIP_PROSTOR_ID(+) AND '+
     '          REZ.POGODBA_ID = ZAK.POGODBA_ID(+) '+
     '        group by REZ.POGODBA_ID,REZ.PARTNER_ID, '+
     '             REZ.TIP_PROSTORA,REZ.NAZIV,REZ.KATEGORIJA_ID, '+
     '             ZAK.OPCIJA, REZ.DATUM '+
     '  ) group by DATUM, PARTNER_ID, TIP_PROSTOR_ID, NAZIV, KATEGORIJA_ID '+
     ') A, PARTNER, KATEGORIJA '+
     'where '+
     '  A.PARTNER_ID = PARTNER.PARTNER_ID(+) AND '+
     '  A.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) '+
     'group by A.KATEGORIJA_ID, KATEGORIJA.NAZIV, A.PARTNER_ID, SUBSTR(NVL(PARTNER.NAZIV,'''+'ÿINDIVIDUALNI'+'''),1,40), '+
     '         A.TIP_PROSTOR_ID, A.NAZIV, OZNAKA, DATUM ';

{  StavekAlotma =
     'select PARTNER_ID, NazivPartner, '+
     '       TIP_PROSTOR_ID, NAZIV, '+
     '       OZNAKA, DATUM, '+
     '       SUM(KOLIKO_S) as KOLIKO_S, SUM(KOLIKO_O) as KOLIKO_O '+
     'from ( '+
     '  select INVERTI.DATUM, ZAKUP.PARTNER_ID, '+
     '         NVL(PARTNER.NAZIV,'''+'ÿINDIVIDUALNI'+''') as NazivPartner, '+
     '         ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV, '+
     '         '''+' Z    '+''' as OZNAKA, '+
     '         sum(ZAKUP.STEVILO) as KOLIKO_S, '+
     '         sum(ZAKUP.STEVILO * TIP_PROSTOR.ST_LEZISC) as KOLIKO_O '+
     '  from ZAKUP,INVERTI,TIP_PROSTOR,PARTNER '+
     '  where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = :Obr AND '+
     '        inverti.datum >= :DOd AND '+
     '        inverti.datum <= :DDo AND '+
     '        ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '        ZAKUP.PARTNER_ID = PARTNER.PARTNER_ID(+) and '+
     '        ZAKUP.PARTNER_ID >= :OdKred and '+
     '        ZAKUP.PARTNER_ID <= :DoKred and '+
     '        ZAKUP.DATUM_DO >= :DOd AND '+
     '        ZAKUP.DATUM_OD <= :DDo AND '+
     '        ZAKUP.OBRAT_ID = :Obr AND '+
     '        INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '+
     '  group by ZAKUP.PARTNER_ID,PARTNER.NAZIV, '+
     '           ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV, '+
     '           INVERTI.DATUM '+
     'union '+
     '  select INVERTI.DATUM, REZERV_DOLOCILA.PARTNER_ID, '+
     '         NVL(PARTNER.NAZIV,'''+'ÿINDIVIDUALNI'+''') as NazivPartner, '+
     '         REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV as NAZIV, '+
     '         Decode(REZERVACIJA.STATUS,'''+'A'+''','''+'A     '+''','''+'P'+''','''+'P     '+''','''+'n     '+''') as OZNAKA, '+
     '         sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S, '+
     '         sum(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_O '+
     '  from REZERV_DOLOCILA,REZERVACIJA,INVERTI,TIP_PROSTOR,PARTNER '+
     '  where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = :Obr AND '+
     '        inverti.datum >= :DOd AND '+
     '        inverti.datum <= :DDo AND '+
     '        REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '        REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and '+
     '        REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID) and '+
     '        REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '+
     '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) >= :OdKred and '+
     '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) <= :DoKred and '+
     '        REZERV_DOLOCILA.DATUM_KON >= :DOd AND '+
     '        REZERV_DOLOCILA.DATUM_ZAC <= :DDo AND '+
     '        REZERV_DOLOCILA.OBRAT_ID = :Obr AND '+
     '        nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
     '        INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '+
     '  group by REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV, '+
     '           Decode(REZERVACIJA.STATUS,'''+'A'+''','''+'A     '+''','''+'P'+''','''+'P     '+''','''+'n     '+'''), '+
     '           REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV, '+
     '           INVERTI.DATUM '+
     'union '+
     '  select DATUM, PARTNER_ID, NAZIVPARTNER, TIP_PROSTOR_ID, NAZIV, '+
     '         '''+'Prosto'+''' as OZNAKA, '+
     '         Sum(Decode(ZAK_S,0,0,ZAK_S-REZ_S)) as KOLIKO_S, '+
     '         Sum(Decode(ZAK_O,0,0,ZAK_O-REZ_O)) as KOLIKO_O '+
     '  from ( '+
     '    select ZAK.DATUM, ZAK.POGODBA_ID, ZAK.PARTNER_ID, ZAK.NazivPartner, '+
     '           ZAK.TIP_PROSTOR_ID,ZAK.NAZIV, '+
     '           ZAK.OPCIJA, '+
     '           sum(Decode(Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO,0)) AS ZAK_S, '+
     '           sum(Decode(Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO*ZAK.ST_LEZISC,0)) AS ZAK_O, '+
     '           sum(nvl(REZ.REZ_S,0)) as REZ_S, sum(nvl(REZ.REZ_O,0)) as REZ_O '+
     '    from (select INVERTI.DATUM, ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, '+
     '                 NVL(PARTNER.NAZIV,'''+'ÿINDIVIDUALNI'+''') as NazivPartner, '+
     '                 ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV, '+
     '                 ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC, '+
     '                 sum(ZAKUP.STEVILO) as STEVILO '+
     '	  from ZAKUP,INVERTI,TIP_PROSTOR,PARTNER '+
     '	  where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = :Obr AND '+
     '                inverti.datum >= :DOd AND '+
     '                inverti.datum <= :DDo AND '+
     '                ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and '+
     '                ZAKUP.PARTNER_ID = PARTNER.PARTNER_ID(+) and '+
     '                ZAKUP.PARTNER_ID >= :OdKred and '+
     '                ZAKUP.PARTNER_ID <= :DoKred and '+
     '                ZAKUP.DATUM_DO >= :DOd AND '+
     '                ZAKUP.DATUM_OD <= :DDo AND '+
     '                ZAKUP.OBRAT_ID = :Obr AND '+
     '                INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '+
     '          group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,PARTNER.NAZIV, '+
     '                   ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV, INVERTI.DATUM, '+
     '                   ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC) ZAK, '+
     '         (select INVERTI.DATUM, REZERVACIJA.POGODBA_ID, REZERV_DOLOCILA.PARTNER_ID, '+
     '                 REZERV_DOLOCILA.TIP_PROSTORA, '+
     '                 sum(REZERV_DOLOCILA.KOLIKO_SOB) as REZ_S, '+
     '                 sum(REZERV_DOLOCILA.KOLIKO_OSEB) as REZ_O '+
     '          from REZERV_DOLOCILA,REZERVACIJA,INVERTI '+
     '          where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = :Obr AND '+
     '                inverti.datum >= :DOd AND '+
     '                inverti.datum <= :DDo AND '+
     '                REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '+
     '          	 REZERV_DOLOCILA.PARTNER_ID >= :OdKred and '+
     '        	 REZERV_DOLOCILA.PARTNER_ID <= :DoKred and '+
     '                REZERV_DOLOCILA.DATUM_KON >= :DOd AND '+
     '                REZERV_DOLOCILA.DATUM_ZAC <= :DDo AND '+
     '                REZERV_DOLOCILA.OBRAT_ID = :Obr AND '+
     '                nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
     '                INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '+
     '          group by REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, '+
     '                   REZERV_DOLOCILA.TIP_PROSTORA, INVERTI.DATUM) REZ '+
     '    where ZAK.DATUM = REZ.DATUM(+) AND '+
     '          ZAK.PARTNER_ID = REZ.PARTNER_ID(+) AND '+
     '          ZAK.TIP_PROSTOR_ID = REZ.TIP_PROSTORA(+) AND '+
     '          ZAK.POGODBA_ID = REZ.POGODBA_ID(+) '+
     '    group by ZAK.POGODBA_ID,ZAK.PARTNER_ID,ZAK.NazivPartner, '+
     '             ZAK.TIP_PROSTOR_ID,ZAK.NAZIV, '+
     '             ZAK.OPCIJA, ZAK.DATUM '+
     '  ) group by DATUM, PARTNER_ID, NAZIVPARTNER, TIP_PROSTOR_ID, NAZIV '+
     ') group by PARTNER_ID, NazivPartner, '+
     '           TIP_PROSTOR_ID, NAZIV, '+
     '           OZNAKA, DATUM ';  }


const
  StavekVsiMS =
       'SELECT B.PARTNER_ID, B.NAZIVPARTNER, '+
       '       B.TIP_PROSTOR_ID, B.NAZIV, '+
       '       0.0 KATEGORIJA_ID,  ''                              '' Kategorija, '+
//       '       B.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija, '+
       '       B.OZNAKA, B.DATUM, '+
       '       SUM(B.KOLIKO_S) AS KOLIKO_S, '+
       '       SUM(B.KOLIKO_O) AS KOLIKO_O '+
       'FROM ( '+
       '  SELECT INVERTI.DATUM, '+
       '       ZAKUP.PARTNER_ID, '+
       '       ISNULL(PARTNER.NAZIV,''INDIVIDUALNI'') AS NAZIVPARTNER, '+
       '       ZAKUP.TIP_PROSTOR_ID, '+
       '       TIP_PROSTOR.NAZIV AS NAZIV, '+
       '       '' Z    '' AS OZNAKA, '+
       '       SUM(ZAKUP.STEVILO) AS KOLIKO_S, '+
       '       SUM(ZAKUP.STEVILO * TIP_PROSTOR.ST_LEZISC) AS KOLIKO_O '+
       '  FROM ZAKUP  LEFT OUTER JOIN PARTNER ON ZAKUP.PARTNER_ID=PARTNER.PARTNER_ID, '+
       '       INVERTI , '+
       '       TIP_PROSTOR '+
       '  WHERE INVERTI.PROSTOR_ID=0 '+
       '    AND INVERTI.TIP_PROSTOR_ID=:TIPP '+
       '    AND INVERTI.OBRAT_ID = ZAKUP.OBRAT_ID '+
       '    AND INVERTI.DATUM >= :DOD '+
       '    AND INVERTI.DATUM <= :DDO '+
       '    AND ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
       '    AND TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
       '    AND ZAKUP.PARTNER_ID >= :ODKRED '+
       '    AND ZAKUP.PARTNER_ID <= :DOKRED '+
       '    AND ZAKUP.DATUM_DO >= :DOD '+
       '    AND ZAKUP.DATUM_OD <= :DDO '+
       '    AND ZAKUP.OBRAT_ID = :OBR '+
       '    AND INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '+
       '  GROUP BY ZAKUP.PARTNER_ID, '+
       '           PARTNER.NAZIV, '+
       '           ZAKUP.TIP_PROSTOR_ID, '+
       '           TIP_PROSTOR.NAZIV, '+
       '           INVERTI.DATUM '+
       '  union '+
       '  SELECT INVERTI.DATUM, '+
       '         REZERV_DOLOCILA.PARTNER_ID, '+
       '         ISNULL(PARTNER.NAZIV,''INDIVIDUALNI'') AS NAZIVPARTNER, '+
       '         REZERV_DOLOCILA.TIP_PROSTORA, '+
       '         TIP_PROSTOR.NAZIV AS NAZIV, '+
       '         CASE REZERVACIJA.STATUS WHEN ''A'' THEN ''A     '' WHEN ''P''  THEN ''P     ''  ELSE ''N     '' END  AS OZNAKA, '+
       '         SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S, '+
       '         SUM(REZERV_DOLOCILA.KOLIKO_OSEB) AS KOLIKO_O '+
       '  FROM REZERVACIJA, '+
       '       INVERTI, '+
       '       TIP_PROSTOR, '+
       '       REZERV_DOLOCILA  LEFT OUTER JOIN PARTNER ON REZERV_DOLOCILA.PARTNER_ID=PARTNER.PARTNER_ID '+
       '  WHERE INVERTI.PROSTOR_ID=0 '+
       '    AND INVERTI.TIP_PROSTOR_ID=:TIPP '+
       '    AND INVERTI.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID '+
       '    AND INVERTI.DATUM >= :DOD '+
       '    AND INVERTI.DATUM <= :DDO '+
       '    AND REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID '+
       '    AND TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
       '    AND REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) '+
       '    AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
       '    AND ISNULL(REZERV_DOLOCILA.PARTNER_ID,0) >= :ODKRED '+
       '    AND ISNULL(REZERV_DOLOCILA.PARTNER_ID,0) <= :DOKRED '+
       '    AND REZERV_DOLOCILA.DATUM_KON >= :DOD '+
       '    AND REZERV_DOLOCILA.DATUM_ZAC <= :DDO '+
       '    AND REZERV_DOLOCILA.OBRAT_ID = :OBR '+
       '    AND ISNULL(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' '+
       '    AND INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC '+
       '    AND REZERV_DOLOCILA.DATUM_KON-1 '+
       '  GROUP BY REZERV_DOLOCILA.PARTNER_ID, '+
       '           PARTNER.NAZIV, '+
       '           CASE REZERVACIJA.STATUS WHEN ''A'' THEN ''A     '' WHEN ''P''  THEN ''P     ''  ELSE ''N     '' END , '+
       '           REZERV_DOLOCILA.TIP_PROSTORA, '+
       '           TIP_PROSTOR.NAZIV, '+
       '           INVERTI.DATUM '+
       '  union '+
       '  select A.DATUM, A.PARTNER_ID, A.NAZIVPARTNER, A.TIP_PROSTOR_ID, A.NAZIV, '+
       '         ''Prosto'' as OZNAKA, '+
       '         Sum(CASE A.ZAK_S WHEN 0 THEN 0 WHEN -1 THEN -A.REZ_S ELSE A.ZAK_S-A.REZ_S END) as KOLIKO_S, '+
       '         Sum(CASE A.ZAK_O WHEN 0 THEN 0 WHEN -1 THEN -A.REZ_O ELSE A.ZAK_O-A.REZ_O END) as KOLIKO_O '+
       '  from ( '+
       '      select ZAK.DATUM, ZAK.POGODBA_ID, ZAK.PARTNER_ID, ZAK.NazivPartner, '+
       '             ZAK.TIP_PROSTOR_ID,ZAK.NAZIV, '+
       '             ZAK.OPCIJA, '+
       '             sum(CASE ZAK.OPCIJA WHEN -1 THEN -1 ELSE CASE SIGN( CAST(ZAK.DATUM AS DECIMAL)- ROUND(CAST(GETDATE() AS DECIMAL),0,1) - ZAK.OPCIJA+1) WHEN 1 THEN ZAK.STEVILO ELSE 0 END END) AS ZAK_S, '+
       '             sum(CASE ZAK.OPCIJA WHEN -1 THEN -1 ELSE CASE SIGN( CAST(ZAK.DATUM AS DECIMAL)- ROUND(CAST(GETDATE() AS DECIMAL),0,1) - ZAK.OPCIJA+1) WHEN 1 THEN ZAK.STEVILO*ZAK.ST_LEZISC ELSE 0 END END) AS ZAK_O, '+
       '             sum(ISNULL(REZ.REZ_S,0))  as REZ_S, '+
       '             sum(ISNULL(REZ.REZ_O,0))  as REZ_O '+
       '      from ( '+
       ' SELECT INVERTI.DATUM, '+
       '            ZAKUP.POGODBA_ID, '+
       '            ZAKUP.PARTNER_ID, '+
       '        ISNULL(PARTNER.NAZIV,''INDIVIDUALNI'') AS NAZIVPARTNER, '+
       '            ZAKUP.TIP_PROSTOR_ID, '+
       '            TIP_PROSTOR.NAZIV AS NAZIV, '+
       '            ZAKUP.OPCIJA, '+
       '            TIP_PROSTOR.ST_LEZISC, '+
       '            SUM(ZAKUP.STEVILO) AS STEVILO '+
       ' FROM   ZAKUP  LEFT OUTER JOIN PARTNER ON ZAKUP.PARTNER_ID=PARTNER.PARTNER_ID , '+
       '               INVERTI , '+
       '                 TIP_PROSTOR '+
       ' WHERE  INVERTI.PROSTOR_ID=0 '+
       '                AND INVERTI.TIP_PROSTOR_ID=:TIPP '+
       '                AND INVERTI.OBRAT_ID = ZAKUP.OBRAT_ID '+
       '                AND INVERTI.DATUM >= :DOD '+
       '                AND INVERTI.DATUM <= :DDO '+
       '                AND ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
       '                AND TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
       '                AND ZAKUP.PARTNER_ID >= :ODKRED '+
       '                AND ZAKUP.PARTNER_ID <= :DOKRED '+
       '                AND ZAKUP.DATUM_DO >= :DOD '+
       '                AND ZAKUP.DATUM_OD <= :DDO '+
       '                AND ZAKUP.OBRAT_ID = :OBR '+
       '                AND INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '+
       ' GROUP BY ZAKUP.POGODBA_ID, '+
       '          ZAKUP.PARTNER_ID, '+
       '                  PARTNER.NAZIV, '+
       '                  ZAKUP.TIP_PROSTOR_ID, '+
       '                  TIP_PROSTOR.NAZIV, '+
       '                  INVERTI.DATUM, '+
       '          ZAKUP.OPCIJA, '+
       '                  TIP_PROSTOR.ST_LEZISC '+
       ') ZAK '+
       'LEFT OUTER JOIN '+
       '           ( '+
       'SELECT INVERTI.DATUM, '+
       '       REZERVACIJA.POGODBA_ID, '+
       '           REZERV_DOLOCILA.PARTNER_ID, '+
       '       REZERV_DOLOCILA.TIP_PROSTORA, '+
       '       SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS REZ_S, '+
       '       SUM(REZERV_DOLOCILA.KOLIKO_OSEB) AS REZ_O  '+
       ' FROM REZERV_DOLOCILA, '+
       '          REZERVACIJA, '+
       '          INVERTI '+
       ' WHERE INVERTI.PROSTOR_ID=0 '+
       '           AND INVERTI.TIP_PROSTOR_ID=:TIPP '+
       '           AND INVERTI.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID '+
       '           AND INVERTI.DATUM >= :DOD '+
       '           AND INVERTI.DATUM <= :DDO '+
       '           AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
       '           AND REZERV_DOLOCILA.PARTNER_ID >= :ODKRED '+
       '           AND REZERV_DOLOCILA.PARTNER_ID <= :DOKRED '+
       '           AND REZERV_DOLOCILA.DATUM_KON >= :DOD '+
       '           AND REZERV_DOLOCILA.DATUM_ZAC <= :DDO '+
       '           AND REZERV_DOLOCILA.OBRAT_ID = :OBR '+
       '           AND ISNULL(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' '+
       '           AND INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '+
       ' GROUP BY REZERVACIJA.POGODBA_ID, '+
       '                  REZERV_DOLOCILA.PARTNER_ID, '+
       '                  REZERV_DOLOCILA.TIP_PROSTORA, '+
       '                  INVERTI.DATUM '+
       ') REZ '+
       '      ON  (ZAK.DATUM = REZ.DATUM '+
       '      AND ZAK.PARTNER_ID = REZ.PARTNER_ID '+
       '      AND ZAK.TIP_PROSTOR_ID = REZ.TIP_PROSTORA '+
       '      AND ZAK.POGODBA_ID = REZ.POGODBA_ID) '+
       'group by ZAK.POGODBA_ID, '+
       '        ZAK.PARTNER_ID, '+
       '        ZAK.NazivPartner, '+
       '        ZAK.TIP_PROSTOR_ID, '+
       '        ZAK.NAZIV, '+
       '        ZAK.OPCIJA, '+
       '        ZAK.DATUM '+
       'union '+
       '      SELECT REZ.DATUM, '+
       '             REZ.POGODBA_ID, '+
       '             REZ.PARTNER_ID, '+
       '             REZ.NAZIVPARTNER, '+
       '             REZ.TIP_PROSTORA, '+
       '             REZ.NAZIV, '+
       '             ISNULL(ZAK.OPCIJA,-1) AS OPCIJA, '+
       '             SUM(CASE ISNULL(ZAK.OPCIJA,-1) WHEN -1  THEN -1  ELSE  CASE SIGN( CAST(ZAK.DATUM AS DECIMAL)- ROUND(CAST(GETDATE() AS DECIMAL),0,1) - ZAK.OPCIJA+1) WHEN 1  THEN ZAK.STEVILO  ELSE 0 END  END ) AS ZAK_S, '+
       '             SUM(CASE ISNULL(ZAK.OPCIJA,-1) WHEN -1  THEN -1  ELSE  CASE SIGN( CAST(ZAK.DATUM AS DECIMAL)- ROUND(CAST(GETDATE() AS DECIMAL),0,1) - ZAK.OPCIJA+1) WHEN 1  THEN ZAK.STEVILO*ZAK.ST_LEZISC  ELSE 0 END  END ) AS ZAK_O, '+
       '             SUM(ISNULL(REZ.REZ_S,0)) AS REZ_S, '+
       '             SUM(ISNULL(REZ.REZ_O,0)) AS REZ_O '+
       '          from ( '+
       'SELECT INVERTI.DATUM, '+
       '           REZERVACIJA.POGODBA_ID, '+
       '           REZERV_DOLOCILA.PARTNER_ID, '+
       '           ISNULL(PARTNER.NAZIV,''INDIVIDUALNI'') AS NAZIVPARTNER, '+
       '           REZERV_DOLOCILA.TIP_PROSTORA, '+
       '           TIP_PROSTOR.NAZIV AS NAZIV, '+
       '       SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS REZ_S, '+
       '       SUM(REZERV_DOLOCILA.KOLIKO_OSEB) AS REZ_O '+
       ' FROM   REZERV_DOLOCILA  LEFT OUTER JOIN PARTNER ON REZERV_DOLOCILA.PARTNER_ID=PARTNER.PARTNER_ID , '+
       '                REZERVACIJA , '+
       '                INVERTI , '+
       '                TIP_PROSTOR '+
       ' WHERE INVERTI.PROSTOR_ID=0 '+
       '           AND INVERTI.TIP_PROSTOR_ID=:TIPP '+
       '           AND INVERTI.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID '+
       '           AND INVERTI.DATUM >= :DOD '+
       '           AND INVERTI.DATUM <= :DDO '+
       '           AND REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID '+
       '           AND TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
       '           AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
       '           AND REZERV_DOLOCILA.PARTNER_ID >= :ODKRED '+
       '           AND REZERV_DOLOCILA.PARTNER_ID <= :DOKRED '+
       '           AND REZERV_DOLOCILA.DATUM_KON >= :DOD '+
       '           AND REZERV_DOLOCILA.DATUM_ZAC <= :DDO '+
       '           AND REZERV_DOLOCILA.OBRAT_ID = :OBR '+
       '           AND ISNULL(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' '+
       '           AND INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '+
       ' GROUP BY '+
       '           REZERVACIJA.POGODBA_ID, '+
       '           REZERV_DOLOCILA.PARTNER_ID, '+
       '           PARTNER.NAZIV, '+
       '       REZERV_DOLOCILA.TIP_PROSTORA, '+
       '           TIP_PROSTOR.NAZIV, '+
       '           INVERTI.DATUM '+
       ') REZ LEFT OUTER JOIN '+
       '( '+
       'SELECT INVERTI.DATUM, '+
       '           ZAKUP.POGODBA_ID, '+
       '           ZAKUP.PARTNER_ID, '+
       '       ZAKUP.TIP_PROSTOR_ID, '+
       '       ZAKUP.OPCIJA, '+
       '           TIP_PROSTOR.ST_LEZISC, '+
       '       SUM(ZAKUP.STEVILO) AS STEVILO '+
       ' FROM ZAKUP, '+
       '          INVERTI, '+
       '          TIP_PROSTOR '+
       ' WHERE INVERTI.PROSTOR_ID=0 '+
       '           AND INVERTI.TIP_PROSTOR_ID=:TIPP '+
       '           AND INVERTI.OBRAT_ID = ZAKUP.OBRAT_ID '+
       '           AND INVERTI.DATUM >= :DOD '+
       '           AND INVERTI.DATUM <= :DDO '+
       '           AND ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
       '           AND TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
       '           AND ZAKUP.PARTNER_ID >= :ODKRED '+
       '           AND ZAKUP.PARTNER_ID <= :DOKRED '+
       '           AND ZAKUP.DATUM_DO >= :DOD '+
       '           AND ZAKUP.DATUM_OD <= :DDO '+
       '           AND ZAKUP.OBRAT_ID = :OBR '+
       '           AND INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '+
       ' GROUP BY ZAKUP.POGODBA_ID, '+
       '                  ZAKUP.PARTNER_ID, '+
       '          ZAKUP.TIP_PROSTOR_ID, '+
       '                  INVERTI.DATUM, '+
       '          ZAKUP.OPCIJA, '+
       '                  TIP_PROSTOR.ST_LEZISC '+
       ') ZAK      ON(REZ.DATUM = ZAK.DATUM '+
       '            AND REZ.PARTNER_ID = ZAK.PARTNER_ID '+
       '            AND REZ.TIP_PROSTORA = ZAK.TIP_PROSTOR_ID '+
       '            AND REZ.POGODBA_ID = ZAK.POGODBA_ID) '+
       '   group by REZ.POGODBA_ID, '+
       '            REZ.PARTNER_ID, '+
       '            REZ.NazivPartner, '+
       '            REZ.TIP_PROSTORA, '+
       '            REZ.NAZIV, '+
       '            ZAK.OPCIJA, '+
       '            REZ.DATUM '+
       '    ) A group by '+
       '            A.DATUM, '+
       '            A.PARTNER_ID, '+
       '            A.NAZIVPARTNER, '+
       '            A.TIP_PROSTOR_ID, '+
       '            A.NAZIV '+
       ') B group by B.PARTNER_ID, '+
       '            B.NazivPartner, '+
       '            B.TIP_PROSTOR_ID, '+
       '            B.NAZIV, '+
       '            B.OZNAKA, '+
       '            B.DATUM ';


var
  i : integer;

begin
    if cbVsiObrati.Checked then begin
      OdObrata := Integer(RecpGlob.SeznamObratov.Objects[0]);
      DoObrata := Integer(RecpGlob.SeznamObratov.Objects[RecpGlob.SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := Obrat;
      DoObrata := Obrat;
    end;

    if (OdKreditor<>0) OR (DoKreditor<>0) then begin
      if (OdKreditor<>0) then
        OdK := OdKreditor
      else
        OdK := DoKreditor;
      if (DoKreditor<>0) then
        DoK := DoKreditor
      else
        DoK := OdKreditor;
    end
    else begin
      OdK := 0;
      DoK := 999999999;
    end;

  sqlPlanKreditor.Close;

  if MSSql then begin
//    StavekPK := StavekVsiMS;
    sqlPlanKreditor.SQL.Text := StavekVsiMS;
    StavekPK := sqlPlanKreditor.SQL.Text;

    sqlPlanKreditor.paramByName('obr').AsInteger:=Obrat;
    sqlPlanKreditor.ParamByName('TipP').AsInteger := TipProstora;
    sqlPlanKreditor.paramByName('DOd').AsDateTime:=DatumOd;
    sqlPlanKreditor.paramByName('DDo').AsDateTime:=DatumDo;
    sqlPlanKreditor.ParamByName('OdKred').AsInteger := OdK;
    sqlPlanKreditor.ParamByName('DoKred').AsInteger := DoK;
    sqlPlanKreditor.Open;
  end
  else begin
    if Recepcija_prm='HIT' then
      sqlPlanKreditor.SQL.Text := sqlPK_HIT.SQL.Text;
    StavekPK := sqlPlanKreditor.SQL.Text;

    sqlPlanKreditor.ParamByName('OpId').AsInteger := rgOblika.ItemIndex;
    sqlPlanKreditor.paramByName('OdObr').AsInteger:=OdObrata;
    sqlPlanKreditor.paramByName('DoObr').AsInteger:=DoObrata;
    sqlPlanKreditor.paramByName('DOd').AsDateTime:=DatumOd;
    sqlPlanKreditor.paramByName('DDo').AsDateTime:=DatumDo;
    sqlPlanKreditor.ParamByName('OdKred').AsInteger := OdK;
    sqlPlanKreditor.ParamByName('DoKred').AsInteger := DoK;
    sqlPlanKreditor.Open;


  {    if rgOblika.ItemIndex = 1 then
      StavekPK := StavekVsi
    else
      StavekPK := StavekAlotma;}
  end;

{  sqlPlanKreditor.SQL.Text := StavekPK +
     'order by A.KATEGORIJA_ID, KATEGORIJA.NAZIV, A.PARTNER_ID, SUBSTR(NVL(PARTNER.NAZIV,'''+'ÿINDIVIDUALNI'+'''),1,40), '+
     '         A.TIP_PROSTOR_ID, A.NAZIV, '+
     '         OZNAKA, DATUM ';}



    for i := 0 to cxDBPivotGrid1.FieldCount - 1 do
      if cxDBPivotGrid1.Fields[i].Area in [faColumn, farow] then
        cxDBPivotGrid1.Fields[i].ExpandAll;

end;

function TfrmPlahtaKreditor.SifraIzNazivaPartner(Partner:string) : Integer;
begin
  Result := 0;
  try
    if sqlPlanKreditor.Locate('NazivPartner',Partner,[loPartialKey]) then
      Result := sqlPlanKreditorPARTNER_ID.AsInteger;
  except
  end;
end;

function TfrmPlahtaKreditor.SifraIzNazivaTipProstor(NazivTip:string) : Integer;
begin
  Result := 0;
  try
    if sqlPlanKreditor.Locate('Naziv',NazivTip,[loPartialKey]) then
      Result := sqlPlanKreditor['TIP_PROSTOR_ID'];
  except
  end;
end;

procedure TfrmPlahtaKreditor.PrikaziPodatkePlana(Datum:TDateTime;
                                                 P_od_id,P_do_id,
                                                 T_od_id,T_do_id:Integer;
                                                 Oznaka:string);
const
 SQL_Z = 'select ZAKUP.POGODBA_ID,PARTNER.NAZIV,TIP_PROSTOR.NAZIV,'+
                'ZAKUP.DATUM_OD,ZAKUP.DATUM_DO,ZAKUP.STEVILO,ZAKUP.OPCIJA '+
         ' from ZAKUP,PARTNER,TIP_PROSTOR '+
         'where ZAKUP.PARTNER_ID=PARTNER.PARTNER_ID and '+
               'ZAKUP.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID and '+
               'ZAKUP.OBRAT_ID=:Obrat and '+
               'ZAKUP.DATUM_OD<=:Datum1 and ZAKUP.DATUM_DO>:Datum2 and '+
               'ZAKUP.PARTNER_ID>=:P_od and ZAKUP.PARTNER_ID<=:P_do and '+
               'ZAKUP.TIP_PROSTOR_ID>=:T_od and ZAKUP.TIP_PROSTOR_ID<=:T_do';


 SQL_R = 'SELECT REZERV_DOLOCILA.REZERVACIJA_ID ,'#13+
         '       REZERV_DOLOCILA.DOLOCILO_ID ,'#13+
         '       REZERV_DOLOCILA.POGODBA_ID ,'#13+
         '       REZERVACIJA.STATUS,'#13+
         '       REZERV_DOLOCILA.NAZIV_OSEBA,'#13+
         '       REZERV_DOLOCILA.DATUM_ZAC ,'#13+
         '       REZERV_DOLOCILA.DATUM_KON ,'#13+
         '       REZERVACIJA.DAT_OPCIJA ,'#13+
         '       REZERV_DOLOCILA.KOLIKO_SOB,'#13+
         '       TIP_PROSTOR.NAZIV ,'#13+
         '       PARTNER.NAZIV '#13+
         'FROM REZERV_DOLOCILA, REZERVACIJA, PARTNER, TIP_PROSTOR '#13+
         'WHERE REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID and '+
               'REZERV_DOLOCILA.PARTNER_ID=PARTNER.PARTNER_ID(+) and '+
               'REZERV_DOLOCILA.TIP_PROSTORA=TIP_PROSTOR.TIP_PROSTOR_ID and '#13+
         '      REZERV_DOLOCILA.OBRAT_ID = :Obrat and '#13+
         '       nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '#13+
         '  ( REZERV_DOLOCILA.DATUM_ZAC <= :Datum1 ) AND ( REZERV_DOLOCILA.DATUM_KON > :Datum2 )'#13+
         '  AND'#13+
         '  ( nvl(REZERV_DOLOCILA.PARTNER_ID,0)>= :P_od) AND ( nvl(REZERV_DOLOCILA.PARTNER_ID,0) <= :P_do )'#13+
         '  AND'#13+
         '  ( REZERV_DOLOCILA.TIP_PROSTORA>= :T_od) AND ( REZERV_DOLOCILA.TIP_PROSTORA <= :T_do )';

 SQL3 = 'SELECT Dol.REZERVACIJA_ID ,'#13+
        '       Dol.DOLOCILO_ID ,'#13+
        '       Dol.NAZIV_OSEBA,'#13+
        '       Dol.DATUM_ZAC ,'#13+
        '       Dol.DATUM_KON ,'#13+
        '       Dol.STATUS,'#13+
        '       Dol.KOLIKO_SOB,'#13+
        '       Dol.KOLIKO_OSEB,'#13+
        '       Dol.KORISTI_OSEB,'#13+
        '       Dol.ALI_ZASEDA_LEZ'#13+
        'FROM REZERV_DOLOCILA Dol'#13+
        'WHERE'#13+
        '  ( Dol.OBRAT_ID = :Obrat )'#13+
        '  AND'#13+
        '  ( Dol.DATUM_ZAC <= :Datum1 ) AND ( Dol.DATUM_KON > :Datum2 )'#13+
        '  AND'#13+
        '  ( Dol.KORISTI_OSEB < Dol.KOLIKO_OSEB)'#13+
        '  AND'#13+
        '  ( Dol.TIP_PROSTORA = :Tip)';

var
  Polje1 : array[0..6] of Variant;
  Polje2 : array[0..6] of Variant;
  Status : string;
  Pogodba : boolean;
begin
//  if Oznaka = ' Z' then begin
//
//    Polje1[0] := frmPogoji.Obrat;
//    Polje1[1] := Datum;
//    Polje1[2] := Datum;
//    Polje1[3] := P_od_id;
//    Polje1[4] := P_do_id;
//    Polje1[5] := T_od_id;
//    Polje1[6] := T_do_id;
//    frmZaPrikaz.CheckOpcija := false;
//    frmZaPrikaz.Prikaz(KonvertSQL.Prevedi_SQL(SQL_Z),
//                       PrevedenTekst('Zakup '),
//                       PrevedenTekst('Pogodba;Partner;Tip prostora;Od datuma;Do datuma;Število;Opcija'),Polje1);
//
//  end
//  else begin
//    if Oznaka = 'A-P' then begin
//      Status := 'P';
//      Pogodba:= true;
//    end
//    else if Oznaka = 'A-n' then begin
//      Status := 'N';
//      Pogodba:= true;
//    end
//    else if Oznaka = 'P' then begin
//      Status := 'P';
//      Pogodba:= false;
//    end
//    else begin
//      Status := 'N';
//      Pogodba:= false;
//    end;
//
//    Polje2[0] := frmPogoji.Obrat;
//    Polje2[1] := Datum;
//    Polje2[2] := Datum;
//    Polje2[3] := P_od_id;
//    Polje2[4] := P_do_id;
//    Polje2[5] := T_od_id;
//    Polje2[6] := T_do_id;
//    frmZaPrikaz.CheckOpcija := true;
//    frmZaPrikaz.Prikaz(KonvertSQL.Prevedi_SQL(SQL_R),
//                       PrevedenTekst('Rezervacije '),
//                       PrevedenTekst('Rezervacija;Dol.;Pogodba;Status;Ime gosta;Prihod;Odhod;Opcija;Sob;Tip prostora;Partner'),Polje2);
//  end;
end;

procedure TfrmPlahtaKreditor.btnGrafClick(Sender: TObject);
begin
//  try
//    if frmGrafKreditor = nil then begin
//      frmGrafKreditor:=TfrmGrafKreditor.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGrafKreditor');
//      Prevedi_formo(15, frmGrafKreditor);
//    end;
//
//    frmGrafKreditor.Od_Partner := 0;
//    frmGrafKreditor.Do_Partner := 999999999;
//    frmGrafKreditor.VidnaKapaciteta := true;
//    frmGrafKreditor.NazivPartner := '';
//    frmGrafKreditor.ShowModal;
//  finally
//    frmGrafKreditor.Free;
//    frmGrafKreditor:=Nil;
//  end;
end;

procedure TfrmPlahtaKreditor.BitBtn1Click(Sender: TObject);
var
  Partner : string;
  P_od_id,P_do_id : Integer;
  Ind : integer;
//  ValueArray: TSmallIntArray;
begin
//  try
//    if frmGrafKreditor = nil then begin
//      frmGrafKreditor:=TfrmGrafKreditor.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGrafKreditor');
//      Prevedi_formo(15, frmGrafKreditor);
//    end;
//
//    try
//      ValueArray := TSmallIntArray.Create(0,0);
//      if dsPlanKreditor.GetValueArray(Col_indx,Row_indx,ValueArray) then begin
//
////        Ind := ValueArray.Items[0];
//        Ind := ValueArray.Items[2];
//        ValueArray.Free;
//
//        if Ind<0 then
//          Ind := dsPlanKreditor.GetValue(0);
//
//        if Ind<0 then
//          Exit;
//
//
////        Partner := dsPlanKreditor.GetMemberAsVariant(1,Ind{4});
//        Partner := dsPlanKreditor.GetMemberAsVariant(2,Ind{4});
//        P_od_id := SifraIzNazivaPartner(Partner);
//        P_do_id := P_od_id;
//        frmGrafKreditor.VidnaKapaciteta := false;
//        frmGrafKreditor.Od_Partner := P_od_id;
//        frmGrafKreditor.Do_Partner := P_do_id;
//        frmGrafKreditor.NazivPartner := Partner;
//        frmGrafKreditor.ShowModal;
//      end;
//    except
//    end;
//  finally
//    frmGrafKreditor.Free;
//    frmGrafKreditor:=Nil;
//  end;
end;

procedure TfrmPlahtaKreditor.edDatumOdExit(Sender: TObject);
begin
  DatumOd := edDatumOd.Date;
end;

procedure TfrmPlahtaKreditor.edDatumDoExit(Sender: TObject);
begin
  DatumDo := edDatumDo.Date;
end;

procedure TfrmPlahtaKreditor.cbObratChange(Sender: TObject);
begin
  Obrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
end;

procedure TfrmPlahtaKreditor.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPlahtaKreditor.edOdKredKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  OdKreditor := SifK;
                  edOdKred.Text := IntToStr(SifK);
                  NazivOdKred.Text := NazK;
                end;
    VK_BACK   : begin
                  OdKreditor := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end;
end;

procedure TfrmPlahtaKreditor.edDoKredKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  DoKreditor := SifK;
                  edDoKred.Text := IntToStr(SifK);
                  NazivDoKred.Text := NazK;
                end;
    VK_BACK   : begin
                  DoKreditor := 0;
                  edDoKred.Text := '';
                  NazivDoKred.Text := '';
                end;
  end;
end;

procedure TfrmPlahtaKreditor.cbObratExit(Sender: TObject);
begin
  if MSSql then begin
    try
      dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                  'where inverti.prostor_id=0 '+
                   ' and inverti.OBRAT_ID = '+IntToStr(Obrat)+
                   ' and inverti.datum >= '+FormatSQLDate(DatumOd)+
                   ' and inverti.datum <= '+FormatSQLDate(DatumDo), 'dbRecepc');
      if not dmSQL.Prazno then
        TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
    except
    end;
  end;
end;

procedure TfrmPlahtaKreditor.cxDBPivotGrid1CustomDrawCell(
  Sender: TcxCustomPivotGrid; ACanvas: TcxCanvas;
  AViewInfo: TcxPivotGridDataCellViewInfo; var FDone: Boolean);
begin
  if (not AViewInfo.Selected) then begin
    if (Pos('Total',AViewInfo.Column.GetDisplayText) = 0) AND
       (Pos('Total',AViewInfo.Row.GetDisplayText) = 0) then begin
     // 7 – Sobota, 1 - Nedelja
      if (DayOfWeek(StrToDateTime(AViewInfo.Column.GetDisplayText)) in [1,7]) then begin
        ACanvas.Font.Style := [fsBold]; // Brush.Color := clInfoBk;
      end;

      if Trim(AViewInfo.Row.GetDisplayText) = 'P' then
        ACanvas.Brush.Color := clYellow
      else if Trim(AViewInfo.Row.GetDisplayText) = 'A' then
        ACanvas.Brush.Color := $007979FF
      else if Trim(AViewInfo.Row.GetDisplayText) = 'Z' then
        ACanvas.Brush.Color := clSkyBlue
      else if Trim(AViewInfo.Row.GetDisplayText) = 'n' then
        ACanvas.Brush.Color := clMoneyGreen;

    end;
    {else if AViewInfo.IsTotal AND (not AViewInfo.IsGrandTotal) then begin
      if (Pos('(REC)',AViewInfo.Row.GetDisplayText) <> 0) then
        ACanvas.Brush.Color := clMoneyGreen
      else
        ACanvas.Brush.Color := clSkyBlue;
    end;}
  end;


end;

procedure TfrmPlahtaKreditor.cxDBPivotGrid1CustomDrawColumnHeader(
  Sender: TcxCustomPivotGrid; ACanvas: TcxCanvas;
  AViewInfo: TcxPivotGridHeaderCellViewInfo; var FDone: Boolean);
var
  Datum : TDateTime;
  FBounds: TRect;
begin
  if (Pos('Total',AViewInfo.DisplayText) = 0) AND
     (Pos('Total',AViewInfo.DisplayText) = 0) then begin
    if (DayOfWeek(StrToDateTime(AViewInfo.DisplayText)) in [1,7]) then begin
      ACanvas.Font.Style := [fsBold]; // Brush.Color := clInfoBk;
      ACanvas.Brush.Color := $00C4FFFF; //clInfoBk;
    end;
  end;
(*  FBounds := AViewInfo.Bounds;
  ACanvas.FillRect(FBounds);
//  InflateRect(FBounds, -8, -8);
//  OffsetRect(FBounds, -4, -4);

  Datum := StrToDateTime(AViewInfo.DisplayText);
  if DayOfWeek(Datum) in [1,7] then begin
    ACanvas.Brush.Color := clInfoBk;
    //ACanvas.TextExtent('ddd');
    ACanvas.DrawTexT(formatdatetime('ddd dd.mm',Datum),FBounds, cxWordBreak or cxShowEndEllipsis);
    FDone := True;
  end; *)
end;

procedure TfrmPlahtaKreditor.cxDBPivotGrid1DblClick(Sender: TObject);
var
  AColumn, ARow : TcxPivotGridViewDataItem;
  AFieldNameC,AFieldNameR, AValue, AValueH: string;
begin
//  if cxDBPivotGrid1.HitTest.HitAtDataCell then
//  begin
//    AColumn := TcxPivotGridDataCellViewInfo(cxDBPivotGrid1.HitTest.HitObject).Column;
//    ARow    := TcxPivotGridDataCellViewInfo(cxDBPivotGrid1.HitTest.HitObject).Row;
//    AFieldNameC := TcxDBPivotGridField(AColumn.Field).DataBinding.FieldName;
//    AFieldNameR := TcxDBPivotGridField(ARow.Field).DataBinding.FieldName;
//    AValue := VarToStr(TcxPivotGridDataCellViewInfo(cxDBPivotGrid1.HitTest.HitObject).Value);
//    AValueH := TcxPivotGridHeaderCellViewInfo(cxDBPivotGrid1.HitTest.HitObject).DisplayText;
//    Caption := AFieldNameC + ' / ' + AValue;
//  end;
//
//
//
//   if cxDBPivotGrid1.HitTest.HitAtGroupHeader then
//   begin
//      AValueH := TcxPivotGridHeaderCellViewInfo(cxDBPivotGrid1.HitTest.HitObject).DisplayText;
////      AColumn := TcxPivotGridHeaderCellViewInfoAccess(cxDBPivotGrid1.HitTest.HitObject).Data as TcxPivotGridViewDataItem;
//      //AFieldName := TcxDBPivotGridField(AColumn.Field).DataBinding.FieldName;
////      Caption := AFieldName + ' / ' + AValue;
//
//
//    AColumn := TcxPivotGridDataCellViewInfo(cxDBPivotGrid1.HitTest.HitObject).Column;
////    AValue := VarToStr(TcxPivotGridDataCellViewInfo(cxDBPivotGrid1.HitTest.HitObject).Value);
//    //Caption := AFieldName + ' / ' + AValue;
//
//   end;
//
end;

procedure TfrmPlahtaKreditor.cxDBPivotGrid1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  ACol, ARow : Integer;
begin
//  if Button = mbRight then begin
//   // cxDBPivotGrid1. MouseDownPos  //MouseToCell(X,Y, ACol, ARow);
//  end;
//
end;

procedure TfrmPlahtaKreditor.btnTiskajClick(Sender: TObject);
begin
//  try
//    if frmPrintPlahtaKreditor = nil then begin
//      frmPrintPlahtaKreditor:=TfrmPrintPlahtaKreditor.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPrintPlahtaKreditor');
//      Prevedi_formo(15, frmPrintPlahtaKreditor);
//    end;
//
//    frmPrintPlahtaKreditor.IzpisiPlahtoKreditor(0);
//  finally
//    frmPrintPlahtaKreditor.Free;
//    frmPrintPlahtaKreditor:=Nil;
//  end;
end;

procedure TfrmPlahtaKreditor.BitBtn2Click(Sender: TObject);
begin
//  try
//    if frmPrintPlahtaKreditor = nil then begin
//      frmPrintPlahtaKreditor:=TfrmPrintPlahtaKreditor.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPrintPlahtaKreditor');
//      Prevedi_formo(15, frmPrintPlahtaKreditor);
//    end;
//
//    frmPrintPlahtaKreditor.IzpisiPlahtoKreditor(1);
//  finally
//    frmPrintPlahtaKreditor.Free;
//    frmPrintPlahtaKreditor:=Nil;
//  end;
end;

procedure TfrmPlahtaKreditor.cxDBPivotGrid1Enter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPlahtaKreditor.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  sqlPlanKreditor.Close;
end;

end.
