unit FormGibanjeZased;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Mask, 
  Wwdbigrd, Wwdbgrid, Db, Wwdatsrc, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmGibanjeZased = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TButton;
    Label4: TLabel;
    EditDatumOd: TMaskEdit;
    Label5: TLabel;
    EditDatumDo: TMaskEdit;
    grdGibanje: TwwDBGrid;
    dsGibZased: TwwDataSource;
    sqlGibZased: TFDQuery;
    sqlGibZasedDATUM: TDateTimeField;
    sqlGibZasedDRZAVA_ID: TFloatField;
    sqlGibZasedOZNAKA: TStringField;
    sqlGibZasedTIP_PROSTOR_ID: TFloatField;
    sqlGibZasedNAZIVTIPPROST: TStringField;
    sqlGibZasedTIP_GOST_ID: TFloatField;
    sqlGibZasedNAZIVTIPGOST: TStringField;
    sqlGibZasedTIP_PROGRAM_ID: TFloatField;
    sqlGibZasedNAZIVTIPPROG: TStringField;
    sqlGibZasedS_SOB: TFloatField;
    sqlGibZasedP_SOB: TFloatField;
    sqlGibZasedO_SOB: TFloatField;
    sqlGibZasedS_OSEB: TFloatField;
    sqlGibZasedP_OSEB: TFloatField;
    sqlGibZasedO_OSEB: TFloatField;
    sqlGibZasedOstane_sob: TIntegerField;
    sqlGibZasedNovo_sob: TIntegerField;
    sqlGibZasedOstane_oseb: TIntegerField;
    sqlGibZasedNovo_oseb: TIntegerField;
    sqlGib_osn: TFDQuery;
    Label7: TLabel;
    rgOblika: TRadioGroup;
    pnlSkupaj: TPanel;
    Label3: TLabel;
    SkupGostov: TEdit;
    Label6: TLabel;
    rgPrikazK_N: TRadioGroup;
    Label8: TLabel;
    SkupSob: TEdit;
    sqlGibZasedZAK_SOB: TFloatField;
    sqlGibZasedZAK_OSEB: TFloatField;
    Panel1: TPanel;
    cbPonudbe: TCheckBox;
    cbNepotrjene: TCheckBox;
    cbZakup: TCheckBox;
    Label9: TLabel;
    cbObrat: TComboBox;
    sqlGibZasedKAP_SOB: TFloatField;
    sqlGibZasedKAP_OSEB: TFloatField;
    sqlGibZasedProc_sob: TFloatField;
    sqlGibZasedProc_oseb: TFloatField;
    Skup_ProstoSob: TEdit;
    Skup_ProstoOseb: TEdit;
    BitBtn1: TButton;
    cbSum: TCheckBox;
    sqlGibZasedKATEGORIJA_ID: TFloatField;
    sqlGibZasedNAZIVKATEGOR: TStringField;
    sqlGibZasedPROM: TFloatField;
    Label10: TLabel;
    SkupPromet: TEdit;
    cbPromet: TCheckBox;
    SkupS_prih: TEdit;
    SkupG_prih: TEdit;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    sqlGibZasedTIP_PK_ID: TFloatField;
    sqlGibZasedNAZIVPRODKANAL: TStringField;
    sqlGibZasedREGIJA: TStringField;
    edSif: TEdit;
    edNaziv: TEdit;
    Label16: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label17: TLabel;
    Label18: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    sqlGibZasedProsto_sob: TIntegerField;
    sqlGibZasedProsto_oseb: TIntegerField;
    Label19: TLabel;
    Skup_ProcSob: TEdit;
    Label20: TLabel;
    Skup_ProcOseb: TEdit;
    sqlGibZasedALL_SOB: TFloatField;
    sqlGibZasedALL_OSEB: TFloatField;
    sqlGibZasedALL_ZAK_SOB: TFloatField;
    sqlGibZasedALL_ZAK_OSEB: TFloatField;
    sqlGibZasedZAK_POLNI: TFloatField;
    pnlNaslov: TPanel;
    cbVsiVezaniObrati: TCheckBox;
    lblVezaniObrati: TLabel;
    cbInfo: TCheckBox;
    sqlKuhinja: TFDQuery;
    sqlGibZasedZAJTRKI: TFloatField;
    sqlGibZasedKOSILA: TFloatField;
    sqlGibZasedVECERJE: TFloatField;
    cbKuhinja: TCheckBox;
    cbPrtljaga: TCheckBox;
    sqlGibZasedO_PRTLJAGA: TFloatField;
    sqlGibZasedP_PRTLJAGA: TFloatField;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdGibanjeEnter(Sender: TObject);
    procedure sqlGibZasedCalcFields(DataSet: TDataSet);
    procedure grdGibanjeCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure cbZakupClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure edSifKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rgOblikaClick(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbVsiVezaniObratiClick(Sender: TObject);
    procedure cbKuhinjaClick(Sender: TObject);
  private
    { Private declarations }
    TipProstora : LongInt;
    OdKreditor,DoKreditor : LongInt;
    SysDatum : string;
    InitForm : boolean;
  public
    { Public declarations }
    IzbraniObrat,OmejiSif : Integer;
    procedure ObdelajGibanjeZasedenosti; overload;
    procedure ObdelajGibanjeZasedenosti(pShowModal: Boolean); overload;
  end;

var
  frmGibanjeZased: TfrmGibanjeZased;
  Operator : string;

implementation

uses
  DataListe, OdjavaGlob, UnitKonvertSQL, FormQR_GibanjeZased, DataSQL, 
  Global_params, AppGlob, AsciiStandard, UnitPrevod, UnitListeREC, StrFunc, 
  DataKronologija, FormStylesRcp;

{$R *.DFM}

procedure TfrmGibanjeZased.ObdelajGibanjeZasedenosti;
begin
  ObdelajGibanjeZasedenosti(True);
end;

procedure TfrmGibanjeZased.ObdelajGibanjeZasedenosti(pShowModal: Boolean);

  procedure InitOdDoKreditor;
  begin
    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';
  end;

begin
  with dmListe do begin

    InitForm := true;

    if EuroAktiven_prm then { euro - teèajnica }
      Operator := '/'
    else
      Operator := '*';


    with cbObrat do begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
      IzbraniObrat := TekociObrat;
    end;

    cbObrat.Enabled := VecObratov_prm;
    if not cbObrat.Enabled then
      cbObrat.Style := csSimple;

    cbVsiVezaniObrati.Visible := VezaniObrati_prm;
    lblVezaniObrati.Visible := VezaniObrati_prm;
    cbVsiVezaniObratiClick(Self);

    DatumOd := Date;
    if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='PALACE') then
      DatumDo := Date + 31
    else
      DatumDo := Date + 10;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    Label18.Visible := Recepcija_prm = 'HIT';
    edDoKred.Visible := Recepcija_prm = 'HIT';
    NazivDoKred.Visible := Recepcija_prm = 'HIT';

    InitOdDoKreditor;

    if ObdelajZakup_prm AND (not MSSql) then begin
      cbZakup.Visible := true;
      cbZakup.Checked := false;   //(Recepcija_prm = 'OLIMJE') OR (Recepcija_prm = 'CATEZ');
    end
    else begin
      cbZakup.Visible := false;
      cbZakup.Checked := false;
    end;

    if (Recepcija_prm = 'BLED_GHT') OR (Recepcija_prm = 'ADRIA') then
      cbPonudbe.Checked := true;

    cbInfo.Visible := Recepcija_prm = 'ADRIA';
    if Recepcija_prm = 'ADRIA' then begin
      cbInfo.Caption := 'Izloèi ' + NazivStatusRez('I');
    end;



    if GibanjePromet_prm AND (Recepcija_prm<>'KRKA_ZDR') then
      cbPromet.Checked := true
    else
      cbPromet.Checked := false;

    cbKuhinja.Visible := Recepcija_prm = 'BLED_GHT';
    cbKuhinja.Checked := false;

    cbPrtljaga.Visible := Recepcija_prm = 'BLED_GHT';
    cbPrtljaga.Checked := false;


    rgOblika.ItemIndex := 0;
//    rgOblika.Width := 770; //681;
//    rgOblika.Columns := 8;


    OmejiSif := 0;
    edSif.Text := '';
    edNaziv.Text := '';
    edSif.Visible := false;
    edNaziv.Visible := false;


    TipProstora := 1;
    try
      dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                  'where inverti.prostor_id=0 '+
                   ' and inverti.OBRAT_ID = '+IntToStr(IzbraniObrat)+
                   ' and inverti.datum >= '+FormatSQLDate(DatumOd)+
                   ' and inverti.datum <= '+FormatSQLDate(DatumDo), 'dbRecepc');
      if not dmSQL.Prazno then
        TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
    except
    end;


    rgPrikazK_N.ItemIndex := 0;
    if Recepcija_prm = 'OLIMJE' then begin
//      pnlGlava.Height := 180;
      Label6.Visible := true;
      rgPrikazK_N.Visible := true;
      pnlGlava.Height := 241;
      {cbNepotrjene.Visible := true;}
    end
    else begin
//      pnlGlava.Height := 180-24;
      Label6.Visible := false;
      rgPrikazK_N.Visible := false;
      pnlGlava.Height := 241 - rgPrikazK_N.Height;
      {cbNepotrjene.Visible := false;}
    end;

    InitForm := false;
    PostaviPregled(Self);

//   if not btnCancel.Enabled then
//     Show
//   else
     if pShowModal
      then ShowModal
      else Show;

    sqlGibZased.Close;
  end;
end;


function Stavek_Tecaj : string;
begin
  Result := KonvertSQL.Prevedi_SQL(
     '(SELECT TECAJ.VALUTA_ID, '+
             'decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE, '+
     	            '2,TECAJ.NAK_TEC_CEK, '+
     		    '3,TECAJ.SRE_TEC, '+
     		    '4,TECAJ.PRO_TEC_EFE, '+
     		    'TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj '+
      'FROM TECAJ, TECAJNICA '+
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND '+
            'TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECAJNICA '+
                                    'WHERE DAT_VELJ_OD <= :Danes) '+
     ') T ');
end;

function Stavek_Popust : string;
begin
  if frmGibanjeZased.cbPromet.Checked then
    Result := KonvertSQL.Prevedi_SQL(
          ',( select REZERVACIJA_ID, '+
          '         P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popust '+
          '  from ( '+
          '  select REZERVACIJA_ID, '+
          '         sum(decode(POZICIJA,1,ODSTOTEK,0)) as P1, '+
          '         sum(decode(POZICIJA,2,ODSTOTEK,0)) as P2, '+
          '         sum(decode(POZICIJA,3,ODSTOTEK,0)) as P3, '+
          '         sum(decode(POZICIJA,4,ODSTOTEK,0)) as P4 '+
          '  from ( '+
          '  select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, REZERV_POPUSTI.DOLOCILO_ID, '+
          '         REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK, REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POPUSTI.POZICIJA '+
          '  from REZERV_POPUSTI,POPUST '+
          '  where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
          '    and POPUST.VRSTA = ''R'' '+
          '    and POPUST.STATUS = 3 '+
          '  ) '+
          '  group by REZERVACIJA_ID '+
          '  ) '+
          ' ) REZERV_POPUST ')
  else
//    Result := '';
    Result := KonvertSQL.Prevedi_SQL(
          ',( select POG_REZ_ID as REZERVACIJA_ID, ODSTOTEK as POPUST '+
          '     from REZERV_POPUSTI '+
          '    where POG_REZ_ID = 0 '+
          ' ) REZERV_POPUST ');
end;

function Stavek_DnevnaCena : string;
begin
(*  Result := KonvertSQL.Prevedi_SQL(
     '(select R.REZERVACIJA_ID, R.DOLOCILO_ID, '+
             'decode(R.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',R.CENA, R.CENA*nvl(T.TECAJ,1)) as CENA '+
      'from '+
       '(select REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITVE.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID, '+
               'SUM(CENIK_SEST.KOLICINA * CENIK_SESTAV_VR.CENA) / '+
               'DECODE(SUM(DECODE(CENIK_SEST.VRSTA_STORITVE,1,CENIK_SEST.KOLICINA,0)),0,1,SUM(DECODE(CENIK_SEST.VRSTA_STORITVE,1,CENIK_SEST.KOLICINA,0))) as CENA '+
        'from REZERV_STORITVE,CENIK_SEST,CENIK_SESTAV_VR '+
        'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
          'AND REZERV_STORITVE.VALUTA_ID = CENIK_SESTAV_VR.VALUTA_ID '+
          'AND REZERV_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI '+
        'group by REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITVE.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID '+
       ') R, '+
       '(SELECT TECAJ.VALUTA_ID, '+
              'decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE, '+
       	              '2,TECAJ.NAK_TEC_CEK, '+
       		      '3,TECAJ.SRE_TEC, '+
       		      '4,TECAJ.PRO_TEC_EFE, '+
       		      'TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj '+
       'FROM TECAJ, TECAJNICA '+
       'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND '+
             'TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECAJNICA '+
                                     'WHERE DAT_VELJ_OD <= :Danes) '+
       ') T '+
      'WHERE R.VALUTA_ID=T.VALUTA_ID(+) '+
     ') RS ');     *)

  Result := '(select 0.0 as REZERVACIJA_ID, 0.0 as DOLOCILO_ID, 0.0 as CENA  from AUTOINC_RAC) RS';

(*
  Result :=
    '(select R.REZERVACIJA_ID, R.DOLOCILO_ID, '+
            'CASE R.VALUTA_ID WHEN '+IntToStr(VodilnaValuta_prm)+' THEN R.CENA ELSE R.CENA'+Operator+'ISNULL(T.TECAJ,1) END  as CENA '+
     'from '+
       '(select REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITVE.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID, '+
               'SUM(CENIK_SEST.KOLICINA * CENIK_SESTAV_VR.CENA) / '+
               'CASE SUM(CASE CENIK_SEST.VRSTA_STORITVE WHEN 1  THEN CENIK_SEST.KOLICINA  ELSE 0 END ) '+
               'WHEN 0 '+
               'THEN 1 '+
               'ELSE SUM(CASE CENIK_SEST.VRSTA_STORITVE WHEN 1  THEN CENIK_SEST.KOLICINA  ELSE 0 END ) '+
               'END  as CENA '+
        'from REZERV_STORITVE ,CENIK_SEST, CENIK_SESTAV_VR '+
        'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
         ' AND REZERV_STORITVE.VALUTA_ID = CENIK_SESTAV_VR.VALUTA_ID '+
         ' AND REZERV_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI '+
        'group by REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITVE.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID '+
       ') R, '+
       '(SELECT TECAJ.VALUTA_ID, CASE :Tec_prm '+
                               ' WHEN 1 THEN TECAJ.NAK_TEC_EFE '+
                               ' WHEN 2 THEN TECAJ.NAK_TEC_CEK '+
                               ' WHEN 3 THEN TECAJ.SRE_TEC '+
                               ' WHEN 4 THEN TECAJ.PRO_TEC_EFE '+
                               ' ELSE  TECAJ.PRO_TEC_CEK END  / TECAJ.EM as Tecaj '+
        'FROM TECAJ, TECAJNICA '+
        'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID '+
         ' AND TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) '+
                                       ' FROM TECAJNICA WHERE DAT_VELJ_OD <= :Danes) '+
        ') T '+
     ' WHERE R.VALUTA_ID=T.VALUTA_ID '+
     ') RS';   *)
end;

function Stavek_Rezerv_dolocila : string;
begin
  if frmGibanjeZased.cbPromet.Checked then begin

    if MsSQL then
      Result :=
      '(SELECT REZERV_DOLOCILA.REZERVACIJA_ID, '+
              'REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.STATUS, isnull(REZERV_DOLOCILA.PARTNER_ID,0) as PARTNER_ID, '+
              'REZERV_DOLOCILA.DRZAVA_ID, REZERV_DOLOCILA.VRSTA_PROSTORA, REZERV_DOLOCILA.TIP_PROSTORA, '+
              'REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PROGRAM_ID, REZERV_DOLOCILA.TIP_PK_ID, '+
              'REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, '+
              'REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB,REZERV_DOLOCILA.KOLIKO_OTROK, '+
              'RS.CENA, '+
              '(CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(RS.CENA,'+IntToStr(DefCenaRez_prm)+') ) - '+
              '(CASE Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(RS.CENA,'+IntToStr(DefCenaRez_prm)+') * 0.5 ) as VREDNOST '+
       'FROM REZERV_DOLOCILA LEFT OUTER JOIN '+
          '(select R.REZERVACIJA_ID, R.DOLOCILO_ID, '+
                  'CASE R.VALUTA_ID WHEN '+IntToStr(VodilnaValuta_prm)+' THEN R.CENA ELSE R.CENA'+Operator+'ISNULL(T.TECAJ,1) END  as CENA '+
           'from '+
             '(select REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITVE.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID, '+
                     'SUM((CENIK_SEST.KOLICINA * CENIK_SESTAV_VR.CENA) * (100 - IsNull(REZERV_STORITVE.AG_POPUST_ODS,0)) / 100) / '+
                     'CASE SUM(CASE CENIK_SEST.VRSTA_STORITVE WHEN 1  THEN CENIK_SEST.KOLICINA  ELSE 0 END ) '+
                     'WHEN 0 '+
                     'THEN 1 '+
                     'ELSE SUM(CASE CENIK_SEST.VRSTA_STORITVE WHEN 1  THEN CENIK_SEST.KOLICINA  ELSE 0 END ) '+
                     'END  as CENA '+
              'from REZERV_STORITVE ,CENIK_SEST, CENIK_SESTAV_VR '+
              'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
               ' AND REZERV_STORITVE.VALUTA_ID = CENIK_SESTAV_VR.VALUTA_ID '+
               ' AND REZERV_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI '+
               ' AND CENIK_SEST.VRSTA_STORITVE < 5 '+
               ' AND REZERV_STORITVE.VRSTA_STORITVE = 3 '+
              'group by REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITVE.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID '+
             ') R, '+
             '(SELECT TECAJ.VALUTA_ID, CASE :Tec_prm '+
                                     ' WHEN 1 THEN TECAJ.NAK_TEC_EFE '+
                                     ' WHEN 2 THEN TECAJ.NAK_TEC_CEK '+
                                     ' WHEN 3 THEN TECAJ.SRE_TEC '+
                                     ' WHEN 4 THEN TECAJ.PRO_TEC_EFE '+
                                     ' ELSE  TECAJ.PRO_TEC_CEK END  / TECAJ.EM as Tecaj '+
              'FROM TECAJ, TECAJNICA '+
              'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID '+
               ' AND TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) '+
                                             ' FROM TECAJNICA WHERE DAT_VELJ_OD <= :Danes) '+
              ') T '+
           ' WHERE R.VALUTA_ID=T.VALUTA_ID '+
           ') RS'+
         ' ON REZERV_DOLOCILA.REZERVACIJA_ID=RS.REZERVACIJA_ID AND REZERV_DOLOCILA.DOLOCILO_ID=RS.DOLOCILO_ID '+
       ' WHERE IsNull(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 '+
       ' ) REZERV_DOLOCILA '

    else if RezOtrokPopust_prm then
      Result :=
      '(SELECT REZERV_DOLOCILA.REZERVACIJA_ID, '+
              'REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.STATUS, nvl(REZERV_DOLOCILA.PARTNER_ID,0) as PARTNER_ID, '+
              'REZERV_DOLOCILA.DRZAVA_ID, REZERV_DOLOCILA.VRSTA_PROSTORA, REZERV_DOLOCILA.TIP_PROSTORA, '+
              'REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PROGRAM_ID, REZERV_DOLOCILA.TIP_PK_ID, '+
              'REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, '+
              'REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB,REZERV_DOLOCILA.KOLIKO_OTROK, '+
              'RS.CENA, '+
              '( decode(RS.CENA_NA_SOBO, 1, decode(REZERV_DOLOCILA.KORISTI_OSEB,0, RS.CENA * REZERV_DOLOCILA.KOLIKO_SOB, 0), '+
              '(RS.CENA * decode(Sign((REZERV_DOLOCILA.KOLIKO_OSEB-nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)-nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0)-nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0))-REZERV_DOLOCILA.KORISTI_OSEB), '+
              '        1, (REZERV_DOLOCILA.KOLIKO_OSEB-nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)-nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0)-nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0))-REZERV_DOLOCILA.KORISTI_OSEB, '+
              '        0) '+
              ' ) + '+
              '(RS.CENA * decode(Sign(nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)-REZERV_DOLOCILA.KORISTI_OSEB),1,nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)-REZERV_DOLOCILA.KORISTI_OSEB, 0)     * (100 - nvl(REZERV_DOLOCILA.POPUST_PROC,0)) / 100) + '+
              '(RS.CENA * decode(Sign(nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0)-REZERV_DOLOCILA.KORISTI_OSEB),1,nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0)-REZERV_DOLOCILA.KORISTI_OSEB, 0) * (100 - nvl(REZERV_DOLOCILA.POPUST_PROC_1,0)) / 100) + '+
              '(RS.CENA * decode(Sign(nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0)-REZERV_DOLOCILA.KORISTI_OSEB),1,nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0)-REZERV_DOLOCILA.KORISTI_OSEB, 0) * (100 - nvl(REZERV_DOLOCILA.POPUST_PROC_2,0)) / 100) '+
              ')) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
              ' as VREDNOST '+
       'FROM REZERV_DOLOCILA, '+
           '(SELECT R.REZERVACIJA_ID, R.DOLOCILO_ID, R.CENA_NA_SOBO, '+
                   'SUM(DECODE(R.VALUTA_ID, '+IntToStr(VodilnaValuta_prm)+', R.CENA, R.CENA '+Operator+' NVL (T.TECAJ, 1) )) AS CENA '+
            'FROM '+
           '(select REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITVE.DOLOCILO_ID, max(nvl(STORITEV.CENA_NA_SOBO,0)) CENA_NA_SOBO, REZERV_STORITVE.VALUTA_ID, '+
                   'SUM((CENIK_SEST.KOLICINA * CENIK_SESTAV_VR.CENA) * (100 - nvl(REZERV_STORITVE.AG_POPUST_ODS,0)) / 100) / '+
                   'DECODE(SUM(DECODE(CENIK_SEST.VRSTA_STORITVE,1,CENIK_SEST.KOLICINA,0)),0,1,SUM(DECODE(CENIK_SEST.VRSTA_STORITVE,1,CENIK_SEST.KOLICINA,0))) as CENA '+
            'from REZERV_STORITVE,STORITEV,CENIK_SEST,CENIK_SESTAV_VR '+
            'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
              'AND REZERV_STORITVE.VALUTA_ID = CENIK_SESTAV_VR.VALUTA_ID '+
              'AND REZERV_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI '+
              'AND REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
              'AND REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
              'AND CENIK_SEST.VRSTA_STORITVE < 5 '+
              'AND REZERV_STORITVE.VRSTA_STORITVE = 3 '+
            'group by REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITVE.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID '+
           ') R, '+
           '(SELECT TECAJ.VALUTA_ID, '+
                  'decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE, '+
                          '2,TECAJ.NAK_TEC_CEK, '+
                          '3,TECAJ.SRE_TEC, '+
                          '4,TECAJ.PRO_TEC_EFE, '+
                          'TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj '+
           'FROM TECAJ, TECAJNICA '+
           'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND '+
                 'TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECAJNICA '+
                                         'WHERE DAT_VELJ_OD <= :Danes) '+
           ') T '+
          'WHERE R.VALUTA_ID=T.VALUTA_ID(+) '+
         'GROUP BY R.REZERVACIJA_ID, R.DOLOCILO_ID, R.CENA_NA_SOBO) RS, '+
         '( '+
           'select REZERVACIJA_ID, '+
           '       P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popust '+
           'from ( '+
           'select REZERVACIJA_ID, '+
           '       sum(decode(POZICIJA,1,ODSTOTEK,0)) as P1, '+
           '       sum(decode(POZICIJA,2,ODSTOTEK,0)) as P2, '+
           '       sum(decode(POZICIJA,3,ODSTOTEK,0)) as P3, '+
           '       sum(decode(POZICIJA,4,ODSTOTEK,0)) as P4 '+
           'from ( '+
           'select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, REZERV_POPUSTI.DOLOCILO_ID, '+
           '       REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK, REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POPUSTI.POZICIJA '+
           'from REZERV_POPUSTI,POPUST '+
           'where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
           '  and POPUST.VRSTA = ''R'' '+
           '  and POPUST.STATUS = 3 '+
           ') '+
           'group by REZERVACIJA_ID '+
           ') '+
	 ') REZERV_POPUST '+
       ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RS.REZERVACIJA_ID(+) '+
         ' AND REZERV_DOLOCILA.DOLOCILO_ID = RS.DOLOCILO_ID(+) '+
         ' AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) '+
         ' AND nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 '+
         ') REZERV_DOLOCILA '

    else
      Result :=
      '(SELECT REZERV_DOLOCILA.REZERVACIJA_ID, '+
              'REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.STATUS, nvl(REZERV_DOLOCILA.PARTNER_ID,0) as PARTNER_ID, '+
              'REZERV_DOLOCILA.DRZAVA_ID, REZERV_DOLOCILA.VRSTA_PROSTORA, REZERV_DOLOCILA.TIP_PROSTORA, '+
              'REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PROGRAM_ID, REZERV_DOLOCILA.TIP_PK_ID, '+
              'REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, '+
              'REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB,REZERV_DOLOCILA.KOLIKO_OTROK, '+
              'RS.CENA, '+
              '( decode(RS.CENA_NA_SOBO, 1, decode(REZERV_DOLOCILA.KORISTI_OSEB,0, RS.CENA * REZERV_DOLOCILA.KOLIKO_SOB, 0), '+
              '(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) '+
              '        * nvl(RS.CENA,'+IntToStr(DefCenaRez_prm)+')) - '+
	      '(decode(Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) '+
              '        * nvl(RS.CENA,'+IntToStr(DefCenaRez_prm)+') * 0.5) '+
              ')) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
              ' as VREDNOST '+
       'FROM REZERV_DOLOCILA, '+
           '(SELECT R.REZERVACIJA_ID, R.DOLOCILO_ID, R.CENA_NA_SOBO, '+
                   'SUM(DECODE(R.VALUTA_ID, '+IntToStr(VodilnaValuta_prm)+', R.CENA, R.CENA '+Operator+' NVL (T.TECAJ, 1) )) AS CENA '+
            'FROM '+
           '(select REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITVE.DOLOCILO_ID, max(nvl(STORITEV.CENA_NA_SOBO,0)) CENA_NA_SOBO, REZERV_STORITVE.VALUTA_ID, '+
                   'SUM((CENIK_SEST.KOLICINA * CENIK_SESTAV_VR.CENA) * (100 - nvl(REZERV_STORITVE.AG_POPUST_ODS,0)) / 100) / '+
                   'DECODE(SUM(DECODE(CENIK_SEST.VRSTA_STORITVE,1,CENIK_SEST.KOLICINA,0)),0,1,SUM(DECODE(CENIK_SEST.VRSTA_STORITVE,1,CENIK_SEST.KOLICINA,0))) as CENA '+
            'from REZERV_STORITVE,STORITEV,CENIK_SEST,CENIK_SESTAV_VR '+
            'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
              'AND REZERV_STORITVE.VALUTA_ID = CENIK_SESTAV_VR.VALUTA_ID '+
              'AND REZERV_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI '+
              'AND REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
              'AND REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
              'AND CENIK_SEST.VRSTA_STORITVE < 5 '+
              'AND REZERV_STORITVE.VRSTA_STORITVE = 3 '+
            'group by REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITVE.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID '+
           ') R, '+
           '(SELECT TECAJ.VALUTA_ID, '+
                  'decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE, '+
                          '2,TECAJ.NAK_TEC_CEK, '+
                          '3,TECAJ.SRE_TEC, '+
                          '4,TECAJ.PRO_TEC_EFE, '+
                          'TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj '+
           'FROM TECAJ, TECAJNICA '+
           'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND '+
                 'TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECAJNICA '+
                                         'WHERE DAT_VELJ_OD <= :Danes) '+
           ') T '+
          'WHERE R.VALUTA_ID=T.VALUTA_ID(+) '+
         'GROUP BY R.REZERVACIJA_ID, R.DOLOCILO_ID, R.CENA_NA_SOBO) RS, '+
         '( '+
           'select REZERVACIJA_ID, '+
           '       P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popust '+
           'from ( '+
           'select REZERVACIJA_ID, '+
           '       sum(decode(POZICIJA,1,ODSTOTEK,0)) as P1, '+
           '       sum(decode(POZICIJA,2,ODSTOTEK,0)) as P2, '+
           '       sum(decode(POZICIJA,3,ODSTOTEK,0)) as P3, '+
           '       sum(decode(POZICIJA,4,ODSTOTEK,0)) as P4 '+
           'from ( '+
           'select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, REZERV_POPUSTI.DOLOCILO_ID, '+
           '       REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK, REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POPUSTI.POZICIJA '+
           'from REZERV_POPUSTI,POPUST '+
           'where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
           '  and POPUST.VRSTA = ''R'' '+
           '  and POPUST.STATUS = 3 '+
           ') '+
           'group by REZERVACIJA_ID '+
           ') '+
	 ') REZERV_POPUST '+
       ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RS.REZERVACIJA_ID(+) '+
         ' AND REZERV_DOLOCILA.DOLOCILO_ID = RS.DOLOCILO_ID(+) '+
         ' AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) '+
         ' AND nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 '+
         ') REZERV_DOLOCILA '
        { ' AND REZERV_DOLOCILA.DOLOCILO_ID = RS.DOLOCILO_ID(+) '+
         ' AND nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' '+
         ' AND REZERV_DOLOCILA.DATUM_KON >= :DatOd '+
         ' AND REZERV_DOLOCILA.DATUM_ZAC <= :DatDo '+
         ' AND REZERV_DOLOCILA.DATUM_ZAC >= :Danes '+
         ' AND REZERV_DOLOCILA.OBRAT_ID = :Obrat ) REZERV_DOLOCILA ';}

  end
  else begin
    if MsSQL then
      Result :=
      '(SELECT REZERV_DOLOCILA.REZERVACIJA_ID, '+
              'REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.STATUS, isnull(REZERV_DOLOCILA.PARTNER_ID,0) as PARTNER_ID, '+
              'REZERV_DOLOCILA.DRZAVA_ID, REZERV_DOLOCILA.VRSTA_PROSTORA, REZERV_DOLOCILA.TIP_PROSTORA, '+
              'REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PROGRAM_ID, REZERV_DOLOCILA.TIP_PK_ID, '+
              'REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, '+
              'REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB,REZERV_DOLOCILA.KOLIKO_OTROK, '+
              '0.0 as CENA, 0.0 as VREDNOST '+
       'FROM REZERV_DOLOCILA WHERE IsNull(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 ) REZERV_DOLOCILA '
    else
      Result :=
      '(SELECT REZERV_DOLOCILA.REZERVACIJA_ID, '+
              'REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.STATUS, nvl(REZERV_DOLOCILA.PARTNER_ID,0) as PARTNER_ID, '+
              'REZERV_DOLOCILA.DRZAVA_ID, REZERV_DOLOCILA.VRSTA_PROSTORA, REZERV_DOLOCILA.TIP_PROSTORA, '+
              'REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PROGRAM_ID, REZERV_DOLOCILA.TIP_PK_ID, '+
              'REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, '+
              'REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB,REZERV_DOLOCILA.KOLIKO_OTROK, '+
              '0.0 as CENA, 0.0 as VREDNOST '+
       'FROM REZERV_DOLOCILA WHERE nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 ) REZERV_DOLOCILA ';
  end;
end;

function Stavek_Status_Rezervacij : string;
var
  Status : string;
begin
  if Recepcija_prm = 'ADRIA' then begin
    Result := '';
    Status := '';
    if frmGibanjeZased.cbPonudbe.Checked then
      Status := 'U'+''','''+'V'+''','''+'W'+''','''+'X'+''','''+'L'+''','''+'Y';

    if frmGibanjeZased.cbNepotrjene.Checked then begin
      if Status <> '' then
        Status := Status + ''',''';
      Status := Status + 'N'+''','''+'T'+''','''+'O';
    end;

    if frmGibanjeZased.cbInfo.Checked then begin
      if Status <> '' then
        Status := Status + ''',''';
      Status := Status + 'I';
    end;

    if Status <> '' then
      Result := 'REZERVACIJA.STATUS NOT IN ('''+Status+''') AND ';

  end
  else begin
    if frmGibanjeZased.cbNepotrjene.Checked then begin
      if Recepcija_prm='LARIX' then
        Result := 'REZERVACIJA.STATUS NOT IN ('''+'U'+''','''+'I'+''','''+'N'+''','''+'O'+''') AND '
      else
        Result := 'REZERVACIJA.STATUS NOT IN ('''+'U'+''','''+'I'+''','''+'N'+''','''+'T'+''','''+'V'+''','''+'W'+''','''+'X'+''','''+'L'+''','''+'Y'+''') AND ';
    end
    else if frmGibanjeZased.cbPonudbe.Checked then begin
      Result := 'REZERVACIJA.STATUS NOT IN ('''+'U'+''','''+'V'+''','''+'W'+''','''+'X'+''','''+'L'+''','''+'Y'+''') AND ';
    end
    else
      Result := '';
  end;
end;

function Stavek_Sin_OLIMJE : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(INVERTI.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(INVERTI.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          ':NicEna = (select count(distinct PROSTOR_ID) from ZAKUP where OBRAT_ID = :Obrat '+
                                                             ' and PROSTOR_ID=PREMESTITEV.PROSTOR_ID '+
                                                             ' and DATUM_OD < :DatDo '+
                                                             ' and DATUM_DO >= :DatOd) AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM '+
    'union all '+
    'select INVERTI.DATUM,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from INVERTI,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
          'AND 0 = :NicEna '+
    'group by INVERTI.DATUM';
end;

function Stavek_Drz_OLIMJE : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(INVERTI.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(INVERTI.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          ':NicEna = (select count(distinct PROSTOR_ID) from ZAKUP where OBRAT_ID = :Obrat '+
                                                             ' and PROSTOR_ID=PREMESTITEV.PROSTOR_ID '+
                                                             ' and DATUM_OD < :DatDo '+
                                                             ' and DATUM_DO >= :DatOd) AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM,'+
             'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA '+
    'union all '+
    'select INVERTI.DATUM,'+
           'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from INVERTI,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
          'AND 0 = :NicEna '+
    'group by INVERTI.DATUM,'+
             'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA';
end;


function Stavek_Kat_OLIMJE : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKategor,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(INVERTI.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(INVERTI.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          ':NicEna = (select count(distinct PROSTOR_ID) from ZAKUP where OBRAT_ID = :Obrat '+
                                                             ' and PROSTOR_ID=PREMESTITEV.PROSTOR_ID '+
                                                             ' and DATUM_OD < :DatDo '+
                                                             ' and DATUM_DO >= :DatOd) AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM,'+
             'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV '+
    'union all '+
    'select INVERTI.DATUM,'+
           'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKategor,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from INVERTI,REZERVACIJA,DRZAVA,TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
          'AND 0 = :NicEna '+
    'group by INVERTI.DATUM,'+
             'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV ';
end;

function Stavek_Tip_OLIMJE : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(INVERTI.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(INVERTI.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          ':NicEna = (select count(distinct PROSTOR_ID) from ZAKUP where OBRAT_ID = :Obrat '+
                                                             ' and PROSTOR_ID=PREMESTITEV.PROSTOR_ID '+
                                                             ' and DATUM_OD < :DatDo '+
                                                             ' and DATUM_DO >= :DatOd) AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM,'+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV '+
    'union all '+
    'select INVERTI.DATUM,'+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from INVERTI,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
          'AND 0 = :NicEna '+
    'group by INVERTI.DATUM,'+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV';
end;

function Stavek_T_G_OLIMJE : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(INVERTI.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(INVERTI.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          ':NicEna = (select count(distinct PROSTOR_ID) from ZAKUP where OBRAT_ID = :Obrat '+
                                                             ' and PROSTOR_ID=PREMESTITEV.PROSTOR_ID '+
                                                             ' and DATUM_OD < :DatDo '+
                                                             ' and DATUM_DO >= :DatOd) AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM,'+
             'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV '+
    'union all '+
    'select INVERTI.DATUM,'+
           'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from INVERTI,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
          'AND 0 = :NicEna '+
    'group by INVERTI.DATUM,'+
             'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV';
end;

function Stavek_T_P_OLIMJE : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV as NazivTipProg,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(INVERTI.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(INVERTI.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          ':NicEna = (select count(distinct PROSTOR_ID) from ZAKUP where OBRAT_ID = :Obrat '+
                                                             ' and PROSTOR_ID=PREMESTITEV.PROSTOR_ID '+
                                                             ' and DATUM_OD < :DatDo '+
                                                             ' and DATUM_DO >= :DatOd) AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM,'+
             'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV '+
    'union all '+
    'select INVERTI.DATUM,'+
           'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV As NazivTipProg,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from INVERTI,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
          'AND 0 = :NicEna '+
    'group by INVERTI.DATUM,'+
             'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV';
end;

function Stavek_P_K_OLIMJE : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV as NazivProdKanal,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(INVERTI.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(INVERTI.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          ':NicEna = (select count(distinct PROSTOR_ID) from ZAKUP where OBRAT_ID = :Obrat '+
                                                             ' and PROSTOR_ID=PREMESTITEV.PROSTOR_ID '+
                                                             ' and DATUM_OD < :DatDo '+
                                                             ' and DATUM_DO >= :DatOd) AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM,'+
             'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV '+
    'union all '+
    'select INVERTI.DATUM,'+
           'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV as NazivProdKanal,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from INVERTI,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
          'AND 0 = :NicEna '+
    'group by INVERTI.DATUM,'+
             'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV';
end;

function Stavek_Sin_POTRJEN : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, '+
         // novo 03.6.2026
//           'count(distinct case when DATUM.DATUM=Trunc(PRIJAVA.DAT_PRI) and REZERVACIJA.PRTLJAGA=1 then PREMESTITEV.PROSTOR_ID else null end) as P_prtljaga, '+
//           'count(distinct case when DATUM.DATUM=PRIJAVA.DAT_ODH and REZERVACIJA.PRTLJAGA=1 then PREMESTITEV.PROSTOR_ID else null end) as O_prtljaga, ';
           'sum(case when DATUM.DATUM=Trunc(PRIJAVA.DAT_PRI) and REZERVACIJA.PRTLJAGA=1 then 1 else 0 end) as P_prtljaga, '+
           'sum(case when DATUM.DATUM=PRIJAVA.DAT_ODH and REZERVACIJA.PRTLJAGA=1 then 1 else 0 end) as O_prtljaga, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
{!!}  //        'PRIJAVA.SKUPINA_ID=902069 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM '+
    'union all '+
    'select DATUM.DATUM,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
         // novo 03.6.2026
//           'sum(case when DATUM.DATUM=REZERV_DOLOCILA.DATUM_ZAC and REZERVACIJA.PRTLJAGA=1 then '+
//           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
//           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
//           '    else 0 end) as P_prtljaga, '+
//           'sum(case when DATUM.DATUM=REZERV_DOLOCILA.DATUM_KON and REZERVACIJA.PRTLJAGA=1 then '+
//           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
//           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
//           '    else 0 end) as O_prtljaga, '+
           'sum(case when DATUM.DATUM=REZERV_DOLOCILA.DATUM_ZAC and REZERVACIJA.PRTLJAGA=1 then '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) '+
           '    else 0 end) as P_prtljaga, '+
           'sum(case when DATUM.DATUM=REZERV_DOLOCILA.DATUM_KON and REZERVACIJA.PRTLJAGA=1 then '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) '+
           '    else 0 end) as O_prtljaga, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM';
end;

function Stavek_Drz_POTRJEN : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA '+
    'union all '+
    'select DATUM.DATUM,'+
           'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA';
end;

function Stavek_Tip_POTRJEN : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV '+
    'union all '+
    'select DATUM.DATUM,'+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV';
end;

function Stavek_Kat_POTRJEN : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKategor,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV '+
    'union all '+
    'select DATUM.DATUM,'+
           'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKategor,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,REZERVACIJA,DRZAVA,TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV ';
end;

function Stavek_T_G_POTRJEN : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV '+
    'union all '+
    'select DATUM.DATUM,'+
           'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV';
end;

function Stavek_T_P_POTRJEN : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV as NazivTipProg,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV '+
    'union all '+
    'select DATUM.DATUM,'+
           'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV As NazivTipProg,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV';
end;

function Stavek_P_K_POTRJEN : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV as NazivProdKanal,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          'PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV '+
    'union all '+
    'select DATUM.DATUM,'+
           'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV as NazivProdKanal,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,REZERVACIJA,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

  Result := Result + Stavek_Status_Rezervacij;

  Result := Result +
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV';
end;

//  { :NicEna - 0 - ni v zakupu - komerciala
//            - 1 - je v zakupu - najem
//
//   ':NicEna = (select count(distinct PROSTOR_ID) from ZAKUP where OBRAT_ID=:Obrat
//                                                      ' and PROSTOR_ID=PREMESTITEV.PROSTOR_ID
//                                                      ' and DATUM_OD < :DatDo
//                                                      ' and DATUM_DO >= :DatOd) }

function StavekKapaciteta_sin : string;
begin
  Result := '';
  try

{
sum(KAPACITETA -
           ((ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACITETA_L)) +
            (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / KAPACITETA_L)) +
            (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITETA_L)))) AS PROSTO,
                sum((KAPACITETA -
           ((ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACITETA_L)) +
            (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / KAPACITETA_L)) +
            (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITETA_L)))) * KAPACITETA_L) AS PROSTO_L,
             sum(KAPACITETA*KAPACITETA_L - ((ZASEDENO*KAPACITETA_L + (ZASEDENO_M + ZASEDENO_Z)) +
                                            (REZERVIRANO*KAPACITETA_L + (REZERVIRANO_M + REZERVIRANO_Z)) +
                                            (POTRJENO*KAPACITETA_L + (POTRJENO_M + POTRJENO_Z) ))) AS PROSTO_L
  from inverti}
    Result :=
      'select DATUM, sum(KAPACITETA) as KAP_SOB, sum(KAPACITETA*KAPACITETA_L) as KAP_OSEB '#13+
      'from inverti '#13+
      'where PROSTOR_ID=0 '#13+
      '  and DATUM >= :DatOd '#13+
      '  and DATUM <= :DatDo '#13+
      '  and OBRAT_ID = :OBRAT '#13+
      'group by DATUM '#13;
  except
  end;
end;

function StavekKapaciteta_kat : string;
begin
  Result := '';
  try
    Result :=
      'select INVERTI.DATUM, TIP_PROSTOR.KATEGORIJA_ID, '+
             'sum(INVERTI.KAPACITETA) as KAP_SOB, sum(INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) as KAP_OSEB '#13+
      'from INVERTI, TIP_PROSTOR '#13+
      'where INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '#13+
      '  and INVERTI.PROSTOR_ID=0 '#13+
      '  and INVERTI.DATUM >= :DatOd '#13+
      '  and INVERTI.DATUM <= :DatDo '#13+
      '  and INVERTI.OBRAT_ID = :OBRAT '#13+
      'group by INVERTI.DATUM, TIP_PROSTOR.KATEGORIJA_ID '#13;
  except
  end;
end;

function StavekKapaciteta_tip : string;
begin
  Result := '';
  try
    Result :=
      'select DATUM, TIP_PROSTOR_ID, KAPACITETA as KAP_SOB, KAPACITETA*KAPACITETA_L as KAP_OSEB '#13+
      'from inverti '#13+
      'where PROSTOR_ID=0 '#13+
      '  and DATUM >= :DatOd '#13+
      '  and DATUM <= :DatDo '#13+
      '  and OBRAT_ID = :OBRAT '#13;
  except
  end;
end;


function StavekZaZakup_sin : string;
begin
  Result := '';
  try
    if ObdelajZakupBrezChechTP_prm then
      Result :=
        'select DATUM, '#13+   {--TIP_PROSTOR_ID,}
        '       sum(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then ZAKUP_S else 0 end) ZAKUP_S, '+
        '       sum(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then KOLIKO else 0 end) KOLIKO, '+
        '       sum(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then KOLIKO_L else 0 end) KOLIKO_L, '+
        '       sum(KOLIKO_PLUS) KOLIKO_All, sum(KOLIKO_L_PLUS) KOLIKO_L_ALL '+
        'from ( '#13+
        'select ZAK.DATUM,ZAK.PARTNER_ID,  '+//ZAK.TIP_PROSTOR_ID, '#13+
        '       sum(ZAKUP_S) ZAKUP_S, '#13+
        '       sum(KOLIKO_S) KOLIKO, '#13+
        '       sum(KOLIKO_S*2) KOLIKO_L, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO_PLUS, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*2),0) KOLIKO_L_PLUS from ( '#13+
        'select * from ( '#13+
        'select DATUM.DATUM, ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID, '#13+
        '       sum(ZAKUP.STEVILO) AS ZAKUP_S, '#13+
        '       sum(ZAKUP.STEVILO) AS KOLIKO_S '#13+
//        '       sum(case when ZAKUP.OPCIJA<>0 and DATUM.DATUM>=Trunc(SysDate) then Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0) else ZAKUP.STEVILO end) AS ZAKUP_S, '#13+
//        '       sum(case when ZAKUP.OPCIJA<>0 and DATUM.DATUM>=Trunc(SysDate) then Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0) else ZAKUP.STEVILO end) AS KOLIKO_S '#13+
        'from ZAKUP,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
  //           '(ZAKUP.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //      '      ZAKUP.PARTNER_ID >= :OdKred AND '+
  //      '      ZAKUP.PARTNER_ID <= :DoKred AND '+
        '      ZAKUP.DATUM_DO >= :DatOd AND '#13+
        '      ZAKUP.DATUM_OD <= :DatDo AND '#13+
  //      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID,DATUM.DATUM '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select DATUM.DATUM, REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, '#13+
        '       0.0 as ZAKUP_S, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ), '+
        '                                         -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )  '+
        '                                         / (REZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) )) as KOLIKO_S '#13+
//        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
  //           '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
        '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AND '#13+
        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,DATUM.DATUM '#13+
        ' union all '#13+
        'select DATUM.DATUM, PRIJAVA.SKUPINA_ID as PARTNER_ID, PREMESTITEV.TIP_PROSTOR_ID, '#13+
        '       0.0 as ZAKUP_S, '#13+
        '       -count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S '#13+
        'from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_PROSTOR '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
        '      PRIJAVA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=PRIJAVA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) '#13+
//        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) '#13+
        ' and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+) '#13+
        ' and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '#13+
        ' and (   (    PREMESTITEV.STATUS = ''N'' '#13+
        '          and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC) '#13+
        '                      and PREMESTITEV.DAT_KON - 1  )  ) '#13+
        '      or (    PREMESTITEV.STATUS = ''B'' '#13+
        '          and (DATUM.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1 '#13+
        '                      and PREMESTITEV.DAT_KON  )  ) '#13+
        '      or (    PREMESTITEV.STATUS = ''A'' '#13+
        '          and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC) '#13+
        '                     and PREMESTITEV.DAT_KON  )  )  ) '#13+
        ' and PREMESTITEV.DAT_KON >= :DatOd '#13+
        ' and TRUNC(PREMESTITEV.DAT_ZAC) <= :DatDo '#13+
        ' and PREMESTITEV.PRIJAVLJEN IN (''N'', ''D'') '#13+
        ' and PREMESTITEV.VRSTA_PROSTORA = 0 '#13+
        ' and PREMESTITEV.VRSTA_STORITVE = 3 '#13+
        ' and PREMESTITEV.OBRAT_ID = :OBRAT '#13+
        'group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PRIJAVA.SKUPINA_ID, '#13+
        '          PREMESTITEV.TIP_PROSTOR_ID '#13+
        ') ZAK '+//, '#13+
//        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TIP_PROSTOR) TIP '#13+
//        'where  ZAK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID '#13+
        'group by ZAK.DATUM,ZAK.PARTNER_ID) RZ '+ //,ZAK.TIP_PROSTOR_ID) RZ '#13+
        'group by DATUM '#13

(*  iz premestitev !!!!
  select INVERTI.DATUM, PRIJAVA.SKUPINA_ID as PARTNER_ID, PREMESTITEV.TIP_PROSTOR_ID,
         -count(distinct decode(inverti.DATUM - PRIJAVA.DAT_ODH, 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S
        from inverti,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_PROSTOR
       where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = PREMESTITEV.OBRAT_ID AND
              inverti.datum >= :DatOd AND
              inverti.datum <= :DatDo AND
              REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO)
         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)
         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
         and (   (    PREMESTITEV.STATUS = 'N'
                  and (inverti.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                              and PREMESTITEV.DAT_KON - 1  )  )
              or (    PREMESTITEV.STATUS = 'B'
                  and (inverti.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1
                              and PREMESTITEV.DAT_KON  )  )
              or (    PREMESTITEV.STATUS = 'A'
                  and (inverti.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                              and PREMESTITEV.DAT_KON  )  )  )
         and PREMESTITEV.DAT_KON >= :DatOd
         and TRUNC(PREMESTITEV.DAT_ZAC) <= :DatDo
         and PREMESTITEV.PRIJAVLJEN IN ('N', 'D')
         and PREMESTITEV.VRSTA_PROSTORA = 0
         and PREMESTITEV.VRSTA_STORITVE = 3
         and nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred
         and nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred
         and PREMESTITEV.OBRAT_ID between :OBRAT AND :OBRAT
      group by inverti.DATUM, PREMESTITEV.OBRAT_ID, PRIJAVA.SKUPINA_ID,
         PREMESTITEV.TIP_PROSTOR_ID
*)

    else
      Result :=
        'select DATUM, '#13+   {--TIP_PROSTOR_ID,}
        '       sum(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then ZAKUP_S else 0 end) ZAKUP_S, '+
        '       sum(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then KOLIKO else 0 end) KOLIKO, '+
        '       sum(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then KOLIKO_L else 0 end) KOLIKO_L, '+
        '       sum(KOLIKO_PLUS) KOLIKO_All, sum(KOLIKO_L_PLUS) KOLIKO_L_ALL '+
        'from ( '#13+
        'select ZAK.DATUM, ZAK.PARTNER_ID,ZAK.TIP_PROSTOR_ID, '#13+
        '       sum(ZAKUP_S) ZAKUP_S, '#13+
        '       sum(KOLIKO_S) KOLIKO, '#13+
        '       sum(KOLIKO_S*TIP.ST_LEZISC) KOLIKO_L, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO_PLUS, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*TIP.ST_LEZISC),0) KOLIKO_L_PLUS from ( '#13+
        'select * from ( '#13+
        'select DATUM.DATUM, ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID, '#13+
        '       sum(ZAKUP.STEVILO) AS ZAKUP_S, '#13+
        '       sum(ZAKUP.STEVILO) AS KOLIKO_S '#13+
//        '       sum(case when ZAKUP.OPCIJA<>0 and DATUM.DATUM>=Trunc(SysDate) then Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0) else ZAKUP.STEVILO end) AS ZAKUP_S, '#13+
//        '       sum(case when ZAKUP.OPCIJA<>0 and DATUM.DATUM>=Trunc(SysDate) then Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0) else ZAKUP.STEVILO end) AS KOLIKO_S '#13+
        'from ZAKUP,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
  //           '(ZAKUP.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //      '      ZAKUP.PARTNER_ID >= :OdKred AND '+
  //      '      ZAKUP.PARTNER_ID <= :DoKred AND '+
        '      ZAKUP.DATUM_DO >= :DatOd AND '#13+
        '      ZAKUP.DATUM_OD <= :DatDo AND '#13+
  //      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID,DATUM.DATUM '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select DATUM.DATUM, REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, '#13+
        '       0.0 as ZAKUP_S, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ), '+
        '                                         -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )  '+
        '                                         / (REZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) )) as KOLIKO_S '#13+
//        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
  //           '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
        '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AND '#13+
        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA,DATUM.DATUM '#13+
        ' union all '#13+
        'select DATUM.DATUM, PRIJAVA.SKUPINA_ID as PARTNER_ID, PREMESTITEV.TIP_PROSTOR_ID, '#13+
        '       0.0 as ZAKUP_S, '#13+
        '       -count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S '#13+
        'from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_PROSTOR '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
        '      PRIJAVA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=PRIJAVA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) '#13+
//        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) '#13+
        ' and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+) '#13+
        ' and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '#13+
        ' and (   (    PREMESTITEV.STATUS = ''N'' '#13+
        '          and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC) '#13+
        '                      and PREMESTITEV.DAT_KON - 1  )  ) '#13+
        '      or (    PREMESTITEV.STATUS = ''B'' '#13+
        '          and (DATUM.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1 '#13+
        '                      and PREMESTITEV.DAT_KON  )  ) '#13+
        '      or (    PREMESTITEV.STATUS = ''A'' '#13+
        '          and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC) '#13+
        '                     and PREMESTITEV.DAT_KON  )  )  ) '#13+
        ' and PREMESTITEV.DAT_KON >= :DatOd '#13+
        ' and TRUNC(PREMESTITEV.DAT_ZAC) <= :DatDo '#13+
        ' and PREMESTITEV.PRIJAVLJEN IN (''N'', ''D'') '#13+
        ' and PREMESTITEV.VRSTA_PROSTORA = 0 '#13+
        ' and PREMESTITEV.VRSTA_STORITVE = 3 '#13+
        ' and PREMESTITEV.OBRAT_ID = :OBRAT '#13+
        'group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PRIJAVA.SKUPINA_ID, '#13+
        '          PREMESTITEV.TIP_PROSTOR_ID '#13+
        ') ZAK, '#13+
        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TIP_PROSTOR) TIP '#13+
        'where  ZAK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID '#13+
        'group by ZAK.DATUM,ZAK.PARTNER_ID,ZAK.TIP_PROSTOR_ID) RZ '#13+
        'group by DATUM '#13; {--,TIP_PROSTOR_ID}


//      'where ZAS.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+) '#13+
//      'where ZAS.DATUM = ZAK.DATUM(+)
  except
  end;
end;

function StavekZaZakup_drz : string;
begin
  Result := '';
  try
    if ObdelajZakupBrezChechTP_prm then
      Result :=
        'select DATUM, DRZAVA_ID, OZNAKA, '#13+
        'cast('' '' as varchar(30)) as Regija, '#13+
        '       1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '#13+
        '       1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '#13+
        '	      1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '#13+
        '       1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '#13+
        '       1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '#13+
        '       0.0 as S_sob, 0.0 as P_sob, 0.0 as O_sob, '#13+
        '       0.0 as S_oseb, 0.0 as P_oseb, 0.0 as O_oseb, 0.0 as Prom, '#13+
        '       0.0 as All_sob, 0.0 as All_oseb, '+
        '       0.0 as All_Zak_sob, 0.0 as All_Zak_oseb, ' +
        '       sum(KOLIKO) as Zak_sob, sum(KOLIKO_L) as Zak_oseb from ( '#13+
        {'select DATUM, DRZAVA_ID, '#13+
        '       sum(KOLIKO) KOLIKO, sum(KOLIKO_L) KOLIKO_L from ( '#13+}
        'select ZAK.DATUM, '+//ZAK.TIP_PROSTOR_ID,
        '       ZAK.DRZAVA_ID, DRZAVA.OZNAKA, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*2),0) KOLIKO_L from ( '#13+
        'select * from ( '#13+
        'select DATUM.DATUM, ZAKUP.TIP_PROSTOR_ID, PARTNER.DRZAVA_ID, '#13+
        '       sum(Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
        'from ZAKUP,DATUM,PARTNER '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
             '(ZAKUP.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //      '      ZAKUP.PARTNER_ID >= :OdKred AND '+
  //      '      ZAKUP.PARTNER_ID <= :DoKred AND '+
        '      ZAKUP.DATUM_DO >= :DatOd AND '#13+
        '      ZAKUP.DATUM_OD <= :DatDo AND '#13+
  //      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
        '      ZAKUP.PARTNER_ID = PARTNER.PARTNER_ID and '#13+
        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.TIP_PROSTOR_ID,PARTNER.DRZAVA_ID,DATUM.DATUM '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select DATUM.DATUM, REZERV_DOLOCILA.TIP_PROSTORA, REZERV_DOLOCILA.DRZAVA_ID, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
             '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
        '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '#13+
        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.DRZAVA_ID,DATUM.DATUM '#13+
        ') ZAK,DRZAVA '#13+
//        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TIP_PROSTOR) TIP '#13+
        'where  '+//ZAK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID AND '#13+
        '       ZAK.DRZAVA_ID = DRZAVA.DRZAVA_ID '#13+
        'group by ZAK.DATUM,'+//ZAK.TIP_PROSTOR_ID,
                 'ZAK.DRZAVA_ID,DRZAVA.OZNAKA) RZ '#13+
        'group by DATUM,DRZAVA_ID,OZNAKA '#13
    else
      Result :=
        'select DATUM, DRZAVA_ID, OZNAKA, '#13+
        '       cast('' '' as varchar(30)) as Regija, '#13+
        '       1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '#13+
        '       1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '#13+
        '	      1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '#13+
        '       1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '#13+
        '       1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '#13+
        '       0.0 as S_sob, 0.0 as P_sob, 0.0 as O_sob, '#13+
        '       0.0 as S_oseb, 0.0 as P_oseb, 0.0 as O_oseb, 0.0 as Prom, '#13+
        '       0.0 as All_sob, 0.0 as All_oseb, '+
        '       0.0 as All_Zak_sob, 0.0 as All_Zak_oseb, ' +
        '       sum(KOLIKO) as Zak_sob, sum(KOLIKO_L) as Zak_oseb from ( '#13+
        {'select DATUM, DRZAVA_ID, '#13+
        '       sum(KOLIKO) KOLIKO, sum(KOLIKO_L) KOLIKO_L from ( '#13+}
        'select ZAK.DATUM, ZAK.TIP_PROSTOR_ID, ZAK.DRZAVA_ID, DRZAVA.OZNAKA, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*TIP.ST_LEZISC),0) KOLIKO_L from ( '#13+
        'select * from ( '#13+
        'select DATUM.DATUM, ZAKUP.TIP_PROSTOR_ID, PARTNER.DRZAVA_ID, '#13+
        '       sum(Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
        'from ZAKUP,DATUM,PARTNER '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
             '(ZAKUP.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //      '      ZAKUP.PARTNER_ID >= :OdKred AND '+
  //      '      ZAKUP.PARTNER_ID <= :DoKred AND '+
        '      ZAKUP.DATUM_DO >= :DatOd AND '#13+
        '      ZAKUP.DATUM_OD <= :DatDo AND '#13+
  //      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
        '      ZAKUP.PARTNER_ID = PARTNER.PARTNER_ID and '#13+
        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.TIP_PROSTOR_ID,PARTNER.DRZAVA_ID,DATUM.DATUM '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select DATUM.DATUM, REZERV_DOLOCILA.TIP_PROSTORA, REZERV_DOLOCILA.DRZAVA_ID, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
             '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
        '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '#13+
        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.DRZAVA_ID,DATUM.DATUM '#13+
        ') ZAK,DRZAVA, '#13+
        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TIP_PROSTOR) TIP '#13+
        'where  ZAK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID AND '#13+
        '       ZAK.DRZAVA_ID = DRZAVA.DRZAVA_ID '#13+
        'group by ZAK.DATUM,ZAK.TIP_PROSTOR_ID,ZAK.DRZAVA_ID,DRZAVA.OZNAKA) RZ '#13+
        'group by DATUM,DRZAVA_ID,OZNAKA '#13;


//      'where ZAS.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+) '#13+
//      'where ZAS.DATUM = ZAK.DATUM(+)
  except
  end;
end;

function StavekZaZakup_kat : string;
begin
  Result := '';
  try
    if ObdelajZakupBrezChechTP_prm then
      Result :=
        'select DATUM, KATEGORIJA_ID, '#13+
        '       sum(KOLIKO) KOLIKO, sum(KOLIKO_L) KOLIKO_L from ( '#13+
        'select ZAK.DATUM, TIP.KATEGORIJA_ID, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*TIP.ST_LEZISC),0) KOLIKO_L from ( '#13+
        'select * from ( '#13+
        'select DATUM.DATUM, ZAKUP.TIP_PROSTOR_ID, '#13+
        '       sum(Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
        'from ZAKUP,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
             '(ZAKUP.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //      '      ZAKUP.PARTNER_ID >= :OdKred AND '+
  //      '      ZAKUP.PARTNER_ID <= :DoKred AND '+
        '      ZAKUP.DATUM_DO >= :DatOd AND '#13+
        '      ZAKUP.DATUM_OD <= :DatDo AND '#13+
  //      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.TIP_PROSTOR_ID,DATUM.DATUM '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select DATUM.DATUM, REZERV_DOLOCILA.TIP_PROSTORA, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
             '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
        '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '#13+
        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.TIP_PROSTORA,DATUM.DATUM '#13+
        ') ZAK, '#13+
        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.KATEGORIJA_ID,TIP_PROSTOR.ST_LEZISC from TIP_PROSTOR) TIP '#13+
        'where  ZAK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID '#13+
        'group by ZAK.DATUM,TIP.KATEGORIJA_ID) RZ '#13+
        'group by DATUM,KATEGORIJA_ID '#13
    else
      Result :=
        'select DATUM, KATEGORIJA_ID, '#13+
        '       sum(KOLIKO) KOLIKO, sum(KOLIKO_L) KOLIKO_L from ( '#13+
        'select ZAK.DATUM, ZAK.TIP_PROSTOR_ID, TIP.KATEGORIJA_ID, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*TIP.ST_LEZISC),0) KOLIKO_L from ( '#13+
        'select * from ( '#13+
        'select DATUM.DATUM, ZAKUP.TIP_PROSTOR_ID, '#13+
        '       sum(Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
        'from ZAKUP,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
             '(ZAKUP.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //      '      ZAKUP.PARTNER_ID >= :OdKred AND '+
  //      '      ZAKUP.PARTNER_ID <= :DoKred AND '+
        '      ZAKUP.DATUM_DO >= :DatOd AND '#13+
        '      ZAKUP.DATUM_OD <= :DatDo AND '#13+
  //      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.TIP_PROSTOR_ID,DATUM.DATUM '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select DATUM.DATUM, REZERV_DOLOCILA.TIP_PROSTORA, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
             '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
        '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '#13+
        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.TIP_PROSTORA,DATUM.DATUM '#13+
        ') ZAK, '#13+
        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.KATEGORIJA_ID,TIP_PROSTOR.ST_LEZISC from TIP_PROSTOR) TIP '#13+
        'where  ZAK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID '#13+
        'group by ZAK.DATUM,ZAK.TIP_PROSTOR_ID,TIP.KATEGORIJA_ID) RZ '#13+
        'group by DATUM,KATEGORIJA_ID '#13;
  except
  end;
end;

function StavekZaZakup_tip : string;
begin
  Result := '';
  try
    Result :=
        'select DATUM, TIP_PROSTOR_ID,'#13+
        '       sum(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then ZAKUP_S else 0 end) ZAKUP_S, '+
        '       sum(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then KOLIKO else 0 end) KOLIKO, '+
        '       sum(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then KOLIKO_L else 0 end) KOLIKO_L, '+
        '       sum(KOLIKO_PLUS) KOLIKO_All, sum(KOLIKO_L_PLUS) KOLIKO_L_ALL '+
        'from ( '#13+
        'select ZAK.DATUM, ZAK.PARTNER_ID,ZAK.TIP_PROSTOR_ID, '#13+
        '       sum(ZAKUP_S) ZAKUP_S, '#13+
        '       sum(KOLIKO_S) KOLIKO, '#13+
        '       sum(KOLIKO_S*TIP.ST_LEZISC) KOLIKO_L, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO_PLUS, '#13+
        '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*TIP.ST_LEZISC),0) KOLIKO_L_PLUS from ( '#13+
        'select * from ( '#13+
        'select DATUM.DATUM, ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID, '#13+
        '       sum(ZAKUP.STEVILO) AS ZAKUP_S, '#13+
        '       sum(ZAKUP.STEVILO) AS KOLIKO_S '#13+
//        '       sum(case when ZAKUP.OPCIJA<>0 and DATUM.DATUM>=Trunc(SysDate) then Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0) else ZAKUP.STEVILO end) AS ZAKUP_S, '#13+
//        '       sum(case when ZAKUP.OPCIJA<>0 and DATUM.DATUM>=Trunc(SysDate) then Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0) else ZAKUP.STEVILO end) AS KOLIKO_S '#13+
        'from ZAKUP,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
  //           '(ZAKUP.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //      '      ZAKUP.PARTNER_ID >= :OdKred AND '+
  //      '      ZAKUP.PARTNER_ID <= :DoKred AND '+
        '      ZAKUP.DATUM_DO >= :DatOd AND '#13+
        '      ZAKUP.DATUM_OD <= :DatDo AND '#13+
  //      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID,DATUM.DATUM '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select DATUM.DATUM, REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, '#13+
        '       0.0 as ZAKUP_S, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ), '+
        '                                         -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )  '+
        '                                         / (REZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) )) as KOLIKO_S '#13+
//        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,DATUM '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
  //           '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
  //          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
        '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AND '#13+
        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA,DATUM.DATUM '#13+
        ' union all '#13+
        'select DATUM.DATUM, PRIJAVA.SKUPINA_ID as PARTNER_ID, PREMESTITEV.TIP_PROSTOR_ID, '#13+
        '       0.0 as ZAKUP_S, '#13+
        '       -count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S '#13+
        'from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_PROSTOR '#13+
        'where DATUM.datum >= :DatOd AND '#13+
        '      DATUM.datum <= :DatDo AND '#13+
        '      PRIJAVA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=PRIJAVA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) '#13+
//        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) '#13+
        ' and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+) '#13+
        ' and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '#13+
        ' and (   (    PREMESTITEV.STATUS = ''N'' '#13+
        '          and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC) '#13+
        '                      and PREMESTITEV.DAT_KON - 1  )  ) '#13+
        '      or (    PREMESTITEV.STATUS = ''B'' '#13+
        '          and (DATUM.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1 '#13+
        '                      and PREMESTITEV.DAT_KON  )  ) '#13+
        '      or (    PREMESTITEV.STATUS = ''A'' '#13+
        '          and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC) '#13+
        '                     and PREMESTITEV.DAT_KON  )  )  ) '#13+
        ' and PREMESTITEV.DAT_KON >= :DatOd '#13+
        ' and TRUNC(PREMESTITEV.DAT_ZAC) <= :DatDo '#13+
        ' and PREMESTITEV.PRIJAVLJEN IN (''N'', ''D'') '#13+
        ' and PREMESTITEV.VRSTA_PROSTORA = 0 '#13+
        ' and PREMESTITEV.VRSTA_STORITVE = 3 '#13+
        ' and PREMESTITEV.OBRAT_ID = :OBRAT '#13+
        'group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PRIJAVA.SKUPINA_ID, '#13+
        '          PREMESTITEV.TIP_PROSTOR_ID '#13+
        ') ZAK, '#13+
        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TIP_PROSTOR) TIP '#13+
        'where  ZAK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID '#13+
        'group by ZAK.DATUM,ZAK.PARTNER_ID,ZAK.TIP_PROSTOR_ID) RZ '#13+
        'group by DATUM,TIP_PROSTOR_ID '#13;

(*
//-----
      'select DATUM, TIP_PROSTOR_ID, '#13+
      '       sum(KOLIKO) KOLIKO, sum(KOLIKO_L) KOLIKO_L from ( '#13+
      'select ZAK.DATUM, ZAK.TIP_PROSTOR_ID, '#13+
      '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO, '#13+
      '       Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*TIP.ST_LEZISC),0) KOLIKO_L from ( '#13+
      'select * from ( '#13+
      'select DATUM.DATUM, ZAKUP.TIP_PROSTOR_ID, '#13+
      '       sum(Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
      'from ZAKUP,INVERTI '#13+
      'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = ZAKUP.OBRAT_ID AND '#13+
      '      inverti.datum >= :DatOd AND '#13+
      '      inverti.datum <= :DatDo AND '#13+
           '(ZAKUP.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//      '      ZAKUP.PARTNER_ID >= :OdKred AND '+
//      '      ZAKUP.PARTNER_ID <= :DoKred AND '+
      '      ZAKUP.DATUM_DO >= :DatOd AND '#13+
      '      ZAKUP.DATUM_OD <= :DatDo AND '#13+
//      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
      '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
      '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
      'group by ZAKUP.TIP_PROSTOR_ID,INVERTI.DATUM '#13+
      ') where KOLIKO_S>0 '#13+
      'union all '#13+
      'select INVERTI.DATUM, REZERV_DOLOCILA.TIP_PROSTORA, '#13+
      '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
      'from REZERV_DOLOCILA,REZERVACIJA,INVERTI '#13+
      'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '#13+
      '      inverti.datum >= :DatOd AND '#13+
      '      inverti.datum <= :DatDo AND '#13+
      '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
      '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
           '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
      '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '#13+
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '#13+
      '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
      '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
      '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
      'group by REZERV_DOLOCILA.TIP_PROSTORA,INVERTI.DATUM '#13+
      ') ZAK, '#13+
      '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TIP_PROSTOR) TIP '#13+
      'where  ZAK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID '#13+
      'group by ZAK.DATUM,ZAK.TIP_PROSTOR_ID) RZ '#13+
      'group by DATUM,TIP_PROSTOR_ID '#13;
*)

//      'where ZAS.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+) '#13+
//      'where ZAS.DATUM = ZAK.DATUM(+)
  except
  end;
end;

{
Round(REZERV_DOLOCILA.KORISTI_OSEB /
-->
Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) /

}

function Stavek_Sin : string;
begin
  Result :=
    'select DATUM.DATUM, '+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';


(*
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
              ....

Stavek_Popust

                                     ( select REZERVACIJA_ID,
                                              P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popust
                                       from (
                                       select REZERVACIJA_ID,
                                              sum(decode(POZICIJA,1,ODSTOTEK,0)) as P1,
                                              sum(decode(POZICIJA,2,ODSTOTEK,0)) as P2,
                                              sum(decode(POZICIJA,3,ODSTOTEK,0)) as P3,
                                              sum(decode(POZICIJA,4,ODSTOTEK,0)) as P4
                                       from (
                                       select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, REZERV_POPUSTI.DOLOCILO_ID,
                                              REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK, REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POPUSTI.POZICIJA
                                       from REZERV_POPUSTI,POPUST
                                       where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID
                                         and POPUST.VRSTA = 'R'
                                         and POPUST.STATUS = 3
                                       )
                                       group by REZERVACIJA_ID
                                       )
                            	 ) REZERV_POPUST

              ....
         				 AND prijava.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+)


*)

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM '+
    'union all '+
    'select DATUM.DATUM,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
{           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,0, '+
	        '(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) '+
		'        * nvl(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+')) - '+
	        '(decode(Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) '+
		'        * nvl(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') * 0.5) )) as Prom '+}
    'from DATUM,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM';
end;

function Stavek_Sin_HIT : string;
begin
  Result :=
    'select INVERTI.DATUM, '+//nvl(PRIJAVA.SKUPINA_ID,0) as PARTNER_ID, '+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(INVERTI.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, '+
           '0.0 All_Sob, '+
           '0.0 All_Oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(INVERTI.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,TIP_PROSTOR,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM '+//, nvl(PRIJAVA.SKUPINA_ID,0) '+
    'union all '+
    'select INVERTI.DATUM, '+
           '0.0 AS S_sob, '+
           '0.0 AS P_sob, '+
           '0.0 AS O_sob, '+
           '0.0 AS S_oseb, '+
           '0.0 AS P_oseb, '+
           '0.0 AS O_oseb, '+
           'count(distinct decode(INVERTI.DATUM - PRIJAVA.DAT_ODH,0, NULL, PREMESTITEV.PROSTOR_ID )) as All_sob, '+
           'SUM (DECODE (INVERTI.DATUM - PRIJAVA.DAT_ODH, 0, 0, 1)) AS All_oseb, '+
           '0.0 AS Prom '+
    'from INVERTI,PREMESTITEV,PRIJAVA,TIP_PROSTOR '+
    'where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM '+
    'union all '+
    'select INVERTI.DATUM, '+//REZERV_DOLOCILA.PARTNER_ID, '+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           '0.0 All_Sob, '+
           '0.0 All_Oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from INVERTI,TIP_PROSTOR,'+Stavek_Rezerv_dolocila+
    'where nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM '+//, REZERV_DOLOCILA.PARTNER_ID';
    'union all '+
    'select INVERTI.DATUM, '+
           '0.0 AS S_sob, '+
           '0.0 AS P_sob, '+
           '0.0 AS O_sob, '+
           '0.0 AS S_oseb, '+
           '0.0 AS P_oseb, '+
           '0.0 AS O_oseb, '+
           'sum(decode (INVERTI.DATUM - REZERV_DOLOCILA.DATUM_KON, 0, 0, (  REZERV_DOLOCILA.KOLIKO_SOB '+
                  ' - round (  decode (SIGN (  REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ), '+
                  '             -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB ) '+
                  '       / (  REZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB ) ) ) ) ) as All_Sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, 0, '+
	              'decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB))) as All_Oseb, '+
           '0.0  as Prom '+
    'from INVERTI,TIP_PROSTOR, REZERV_DOLOCILA '+
    'where nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM';//, REZERV_DOLOCILA.PARTNER_ID';
end;

function Stavek_SinMS : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN null ELSE PREMESTITEV.PROSTOR_ID END) as S_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as P_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT)  WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as S_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as P_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 1 ELSE 0 END) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 0 ELSE '+
                    'CASE PREMESTITEV.VALUTA_ID WHEN '+IntToStr(VodilnaValuta_prm)+' THEN PREMESTITEV.CENA_SIT ELSE PREMESTITEV.CENA_VLT'+Operator+'ISNULL(T.TECAJ,1) END END) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(isnull(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM '+
    'union all '+
    'select INVERTI.DATUM, '+
           'sum( '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB - '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '       (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) - '+
           'CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '                  (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) '+
           '    ELSE 0 END '+
           '    ) as S_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '     (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '     Round(REZERV_DOLOCILA.KORISTI_OSEB  / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '          ,0) '+
           '     ) '+
           '     ELSE 0 END ) as P_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '    (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '    Round(REZERV_DOLOCILA.KORISTI_OSEB  /(REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '         ,0) '+
           '    ) '+
           ' ELSE 0 END) as O_sob, '+
           'sum( '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END - '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as S_oseb, '+
           'sum( '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as P_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           ' ELSE 0 END) as O_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN 0 ELSE '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') - '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') * 0.5 END) as Prom '+
    'from INVERTI,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,REZERVACIJA,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

    Result := Result + Stavek_Status_Rezervacij;
    Result := Result +

          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM';
end;

function Stavek_Drz : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA '+
    'union all '+
    'select DATUM.DATUM,'+
           'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+ Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA';
end;

function Stavek_DrzMS : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN null ELSE PREMESTITEV.PROSTOR_ID END) as S_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as P_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT)  WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as S_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as P_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 1 ELSE 0 END) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 0 ELSE '+
                    'CASE PREMESTITEV.VALUTA_ID WHEN '+IntToStr(VodilnaValuta_prm)+' THEN PREMESTITEV.CENA_SIT ELSE PREMESTITEV.CENA_VLT'+Operator+'ISNULL(T.TECAJ,1) END END) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+
    'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = PREMESTITEV.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'PREMESTITEV.VALUTA_ID = T.VALUTA_ID AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(isnull(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) <= :DatDo AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON)) ) '+
    'group by INVERTI.DATUM, '+
             'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA '+
    'union all '+
    'select INVERTI.DATUM, '+
           'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'+
           'sum( '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB - '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '       (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) - '+
           'CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '                  (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) '+
           '    ELSE 0 END '+
           '    ) as S_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '     (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '     Round(REZERV_DOLOCILA.KORISTI_OSEB  / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '          ,0) '+
           '     ) '+
           '     ELSE 0 END ) as P_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '    (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '    Round(REZERV_DOLOCILA.KORISTI_OSEB  /(REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '         ,0) '+
           '    ) '+
           ' ELSE 0 END) as O_sob, '+
           'sum( '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END - '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as S_oseb, '+
           'sum( '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as P_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           ' ELSE 0 END) as O_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN 0 ELSE '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') - '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') * 0.5 END) as Prom '+
    'from INVERTI,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,REZERVACIJA,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

    Result := Result + Stavek_Status_Rezervacij;
    Result := Result +

          'inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON '+
    'group by INVERTI.DATUM,'+
             'DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA';
end;

// Igor 15.04.2013 >> ok
function Stavek_RegMS : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'SUBSTRING(REGIJA.NAZIV,1,30) as Regija,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN null ELSE PREMESTITEV.PROSTOR_ID END) as S_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as P_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT)  WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as S_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as P_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 1 ELSE 0 END) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 0 ELSE '+
                    'CASE PREMESTITEV.VALUTA_ID WHEN '+IntToStr(VodilnaValuta_prm)+' THEN PREMESTITEV.CENA_SIT ELSE PREMESTITEV.CENA_VLT'+Operator+'ISNULL(T.TECAJ,1) END END) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,REGIJA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+
    'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = PREMESTITEV.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'PREMESTITEV.VALUTA_ID = T.VALUTA_ID AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(isnull(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) <= :DatDo AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON)) ) '+
    'group by INVERTI.DATUM, '+
             'SUBSTRING(REGIJA.NAZIV,1,30) '+
    'union all '+
    'select INVERTI.DATUM, '+
           'SUBSTRING(REGIJA.NAZIV,1,30) as Regija,'+
           'sum( '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB - '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '       (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) - '+
           'CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '                  (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) '+
           '    ELSE 0 END '+
           '    ) as S_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '     (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '     Round(REZERV_DOLOCILA.KORISTI_OSEB  / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '          ,0) '+
           '     ) '+
           '     ELSE 0 END ) as P_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '    (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '    Round(REZERV_DOLOCILA.KORISTI_OSEB  /(REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '         ,0) '+
           '    ) '+
           ' ELSE 0 END) as O_sob, '+
           'sum( '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END - '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as S_oseb, '+
           'sum( '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as P_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           ' ELSE 0 END) as O_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN 0 ELSE '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') - '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') * 0.5 END) as Prom '+
    'from INVERTI,DRZAVA,REGIJA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,REZERVACIJA,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

    Result := Result + Stavek_Status_Rezervacij;
    Result := Result +

          'inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID AND '+
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON '+
    'group by INVERTI.DATUM,'+
             'SUBSTRING(REGIJA.NAZIV,1,30)';
end;
// Igor 15.04.2013 <<

function Stavek_Reg : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'NVL(SubStr(REGIJA.NAZIV,1,30),''_''||DRZAVA.OZNAKA) as Regija,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,POSTA, REGIJA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'POSTA.REGIJA_ID = REGIJA.REGIJA_ID(+) AND '+
          'GOST.NAS_POSTA = POSTA.POSTA_ID(+) AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'NVL(SubStr(REGIJA.NAZIV,1,30),''_''||DRZAVA.OZNAKA) '+
    'union all '+
    'select DATUM.DATUM,'+
           '''_''||DRZAVA.OZNAKA as Regija,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             '''_''||DRZAVA.OZNAKA';
end;


function Stavek_Kat : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKategor,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV '+
    'union all '+
    'select DATUM.DATUM,'+
           'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKategor,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,DRZAVA,TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV ';
end;


function Stavek_Tip : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV '+
    'union all '+
    'select DATUM.DATUM,'+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV';
end;

function Stavek_Tip_HIT : string;
begin
  Result :=
    'select INVERTI.DATUM, '+//nvl(PRIJAVA.SKUPINA_ID,0) as PARTNER_ID, '+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(INVERTI.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, '+
           '0.0 All_Sob, '+
           '0.0 All_Oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(INVERTI.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,TIP_PROSTOR,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM,'+//nvl(PRIJAVA.SKUPINA_ID,0), '+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV '+
    'union all '+
    'select INVERTI.DATUM, '+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           '0.0 AS S_sob, '+
           '0.0 AS P_sob, '+
           '0.0 AS O_sob, '+
           '0.0 AS S_oseb, '+
           '0.0 AS P_oseb, '+
           '0.0 AS O_oseb, '+
           'count(distinct decode(INVERTI.DATUM - PRIJAVA.DAT_ODH,0, NULL, PREMESTITEV.PROSTOR_ID )) as All_sob, '+
           'SUM (DECODE (INVERTI.DATUM - PRIJAVA.DAT_ODH, 0, 0, 1)) AS All_oseb, '+
           '0.0 AS Prom '+
    'from INVERTI,PREMESTITEV,PRIJAVA,TIP_PROSTOR '+
    'where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM, '+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV '+
    'union all '+
    'select INVERTI.DATUM,'+//REZERV_DOLOCILA.PARTNER_ID,'+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           '0.0 All_Sob, '+
           '0.0 All_Oseb, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from INVERTI,TIP_PROSTOR,'+Stavek_Rezerv_dolocila+
    'where nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM,'+//REZERV_DOLOCILA.PARTNER_ID,'+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV '+
    'union all '+
    'select INVERTI.DATUM, '+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           '0.0 AS S_sob, '+
           '0.0 AS P_sob, '+
           '0.0 AS O_sob, '+
           '0.0 AS S_oseb, '+
           '0.0 AS P_oseb, '+
           '0.0 AS O_oseb, '+
           'sum(decode (INVERTI.DATUM - REZERV_DOLOCILA.DATUM_KON, 0, 0, (  REZERV_DOLOCILA.KOLIKO_SOB '+
                  ' - round (  decode (SIGN (  REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ), '+
                  '             -1, REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB ) '+
                  '       / (  REZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB ) ) ) ) ) as All_Sob, '+
           'sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0, 0, '+
	              'decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB))) as All_Oseb, '+
           '0.0  as Prom '+
    'from INVERTI,TIP_PROSTOR, REZERV_DOLOCILA '+
    'where nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'inverti.prostor_id = 0 AND '+
          'inverti.tip_prostor_id = :TipP AND '+
          'inverti.obrat_id = :Obrat '+
    'group by INVERTI.DATUM,'+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV';
end;


function Stavek_Kat_MS : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKategor,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN null ELSE PREMESTITEV.PROSTOR_ID END) as S_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as P_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT)  WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as S_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as P_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 1 ELSE 0 END) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 0 ELSE '+
                    'CASE PREMESTITEV.VALUTA_ID WHEN '+IntToStr(VodilnaValuta_prm)+' THEN PREMESTITEV.CENA_SIT ELSE PREMESTITEV.CENA_VLT'+Operator+'ISNULL(T.TECAJ,1) END END) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+
    'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = PREMESTITEV.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'PREMESTITEV.VALUTA_ID = T.VALUTA_ID AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(isnull(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) <= :DatDo AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON)) ) '+
    'group by INVERTI.DATUM, '+
             'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV '+
    'union all '+
    'select INVERTI.DATUM, '+
           'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKategor,'+
           'sum( '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB - '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '       (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) - '+
           'CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '                  (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) '+
           '    ELSE 0 END '+
           '    ) as S_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '     (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '     Round(REZERV_DOLOCILA.KORISTI_OSEB  / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '          ,0) '+
           '     ) '+
           '     ELSE 0 END ) as P_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '    (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '    Round(REZERV_DOLOCILA.KORISTI_OSEB  /(REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '         ,0) '+
           '    ) '+
           ' ELSE 0 END) as O_sob, '+
           'sum( '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END - '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as S_oseb, '+
           'sum( '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as P_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           ' ELSE 0 END) as O_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN 0 ELSE '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') - '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') * 0.5 END) as Prom '+
    'from INVERTI,DRZAVA,TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,REZERVACIJA,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

    Result := Result + Stavek_Status_Rezervacij;
    Result := Result +

          'inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND '+
//          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON '+
    'group by INVERTI.DATUM,'+
             'KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV ';
end;


function Stavek_TipMS : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN null ELSE PREMESTITEV.PROSTOR_ID END) as S_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as P_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT)  WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as S_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as P_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 1 ELSE 0 END) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 0 ELSE '+
                    'CASE PREMESTITEV.VALUTA_ID WHEN '+IntToStr(VodilnaValuta_prm)+' THEN PREMESTITEV.CENA_SIT ELSE PREMESTITEV.CENA_VLT'+Operator+'ISNULL(T.TECAJ,1) END END) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+
    'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = PREMESTITEV.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'PREMESTITEV.VALUTA_ID = T.VALUTA_ID AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(isnull(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) <= :DatDo AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON)) ) '+
    'group by INVERTI.DATUM, '+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV '+
    'union all '+
    'select INVERTI.DATUM, '+
           'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipProst,'+
           'sum( '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB - '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '       (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) - '+
           'CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '                  (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) '+
           '    ELSE 0 END '+
           '    ) as S_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '     (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '     Round(REZERV_DOLOCILA.KORISTI_OSEB  / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '          ,0) '+
           '     ) '+
           '     ELSE 0 END ) as P_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '    (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '    Round(REZERV_DOLOCILA.KORISTI_OSEB  /(REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '         ,0) '+
           '    ) '+
           ' ELSE 0 END) as O_sob, '+
           'sum( '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END - '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as S_oseb, '+
           'sum( '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as P_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           ' ELSE 0 END) as O_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN 0 ELSE '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') - '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') * 0.5 END) as Prom '+
    'from INVERTI,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,REZERVACIJA,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

    Result := Result + Stavek_Status_Rezervacij;
    Result := Result +

          'inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON '+
    'group by INVERTI.DATUM,'+
             'TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV';
end;


function Stavek_T_G : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV '+
    'union all '+
    'select DATUM.DATUM,'+
           'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV';
end;


function Stavek_T_GMS : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN null ELSE PREMESTITEV.PROSTOR_ID END) as S_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as P_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT)  WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as S_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as P_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 1 ELSE 0 END) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 0 ELSE '+
                    'CASE PREMESTITEV.VALUTA_ID WHEN '+IntToStr(VodilnaValuta_prm)+' THEN PREMESTITEV.CENA_SIT ELSE PREMESTITEV.CENA_VLT'+Operator+'ISNULL(T.TECAJ,1) END END) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+
    'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = PREMESTITEV.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'PREMESTITEV.VALUTA_ID = T.VALUTA_ID AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(isnull(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) <= :DatDo AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON)) ) '+
    'group by INVERTI.DATUM, '+
             'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV '+
    'union all '+
    'select INVERTI.DATUM, '+
           'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'+
           'sum( '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB - '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '       (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) - '+
           'CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '                  (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) '+
           '    ELSE 0 END '+
           '    ) as S_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '     (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '     Round(REZERV_DOLOCILA.KORISTI_OSEB  / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '          ,0) '+
           '     ) '+
           '     ELSE 0 END ) as P_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '    (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '    Round(REZERV_DOLOCILA.KORISTI_OSEB  /(REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '         ,0) '+
           '    ) '+
           ' ELSE 0 END) as O_sob, '+
           'sum( '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END - '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as S_oseb, '+
           'sum( '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as P_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           ' ELSE 0 END) as O_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN 0 ELSE '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') - '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') * 0.5 END) as Prom '+
    'from INVERTI,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,REZERVACIJA,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

    Result := Result + Stavek_Status_Rezervacij;
    Result := Result +

          'inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON '+
    'group by INVERTI.DATUM,'+
             'TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV';
end;


function Stavek_T_P : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV as NazivTipProg,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV '+
    'union all '+
    'select DATUM.DATUM,'+
           'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV As NazivTipProg,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV';
end;

function Stavek_P_K : string;
begin
  Result :=
    'select DATUM.DATUM,'+
           'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV as NazivProdKanal,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI), 0, null, decode(DATUM.DATUM-PRIJAVA.DAT_ODH, 0, null, PREMESTITEV.PROSTOR_ID)))'+
           ' + count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as S_sob,'+
           'count(distinct decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'+
           'count(distinct decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,PREMESTITEV.PROSTOR_ID,null)) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as S_oseb,'+
           'sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as P_oseb,'+
           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0, '+
                     '(decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)) '+
                     ' ) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100 '+
                     ' )) as Prom '
//           'sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,0, '+
//                      'decode(PREMESTITEV.VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+',PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT'+Operator+'nvl(T.TECAJ,1)))) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from DATUM,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,'+Stavek_Tecaj+Stavek_Popust+
    'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID AND '+
          '(nvl(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (DATUM.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND '+
          'PREMESTITEV.PRIJAVLJEN in ('''+'N'+''','''+'D'+''') AND '+
          {'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+}
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV '+
    'union all '+
    'select DATUM.DATUM,'+
           'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV as NazivProdKanal,'+
           'sum((REZERV_DOLOCILA.KOLIKO_SOB - Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				        (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as S_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as P_sob, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) / '+
           '				              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB))) '+
           '    ,0)) as O_sob, '+
           'sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) - '+
           '    decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as S_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as P_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0, '+
           '	   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB), '+
           '	   0)) as O_oseb, '+
           'sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, nvl(REZERV_DOLOCILA.VREDNOST,0))) as Prom '+
    'from DATUM,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID AND '+
          'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'nvl(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'DATUM.datum >= :DatOd AND '+
          'DATUM.datum <= :DatDo '+
    'group by DATUM.DATUM,'+
             'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV';
end;


function Stavek_T_PMS : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV as NazivTipProg,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN null ELSE PREMESTITEV.PROSTOR_ID END) as S_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as P_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT)  WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as S_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as P_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 1 ELSE 0 END) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 0 ELSE '+
                    'CASE PREMESTITEV.VALUTA_ID WHEN '+IntToStr(VodilnaValuta_prm)+' THEN PREMESTITEV.CENA_SIT ELSE PREMESTITEV.CENA_VLT'+Operator+'ISNULL(T.TECAJ,1) END END) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,'+Stavek_Tecaj+
    'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = PREMESTITEV.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'PREMESTITEV.VALUTA_ID = T.VALUTA_ID AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(isnull(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) <= :DatDo AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON)) ) '+
    'group by INVERTI.DATUM, '+
             'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV '+
    'union all '+
    'select INVERTI.DATUM, '+
           'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV as NazivTipProg,'+
           'sum( '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB - '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '       (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) - '+
           'CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '                  (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) '+
           '    ELSE 0 END '+
           '    ) as S_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '     (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '     Round(REZERV_DOLOCILA.KORISTI_OSEB  / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '          ,0) '+
           '     ) '+
           '     ELSE 0 END ) as P_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '    (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '    Round(REZERV_DOLOCILA.KORISTI_OSEB  /(REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '         ,0) '+
           '    ) '+
           ' ELSE 0 END) as O_sob, '+
           'sum( '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END - '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as S_oseb, '+
           'sum( '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as P_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           ' ELSE 0 END) as O_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN 0 ELSE '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') - '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') * 0.5 END) as Prom '+
    'from INVERTI,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,REZERVACIJA,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

    Result := Result + Stavek_Status_Rezervacij;
    Result := Result +

          'inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON '+
    'group by INVERTI.DATUM,'+
             'TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV';
end;

function Stavek_P_KMS : string;
begin
  Result :=
    'select INVERTI.DATUM,'+
           'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV as NazivProdKanal,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN null ELSE PREMESTITEV.PROSTOR_ID END) as S_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as P_sob,'+
           'count(distinct CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT)  WHEN 0 THEN PREMESTITEV.PROSTOR_ID ELSE null END) as O_sob,'+
           'count(distinct PREMESTITEV.PRIJAVA_ID) - '+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as S_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as P_oseb,'+
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 1 ELSE 0 END) as O_oseb, ';

  if frmGibanjeZased.cbPromet.Checked then
    Result := Result +
           'sum(CASE CAST(INVERTI.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_ODH AS FLOAT) WHEN 0 THEN 0 ELSE '+
                    'CASE PREMESTITEV.VALUTA_ID WHEN '+IntToStr(VodilnaValuta_prm)+' THEN PREMESTITEV.CENA_SIT ELSE PREMESTITEV.CENA_VLT'+Operator+'ISNULL(T.TECAJ,1) END END) as Prom '
  else
    Result := Result + '0.0 as Prom ';

  Result := Result +
    'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,'+Stavek_Tecaj+
    'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = PREMESTITEV.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'PREMESTITEV.VALUTA_ID = T.VALUTA_ID AND '+
          'PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND '+
//          'PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND '+
          'PRIJAVA.GOST_ID = GOST.GOST_ID AND '+
          'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
          'PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
          'PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID AND '+
          '(isnull(PRIJAVA.SKUPINA_ID,0) between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND '+
//          'isnull(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND '+
          'PREMESTITEV.DAT_KON >= :DatOd AND '+
          'CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) <= :DatDo AND '+
          'PREMESTITEV.OBRAT_ID = :Obrat AND '+
          'PREMESTITEV.PRIJAVLJEN <> '''+'S'+''' AND '+
          'PREMESTITEV.VRSTA_STORITVE = 3 AND '+
          '( (PREMESTITEV.STATUS = '''+'N'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON-1)) OR '+
          '  (PREMESTITEV.STATUS = '''+'B'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME)+1 AND PREMESTITEV.DAT_KON)) OR '+
          '  (PREMESTITEV.STATUS = '''+'A'+''' AND (INVERTI.DATUM BETWEEN CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND PREMESTITEV.DAT_KON)) ) '+
    'group by INVERTI.DATUM, '+
             'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV '+
    'union all '+
    'select INVERTI.DATUM, '+
           'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV as NazivProdKanal,'+
           'sum( '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB - '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '       (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) - '+
           'CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           ' (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '  Round(REZERV_DOLOCILA.KORISTI_OSEB  / '+
           '                  (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '       ,0) '+
           ' ) '+
           '    ELSE 0 END '+
           '    ) as S_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '     (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '     Round(REZERV_DOLOCILA.KORISTI_OSEB  / (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '          ,0) '+
           '     ) '+
           '     ELSE 0 END ) as P_sob, '+
           'sum(CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '    (REZERV_DOLOCILA.KOLIKO_SOB- '+
           '    Round(REZERV_DOLOCILA.KORISTI_OSEB  /(REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.KOLIKO_SOB) '+
           '         ,0) '+
           '    ) '+
           ' ELSE 0 END) as O_sob, '+
           'sum( '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END - '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as S_oseb, '+
           'sum( '+
           '  CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN '+
           '    CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           '  ELSE 0 END) as P_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
           ' ELSE 0 END) as O_oseb, '+
           'sum( '+
           ' CASE INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN 0 ELSE '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') - '+
           '  CASE Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLOCILA.KORISTI_OSEB END '+
		'  * ISNULL(REZERV_DOLOCILA.CENA,'+IntToStr(DefCenaRez_prm)+') * 0.5 END) as Prom '+
    'from INVERTI,DRZAVA,TIP_PROSTOR,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,REZERVACIJA,'+Stavek_Rezerv_dolocila+
    'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND ';

    Result := Result + Stavek_Status_Rezervacij;
    Result := Result +

          'inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND '+
          'inverti.datum >= :DatOd AND '+
          'inverti.datum <= :DatDo AND '+
          'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND '+
//          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND '+
          'ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '+
          'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '+
          'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
          'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
          'REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID AND '+
          '(REZERV_DOLOCILA.PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred) AND '+
//          'REZERV_DOLOCILA.PARTNER_ID >= :OdKred AND '+
//          'REZERV_DOLOCILA.PARTNER_ID <= :DoKred AND '+
          'REZERV_DOLOCILA.DATUM_KON >= :DatOd AND '+
          'REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '+
          'REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '+
          'REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '+
          'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'S'+''' AND '+
          {'ISNULL(REZERV_DOLOCILA.STATUS,'''+' '+''') <> '''+'V'+''' AND '+}
          'INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON '+
    'group by INVERTI.DATUM,'+
             'TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV';
end;

procedure TfrmGibanjeZased.PostaviPregled(Sender: TObject);
var
  Stavek : string;
  OdK,DoK : LongInt;

  procedure DolociSkupneVrednosti;
  var
    S_Gostov,S_Sob, K_Sob,K_Oseb, S_Sob_prih,S_Gost_prih : LongInt;
    Proc_Oseb,Proc_Sob, S_Prom : Double;
    Stavek : string;
    Params : array[0..0] of Variant;
  begin
    S_Gostov := 0;
    S_Sob := 0;
    S_Sob_prih := 0;
    S_Gost_prih := 0;
    S_Prom := 0;
    Proc_Oseb := 0;
    Proc_Sob := 0;
    K_Sob := 0;
    K_Oseb := 0;

    with dmListe do begin
      sqlGibZased.DisableControls;
      sqlGibZased.First;
      while not sqlGibZased.Eof do begin

        S_Gostov := S_Gostov + sqlGibZasedNovo_oseb.AsInteger;
        S_Sob    := S_Sob    + sqlGibZasedNovo_sob.AsInteger;
        S_Sob_prih  := S_Sob_prih  + sqlGibZasedP_SOB.AsInteger;
        S_Gost_prih := S_Gost_prih + sqlGibZasedP_OSEB.AsInteger;
        S_Prom   := S_Prom   + sqlGibZasedPROM.AsFloat;

        sqlGibZased.Next;
      end;
      sqlGibZased.First;
      sqlGibZased.EnableControls;

      SkupGostov.Text := IntToStr(S_Gostov);
      SkupSob.Text := IntToStr(S_Sob);
      SkupS_prih.Text := IntToStr(S_Sob_prih);
      SkupG_prih.Text := IntToStr(S_Gost_prih);
      SkupPromet.Text := FormatFloat('##,###,##0.00', S_Prom);

      try
        if (rgOblika.ItemIndex = 2) and (OmejiSif <> 0) then
          Stavek :=   'select sum(inverti.KAPACITETA) as KAP_SOB, sum(inverti.KAPACITETA*inverti.KAPACITETA_L) as KAP_OSEB '+
                      'from inverti, tip_prostor '+
                      'where inverti.TIP_PROSTOR_ID = tip_prostor.TIP_PROSTOR_ID '+
                       ' and tip_prostor.KATEGORIJA_ID = '+IntToStr(OmejiSif)+
                       ' and inverti.PROSTOR_ID=0 '+
                       ' and inverti.OBRAT_ID = :Obrat '+
                       ' and inverti.DATUM >= '+FormatSQLDate(DatumOd)+
                       ' and inverti.DATUM <= '+FormatSQLDate(DatumDo)
        else if (rgOblika.ItemIndex = 3) and (OmejiSif <> 0) then
          Stavek :=   'select sum(KAPACITETA) as KAP_SOB, sum(KAPACITETA*KAPACITETA_L) as KAP_OSEB '+
                      'from inverti '+
                      'where PROSTOR_ID=0 '+
                       ' and OBRAT_ID = :Obrat '+
                       ' and TIP_PROSTOR_ID = '+IntToStr(OmejiSif)+
                       ' and DATUM >= '+FormatSQLDate(DatumOd)+
                       ' and DATUM <= '+FormatSQLDate(DatumDo)
        else
          Stavek :=   'select sum(KAPACITETA) as KAP_SOB, sum(KAPACITETA*KAPACITETA_L) as KAP_OSEB '+
                      'from inverti '+
                      'where PROSTOR_ID=0 '+
                       ' and OBRAT_ID = :Obrat '+
                       ' and DATUM >= '+FormatSQLDate(DatumOd)+
                       ' and DATUM <= '+FormatSQLDate(DatumDo);


        if VezaniObratiGibanje_prm<>'' then
          Stavek := Replace(Stavek, '= :Obrat', NizVezanihObratovGibanje(cbVsiVezaniObrati.Checked), False)
        else
          Stavek := Replace(Stavek, '= :Obrat', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);

        Params[0] := IzbraniObrat;
        dmSQL.QueryPrm(Stavek,'dbRecepc', Params);


        if not dmSQL.Prazno then begin
          K_Sob := dmSQL.SQL.FieldByName('KAP_SOB').AsInteger;
          K_Oseb := dmSQL.SQL.FieldByName('KAP_OSEB').AsInteger;
        end;
      except
      end;

      if K_Sob <> 0 then
        Proc_Sob := S_Sob * 100 / K_Sob;
      if K_Oseb <> 0 then
        Proc_Oseb := S_Gostov * 100 / K_Oseb;

      Skup_ProstoSob.Text := IntToStr(K_Sob - S_Sob);
      Skup_ProstoOseb.Text := IntToStr(K_Oseb - S_Gostov);

      Skup_ProcSob.Text := FormatFloat('####0.00',Proc_Sob) + ' %';
      Skup_ProcOseb.Text := FormatFloat('####0.00',Proc_Oseb) + ' %';

    end;
  end;

  function StavekPrtljaga : string;
  begin
    Result := '';
    if cbPrtljaga.Checked AND (cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked) then
      Result := ', SUM(O_prtljaga) as O_prtljaga, SUM(P_prtljaga) as P_prtljaga '
    else
      Result := ', 0.0 as O_prtljaga, 0.0 as P_prtljaga ';
  end;

begin
  with dmListe do begin

    if InitForm then exit;

    if (OdKreditor<>0) {OR (DoKreditor<>0)} then begin
      if (OdKreditor<>0) then
        OdK := OdKreditor
      else
        OdK := 0 {DoKreditor};
      if (DoKreditor<>0) AND (OdKreditor<>0) then
        DoK := DoKreditor
      else
        DoK := OdKreditor;
    end
    else begin
      OdK := 0;
      DoK := 0;
    end;

    if Recepcija_prm = 'HIT' then begin
      sqlGibZasedNovo_sob.Index := 16;
      sqlGibZasedNovo_oseb.Index := 24;
    end;

    sqlGibZasedZAK_SOB.Visible := false;
    sqlGibZasedZAK_OSEB.Visible := false;
    sqlGibZasedZAK_POLNI.Visible := false;

    sqlGibZasedProsto_sob.Visible := rgOblika.ItemIndex in [0,2,3];
    sqlGibZasedProsto_oseb.Visible := rgOblika.ItemIndex in [0,2,3];
    sqlGibZasedProc_sob.Visible := rgOblika.ItemIndex in [0,2,3];
    sqlGibZasedProc_oseb.Visible := rgOblika.ItemIndex in [0,2,3];


    if cbZakup.Checked AND (rgOblika.ItemIndex in [0,1,2,3]) then begin   { upoštevaj zakup }
      sqlGibZasedZAK_SOB.Visible := true;
      sqlGibZasedZAK_OSEB.Visible := true;
      sqlGibZasedZAK_POLNI.Visible := (Recepcija_prm = 'HIT') AND (rgOblika.ItemIndex in [0,3]);
      case rgOblika.ItemIndex of
        1 :  begin
               sqlGibZasedOZNAKA.Visible := true;
               sqlGibZasedREGIJA.Visible := false;
               sqlGibZasedNAZIVKATEGOR.Visible := false;
               sqlGibZasedNAZIVTIPPROST.Visible := false;
               sqlGibZasedNAZIVTIPGOST.Visible := false;
               sqlGibZasedNAZIVTIPPROG.Visible := false;
               sqlGibZasedNAZIVPRODKANAL.Visible := false;

               sqlGibZased.SQL.Text :=  'select DATUM, '+
                                               'DRZAVA_ID, OZNAKA, '+
                                               'cast('' '' as varchar(30)) as Regija, '+
                                               '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                               '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                               '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                               '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                               '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                               'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                               'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                               'SUM(Prom) as Prom, '+
                                               '0.0 as All_sob, 0.0 as All_oseb, '+
                                               '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                               '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                        'from ( ';

               if MsSQL then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_DrzMS
               else if rgPrikazK_N.ItemIndex >= 1 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Drz_OLIMJE
               else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Drz_POTRJEN
               else
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Drz{sqlGib_osn.SQL.Text};

               sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                              'group by DATUM,DRZAVA_ID,OZNAKA ';

               sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                              'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                              'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                              'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                              'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                              'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                              'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
	                                      'SUM(ZAS.S_sob) as S_sob, SUM(ZAS.P_sob) as P_sob, SUM(ZAS.O_sob) as O_sob, '+
	                                      'SUM(ZAS.S_oseb) as S_oseb, SUM(ZAS.P_oseb) as P_oseb, SUM(ZAS.O_oseb) as O_oseb, SUM(ZAS.Prom) as Prom, '+
	                                      'SUM(ZAS.Zak_sob) as Zak_sob, SUM(ZAS.Zak_oseb) as Zak_oseb, '+
                                              'ZAS.All_sob, ZAS.All_oseb, '+
                                              '0.0 as Zak_polni, '+
                                              'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                              'nvl(KAP.KAP_SOB,0) as Kap_sob, nvl(KAP.KAP_OSEB,0) as Kap_oseb, ' +
                                              '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                              '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                              {'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                              'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, '+
                                              'nvl(ZAK.KOLIKO,0) as Zak_sob, nvl(ZAK.KOLIKO_L,0) as Zak_oseb ' +}
                                        'from ( ' +
                                        sqlGibZased.SQL.Text +
                                        ' UNION ALL '+
                                        {') ZAS, ('+}
                                        StavekZaZakup_drz+
                                        ') ZAS, ( '+
                                        StavekKapaciteta_sin+
                                        ') KAP '+
                                        'where ZAS.DATUM = KAP.DATUM ';
               if OmejiSif <> 0 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' and DRZAVA_ID = '+IntToStr(OmejiSif);
               sqlGibZased.SQL.Text := sqlGibZased.SQL.Text +
                                        'group by ZAS.DATUM, ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                                 'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                                 'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                                 'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                                 'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                                 'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                                 'nvl(KAP.KAP_SOB,0), nvl(KAP.KAP_OSEB,0) ';
                                        //'order by ZAS.DATUM,ZAS.DRZAVA_ID';
                                        {') ZAK '+
                                        'where ZAS.DRZAVA_ID=ZAK.DRZAVA_ID(+) '#13+
                                         ' and ZAS.DATUM = ZAK.DATUM(+) '+
                                        'order by ZAS.DATUM,ZAS.DRZAVA_ID';}
             end;
        2 :  begin
               sqlGibZasedOZNAKA.Visible := false;
               sqlGibZasedREGIJA.Visible := false;
               sqlGibZasedNAZIVKATEGOR.Visible := true;
               sqlGibZasedNAZIVTIPPROST.Visible := false;
               sqlGibZasedNAZIVTIPGOST.Visible := false;
               sqlGibZasedNAZIVTIPPROG.Visible := false;
               sqlGibZasedNAZIVPRODKANAL.Visible := false;

               sqlGibZased.SQL.Text :=  'select DATUM, '+
                                               '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                               'cast('' '' as varchar(30)) as Regija, '+
                                               'KATEGORIJA_ID,NazivKategor, '+
                                               '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                               '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                               '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                               '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                               'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                               'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                               'SUM(Prom) as Prom, '+
                                               '0.0 as All_sob, 0.0 as All_oseb, '+
                                               '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                               '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                        'from ( ';

               if MsSQL then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Kat_MS
               else if rgPrikazK_N.ItemIndex >= 1 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Kat_OLIMJE
               else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Kat_POTRJEN
               else
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Kat{sqlGib_osn.SQL.Text};

               sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                              'group by DATUM,KATEGORIJA_ID,NazivKategor ';

               sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                              'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                              'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                              'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                              'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                              'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                              'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                              'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                              'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                              'ZAS.All_sob, ZAS.All_oseb, '+
                                              '0.0 as Zak_polni, '+
                                              'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                              'nvl(ZAK.KOLIKO,0) as Zak_sob, nvl(ZAK.KOLIKO_L,0) as Zak_oseb, ' +
                                              'nvl(KAP.KAP_SOB,0) as Kap_sob, nvl(KAP.KAP_OSEB,0) as Kap_oseb, ' +
                                              '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                              '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                        'from ( ' +
                                        sqlGibZased.SQL.Text +
                                        ') ZAS, ('+
                                        StavekZaZakup_kat+
                                        ') ZAK, ( '+
                                        StavekKapaciteta_kat+
                                        ') KAP '+
                                        'where ZAS.KATEGORIJA_ID=ZAK.KATEGORIJA_ID(+) '#13+
                                         ' and ZAS.DATUM = ZAK.DATUM(+) '+
                                         ' and ZAS.DATUM = KAP.DATUM '+
                                         ' and ZAS.KATEGORIJA_ID=KAP.KATEGORIJA_ID ';
               if OmejiSif <> 0 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' and ZAS.KATEGORIJA_ID = '+IntToStr(OmejiSif);
                                        //'order by ZAS.DATUM,ZAS.TIP_PROSTOR_ID';
             end;
        3 :  begin
               sqlGibZasedOZNAKA.Visible := false;
               sqlGibZasedREGIJA.Visible := false;
               sqlGibZasedNAZIVKATEGOR.Visible := false;
               sqlGibZasedNAZIVTIPPROST.Visible := true;
               sqlGibZasedNAZIVTIPGOST.Visible := false;
               sqlGibZasedNAZIVTIPPROG.Visible := false;
               sqlGibZasedNAZIVPRODKANAL.Visible := false;

               if Recepcija_prm = 'HIT' then begin
                 sqlGibZased.SQL.Text :=  'select DATUM, '+
                                                 '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                                 'cast('' '' as varchar(30)) as Regija, '+
                                                 '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                                 'TIP_PROSTOR_ID,NazivTipProst, '+
                                                 '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                                 '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                                 '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                                 'SUM(S_sob) as S_sob, '+
                                                 'SUM(P_sob) as P_sob, '+
                                                 'SUM(O_sob) as O_sob, '+
                                                 'SUM(S_oseb) as S_oseb, '+
                                                 'SUM(P_oseb) as P_oseb, '+
                                                 'SUM(O_oseb) as O_oseb, '+
                                                 'SUM(Prom) as Prom, '+
                                                 'SUM(All_sob) as All_sob, '+
                                                 'SUM(All_oseb) as All_oseb, '+
                                                 {'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then S_sob else 0 end) as S_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then P_sob else 0 end) as P_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then O_sob else 0 end) as O_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then S_oseb else 0 end) as S_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then P_oseb else 0 end) as P_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then O_oseb else 0 end) as O_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then Prom else 0 end) as Prom, '+
                                                 'SUM(S_sob - O_sob + P_sob) as All_sob, '+
                                                 'SUM(S_oseb - O_oseb + P_oseb) as All_oseb, '+}
                                                 '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                                 '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                          'from ( ';

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Tip_HIT;

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                                'group by DATUM,TIP_PROSTOR_ID,NazivTipProst ';

                 sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                                'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                                'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                                'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                                'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                                'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                                'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                                'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                                'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                                'ZAS.All_sob, '+
                                                'ZAS.All_oseb, '+
                                                'nvl(ZAK.ZAKUP_S,0) as Zak_polni, '+
                                                'nvl(ZAK.KOLIKO,0) as Zak_sob, nvl(ZAK.KOLIKO_L,0) as Zak_oseb, ' +
                                                'nvl(ZAK.KOLIKO_ALL,0) as All_Zak_sob, nvl(ZAK.KOLIKO_L_ALL,0) as All_Zak_oseb, ' +
                                                'nvl(KAP.KAP_SOB,0) as Kap_sob, nvl(KAP.KAP_OSEB,0) as Kap_oseb, ' +
                                                '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                                '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                          'from ( ' +
                                          sqlGibZased.SQL.Text +
                                          ') ZAS, ('+
                                          StavekZaZakup_tip+
                                          ') ZAK, ( '+
                                          StavekKapaciteta_tip+
                                          ') KAP '+
                                          'where ZAS.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+) '#13+
                                           ' and ZAS.DATUM = ZAK.DATUM(+) '+
                                           ' and ZAS.DATUM = KAP.DATUM '+
                                           ' and ZAS.TIP_PROSTOR_ID=KAP.TIP_PROSTOR_ID ';

               end
               else begin
                 sqlGibZased.SQL.Text :=  'select DATUM, '+
                                                 '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                                 'cast('' '' as varchar(30)) as Regija, '+
                                                 '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                                 'TIP_PROSTOR_ID,NazivTipProst, '+
                                                 '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                                 '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                                 '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                                 'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                                 'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                                 'SUM(Prom) as Prom, '+
                                                 '0.0 as All_sob, 0.0 as All_oseb, '+
                                                 '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                                 '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                          'from ( ';

                 if MsSQL then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_TipMS
                 else if rgPrikazK_N.ItemIndex >= 1 then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Tip_OLIMJE
                 else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Tip_POTRJEN
                 else
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Tip{sqlGib_osn.SQL.Text};

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                                'group by DATUM,TIP_PROSTOR_ID,NazivTipProst ';

                 sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                                'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                                'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                                'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                                'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                                'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                                'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                                'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                                'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                                'ZAS.All_sob, ZAS.All_oseb, '+
                                                'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                                '0.0 as Zak_polni, '+
                                                'nvl(ZAK.KOLIKO,0) as Zak_sob, nvl(ZAK.KOLIKO_L,0) as Zak_oseb, ' +
                                                'nvl(KAP.KAP_SOB,0) as Kap_sob, nvl(KAP.KAP_OSEB,0) as Kap_oseb, ' +
                                                '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                                '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                          'from ( ' +
                                          sqlGibZased.SQL.Text +
                                          ') ZAS, ('+
                                          StavekZaZakup_tip+
                                          ') ZAK, ( '+
                                          StavekKapaciteta_tip+
                                          ') KAP '+
                                          'where ZAS.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+) '#13+
                                           ' and ZAS.DATUM = ZAK.DATUM(+) '+
                                           ' and ZAS.DATUM = KAP.DATUM '+
                                           ' and ZAS.TIP_PROSTOR_ID=KAP.TIP_PROSTOR_ID ';
               end;

               if OmejiSif <> 0 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' and ZAS.TIP_PROSTOR_ID = '+IntToStr(OmejiSif);
                                        //'order by ZAS.DATUM,ZAS.TIP_PROSTOR_ID';
             end;
        else begin
               sqlGibZasedOZNAKA.Visible := false;
               sqlGibZasedREGIJA.Visible := false;
               sqlGibZasedNAZIVKATEGOR.Visible := false;
               sqlGibZasedNAZIVTIPPROST.Visible := false;
               sqlGibZasedNAZIVTIPGOST.Visible := false;
               sqlGibZasedNAZIVTIPPROG.Visible := false;
               sqlGibZasedNAZIVPRODKANAL.Visible := false;

               if Recepcija_prm = 'HIT' then begin
                 sqlGibZased.SQL.Text :=  'select DATUM, '+
                                                 '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                                 'cast('' '' as varchar(30)) as Regija, '+
                                                 '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                                 '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                                 '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                                 '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                                 '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                                 'SUM(S_sob) as S_sob, '+
                                                 'SUM(P_sob) as P_sob, '+
                                                 'SUM(O_sob) as O_sob, '+
                                                 'SUM(S_oseb) as S_oseb, '+
                                                 'SUM(P_oseb) as P_oseb, '+
                                                 'SUM(O_oseb) as O_oseb, '+
                                                 'SUM(Prom) as Prom, '+
                                                 'SUM(All_sob) as All_sob, '+
                                                 'SUM(All_oseb) as All_oseb, '+
                                                 {'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then S_sob else 0 end) as S_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then P_sob else 0 end) as P_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then O_sob else 0 end) as O_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then S_oseb else 0 end) as S_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then P_oseb else 0 end) as P_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then O_oseb else 0 end) as O_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then Prom else 0 end) as Prom, '+
                                                 'SUM(S_sob - O_sob + P_sob) as All_sob, '+
                                                 'SUM(S_oseb - O_oseb + P_oseb) as All_oseb, '+}
                                                 '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                                 '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                          'from ( ';

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Sin_HIT;

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                                'group by DATUM ';

                 sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                                'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                                'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                                'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                                'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                                'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                                'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                                'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                                'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                                'ZAS.All_sob, '+
                                                'ZAS.All_oseb, '+
                                                'nvl(ZAK.ZAKUP_S,0) as Zak_polni, '+
                                                'nvl(ZAK.KOLIKO,0) as Zak_sob, nvl(ZAK.KOLIKO_L,0) as Zak_oseb, ' +
                                                'nvl(ZAK.KOLIKO_ALL,0) as All_Zak_sob, nvl(ZAK.KOLIKO_L_ALL,0) as All_Zak_oseb, ' +
                                                'nvl(KAP.KAP_SOB,0) as Kap_sob, nvl(KAP.KAP_OSEB,0) as Kap_oseb, ' +
                                                '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                                '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                          'from ( ' +
                                          sqlGibZased.SQL.Text +
                                          ') ZAS, ('+
                                          StavekZaZakup_sin+
                                          ') ZAK, ('+
                                          StavekKapaciteta_sin+
                                          ') KAP '+
                                          'where ZAS.DATUM = ZAK.DATUM(+) '+
                                           ' AND ZAS.DATUM = KAP.DATUM ';
                                          //'order by ZAS.DATUM';
               end
               else begin
                 {sqlGibZased.SQL.Text :=  'select DATUM, '+
                                                 '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                                 'cast('' '' as varchar(30)) as Regija, '+
                                                 '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                                 '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                                 '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                                 '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                                 '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                                 'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                                 'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                                 'SUM(Prom) as Prom, '+
                                                 '0.0 as Zak_sob, 0.0 as Zak_oseb ' +
                                          'from ( ';}
                 sqlGibZased.SQL.Text :=  'select DATUM, '+
                                                 '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                                 'cast('' '' as varchar(30)) as Regija, '+
                                                 '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                                 '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                                 '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                                 '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                                 '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
  //                                               'SUM(case when PARTNER_ID between :Kred and :KredDo or 0 = :Kred then S_sob else 0 end) as S_sob, '+
                                                 'SUM(S_sob) as S_sob, '+
                                                 'SUM(P_sob) as P_sob, '+
                                                 'SUM(O_sob) as O_sob, '+
                                                 'SUM(S_oseb) as S_oseb, '+
                                                 'SUM(P_oseb) as P_oseb, '+
                                                 'SUM(O_oseb) as O_oseb, '+
                                                 'SUM(Prom) as Prom, '+
                                                 '0.0 as All_sob, 0.0 as All_oseb, '+
                                                 '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                                 '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                          'from ( ';

                 if MsSQL then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_SinMS
                 else if rgPrikazK_N.ItemIndex >= 1 then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Sin_OLIMJE
                 else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Sin_POTRJEN
                 else
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Sin{sqlGib_osn.SQL.Text};

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                                'group by DATUM ';

                 sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                                'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                                'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                                'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                                'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                                'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                                'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                                'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                                'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                                'ZAS.All_sob, ZAS.All_oseb, '+
                                                '0.0 as Zak_polni, '+
                                                'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                                'nvl(ZAK.KOLIKO,0) as Zak_sob, nvl(ZAK.KOLIKO_L,0) as Zak_oseb, ' +
                                                'nvl(KAP.KAP_SOB,0) as Kap_sob, nvl(KAP.KAP_OSEB,0) as Kap_oseb, ' +
                                                '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                                '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                          'from ( ' +
                                          sqlGibZased.SQL.Text +
                                          ') ZAS, ('+
                                          StavekZaZakup_sin+
                                          ') ZAK, ('+
                                          StavekKapaciteta_sin+
                                          ') KAP '+
                                          'where ZAS.DATUM = ZAK.DATUM(+) '+
                                           ' AND ZAS.DATUM = KAP.DATUM ';
                                          //'order by ZAS.DATUM';

               end;

             end;
      end;
    end

    else begin                                                 { brez zakupa }
      case rgOblika.ItemIndex of
        1 :  begin
               sqlGibZasedOZNAKA.Visible := true;
               sqlGibZasedREGIJA.Visible := false;
               sqlGibZasedNAZIVKATEGOR.Visible := false;
               sqlGibZasedNAZIVTIPPROST.Visible := false;
               sqlGibZasedNAZIVTIPGOST.Visible := false;
               sqlGibZasedNAZIVTIPPROG.Visible := false;
               sqlGibZasedNAZIVPRODKANAL.Visible := false;

               sqlGibZased.SQL.Text :=  'select DATUM, '+
                                               'DRZAVA_ID, OZNAKA, '+
                                               'cast('' '' as varchar(30)) as Regija, '+
                                               '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                               '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                               '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                               '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                               '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                               'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                               'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                               'SUM(Prom) as Prom, '+
                                               '0.0 as All_sob, 0.0 as All_oseb, '+
                                               '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                               '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                        'from ( ';

               if MsSQL then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_DrzMS
               else if rgPrikazK_N.ItemIndex >= 1 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Drz_OLIMJE
               else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Drz_POTRJEN
               else
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Drz{sqlGib_osn.SQL.Text};

               sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                              'group by DATUM,DRZAVA_ID,OZNAKA ';
                                                              {'order by DATUM,DRZAVA_ID';}

               sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                              'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                              'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                              'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                              'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                              'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                              'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                              'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                              'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                              'ZAS.All_sob, ZAS.All_oseb, '+
                                              'ZAS.ZAK_SOB, ZAS.ZAK_OSEB, ' +
                                              '0.0 as Zak_polni, '+
                                              'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                              'KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb, ' +
                                              '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                              '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                        'from ( ' +
                                        sqlGibZased.SQL.Text +
                                        ') ZAS, ('+
                                        StavekKapaciteta_sin+
                                        ') KAP '+
                                        'where ZAS.DATUM = KAP.DATUM ';
               if OmejiSif <> 0 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' and DRZAVA_ID = '+IntToStr(OmejiSif);
                                        //'order by ZAS.DATUM,ZAS.DRZAVA_ID';
             end;
        2 :  begin
               sqlGibZasedOZNAKA.Visible := false;
               sqlGibZasedREGIJA.Visible := false;
               sqlGibZasedNAZIVKATEGOR.Visible := true;
               sqlGibZasedNAZIVTIPPROST.Visible := false;
               sqlGibZasedNAZIVTIPGOST.Visible := false;
               sqlGibZasedNAZIVTIPPROG.Visible := false;
               sqlGibZasedNAZIVPRODKANAL.Visible := false;

               sqlGibZased.SQL.Text :=  'select DATUM, '+
                                               '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                               'cast('' '' as varchar(30)) as Regija, '+
                                               'KATEGORIJA_ID,NazivKategor, '+
                                               '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                               '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                               '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                               '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                               'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                               'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                               'SUM(Prom) as Prom, '+
                                               '0.0 as All_sob, 0.0 as All_oseb, '+
                                               '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                               '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                        'from ( ';

               if MsSQL then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Kat_MS
               else if rgPrikazK_N.ItemIndex >= 1 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Kat_OLIMJE
               else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Kat_POTRJEN
               else
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Kat{sqlGib_osn.SQL.Text};

               sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                              'group by DATUM,KATEGORIJA_ID,NazivKategor ';
                                                              {'order by DATUM,TIP_PROSTOR_ID';}

               sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                              'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                              'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                              'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                              'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                              'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                              'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                              'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                              'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                              'ZAS.All_sob, ZAS.All_oseb, '+
                                              'ZAS.ZAK_SOB, ZAS.ZAK_OSEB, ' +
                                              '0.0 as Zak_polni, '+
                                              'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                              'KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb, ' +
                                              '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                              '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                        'from ( ' +
                                        sqlGibZased.SQL.Text +
                                        ') ZAS, ('+
                                        StavekKapaciteta_kat+
                                        ') KAP '+
                                        'where ZAS.DATUM = KAP.DATUM '+
                                         ' and ZAS.KATEGORIJA_ID=KAP.KATEGORIJA_ID ';
               if OmejiSif <> 0 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' and ZAS.KATEGORIJA_ID = '+IntToStr(OmejiSif);
                                        //'order by ZAS.DATUM,ZAS.TIP_PROSTOR_ID';
             end;
        3 :  begin
               sqlGibZasedOZNAKA.Visible := false;
               sqlGibZasedREGIJA.Visible := false;
               sqlGibZasedNAZIVKATEGOR.Visible := false;
               sqlGibZasedNAZIVTIPPROST.Visible := true;
               sqlGibZasedNAZIVTIPGOST.Visible := false;
               sqlGibZasedNAZIVTIPPROG.Visible := false;
               sqlGibZasedNAZIVPRODKANAL.Visible := false;

               if Recepcija_prm = 'HIT' then begin
                 sqlGibZased.SQL.Text :=  'select DATUM, '+
                                                 '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                                 'cast('' '' as varchar(30)) as Regija, '+
                                                 '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                                 'TIP_PROSTOR_ID,NazivTipProst, '+
                                                 '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                                 '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                                 '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                                 'SUM(S_sob) as S_sob, '+
                                                 'SUM(P_sob) as P_sob, '+
                                                 'SUM(O_sob) as O_sob, '+
                                                 'SUM(S_oseb) as S_oseb, '+
                                                 'SUM(P_oseb) as P_oseb, '+
                                                 'SUM(O_oseb) as O_oseb, '+
                                                 'SUM(Prom) as Prom, '+
                                                 'SUM(All_sob) as All_sob, '+
                                                 'SUM(All_oseb) as All_oseb, '+
                                                 {'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then S_sob else 0 end) as S_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then P_sob else 0 end) as P_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then O_sob else 0 end) as O_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then S_oseb else 0 end) as S_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then P_oseb else 0 end) as P_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then O_oseb else 0 end) as O_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then Prom else 0 end) as Prom, '+
                                                 'SUM(S_sob - O_sob + P_sob) as All_sob, '+
                                                 'SUM(S_oseb - O_oseb + P_oseb) as All_oseb, '+}
                                                 '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                                 '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                          'from ( ';

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Tip_HIT;

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                                'group by DATUM,TIP_PROSTOR_ID,NazivTipProst ';
                                                                {'order by DATUM,TIP_PROSTOR_ID';}

                 sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                                'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                                'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                                'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                                'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                                'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                                'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                                'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                                'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                                'ZAS.All_sob, ZAS.All_oseb, '+
                                                'ZAS.ZAK_SOB, ZAS.ZAK_OSEB, ' +
                                                '0.0 as Zak_polni, '+
                                                'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                                'KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb, ' +
                                                '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                                '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                          'from ( ' +
                                          sqlGibZased.SQL.Text +
                                          ') ZAS, ('+
                                          StavekKapaciteta_tip+
                                          ') KAP '+
                                          'where ZAS.DATUM = KAP.DATUM '+
                                           ' and ZAS.TIP_PROSTOR_ID=KAP.TIP_PROSTOR_ID ';
               end
               else begin
                 sqlGibZased.SQL.Text :=  'select DATUM, '+
                                                 '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                                 'cast('' '' as varchar(30)) as Regija, '+
                                                 '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                                 'TIP_PROSTOR_ID,NazivTipProst, '+
                                                 '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                                 '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                                 '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                                 'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                                 'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                                 'SUM(Prom) as Prom, '+
                                                 '0.0 as All_sob, 0.0 as All_oseb, '+
                                                 '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                                 '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                          'from ( ';

                 if MsSQL then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_TipMS
                 else if rgPrikazK_N.ItemIndex >= 1 then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Tip_OLIMJE
                 else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Tip_POTRJEN
                 else
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Tip{sqlGib_osn.SQL.Text};

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                                'group by DATUM,TIP_PROSTOR_ID,NazivTipProst ';
                                                                {'order by DATUM,TIP_PROSTOR_ID';}

                 sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                                'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                                'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                                'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                                'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                                'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                                'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                                'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                                'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                                'ZAS.All_sob, ZAS.All_oseb, '+
                                                'ZAS.ZAK_SOB, ZAS.ZAK_OSEB, ' +
                                                '0.0 as Zak_polni, '+
                                                'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                                'KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb, ' +
                                                '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                                '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                          'from ( ' +
                                          sqlGibZased.SQL.Text +
                                          ') ZAS, ('+
                                          StavekKapaciteta_tip+
                                          ') KAP '+
                                          'where ZAS.DATUM = KAP.DATUM '+
                                           ' and ZAS.TIP_PROSTOR_ID=KAP.TIP_PROSTOR_ID ';
               end;

               if OmejiSif <> 0 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' and ZAS.TIP_PROSTOR_ID = '+IntToStr(OmejiSif);
                                        //'order by ZAS.DATUM,ZAS.TIP_PROSTOR_ID';
             end;
        4 :  begin
               sqlGibZasedOZNAKA.Visible := false;
               sqlGibZasedREGIJA.Visible := false;
               sqlGibZasedNAZIVKATEGOR.Visible := false;
               sqlGibZasedNAZIVTIPPROST.Visible := false;
               sqlGibZasedNAZIVTIPGOST.Visible := true;
               sqlGibZasedNAZIVTIPPROG.Visible := false;
               sqlGibZasedNAZIVPRODKANAL.Visible := false;

               sqlGibZased.SQL.Text :=  'select DATUM, '+
                                               '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                               'cast('' '' as varchar(30)) as Regija, '+
                                               '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                               '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                               'TIP_GOST_ID,NazivTipGost, '+
                                               '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                               '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                               'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                               'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                               'SUM(Prom) as Prom, '+
                                               '0.0 as All_sob, 0.0 as All_oseb, '+
                                               '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                               '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                        'from ( ';

               if MsSQL then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_T_GMS
               else if rgPrikazK_N.ItemIndex >= 1 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_T_G_OLIMJE
               else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_T_G_POTRJEN
               else
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_T_G{sqlGib_osn.SQL.Text};

               sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                              'group by DATUM,TIP_GOST_ID,NazivTipGost ';
                                                              {'order by DATUM,TIP_GOST_ID';}

               sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                              'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                              'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                              'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                              'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                              'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                              'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                              'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                              'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                              'ZAS.All_sob, ZAS.All_oseb, '+
                                              'ZAS.ZAK_SOB, ZAS.ZAK_OSEB, ' +
                                              '0.0 as Zak_polni, '+
                                              'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                              'KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb, ' +
                                              '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                              '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                        'from ( ' +
                                        sqlGibZased.SQL.Text +
                                        ') ZAS, ('+
                                        StavekKapaciteta_sin+
                                        ') KAP '+
                                        'where ZAS.DATUM = KAP.DATUM ';
               if OmejiSif <> 0 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' and TIP_GOST_ID = '+IntToStr(OmejiSif);
                                        //'order by ZAS.DATUM,ZAS.TIP_GOST_ID';
             end;
        5 :  begin
               sqlGibZasedOZNAKA.Visible := false;
               sqlGibZasedREGIJA.Visible := false;
               sqlGibZasedNAZIVKATEGOR.Visible := false;
               sqlGibZasedNAZIVTIPPROST.Visible := false;
               sqlGibZasedNAZIVTIPGOST.Visible := false;
               sqlGibZasedNAZIVTIPPROG.Visible := true;
               sqlGibZasedNAZIVPRODKANAL.Visible := false;

               sqlGibZased.SQL.Text :=  'select DATUM, '+
                                               '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                               'cast('' '' as varchar(30)) as Regija, '+
                                               '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                               '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                               '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                               'TIP_PROGRAM_ID,NazivTipProg, '+
                                               '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                               'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                               'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                               'SUM(Prom) as Prom, '+
                                               '0.0 as All_sob, 0.0 as All_oseb, '+
                                               '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                               '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                        'from ( ';

               if MsSQL then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_T_PMS
               else if rgPrikazK_N.ItemIndex >= 1 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_T_P_OLIMJE
               else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_T_P_POTRJEN
               else
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_T_P{sqlGib_osn.SQL.Text};

               sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                              'group by DATUM,TIP_PROGRAM_ID,NazivTipProg ';
                                                              {'order by DATUM,TIP_PROGRAM_ID';}

               sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                              'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                              'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                              'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                              'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                              'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                              'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                              'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                              'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                              'ZAS.All_sob, ZAS.All_oseb, '+
                                              'ZAS.ZAK_SOB, ZAS.ZAK_OSEB, ' +
                                              '0.0 as Zak_polni, '+
                                              'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                              'KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb, ' +
                                              '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                              '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                        'from ( ' +
                                        sqlGibZased.SQL.Text +
                                        ') ZAS, ('+
                                        StavekKapaciteta_sin+
                                        ') KAP '+
                                        'where ZAS.DATUM = KAP.DATUM ';
               if OmejiSif <> 0 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' and TIP_PROGRAM_ID = '+IntToStr(OmejiSif);
                                        //'order by ZAS.DATUM,ZAS.TIP_PROGRAM_ID';
             end;
        6 :  begin
               sqlGibZasedOZNAKA.Visible := false;
               sqlGibZasedREGIJA.Visible := false;
               sqlGibZasedNAZIVKATEGOR.Visible := false;
               sqlGibZasedNAZIVTIPPROST.Visible := false;
               sqlGibZasedNAZIVTIPGOST.Visible := false;
               sqlGibZasedNAZIVTIPPROG.Visible := false;
               sqlGibZasedNAZIVPRODKANAL.Visible := true;

               sqlGibZased.SQL.Text :=  'select DATUM, '+
                                               '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                               'cast('' '' as varchar(30)) as Regija, '+
                                               '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                               '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                               '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                               '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                               'TIP_PK_ID,NazivProdKanal, '+
                                               'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                               'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                               'SUM(Prom) as Prom, '+
                                               '0.0 as All_sob, 0.0 as All_oseb, '+
                                               '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                               '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                        'from ( ';

               if MsSQL then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_P_KMS
               else if rgPrikazK_N.ItemIndex >= 1 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_P_K_OLIMJE
               else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_P_K_POTRJEN
               else
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_P_K{sqlGib_osn.SQL.Text};

               sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                              'group by DATUM,TIP_PK_ID,NazivProdKanal ';
                                                              {'order by DATUM,TIP_PK_ID';}

               sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                              'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                              'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                              'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                              'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                              'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                              'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                              'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                              'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                              'ZAS.All_sob, ZAS.All_oseb, '+
                                              'ZAS.ZAK_SOB, ZAS.ZAK_OSEB, ' +
                                              '0.0 as Zak_polni, '+
                                              'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                              'KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb, ' +
                                              '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                              '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                        'from ( ' +
                                        sqlGibZased.SQL.Text +
                                        ') ZAS, ('+
                                        StavekKapaciteta_sin+
                                        ') KAP '+
                                        'where ZAS.DATUM = KAP.DATUM ';
               if OmejiSif <> 0 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' and TIP_PK_ID = '+IntToStr(OmejiSif);
                                        //'order by ZAS.DATUM,ZAS.TIP_PROGRAM_ID';
             end;
        7 :  begin
               sqlGibZasedOZNAKA.Visible := false;
               sqlGibZasedREGIJA.Visible := true;
               sqlGibZasedNAZIVKATEGOR.Visible := false;
               sqlGibZasedNAZIVTIPPROST.Visible := false;
               sqlGibZasedNAZIVTIPGOST.Visible := false;
               sqlGibZasedNAZIVTIPPROG.Visible := false;
               sqlGibZasedNAZIVPRODKANAL.Visible := false;

               sqlGibZased.SQL.Text :=  'select DATUM, '+
                                               '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                               'Regija, '+
                                               '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                               '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                               '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                               '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                               '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                               'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                               'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                               'SUM(Prom) as Prom, '+
                                               '0.0 as All_sob, 0.0 as All_oseb, '+
                                               '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                               '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                        'from ( ';

               if MsSQL then
// Igor 15.04.2013 >> ok
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_RegMS
// Igor 15.04.2013 <<
               else if rgPrikazK_N.ItemIndex >= 1 then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Drz_OLIMJE
               else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Drz_POTRJEN
               else
                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Reg{sqlGib_osn.SQL.Text};

               sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                              'group by DATUM,REGIJA ';
                                                              {'order by DATUM,DRZAVA_ID';}

               sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                              'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                              'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                              'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                              'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                              'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                              'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                              'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                              'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                              'ZAS.All_sob, ZAS.All_oseb, '+
                                              'ZAS.ZAK_SOB, ZAS.ZAK_OSEB, ' +
                                              '0.0 as Zak_polni, '+
                                              'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                              'KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb, ' +
                                              '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                              '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                        'from ( ' +
                                        sqlGibZased.SQL.Text +
                                        ') ZAS, ('+
                                        StavekKapaciteta_sin+
                                        ') KAP '+
                                        'where ZAS.DATUM = KAP.DATUM ';
                                        //'order by ZAS.DATUM,ZAS.DRZAVA_ID';
             end;
        else begin
               sqlGibZasedOZNAKA.Visible := false;
               sqlGibZasedREGIJA.Visible := false;
               sqlGibZasedNAZIVKATEGOR.Visible := false;
               sqlGibZasedNAZIVTIPPROST.Visible := false;
               sqlGibZasedNAZIVTIPGOST.Visible := false;
               sqlGibZasedNAZIVTIPPROG.Visible := false;
               sqlGibZasedNAZIVPRODKANAL.Visible := false;

               if Recepcija_prm = 'HIT' then begin
                 sqlGibZased.SQL.Text :=  'select DATUM, '+
                                                 '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                                 'cast('' '' as varchar(30)) as Regija, '+
                                                 '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                                 '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                                 '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                                 '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                                 '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                                 'SUM(S_sob) as S_sob, '+
                                                 'SUM(P_sob) as P_sob, '+
                                                 'SUM(O_sob) as O_sob, '+
                                                 'SUM(S_oseb) as S_oseb, '+
                                                 'SUM(P_oseb) as P_oseb, '+
                                                 'SUM(O_oseb) as O_oseb, '+
                                                 'SUM(Prom) as Prom, '+
                                                 'SUM(All_sob) as All_sob, '+
                                                 'SUM(All_oseb) as All_oseb, '+
                                                 {'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then S_sob else 0 end) as S_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then P_sob else 0 end) as P_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then O_sob else 0 end) as O_sob, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then S_oseb else 0 end) as S_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then P_oseb else 0 end) as P_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then O_oseb else 0 end) as O_oseb, '+
                                                 'SUM(case when PARTNER_ID between :OdKred and :DoKred or 0 = :OdKred then Prom else 0 end) as Prom, '+
                                                 'SUM(S_sob - O_sob + P_sob) as All_sob, '+
                                                 'SUM(S_oseb - O_oseb + P_oseb) as All_oseb, '+}
                                                 '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                                 '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                          'from ( ';

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Sin_HIT;

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                                'group by DATUM ';
                                                                {'order by DATUM';}

                 sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                                'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                                'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                                'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                                'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                                'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                                'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                                'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                                'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                                'ZAS.All_sob, ZAS.All_oseb, '+
                                                'ZAS.ZAK_SOB, ZAS.ZAK_OSEB, ' +
                                                '0.0 as Zak_polni, '+
                                                'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                                'KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb, ' +
                                                '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                                '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                          'from ( ' +
                                          sqlGibZased.SQL.Text +
                                          ') ZAS, ('+
                                          StavekKapaciteta_sin+
                                          ') KAP '+
                                          'where ZAS.DATUM = KAP.DATUM ';
                                        //  'order by ZAS.DATUM';
               end
               else begin
                 sqlGibZased.SQL.Text :=  'select DATUM, '+
                                                 '1.0 as DRZAVA_ID, cast('' '' as varchar(5))  as OZNAKA, '+
                                                 'cast('' '' as varchar(30)) as Regija, '+
                                                 '1.0 as KATEGORIJA_ID,  cast('' '' as varchar(30)) as NazivKategor, '+
                                                 '1.0 as TIP_PROSTOR_ID, cast('' '' as varchar(30)) as NazivTipProst, '+
                                                 '1.0 as TIP_GOST_ID,    cast('' '' as varchar(30)) as NazivTipGost, '+
                                                 '1.0 as TIP_PROGRAM_ID, cast('' '' as varchar(30)) as NazivTipProg, '+
                                                 '1.0 as TIP_PK_ID,      cast('' '' as varchar(30)) as NazivProdKanal, '+
                                                 'SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O_sob, '+
                                                 'SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb) as O_oseb, '+
                                                 'SUM(Prom) as Prom, '+
                                                 '0.0 as All_sob, 0.0 as All_oseb, '+
                                                 '0.0 as Zak_sob, 0.0 as Zak_oseb, ' +
                                                 '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb ' +
                                                 StavekPrtljaga+
                                          'from ( ';

                 if MsSQL then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_SinMS
                 else if rgPrikazK_N.ItemIndex >= 1 then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Sin_OLIMJE
                 else if cbNepotrjene.Checked OR cbInfo.Checked OR cbPonudbe.Checked then
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Sin_POTRJEN
                 else
                   sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + Stavek_Sin{sqlGib_osn.SQL.Text};

                 sqlGibZased.SQL.Text := sqlGibZased.SQL.Text + ' ) Z '+
                                                                'group by DATUM ';
                                                                {'order by DATUM';}

                 if cbKuhinja.Checked then
                   sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                                  'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                                  'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                                  'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                                  'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                                  'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                                  'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                                  'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                                  'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                                  'ZAS.All_sob, ZAS.All_oseb, '+
                                                  'ZAS.ZAK_SOB, ZAS.ZAK_OSEB, ' +
                                                  '0.0 as Zak_polni, '+
                                                  'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                                  'KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb, ' +
                                                  'ZAS.O_prtljaga, ZAS.P_prtljaga, ' +
                                                  'o.zajtrki Zajtrki, o.kosila Kosila, o.vecerje Vecerje '+
                                            'from ( ' +
                                            sqlGibZased.SQL.Text +
                                            ') ZAS, '+
                                            '('+sqlKuhinja.SQL.Text+') O, '+
                                            '('+
                                            StavekKapaciteta_sin+
                                            ') KAP '+
                                            'where ZAS.DATUM = KAP.DATUM '+
                                             ' and ZAS.DATUM = O.DATUM '
                 else
                   sqlGibZased.SQL.Text := 'select ZAS.DATUM, '+
                                                  'ZAS.DRZAVA_ID, ZAS.OZNAKA, ZAS.REGIJA, '+
                                                  'ZAS.KATEGORIJA_ID, ZAS.NazivKategor, '+
                                                  'ZAS.TIP_PROSTOR_ID, ZAS.NazivTipProst, '+
                                                  'ZAS.TIP_GOST_ID, ZAS.NazivTipGost, '+
                                                  'ZAS.TIP_PROGRAM_ID, ZAS.NazivTipProg, '+
                                                  'ZAS.TIP_PK_ID, ZAS.NazivProdKanal, '+
                                                  'ZAS.S_sob, ZAS.P_sob, ZAS.O_sob, '+
                                                  'ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom, '+
                                                  'ZAS.All_sob, ZAS.All_oseb, '+
                                                  'ZAS.ZAK_SOB, ZAS.ZAK_OSEB, ' +
                                                  '0.0 as Zak_polni, '+
                                                  'ZAS.All_Zak_sob, ZAS.All_Zak_oseb, '+
                                                  'KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb, ' +
                                                  'ZAS.O_prtljaga, ZAS.P_prtljaga, ' +
                                                  '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                                            'from ( ' +
                                            sqlGibZased.SQL.Text +
                                            ') ZAS, '+
                                            '('+
                                            StavekKapaciteta_sin+
                                            ') KAP '+
                                            'where ZAS.DATUM = KAP.DATUM ';
                                          //  'order by ZAS.DATUM';

               end;
             end;
      end;
    end;


{    sqlGibZased.SQL.Text := 'select DATUM, '+
                                   'DRZAVA_ID, cast(OZNAKA as varchar(5)) as OZNAKA,  cast(REGIJA as varchar(30)) as REGIJA,'+
                                   'KATEGORIJA_ID, cast(NazivKategor as varchar(30)) as NazivKategor, '+
                                   'TIP_PROSTOR_ID, cast(NazivTipProst as varchar(30)) as NazivTipProst, '+
                                   'TIP_GOST_ID, cast(NazivTipGost as varchar(30)) as NazivTipGost, '+
                                   'TIP_PROGRAM_ID, cast(NazivTipProg as varchar(30)) as NazivTipProg, '+
                                   'TIP_PK_ID, cast(NazivProdKanal as varchar(30)) as NazivProdKanal, '+
                                   'S_sob, P_sob, O_sob, '+
                                   'S_oseb, P_oseb, O_oseb, '+
                                   'Prom, '+
                                   'ZAK_SOB, ZAK_OSEB, ' +
                                   'Kap_sob, Kap_oseb ' +
                             'from ( ' + sqlGibZased.SQL.Text + ') ZAS ';}

    if MsSQL then
      SysDatum := 'GETDATE()'
    else
      SysDatum := 'SysDate';


    if cbSum.Checked then begin
      sqlGibZased.SQL.Text := 'select '+SysDatum+' as DATUM, '+
                                     'GIB.DRZAVA_ID, cast(GIB.OZNAKA as varchar(5)) as OZNAKA ,  '+
                                     'cast(GIB.REGIJA as varchar(30)) as Regija,'+
                                     'GIB.KATEGORIJA_ID, cast(GIB.NazivKategor as varchar(30)) as NazivKategor, '+
                                     'GIB.TIP_PROSTOR_ID, cast(GIB.NazivTipProst as varchar(30)) as NazivTipProst, '+
                                     'GIB.TIP_GOST_ID, cast(GIB.NazivTipGost as varchar(30)) as NazivTipGost, '+
                                     'GIB.TIP_PROGRAM_ID, cast(GIB.NazivTipProg as varchar(30)) as NazivTipProg, '+
                                     'GIB.TIP_PK_ID, cast(GIB.NazivProdKanal as varchar(30)) as NazivProdKanal, '+
                                     'sum(GIB.S_sob) as S_sob, sum(GIB.P_sob) as P_sob, sum(GIB.O_sob) as O_sob, '+
                                     'sum(GIB.S_oseb) as S_oseb, sum(GIB.P_oseb) as P_oseb, sum(GIB.O_oseb) as O_oseb, '+
                                     'sum(GIB.Prom) as Prom, '+
                                     '0.0 as All_sob, 0.0 as All_oseb, '+
                                     '0.0 as Zak_polni, '+
                                     '0.0 as All_Zak_sob, 0.0 as All_Zak_oseb, ' +
                                     'sum(GIB.ZAK_SOB) as ZAK_SOB, sum(GIB.ZAK_OSEB) as ZAK_OSEB, ' +
                                     'sum(GIB.KAP_SOB) as Kap_sob, sum(GIB.KAP_OSEB) as Kap_oseb, ' +
                                     '0.0 as O_prtljaga, 0.0 as P_prtljaga, '+
                                     '0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje '+
                               'from ( ' +
                               sqlGibZased.SQL.Text +
                               ' ) GIB '+
                               'group by GIB.DRZAVA_ID, GIB.OZNAKA, GIB.REGIJA, '+
                                        'GIB.KATEGORIJA_ID, GIB.NazivKategor, '+
                                        'GIB.TIP_PROSTOR_ID, GIB.NazivTipProst, '+
                                        'GIB.TIP_GOST_ID, GIB.NazivTipGost, '+
                                        'GIB.TIP_PROGRAM_ID, GIB.NazivTipProg, '+
                                        'GIB.TIP_PK_ID, GIB.NazivProdKanal '+
                               'order by GIB.DRZAVA_ID,  GIB.REGIJA, GIB.KATEGORIJA_ID, GIB.TIP_PROSTOR_ID, GIB.TIP_GOST_ID, GIB.TIP_PROGRAM_ID, GIB.TIP_PK_ID'
    end
    else
      sqlGibZased.SQL.Text := sqlGibZased.SQL.Text +
                             'order by ZAS.DATUM, ZAS.DRZAVA_ID, ZAS.REGIJA, ZAS.KATEGORIJA_ID, ZAS.TIP_PROSTOR_ID, ZAS.TIP_GOST_ID, ZAS.TIP_PROGRAM_ID, ZAS.TIP_PK_ID';

(*    if cbSum.Checked then begin
      sqlGibZased.SQL.Text := 'select '+SysDatum+' as DATUM, '+
                                     'GIB.DRZAVA_ID, GIB.OZNAKA,  GIB.REGIJA,'+
                                     'GIB.KATEGORIJA_ID, GIB.NazivKategor, '+
                                     'GIB.TIP_PROSTOR_ID, GIB.NazivTipProst, '+
                                     'GIB.TIP_GOST_ID, GIB.NazivTipGost, '+
                                     'GIB.TIP_PROGRAM_ID, GIB.NazivTipProg, '+
                                     'GIB.TIP_PK_ID, GIB.NazivProdKanal, '+
                                     'sum(GIB.S_sob) as S_sob, sum(GIB.P_sob) as P_sob, sum(GIB.O_sob) as O_sob, '+
                                     'sum(GIB.S_oseb) as S_oseb, sum(GIB.P_oseb) as P_oseb, sum(GIB.O_oseb) as O_oseb, '+
                                     'sum(GIB.Prom) as Prom, '+
                                     'sum(GIB.ZAK_SOB) as ZAK_SOB, sum(GIB.ZAK_OSEB) as ZAK_OSEB, ' +
                                     'sum(GIB.KAP_SOB) as Kap_sob, sum(GIB.KAP_OSEB) as Kap_oseb ' +
                               'from ( ' +
                               sqlGibZased.SQL.Text +
                               ' ) GIB '+
                               'group by GIB.DRZAVA_ID, GIB.OZNAKA, GIB.REGIJA, '+
                                        'GIB.KATEGORIJA_ID, GIB.NazivKategor, '+
                                        'GIB.TIP_PROSTOR_ID, GIB.NazivTipProst, '+
                                        'GIB.TIP_GOST_ID, GIB.NazivTipGost, '+
                                        'GIB.TIP_PROGRAM_ID, GIB.NazivTipProg, '+
                                        'GIB.TIP_PK_ID, GIB.NazivProdKanal '+
                               'order by GIB.DRZAVA_ID,  GIB.REGIJA, GIB.KATEGORIJA_ID, GIB.TIP_PROSTOR_ID, GIB.TIP_GOST_ID, GIB.TIP_PROGRAM_ID, GIB.TIP_PK_ID'
    end
    else
      sqlGibZased.SQL.Text := sqlGibZased.SQL.Text +
                             'order by ZAS.DATUM, ZAS.DRZAVA_ID, ZAS.REGIJA, ZAS.KATEGORIJA_ID, ZAS.TIP_PROSTOR_ID, ZAS.TIP_GOST_ID, ZAS.TIP_PROGRAM_ID, ZAS.TIP_PK_ID';
*)


    sqlGibZasedDATUM.Visible := not cbSum.Checked;
    sqlGibZasedS_SOB.Visible := not cbSum.Checked;
    sqlGibZasedS_OSEB.Visible := not cbSum.Checked;
    sqlGibZasedOstane_sob.Visible := not cbSum.Checked;
    sqlGibZasedOstane_oseb.Visible := not cbSum.Checked;
//    sqlGibZasedProc_sob.Visible := not cbSum.Checked;
//    sqlGibZasedProc_oseb.Visible := not cbSum.Checked;

    if cbSum.Checked then begin
      sqlGibZasedNovo_sob.DisplayLabel := PrevedenTekst('Prodanih sob');
      sqlGibZasedNovo_oseb.DisplayLabel := PrevedenTekst('Noèitev');
    end
    else begin
      sqlGibZasedNovo_sob.DisplayLabel := PrevedenTekst('Novo stanje');
      sqlGibZasedNovo_oseb.DisplayLabel := PrevedenTekst('Novo stanje');
    end;

    sqlGibZasedPROM.Visible := cbPromet.Checked;
    sqlGibZasedZAJTRKI.Visible := cbKuhinja.Checked;
    sqlGibZasedKOSILA.Visible := cbKuhinja.Checked;
    sqlGibZasedVECERJE.Visible := cbKuhinja.Checked;

    sqlGibZasedO_Prtljaga.Visible := cbPrtljaga.Checked;
    sqlGibZasedP_Prtljaga.Visible := cbPrtljaga.Checked;

    {sqlGibZased.sql.Text := KonvertSQL.Prevedi_SQL(sqlGibZased.sql.Text);}

   { Stavek := sqlGibZased.sql.Text;
    sqlGibZased.sql.Text := Replace(Stavek, '= :Obrat', ' in (1001011,1002022)',false); }

    Stavek := sqlGibZased.SQL.Text;
    if VezaniObratiGibanje_prm<>'' then
      sqlGibZased.SQL.Text := Replace(Stavek, '= :Obrat', NizVezanihObratovGibanje(cbVsiVezaniObrati.Checked), False)
    else
      sqlGibZased.SQL.Text := Replace(Stavek, '= :Obrat', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);



    sqlGibZased.Close;
    sqlGibZased.paramByName('Obrat').AsInteger:=IzbraniObrat;

    if MSSql then
      sqlGibZased.ParamByName('TipP').AsInteger := TipProstora;

    sqlGibZased.ParamByName('Tec_prm').AsInteger := 3;
    sqlGibZased.paramByName('DatOd').AsDateTime:=DatumOd;
    sqlGibZased.paramByName('DatDo').AsDateTime:=DatumDo;
    sqlGibZased.paramByName('Danes').AsDateTime:=Date;
//    sqlGibZased.paramByName('Kred').AsInteger:=OdK;
// replace: 'between :OdKred and :DoKred or 0 = :OdKred' --> 'between :OdKred and :DoKred or 0 = :OdKred'

    if Recepcija_prm = 'HIT' then begin
      sqlGibZased.paramByName('OdKred').AsInteger:=OdK;
      sqlGibZased.paramByName('DoKred').AsInteger:=DoK;
    end
    else begin
      sqlGibZased.paramByName('OdKred').AsInteger:=OdK;
      sqlGibZased.paramByName('DoKred').AsInteger:=OdK;
    end;


    if rgPrikazK_N.ItemIndex = 1 then
      sqlGibZased.paramByName('NicEna').AsInteger:=0
    else if rgPrikazK_N.ItemIndex = 2 then
      sqlGibZased.paramByName('NicEna').AsInteger:=1;

    sqlGibZased.Open;
  end;

  DolociSkupneVrednosti;

  if Recepcija_prm = 'HIT' then begin
    with dmListe do begin
      Stavek := 'GIBANJE ZASEDENOSTI: '+ FormatDateTime('dd.mm.yyyy',DatumOd)+'-'+FormatDateTime('dd.mm.yyyy',DatumDo)+
                   ' - oblika '+IntToStr(rgOblika.ItemIndex)+
                   ' - zakup '+IntToStr(Ord(cbZakup.Checked));

      if OdK <> 0 then
        Stavek := Stavek + ' - partner '+IntToStr(OdK);
      if DoK <> 0 then
        Stavek := Stavek + ' do '+IntToStr(DoK);

      dmKronologija.VpisiKronologijo(IzbraniObrat,AppGlob.Uporabnik,Now, Stavek);
    end;
  end;

end;

procedure TfrmGibanjeZased.EditDatumExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;
end;

procedure TfrmGibanjeZased.btnTiskajClick(Sender: TObject);
begin
    try
      if QRGibanjeZased = nil then begin
        QRGibanjeZased:=TQRGibanjeZased.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRGibanjeZased');
        Prevedi_formo(16, QRGibanjeZased);
      end;

      TiskajGibanjeZasedenosti;
    finally
      QRGibanjeZased.Free;
      QRGibanjeZased:=Nil;
    end;
end;

procedure TfrmGibanjeZased.grdGibanjeEnter(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmGibanjeZased.sqlGibZasedCalcFields(DataSet: TDataSet);
begin
  sqlGibZased['Ostane_sob'] := sqlGibZasedS_SOB.AsInteger - sqlGibZasedO_SOB.AsInteger;
  if sqlGibZasedZAK_SOB.AsInteger>0 then
    sqlGibZased['Novo_sob'] := sqlGibZasedOstane_sob.AsInteger + sqlGibZasedP_SOB.AsInteger + sqlGibZasedZAK_SOB.AsInteger
  else
    sqlGibZased['Novo_sob'] := sqlGibZasedOstane_sob.AsInteger + sqlGibZasedP_SOB.AsInteger;

  sqlGibZased['Ostane_oseb'] := sqlGibZasedS_OSEB.AsInteger - sqlGibZasedO_OSEB.AsInteger;
  if sqlGibZasedZAK_OSEB.AsInteger>0 then
    sqlGibZased['Novo_oseb'] := sqlGibZasedOstane_oseb.AsInteger + sqlGibZasedP_OSEB.AsInteger + sqlGibZasedZAK_OSEB.AsInteger
  else
    sqlGibZased['Novo_oseb'] := sqlGibZasedOstane_oseb.AsInteger + sqlGibZasedP_OSEB.AsInteger;

  if Recepcija_prm = 'HIT' then begin

    if sqlGibZasedALL_ZAK_SOB.AsInteger>0 then begin
      sqlGibZasedProsto_sob.AsFloat := sqlGibZasedKAP_SOB.AsInteger - sqlGibZasedAll_sob.AsInteger - sqlGibZasedALL_ZAK_SOB.AsInteger;
      if sqlGibZasedKAP_SOB.AsInteger <> 0 then
        sqlGibZasedProc_sob.AsFloat := Round((sqlGibZasedAll_sob.AsInteger+sqlGibZasedALL_ZAK_SOB.AsInteger) * 100 / sqlGibZasedKAP_SOB.AsInteger);
    end
    else begin
      sqlGibZasedProsto_sob.AsFloat := sqlGibZasedKAP_SOB.AsInteger - sqlGibZasedAll_sob.AsInteger;
      if sqlGibZasedKAP_SOB.AsInteger <> 0 then
        sqlGibZasedProc_sob.AsFloat := Round((sqlGibZasedAll_sob.AsInteger) * 100 / sqlGibZasedKAP_SOB.AsInteger);
    end;

    if sqlGibZasedALL_ZAK_OSEB.AsInteger>0 then begin
      sqlGibZasedProsto_oseb.AsFloat := sqlGibZasedKAP_OSEB.AsInteger - sqlGibZasedAll_oseb.AsInteger - sqlGibZasedALL_ZAK_OSEB.AsInteger;
      if sqlGibZasedKAP_OSEB.AsInteger <> 0 then
         sqlGibZasedProc_oseb.AsFloat := Round((sqlGibZasedAll_oseb.AsInteger+sqlGibZasedALL_ZAK_OSEB.AsInteger) * 100 / sqlGibZasedKAP_OSEB.AsInteger);
    end
    else begin
      sqlGibZasedProsto_oseb.AsFloat := sqlGibZasedKAP_OSEB.AsInteger - sqlGibZasedAll_oseb.AsInteger;
      if sqlGibZasedKAP_OSEB.AsInteger <> 0 then
         sqlGibZasedProc_oseb.AsFloat := Round((sqlGibZasedAll_oseb.AsInteger) * 100 / sqlGibZasedKAP_OSEB.AsInteger);
    end;
  end
  else begin
    sqlGibZasedProsto_sob.AsFloat := sqlGibZasedKAP_SOB.AsInteger - sqlGibZasedNovo_sob.AsInteger;
    sqlGibZasedProsto_oseb.AsFloat := sqlGibZasedKAP_OSEB.AsInteger - sqlGibZasedNovo_oseb.AsInteger;

    if sqlGibZasedKAP_SOB.AsInteger <> 0 then
      sqlGibZasedProc_sob.AsFloat := Round(sqlGibZasedNovo_sob.AsInteger * 100 / sqlGibZasedKAP_SOB.AsInteger);

    if sqlGibZasedKAP_OSEB.AsInteger <> 0 then
       sqlGibZasedProc_oseb.AsFloat := Round(sqlGibZasedNovo_oseb.AsInteger * 100 / sqlGibZasedKAP_OSEB.AsInteger);
  end;

end;

procedure TfrmGibanjeZased.grdGibanjeCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if (Field.FieldName = 'S_SOB') OR
     (Field.FieldName = 'P_SOB') OR
     (Field.FieldName = 'O_SOB') OR
     (Field.FieldName = 'ZAK_SOB') OR
     (Field.FieldName = 'Ostane_sob') OR
     (Field.FieldName = 'Novo_sob') OR
     (Field.FieldName = 'Prosto_sob') OR
     (Field.FieldName = 'Proc_sob') then begin
    AFont.Style := [fsBold];
    AFont.Color := clBlue;
  end
  else if
     (Field.FieldName = 'ZAK_POLNI') then begin
    AFont.Color := clBlue;
  end
  else if
     (Field.FieldName = 'S_OSEB') OR
     (Field.FieldName = 'P_OSEB') OR
     (Field.FieldName = 'O_OSEB') OR
     (Field.FieldName = 'ZAK_OSEB') OR
     (Field.FieldName = 'Ostane_oseb') OR
     (Field.FieldName = 'Novo_oseb') OR
     (Field.FieldName = 'Prosto_oseb') OR
     (Field.FieldName = 'Proc_oseb') then begin
    AFont.Style := [fsBold];
  end
  else if
     (Field.FieldName = 'PROM') then begin
    AFont.Style := [fsBold];
  end;

  if (rgOblika.ItemIndex = 0) AND (Field.FieldName = 'Novo_sob') AND (Kap_sob_prm<>0) then begin
    if Field.AsInteger > Kap_sob_prm then
      AFont.Color := clRed;
  end;

  if (rgOblika.ItemIndex = 0) AND (Field.FieldName = 'Novo_oseb') AND (Kap_lez_prm<>0) then begin
    if Field.AsInteger > Kap_lez_prm then
      AFont.Color := clRed;
  end;
end;

procedure TfrmGibanjeZased.cbZakupClick(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmGibanjeZased.cbKuhinjaClick(Sender: TObject);
begin
//  if rgOblika
  PostaviPregled(Self);
end;

procedure TfrmGibanjeZased.cbObratChange(Sender: TObject);
begin
  try
    with dmListe do begin
      IzbraniObrat := dmListe.SifraObrataIzPozicije(cbObrat.ItemIndex);

      TipProstora := 1;
      try
        dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                    'where inverti.prostor_id=0 '+
                     ' and inverti.OBRAT_ID = '+IntToStr(IzbraniObrat)+
                     ' and inverti.datum >= '+FormatSQLDate(DatumOd)+
                     ' and inverti.datum <= '+FormatSQLDate(DatumDo), 'dbRecepc');
        if not dmSQL.Prazno then
          TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
      except
      end;
    end;

    PostaviPregled(Self);
  except
  end;
end;

procedure TfrmGibanjeZased.cbVsiVezaniObratiClick(Sender: TObject);
begin
  if cbVsiVezaniObrati.Checked then begin
    if VezaniObratiGibanje_prm<>'' then
      lblVezaniObrati.Caption := SeznamVezanihObratovGibanje(dmListe.TekociObrat)
    else
      lblVezaniObrati.Caption := SeznamVezanihObratov(dmListe.TekociObrat)
  end
  else
    lblVezaniObrati.Caption := '';
  PostaviPregled(Self);
end;

procedure TfrmGibanjeZased.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmListe.PodajImeExcel(PotGosti_prm, 'GIBANJE_ZASEDENOSTI', ImeDat) then begin
        SaveToAscii(sqlGibZased,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlGibZased,PotGosti_prm+'GIBANJE_ZASEDENOSTI.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmGibanjeZased.edSifKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  Sif := 0;
  Naz := '';
  case Key of
    VK_F2     : begin
                  case rgOblika.ItemIndex of
                    1 : ListaDrzav(Sif,Naz);
                    2 : ListaKategorij(Sif,Naz);
                    3 : ListaTipovSob(IzbraniObrat,0,Sif,Naz);
                    4 : ListaTipovGosta(0,0, Sif,Naz);
                    5 : ListaTipovProgramov(0,0, Sif,Naz);
                    6 : ListaProdKanalov(0,0,0, Sif,Naz);
                  end;
                  OmejiSif := Sif;
                  edSif.Text := IntToStr(Sif);
                  edNaziv.Text := Naz;
                end;
    VK_BACK   : begin
                  OmejiSif := 0;
                  edSif.Text := '';
                  edNaziv.Text := '';
                end;
  end;
end;

procedure TfrmGibanjeZased.rgOblikaClick(Sender: TObject);
begin
  OmejiSif := 0;
  edSif.Text := '';
  edNaziv.Text := '';
  edSif.Visible := (rgOblika.ItemIndex > 0) AND (rgOblika.ItemIndex < 7);
  edNaziv.Visible := (rgOblika.ItemIndex > 0) AND (rgOblika.ItemIndex < 7);

  cbKuhinja.Enabled := rgOblika.ItemIndex = 0;
  if not cbKuhinja.Enabled then begin
    InitForm := true;
    cbKuhinja.Checked := false;
    InitForm := false;
  end;

  cbPrtljaga.Enabled := rgOblika.ItemIndex = 0;
  if not cbPrtljaga.Enabled then begin
    InitForm := true;
    cbPrtljaga.Checked := false;
    InitForm := false;
  end;
end;

procedure TfrmGibanjeZased.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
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

procedure TfrmGibanjeZased.edDoKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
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

procedure TfrmGibanjeZased.FormCreate(Sender: TObject);
begin
  if FormatDatum_prm<>'' then
    sqlGibZasedDATUM.DisplayFormat := FormatDatum_prm;
end;

procedure TfrmGibanjeZased.FormShow(Sender: TObject);
begin
  EditDatumOd.SetFocus;

end;

end.
