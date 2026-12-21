unit FormAvansiTRR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Mask, wwdbedit,
  Wwdotdot, Wwdbcomb, Buttons, Wwdbigrd, Wwdbgrid, Db, Wwdatsrc,
  wwdbdatetimepicker, Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Service1,uServiceProvider, System.ioutils, System.Types, System.StrUtils, System.UITypes, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, dxDateRanges, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxCheckBox, cxContainer, dxScrollbarAnnotations, Vcl.Menus, System.RegularExpressions, System.Generics.Collections;

type
  TfrmAvansiTRR = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    pnlGlava: TPanel;
    Panel2: TPanel;
    rgOblika: TRadioGroup;
    pnlBottomButtons: TPanel;
    BitBtn1: TButton;
    Label10: TLabel;
    cbStatus: TComboBox;
    Label3: TLabel;
    Label14: TLabel;
    edtSearch: TEdit;
    DatumOd: TwwDBDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    DatumDo: TwwDBDateTimePicker;
    btnTiskaj: TButton;
    sqlAvansi: TFDQuery;
    dsAvansi: TwwDataSource;
    sqlAvansiPLACILO_AI: TFloatField;
    sqlAvansiTRRACUN: TStringField;
    sqlAvansiBANKA: TStringField;
    sqlAvansiPARTIJA: TStringField;
    sqlAvansiPLACNIK: TStringField;
    sqlAvansiSKLIC: TStringField;
    sqlAvansiZNESEK: TFloatField;
    sqlAvansiDATUM_PLACILA: TDateTimeField;
    sqlAvansiBESEDILO: TStringField;
    sqlAvansiDATUM_UPDATE: TDateTimeField;
    sqlAvansiREZERVACIJA_ID: TFloatField;
    sqlAvansiVALUTA_ID: TFloatField;
    sqlAvansiOZNAKA: TStringField;
    sqlAvansiStats_opis: TStringField;
    sqlAvansiSTATUS: TFloatField;
    sqlAv: TFDQuery;
    sqlAvPLACILO_AI: TFloatField;
    sqlAvSKLIC: TStringField;
    sqlAvZNESEK: TFloatField;
    sqlAvVALUTA_ID: TFloatField;
    sqlAvDATUM_PLACILA: TDateTimeField;
    sqlAvansiOSEBA_ID: TFloatField;
    sqlAvansiNAZIV: TStringField;
    sqlAvPLACNIK: TStringField;
    pnlOpomba: TPanel;
    Label23: TLabel;
    btnPotrdiCakanje: TButton;
    edOpomba: TEdit;
    sqlAvansiOPOMBA: TStringField;
    pnlUvoz: TPanel;
    OpenPriloge: TOpenDialog;
    btnUploadDS: TButton;
    sqlAvansiOBRAT_ID: TFloatField;
    sqlAvansiSTIZPISKA: TStringField;
    Panel6: TPanel;
    btnPocistiIskanje: TButton;
    sqlAvSTIZPISKA: TStringField;
    btnAvansi: TButton;
    btnRocniPrenos: TButton;
    btnBrisanje: TButton;
    btnCakanje: TButton;
    btnIzlociAvans: TButton;
    btnVsebinaRez: TButton;
    btnSeznamRez: TButton;
    grdPlacila: TcxGrid;
    grdPlacila_tv: TcxGridDBTableView;
    grdPlacila_lv: TcxGridLevel;
    sqlAvansiNAV_SEND: TFloatField;
    sqlAvansiNAV_STATUS: TFloatField;
    grdPlacila_tvStats_opis: TcxGridDBColumn;
    grdPlacila_tvPLACNIK: TcxGridDBColumn;
    grdPlacila_tvSKLIC: TcxGridDBColumn;
    grdPlacila_tvZNESEK: TcxGridDBColumn;
    grdPlacila_tvOZNAKA: TcxGridDBColumn;
    grdPlacila_tvREZERVACIJA_ID: TcxGridDBColumn;
    grdPlacila_tvDATUM_UPDATE: TcxGridDBColumn;
    grdPlacila_tvDATUM_PLACILA: TcxGridDBColumn;
    grdPlacila_tvOPOMBA: TcxGridDBColumn;
    grdPlacila_tvBESEDILO: TcxGridDBColumn;
    grdPlacila_tvBANKA: TcxGridDBColumn;
    grdPlacila_tvPARTIJA: TcxGridDBColumn;
    grdPlacila_tvTRRACUN: TcxGridDBColumn;
    grdPlacila_tvNAZIV: TcxGridDBColumn;
    grdPlacila_tvVALUTA_ID: TcxGridDBColumn;
    grdPlacila_tvPLACILO_AI: TcxGridDBColumn;
    grdPlacila_tvSTATUS: TcxGridDBColumn;
    grdPlacila_tvOSEBA_ID: TcxGridDBColumn;
    grdPlacila_tvOBRAT_ID: TcxGridDBColumn;
    grdPlacila_tvSTIZPISKA: TcxGridDBColumn;
    grdPlacila_tvNAV_SEND: TcxGridDBColumn;
    grdPlacila_tvNAV_STATUS_DESC: TcxGridDBColumn;
    sqlAvansiNAV_STATUS_DESC: TStringField;
    grdPlacila_tvNAV_STATUS: TcxGridDBColumn;
    pnlFilter: TPanel;
    pnlFilterNAV: TPanel;
    Label4: TLabel;
    cbNavStatus: TComboBox;
    btNavIzberiVse: TButton;
    btNavPocistiVse: TButton;
    btnPrekliciCakanje: TButton;
    btnNavPoslji: TButton;
    btnRocnoUrejen: TButton;
    sqlAvansiPARTNER_ID: TFloatField;
    sqlAvansiPARTNER_DESCR: TStringField;
    sqlAvansiKNJ_KUPEC: TStringField;
    grdPlacila_tvPARTNER_ID: TcxGridDBColumn;
    grdPlacila_tvPARTNER_DESCR: TcxGridDBColumn;
    grdPlacila_tvKNJ_KUPEC: TcxGridDBColumn;
    chkBrezPartnerja: TcxCheckBox;
    sqlAvansiIBAN_PLACNIK: TStringField;
    sqlAvansiNAMEN: TStringField;
    grdPlacila_tvIBAN_PLACNIK: TcxGridDBColumn;
    grdPlacila_tvNAMEN: TcxGridDBColumn;
    pmMeni: TPopupMenu;
    pmMeniPocistiPartnerja: TMenuItem;
    sqlAvansiKNJIG_SIFRA: TStringField;
    grdPlacila_tvKNJIG_SIFRA: TcxGridDBColumn;
    sqlAvNAV_STATUS: TFloatField;
    sqlAvBESEDILO: TStringField;
    sqlAvNAMEN: TStringField;
    gpGumbi: TGridPanel;
    brRocniPrenosDogodek: TButton;
    btnVsebinaDogodek: TButton;
    sqlAvansiMICEGL_AI: TFloatField;
    grdPlacila_tvMICEGL_AI: TcxGridDBColumn;
    btnSeznamDog: TButton;
    sqlAvansiSKLIC2: TStringField;
    sqlAvSKLIC2: TStringField;
    grdPlacila_tvSKLIC2: TcxGridDBColumn;
    procedure grdNapotKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdNapotEnter(Sender: TObject);
    procedure grdNapotCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure grdNapotKeyPress(Sender: TObject; var Key: Char);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnRocniPrenosClick(Sender: TObject);
    procedure btnVsebinaRezClick(Sender: TObject);
    procedure btnSeznamRezClick(Sender: TObject);
    procedure sqlAvansiCalcFields(DataSet: TDataSet);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnAvansiClick(Sender: TObject);
    procedure grdNapotDblClick(Sender: TObject);
    procedure grdNapotTitleButtonClick(Sender: TObject;
      AFieldName: String);
    procedure grdNapotCalcTitleAttributes(Sender: TObject;
      AFieldName: String; AFont: TFont; ABrush: TBrush;
      var ATitleAlignment: TAlignment);
    procedure btnIzlociAvansClick(Sender: TObject);
    procedure btnCakanjeClick(Sender: TObject);
    procedure btnPotrdiCakanjeClick(Sender: TObject);
    procedure pnlOpombaExit(Sender: TObject);
    procedure btnUploadDSClick(Sender: TObject);
    procedure btnPocistiIskanjeClick(Sender: TObject);
    procedure cbStatusChange(Sender: TObject);
    procedure Panel2Exit(Sender: TObject);
    procedure rgOblikaClick(Sender: TObject);
    procedure DatumOdChange(Sender: TObject);
    procedure DatumDoChange(Sender: TObject);
    procedure edtSearchChange(Sender: TObject);
    procedure pnlGlavaEnter(Sender: TObject);
    procedure grdPlacila_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure grdPlacila_tvEditing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grdPlacilaEnter(Sender: TObject);
    procedure grdPlacila_tvKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdPlacila_tvKeyPress(Sender: TObject; var Key: Char);
    procedure grdPlacila_tvNAV_SENDPropertiesEditValueChanged(Sender: TObject);
    procedure grdPlacila_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnPrekliciCakanjeClick(Sender: TObject);
    procedure cbNavStatusChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnNavPosljiClick(Sender: TObject);
    procedure btNavIzberiVseClick(Sender: TObject);
    procedure btNavPocistiVseClick(Sender: TObject);
    procedure btnRocnoUrejenClick(Sender: TObject);
    procedure grdPlacila_tvCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure chkBrezPartnerjaPropertiesEditValueChanged(Sender: TObject);
    procedure edOpombaChange(Sender: TObject);
    procedure edOpombaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdPlacila_tvCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure pmMeniPocistiPartnerjaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure brRocniPrenosDogodekClick(Sender: TObject);
    procedure btnVsebinaDogodekClick(Sender: TObject);
    procedure btnSeznamDogClick(Sender: TObject);
  private
    { Private declarations }
    OrderBy : string;
    wsNew: Service1Soap;
    odgovorWS: ResponseType;
    minRezervID, maxRezervID: integer;
    sufixesRez, sufixesMice, sufixesRezPhobs: TStringList;
    curTopRec, curRec: integer;
    logFile : TextFile;
    doLog: Boolean;
    procedure PostaviPregled;
    function PoisciRezervacijo(sklic, sklic2, placnik : string; ID,Valuta : integer; Znesek : double; pNamen: string) : Integer;
    function ZnesekRezervacijeOK(ID, Rez,Valuta : integer; Znesek : double; var ZB,ZN : double) : boolean;
    function ZapisiAvans(Rez, Valuta: integer; Znesek: double; DatPlac: TDateTime) : boolean; overload;
    function ZapisiAvans(Rez, Valuta: integer; Znesek: double; DatPlac: TDateTime; StIzpiska: string) : boolean; overload;
    function PobrisiAvansRezervacija(Rez,Poz,RacAvansId,TipPlacila : integer; Znesek : double) : boolean;
    function PobrisiAvansDogodek(pDogID, pPlacnikID, pPlaciloAi, valuta: integer; Znesek : double) : boolean;
    procedure PripraviSklicSuffixesRez();
    procedure PripraviSklicSuffixesRezPhobs();
    procedure PripraviSklicSuffixesMice();
    procedure PostaviGumbe;
    procedure PripraviPodatkeZaNAV(pAvansAi: Integer; pRezervacijaId: Integer);
    procedure PripraviPodatkeZaNAVdogodek(pAvansAi, pPogodbaID, pMiceGlaAI, pPlacnikID, pStrmID: Integer);
    procedure ShraniPozicijoVGridu;
    procedure NaloziPozicijoVGridu;
    function CountOfStringOccurrences(const SubStr, s: string): Integer;
    function FindCharsInString(const Chars, s: string; startWithPos: Integer): integer;
    //function PoisciDogodek(sklic: string; var placnik:Integer; ID, Valuta : integer; Znesek : double; pNamen: string) : Integer;
    function PoisciDogodek(sklic, sklic2: string; var placnik_id:Integer; Valuta: integer; Znesek: double; pNamen: string; var dogNaziv, placNaziv: string; var pPogID, pStrmID: Integer): Integer;
    function ZapisiAvansDogodek(pDogodekID: Integer; pPlacnikID: Integer; Valuta: integer; Znesek: double; DatPlac: TDateTime; StIzpiska: string; Sklic: string): boolean;
  public
    { Public declarations }
    procedure Prikaz;
    var frmShowModal: Boolean;
  end;

var
  frmAvansiTRR: TfrmAvansiTRR;
  flgReloadGridOnEnter, flgOpombaEdited: Boolean;

implementation


uses
  AppGlob, UnitListeREC, UnitKonvertSQL, Global_params, DataRezervacije,
  DialogRezervacije, RecpGlob, DataSQL, FormRezervacije, DataPlacilaRez,
  DataKronologija, DataDolocila, DataTecaji, DataStor_Cenik,
  {$IFDEF PROGRAM_PRODAJA}Globals1, DialogMiceGl, DataMICE,{$ENDIF}
  DataStoritveRezervacije, FormListaRezAvans, UnitPrevod, DataAIOsnovaSeqRCP, FormStylesRcp, cxDataUtils, StrFunc;

{$R *.DFM}

procedure TfrmAvansiTRR.PostaviPregled;
var curRec: Integer;
begin

  curRec := sqlAvansi.RecNo;

  sqlAvansi.Close;
//  sqlAvansi.sql.Text := 'SELECT 0 AS NAV_SEND, NAV_STATUS, EUVOZPLACIL.*, VALUTA.OZNAKA, OSEBJE.NAZIV ' +
//                        'FROM EUVOZPLACIL ' +
//                        'LEFT OUTER JOIN VALUTA ON EUVOZPLACIL.VALUTA_ID = VALUTA.VALUTA_ID ' +
//                        'LEFT OUTER JOIN OSEBJE ON EUVOZPLACIL.OSEBA_ID = OSEBJE.OSEBA_ID ' +
//                        'WHERE 1 = 1 ';

  sqlAvansi.sql.Text := 'SELECT NAV_STATUS, ';
  if MsSql
    then sqlAvansi.sql.Text := sqlAvansi.sql.Text + 'CASE COALESCE(NAV_STATUS, 0) WHEN 0 THEN 0.0 ELSE 1.0 END AS NAV_SEND, '
    else sqlAvansi.sql.Text := sqlAvansi.sql.Text + 'CASE NAV_STATUS WHEN 0 THEN 0 ELSE 1 END AS NAV_SEND, ';
  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
    'CASE NAV_STATUS '+
    '  WHEN 1 THEN ''Za pošiljanje'' '+
    '  WHEN 5 THEN ''Poslano'' '+
    '  WHEN 6 THEN ''Roèno poslano'' '+
    '  WHEN 10 THEN ''Napaka'' '+
    ' ELSE  ''Neposlan'' END';
  if MsSql
    then sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' + CASE WHEN (P.NAV_STATUS_DESC IS NULL OR P.NAV_STATUS_DESC = '''') THEN '''' ELSE  ''-'' + P.NAV_STATUS_DESC END AS NAV_STATUS_DESC, '
    else sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' || CASE WHEN (P.NAV_STATUS_DESC IS NULL OR P.NAV_STATUS_DESC = '''') THEN '''' ELSE  ''-'' || P.NAV_STATUS_DESC END AS NAV_STATUS_DESC, ';
  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
    'P.PLACILO_AI, '+
    'P.TRRACUN, '+
    'P.BANKA, '+
    'P.PARTIJA, '+
    'P.PLACNIK, '+
    'P.SKLIC, '+
    'P.ZNESEK, '+
    'P.VALUTA_ID, '+
    'P.DATUM_PLACILA, '+
    'P.BESEDILO, '+
    'P.STATUS, '+
    'P.DATUM_UPDATE, '+
    'P.REZERVACIJA_ID, '+
    'P.OSEBA_ID, '+
    'P.OBRAT_ID, '+
    'P.STIZPISKA, '+
    'P.OPOMBA, '+
    'V.OZNAKA, '+
    'O.NAZIV, '+
    'P.PARTNER_ID, '+
    'R.NAZIV AS PARTNER_DESCR, '+
    'R.KNJ_KUPEC, '+
    'P.IBAN_PLACNIK, '+
    'P.NAMEN, '+
    'P.KNJIG_SIFRA, '+
    'P.MICEGL_AI, '+
    'P.SKLIC2 '+
    'FROM EUVOZPLACIL P '+
    'LEFT OUTER JOIN VALUTA V ON P.VALUTA_ID = V.VALUTA_ID '+
    'LEFT OUTER JOIN OSEBJE O ON P.OSEBA_ID = O.OSEBA_ID '+
    'LEFT OUTER JOIN PARTNER R ON P.PARTNER_ID = R.PARTNER_ID '+
    'WHERE 1 = 1';

  if rgOblika.ItemIndex = 0 then begin
    if DatumOd.Date <> 0 then
      sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND P.DATUM_PLACILA >= '+FormatSQLDate(DatumOd.Date);

    if DatumDo.Date <> 0 then
      sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND P.DATUM_PLACILA < '+FormatSQLDate(DatumDo.Date+1);
  end
  else begin
    if DatumOd.Date <> 0 then
      sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND P.DATUM_UPDATE >= '+FormatSQLDate(DatumOd.Date);

    if DatumDo.Date <> 0 then
      sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND P.DATUM_UPDATE < '+FormatSQLDate(DatumDo.Date+1);
  end;

  case cbStatus.ItemIndex of
    // Odprti
    0 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND COALESCE(P.STATUS,0) in (0,1,6)';
    // Zakljuèeni avansi
    1 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND COALESCE(P.STATUS,0) in (2,3,4,7)';
    // Vsi avansi
    2 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND COALESCE(P.STATUS,0) <> 5';
    // Izloèeni avansi
    3 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND COALESCE(P.STATUS,0) = 5';
  end;

  if edtSearch.Text <> '' then
  begin
    sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND (UPPER(P.PLACNIK) LIKE ''%' + edtSearch.Text + '%'' OR UPPER(P.SKLIC) LIKE ''%' + edtSearch.Text + '%'' OR UPPER(P.STIZPISKA) LIKE ''%' + edtSearch.Text + '%'')';
  end;

  if Prenos_avansov_v_NAV_prm then
  begin
    case cbNavStatus.ItemIndex of
      // Vsi zapisi
      0 : ;
      // Neposlani
      1 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND COALESCE(P.NAV_STATUS,0) = 0';
      // Za pošiljanje
      2 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND COALESCE(P.NAV_STATUS,0) = 1';
      // Poslani
      3 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND COALESCE(P.NAV_STATUS,0) in (5,6)';
      // Napake
      4 : sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND COALESCE(P.NAV_STATUS,0) = 10';
    end;
    if chkBrezPartnerja.Checked then sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' AND COALESCE(P.PARTNER_ID,0) = 0';
  end;

  if (OrderBy = 'DATUM_PLACILA') or (OrderBy = 'DATUM_UPDATE') then
    sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' ORDER BY '+OrderBy+' DESC'
  else if OrderBy = 'Stats_opis' then
    sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' ORDER BY P.STATUS'
  else if OrderBy <> '' then
    sqlAvansi.sql.Text := sqlAvansi.sql.Text + ' ORDER BY '+OrderBy;

  sqlAvansi.sql.Text := KonvertSQL.Prevedi_SQL(sqlAvansi.sql.Text);

  {case rgOblika.ItemIndex of
    0 :  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
                                       ' ORDER BY NAPOTNICA_ID';
    1 :  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
                                       ' ORDER BY NAZIV_OSEBA';
    2 :  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
                                       ' ORDER BY DAT_PREJEM';
    3 :  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
                                       ' ORDER BY DAT_IZDAJE';
    4 :  sqlAvansi.sql.Text := sqlAvansi.sql.Text +
                                       ' ORDER BY DAT_VELJAV';
  end;}

  sqlAvansi.Open;
  sqlAvansi.RecNo := curRec;
end;

procedure TfrmAvansiTRR.Prikaz;
var v_sql: string;
begin
  if MsSql
    then  v_sql := 'SELECT MIN(REZERVACIJA.REZERVACIJA_ID) AS MINR, MAX(REZERVACIJA.REZERVACIJA_ID) AS MAXR ' +
                  'FROM REZERV_DOLOCILA ' +
                  'INNER JOIN REZERVACIJA ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID ' +
                  'WHERE REZERV_DOLOCILA.DATUM_ZAC >= GETDATE() ' +
                  '  AND REZERVACIJA.DAT_REZERVACIJA BETWEEN DATEADD(DD, -30, GETDATE()) AND DATEADD(DD, 30, GETDATE())'
    else v_sql := 'SELECT MIN(REZERVACIJA.REZERVACIJA_ID) AS MINR, MAX(REZERVACIJA.REZERVACIJA_ID) AS MAXR ' +
                  'FROM REZERV_DOLOCILA ' +
                  'INNER JOIN REZERVACIJA ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID ' +
                  'WHERE REZERV_DOLOCILA.DATUM_ZAC >= CURRENT_DATE ' +
                  '  AND REZERVACIJA.DAT_REZERVACIJA BETWEEN CURRENT_DATE - 30 AND CURRENT_DATE + 30';

//  dmSQL.Query(KonvertSQL.Prevedi_SQL('SELECT MIN(REZERVACIJA.REZERVACIJA_ID) AS MINR, MAX(REZERVACIJA.REZERVACIJA_ID) AS MAXR ' +
//                                      'FROM REZERV_DOLOCILA ' +
//                                      'INNER JOIN REZERVACIJA ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID ' +
//                                      'WHERE REZERV_DOLOCILA.DATUM_ZAC >= CURRENT_DATE ' +
//                                      '  AND REZERVACIJA.DAT_REZERVACIJA BETWEEN CURRENT_DATE - 30 AND CURRENT_DATE + 30'), 'dbRecepc');
  dmSQL.Query(v_sql, 'dbRecepc');
  if (not dmSQL.Prazno) then
  begin
    minRezervID := dmSQL.SQL.FieldByName('MINR').AsInteger;
    maxRezervID := dmSQL.SQL.FieldByName('MAXR').AsInteger;
  end;
  if (minRezervID = 0) or (maxRezervID = 0) then
  begin
    dmSQL.Query('SELECT MAX(REZERVACIJA_ID) AS MAXR FROM REZERV_DOLOCILA', 'dbRecepc');
    if (not dmSQL.Prazno) then
    begin
      minRezervID := dmSQL.SQL.FieldByName('MAXR').AsInteger;
      maxRezervID := minRezervID;
    end
  end;

  PripraviSklicSuffixesRez();
  PripraviSklicSuffixesRezPhobs();
  PripraviSklicSuffixesMice();

  edtSearch.Text := '';
  pnlOpomba.Visible := false;

  btnAvansi.Visible := PrenosAvansAvtomatski_prm;

  cbStatus.ItemIndex := 0; //cbStatus.Items.Count - 2;
  {cbStatus.ItemIndex := 0;}

  cbNavStatus.ItemIndex := 0;

  rgOblika.ItemIndex := 0;
  OrderBy := 'PLACILO_AI';

//  if ActiveControl <> grdNapot then
//    PostaviPregled
//  else
//    ActiveControl := grdNapot;

  if ActiveControl <> grdPlacila then
    PostaviPregled
  else
    ActiveControl := grdPlacila;

//  if not Self.Visible then Show;
   if frmShowModal
    then ShowModal
    else if not Self.Visible then Show;

end;

procedure TfrmAvansiTRR.grdNapotKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Delete : begin
                  Key := 0;
                  btnBrisanjeClick(Sender);
                end;
    VK_Insert : begin
                  Key := 0;
                  btnRocniPrenosClick(Sender);
                end;
    VK_RETURN : begin
                  Key := 0;
                  btnRocniPrenosClick(Sender);
                end;
  end;
end;

procedure TfrmAvansiTRR.grdNapotDblClick(Sender: TObject);
begin
  btnRocniPrenosClick(Sender);
end;

procedure TfrmAvansiTRR.grdNapotEnter(Sender: TObject);
begin
  if flgReloadGridOnEnter then PostaviPregled;
  flgReloadGridOnEnter := True;
end;


procedure TfrmAvansiTRR.grdNapotCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if not Highlight then
    case sqlAvansiSTATUS.AsInteger of
      1    :  AFont.Color := clRed;
      2    :  AFont.Color := clBlue;
      3    :  AFont.Color := clGreen;
      6    :  AFont.Color := clGray; //clOlive;//clFuchsia;
      else ;
    end;
end;

procedure TfrmAvansiTRR.grdNapotKeyPress(Sender: TObject; var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

   { if IsNumber(Niz) then
      sqlAvansi.Locate('ZNESEK',StrToInt(Niz),[])
    else }
      Result := sqlAvansi.Locate('PLACNIK',Niz,[loPartialKey]);
  end;

begin
  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
    edtSearch.Text := edtSearch.Text+Key;
    edtSearch.SelStart := Length(edtSearch.Text)+1;
    if not SearchSQL(edtSearch.Text) then
      edtSearch.Text := '';
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edtSearch.Text<>'' then begin
      edtSearch.Text := '';
      Key := #0;
    end;
  end;
end;

procedure TfrmAvansiTRR.btnTiskajClick(Sender: TObject);
begin
 { try
    if frmIzpisNapotnic = nil then begin
      frmIzpisNapotnic:=TfrmIzpisNapotnic.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzpisNapotnic');
      Prevedi_formo(14, frmIzpisNapotnic);
    end;

    TiskajNapotnice;
  finally
    frmIzpisNapotnic.Free;
    frmIzpisNapotnic:=Nil;
  end; }
end;

procedure TfrmAvansiTRR.btnUploadDSClick(Sender: TObject);
var
//  Bytes : TByteDynArray; //
//  afile: file of byte;
//  buffer: array of byte;
//  i, j: Integer;
  mojuvoz: TArray<System.Byte>;
begin
  if wsNew = nil then
    wsNew := GetService1Soap;
  try
    Openpriloge.execute;
  except
  end;

  try
    try
      if Openpriloge.FileName <> '' then
      begin
        mojuvoz := TFile.ReadAllBytes(Openpriloge.FileName);
        odgovorws := wsNew.HisUvozPlacil(mojuvoz);
        if odgovorws <> nil then
        begin
         if odgovorws.fault <> '' then
           ShowMessage(odgovorWS.fault);
        end;
        PostaviPregled;
        flgReloadGridOnEnter := False;
      end;
    except
      on E:Exception do
      begin
        ShowMessage(E.Message);
      end;
    end;
  finally
  end;
end;

function TfrmAvansiTRR.PoisciDogodek(sklic, sklic2: string; var placnik_id:Integer; Valuta: integer; Znesek: double; pNamen: string; var dogNaziv, placNaziv: string; var pPogID, pStrmID: Integer): Integer;
var
  OK : boolean;
  s: Integer;
  dog_placList: TStringList;
  dogID, placID: Integer;
  dmSQL1: TdmSql;

  procedure Iz_sklica (pSklic: string);
  var
    S : string;
    i: Integer;
    flg: Boolean;
  begin

    try
      // Sklic ki ima kodo za mice plaèilo na koncu
      if SufixSklicaZaMice_prm <> '' then
      begin

        S := Trim(pSklic);
        // sufixes pripravimo pri prikazu okna
        if (S <> '') then
        begin
          // Odstranimo vse dvojne presledke v sklicu
          S := StringReplace(S, '  ', ' ', [rfReplaceAll, rfIgnoreCase]);
          S := StringReplace(S, '  ', ' ', [rfReplaceAll, rfIgnoreCase]);
          S := StringReplace(S, '  ', ' ', [rfReplaceAll, rfIgnoreCase]);
          S := StringReplace(S, '  ', ' ', [rfReplaceAll, rfIgnoreCase]);

          // Odrežemo SI kodo
          if (LeftStr(S, 4) = 'SI00') or (LeftStr(S, 4) = 'SI99') then S := S.Substring(4).Trim;
          //  Potemo mora biti že številka glave dogodka zato porežemo vodilne nièle
          if LeftStr(S, 1) = '0' then
          begin
            flg := True;
            while flg do
            begin
              if LeftStr(S, 1) = '0' then S := S.Substring(1).Trim;
              if LeftStr(S, 1) <> '0' then flg := False;
            end;
          end;
          // Èe imamo neki sufix, ki nam pove da gre za mice plaèilo
          if sufixesMice.Count > 0 then
          begin
            for i := 0 to sufixesMice.Count - 1 do
            begin
              // Najprej preverimo èe sufix sploh obstaja v tekstu in je na koncu
              if (Pos(sufixesMice[i], S) > 0) and EndsStr(sufixesMice[i], S) then
              begin
                  // Odrežemo od najdenega dalje
                  S := LeftStr(S, Pos(sufixesMice[i], S, Length(S) - Length(sufixesMice[i])  + 1) - 1);
                  Break; // Ne išèi veè dalje.
              end;
            end;
          end;
        end;

        // Èe vsebuje - ali presledek je to loènica med id dogodka in plaènikom
        if S <> '' then
        begin
          S := Trim(S);
          dog_placList := TStringList.Create;
          // Pripravimo èe bi bil namesto - mogoèe presledek
          if (AnsiPos('-', S) > 0) and (AnsiPos(' ', S) > 0)
            then s := StringReplace(S, ' ', '', [rfReplaceAll, rfIgnoreCase])
          else if (AnsiPos('-', S) = 0) and (AnsiPos(' ', S) > 0)
            then S := StringReplace(S, ' ', '-', [rfReplaceAll, rfIgnoreCase]);

          if AnsiPos('-', S) > 0 then
          begin
             dog_placList.Clear;
             dog_placList.Delimiter       := '-';
             dog_placList.StrictDelimiter := True; // Requires D2006 or newer.
             dog_placList.DelimitedText   := S;
          end;

          if dog_placList.Count = 2 then
          begin
            try
              dogID := StrToInt(dog_placList[0]);
              placID := StrToInt(dog_placList[1]);
            except

            end;
          end;
        end;

      end;
    except

    end;
  end;


begin
  Result := 0;
  placnik_id := 0;

  dogID := 0;
  placID := 0;
  dogNaziv := '';
  placNaziv := '';
  pPogID := 0;

  Iz_sklica(sklic);

  if (dogID = 0)  and (placID = 0) then Iz_sklica(sklic2);

  // Kontrola èe glava dogodka in partner zares obstajata
  if (dogID > 0)  and (placID > 0) then
  begin
    dmSQL1:=TdmSql.Create(nil);
    dmSQL1.Query('SELECT DISTINCT * FROM ( ' +
                     'SELECT MICE_GL.POGODBA_ID, MICE_GL_PLACNIKI.MICEGL_AI, MICE_GL.NAZIV, MICE_GL_PLACNIKI.PLACNIK_ID, PARTNER.NAZIV AS PLACNIK_NAZIV, MICE_GL.STRM_ID FROM MICE_GL_PLACNIKI ' +
                     'LEFT JOIN MICE_GL ON MICE_GL.MICEGL_AI = MICE_GL_PLACNIKI.MICEGL_AI ' +
                     'LEFT JOIN PARTNER ON PARTNER.PARTNER_ID = MICE_GL_PLACNIKI.PLACNIK_ID ' +
                     'WHERE MICE_GL_PLACNIKI.MICEGL_AI = ' + IntToStr(dogID) + ' AND MICE_GL_PLACNIKI.PLACNIK_ID = ' + IntToStr(placID) +
                     ' UNION ALL ' +
                     'SELECT MICE_GL.POGODBA_ID, MICE_GL.MICEGL_AI, MICE_GL.NAZIV, MICE_GL.PLACNIK_ID, PARTNER.NAZIV AS PLACNIK_NAZIV, MICE_GL.STRM_ID FROM MICE_GL '+
                     'LEFT JOIN PARTNER ON PARTNER.PARTNER_ID = MICE_GL.PLACNIK_ID '+
                     'WHERE MICE_GL.MICEGL_AI = ' + IntToStr(dogID) + ' AND MICE_GL.PLACNIK_ID = ' + IntToStr(placID) +
                    ') X ', 'dbRecepc');
    if not (dmSQL1.Prazno) then
    begin
      Result := dogID;
      placnik_id := placID;
      dogNaziv := dmSQL1.SQL.FieldByName('NAZIV').AsString;
      placNaziv := dmSQL1.SQL.FieldByName('PLACNIK_NAZIV').AsString;
      pPogID := dmSQL1.SQL.FieldByName('POGODBA_ID').AsInteger;
      pStrmID := dmSQL1.SQL.FieldByName('STRM_ID').AsInteger;
    end;
  end;

end;

function TfrmAvansiTRR.PoisciRezervacijo(sklic, sklic2, placnik : string; ID,Valuta : integer; Znesek : double; pNamen: string) : Integer;
var
  OK : boolean;
  ZnB,ZnN : double;
  temp: string;
  s,k: Integer;
  tuja_sifra: string;

  esc: string;
  parts: TArray<string>;
  joined: string;
  regExSearchStr: string;
  matches: TMatchCollection;
  m: TMatch;

  procedure Iz_sklica (pSklic: string);
  var
    S, najden_sufix : string;
    I,P,L, rezLength : Integer;
    flg: Boolean;

  begin
    try
      // Sklic ki ima kodo za rezervacijo na zaèetku
      if SufixSklicaZaRezervacijo_prm = '' then
      begin
        S := pSklic;
        {for I:=1 to 2 do begin}
          P := Pos('-',S);
          if P=1 then exit;
          L := Length(S)-P;
          S := Copy(S, P+1, L);
          {S := Copy(S, Pos('-',S)+1, Length(S)-Pos('-',S)-1);}
        {end;}

        P := Pos('-',S);
        if P=1 then exit;

        L := Length(S)-P;
        if Trim(Copy(S, P+1, L)) <> PriponaSlikca_prm {'9'} then Exit;

        S := Copy(S, 1, P-1);
        Result := StrToInt(Trim(S));
      end else
      // Sklic ki ima kodo za rezervacijo na koncu
      begin
        S := pSklic;
        rezLength := IntToStr(maxRezervID).Length;
        // sufixes pripravimo pri prikazu okna
        if (S <> '') then
        begin
          // Odstranimo vse presledke v sklicu
          StringReplace(S, ' ', '', [rfReplaceAll, rfIgnoreCase]);

          // Odrežemo SI kodo
          if (LeftStr(S, 4) = 'SI00') or (LeftStr(S, 4) = 'SI99') then S := S.Substring(4).Trim;
          //  Potemo mora biti že številka rezervacije zato porežemo vodilne nièle
          if LeftStr(S, 1) = '0' then
          begin
            flg := True;
            while flg do
            begin
              if LeftStr(S, 1) = '0' then S := S.Substring(1).Trim;
              if LeftStr(S, 1) <> '0' then flg := False;
            end;
          end;
          // Èe imamo neki sufix, ki nam pove da gre za rezervacijo
          if sufixesRez.Count > 0 then
          begin
            for i := 0 to sufixesRez.Count - 1 do
            begin
              // Najprej preverimo èe sufix sploh obstaja v tekstu in je na koncu
              if (Pos(sufixesRez[i], S) > 0) and EndsStr(sufixesRez[i], S) then
              begin
                // Poišèemo prvo ponovitev, ki je daljša od dolžine številke rezervacije
                if (Pos(sufixesRez[i], S, rezLength + 1) > 0) then
                begin
                  // Odrežemo od najdenega dalje
                  S := LeftStr(S, Pos(sufixesRez[i], S, rezLength + 1) - 1);
                  najden_sufix := sufixesRez[i];
                  Break; // Ne išèi veè dalje.
                end;
              end;
            end;
            // Èe je dolžina še vedno daljša od maksimalne potem gre za verzijo ponudbe
            // Verzije ne pridobivamo, ker jo za enkrat nikamor ne zapisujemo
            if (S.Length > rezLength) and (najden_sufix <> '') then
            begin
              // Porežemo na dolžino rezervacije
              if S.Length > rezLength
                then S := LeftStr(S, rezLength);
            end;
            //NE!!! ÈE NE NAJDE SUFIXA, ker smo v SufixSklicaZaRezervacijo_prm parametru. Sufix obvezno mora biti!!!
//          end
//          else
//          // drugaèe probajmo odrezat celotno levo stran za dolžino številke rezervacije
//          begin
//            if S.Length > rezLength
//              then S := LeftStr(S, rezLength);
          end;
          
//          Result := StrToInt(Trim(S));
          if (S <> '') and (najden_sufix <> '')
            then Result := StrToInt(Trim(S))
            else Result := 0;
        end;
      end;
    except
    end;
  end;

  procedure Iz_TujeSifre(pTujaSifra: string);
  begin
    // Za enkrat samo phobs, ker se zaène z PH
    if pTujaSifra.StartsWith('PH') then
    begin
      dmSQL.Query('SELECT REZERVACIJA_ID FROM REZERVACIJA WHERE TUJA_SIFRA = '+QuotedStr(pTujaSifra), 'dbRecepc');
      if not (dmSQL.Prazno) then Result := dmSQL.SQL.Fields[0].AsInteger;
    end;
  end;

  procedure Iz_sklicaPhobs (pSklic: string);
  var
    S, najden_sufix : string;
    I,P,L, miceLength : Integer;
    flg: Boolean;
  begin

    tuja_sifra := '';
    najden_sufix := '';

    try
      // Sklic ki ima kodo za mice plaèilo na koncu
      if SufixSklicaZaRezervacijoPhobs_prm <> '' then
      begin

        S := Trim(pSklic);
        // sufixes pripravimo pri prikazu okna
        if (S <> '') then
        begin
          // Odstranimo vse dvojne presledke v sklicu
          S := StringReplace(S, '  ', ' ', [rfReplaceAll, rfIgnoreCase]);
          S := StringReplace(S, '  ', ' ', [rfReplaceAll, rfIgnoreCase]);
          S := StringReplace(S, '  ', ' ', [rfReplaceAll, rfIgnoreCase]);
          S := StringReplace(S, '  ', ' ', [rfReplaceAll, rfIgnoreCase]);

          // Odrežemo kodo države + 00 Od phobsa lahko dobimo katerokoli državo
          if (S.Substring(2,2) = '00') or (S.Substring(2,2) = '99') then
          begin
            S := S.Substring(4).Trim;
          end else if (Pos(' ', S) > 0) then
          begin
            //poskusimo najt prvi presledek in nastavimo S od presledka dalje
            S := S.Substring(Pos(' ', S)).Trim;
          end else
          begin
            // Drugaèe ne morem ugotovit zaèetka tuje šifre
            S := '';
          end;
          //  Potemo mora biti že številka phobs rezervacije
          S := Trim(S);
          // Èe imamo neki sufix, ki nam pove da gre za phobs plaèilo
          if sufixesRezPhobs.Count > 0 then
          begin
            for i := 0 to sufixesRezPhobs.Count - 1 do
            begin
              // Najprej preverimo èe sufix sploh obstaja v tekstu in je na koncu
              if (Pos(sufixesRezPhobs[i], S) > 0) and EndsStr(sufixesRezPhobs[i], S) then
              begin
                  // Odrežemo od najdenega dalje
                  S := LeftStr(S, Pos(sufixesRezPhobs[i], S, Length(S) - Length(sufixesRezPhobs[i])  + 1) - 1);
                  najden_sufix := sufixesRezPhobs[i];
                  Break; // Ne išèi veè dalje.
              end;
            end;
          end;
        end;

        if (S <> '') and (najden_sufix <> '') then
        begin
          S := Trim(S);
          S := 'PH' + S;
          tuja_sifra := S;
        end;

      end;
    except

    end;
  end;

  procedure Iz_placnika;
  var
    dmSQL1 : TdmSql;
    Stavek,P1,P2 : string;
    P : integer;

    procedure ZapisiListoRez;
    var
      i : integer;
    begin
      with frmListaRezAvans do begin
        cdsListaRez.Close;
        cdsListaRez.CreateDataSet;

        dmSQL1.SQL.First;

        while (not dmSQL1.SQL.EOF) {AND (not OK)} do begin

          dmGlaveRezervacij.AktivnaRezerv := dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
          dmGlaveRezervacij.tblGlaveRezervacij.Close;
          dmGlaveRezervacij.tblGlaveRezervacij.Open;

          OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
          if OK then
            OK := ZnesekRezervacijeOK(2, dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger, Valuta, Znesek, ZnB,ZnN);
            if OK then
              try
                cdsListaRez.insert;
                for i:=0 to dmSQL1.SQL.FieldCount-1 do
                  cdsListaRez.fields[i] := dmSQL1.SQL.Fields[i];
                cdsListaRezVREDNOST.AsFloat := ZnB;
                cdsListaRezNETO_VREDNOST.AsFloat := ZnN;
                cdsListaRez.post;
              except
              end;

          dmSQL1.SQL.Next;
        end;

        if (frmListaRezAvans.ShowModal = mrOK) AND (cdsListaRezREZERVACIJA_ID.AsInteger<>0) then begin
          Result := cdsListaRezREZERVACIJA_ID.AsInteger;

          dmGlaveRezervacij.AktivnaRezerv := Result;
          dmGlaveRezervacij.tblGlaveRezervacij.Close;
          dmGlaveRezervacij.tblGlaveRezervacij.Open;

          if not dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=Result then
            Result := 0;
        end
        else
          Result := 0;
      end;
    end;

  begin
    dmSQL1:=TdmSql.Create(nil);

    dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                 'select * from ( '+
                 'select distinct REZERVACIJA.REZERVACIJA_ID, Upper(LTrim(RTrim(REZERVACIJA.NAZIV_OSEBA))) as OSEBA, '+
                                 'REZERVACIJA.PARTNER_ID, Upper(LTrim(RTrim(PARTNER.NAZIV))) as PARTNER, 0.0 as VREDNOST, 0.0 as NETO_VREDNOST '+
                 ' from REZERV_DOLOCILA, REZERVACIJA left outer join PARTNER on REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID '+
                 ' where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                   ' and nvl(REZERV_DOLOCILA.STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+
                   ' and REZERV_DOLOCILA.DATUM_KON >='+FormatSQLDate(Date - PrenosAvans_DniNazaj_prm) +
                 ') R '+
                 'where OSEBA LIKE '+#39+'%'+ AnsiUpperCase(Trim(DvaApostrofa(placnik))) +'%'+#39), 'dbRecepc');

    if (dmSQL1.Prazno) then begin
      dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                   'select * from ( '+
                   'select distinct REZERVACIJA.REZERVACIJA_ID, Upper(LTrim(RTrim(REZERVACIJA.NAZIV_OSEBA))) as OSEBA, '+
                                   'REZERVACIJA.PARTNER_ID, Upper(LTrim(RTrim(PARTNER.NAZIV))) as PARTNER, 0.0 as VREDNOST, 0.0 as NETO_VREDNOST '+
                   ' from REZERV_DOLOCILA, REZERVACIJA left outer join PARTNER on REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID '+
                   ' where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                     ' and nvl(REZERV_DOLOCILA.STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+
                     ' and REZERV_DOLOCILA.DATUM_KON >='+FormatSQLDate(Date - PrenosAvans_DniNazaj_prm) +
                   ') R '+
                   'where PARTNER LIKE '+#39+'%'+ AnsiUpperCase(Trim(DvaApostrofa(placnik))) +'%'+#39), 'dbRecepc');
    end;

    if ID>0 then begin
      if (dmSQL1.Prazno) then begin
        Stavek := 'select * from ( '+
                  'select distinct REZERVACIJA.REZERVACIJA_ID, Upper(LTrim(RTrim(REZERVACIJA.NAZIV_OSEBA))) as OSEBA, '+
                                  'REZERVACIJA.PARTNER_ID, Upper(LTrim(RTrim(PARTNER.NAZIV))) as PARTNER, 0.0 as VREDNOST, 0.0 as NETO_VREDNOST '+
                  ' from REZERV_DOLOCILA, REZERVACIJA left outer join PARTNER on REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID '+
                  ' where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                    ' and nvl(REZERV_DOLOCILA.STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+
                    ' and REZERV_DOLOCILA.DATUM_KON >='+FormatSQLDate(Date - PrenosAvans_DniNazaj_prm) +
                  ') R ';

        P1 := '';  P2 := '';
        placnik := AnsiUpperCase(Trim(placnik));
        P := Pos(' ',placnik);
        if P>0 then begin
          P1 := Copy(placnik, 1, P-1);
          placnik := Copy(placnik, P+1, Length(placnik)-P);
          P := Pos(' ',placnik);
          if P>0 then
            P2 := Copy(placnik, 1, P-1)
          else
            P2 := placnik;
        end
        else
          P1 := placnik;

        P1 := AnsiUpperCase(Trim(DvaApostrofa(P1)));
        Stavek := Stavek + 'where OSEBA LIKE '+#39+'%'+ P1 +'%'+#39 + ' OR PARTNER LIKE '+#39+'%'+ P1 +'%'+#39;


        P2 := AnsiUpperCase(Trim(DvaApostrofa(P2)));
        if P2<>'' then
          Stavek := Stavek + ' OR OSEBA LIKE '+#39+'%'+ P2 +'%'+#39 + ' OR PARTNER LIKE '+#39+'%'+ P2 +'%'+#39;

        dmSQL1.Query(KonvertSQL.Prevedi_SQL(Stavek), 'dbRecepc');
      end;

   {   if (dmSQL1.Prazno) then begin
        dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                     'select * from ( '+
                     'select distinct REZERVACIJA.REZERVACIJA_ID, Upper(LTrim(RTrim(REZERVACIJA.NAZIV_OSEBA))) as OSEBA, '+
                                     'REZERVACIJA.PARTNER_ID, Upper(LTrim(RTrim(PARTNER.NAZIV))) as PARTNER, 0.0 as VREDNOST, 0.0 as NETO_VREDNOST '+
                     ' from REZERVACIJA, REZERV_DOLOCILA, PARTNER '+
                     ' where REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
                       ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                       ' and nvl(REZERV_DOLOCILA.STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+
                       ' and REZERV_DOLOCILA.DATUM_KON >='+FormatSQLDate(Date) +
                     ') R '), 'dbRecepc');
      end;  }
    end;

    if (not dmSQL1.Prazno) then begin
      Result := dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger;

      dmSQL1.SQL.Next;
      if not dmSQL1.SQL.EOF then begin
        Result := 0; OK := false;

        if ID>0 then begin
          dmSQL1.SQL.First;

          if MessageDlg(PrevedenTekst('Program je našel veè rezervacij s podobnimi podatki. Potrdi pripravo prikaza! '),
                        mtConfirmation, [mbYes, mbNo], 0) = mrYes then
            ZapisiListoRez;
        end;
      end
      else begin
        dmGlaveRezervacij.AktivnaRezerv := Result;
        dmGlaveRezervacij.tblGlaveRezervacij.Close;
        dmGlaveRezervacij.tblGlaveRezervacij.Open;

        OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=Result;
        if OK then
          OK := ZnesekRezervacijeOK(ID, Result {dmSQL1.SQL.FieldByName('REZERVACIJA_ID').AsInteger}, Valuta, Znesek, ZnB,ZnN);

        if not OK then
          Result := 0;
      end;
    end;
    FreeAndNil(dmSQL1);
  end;

begin
  Result := 0;  // Vrne Result

  // Polje SKLIC
  Iz_sklica(sklic);

  // Polje SKLIC2 - obièajno sem zapisujejo sklice od tujih plaèil
  if Result = 0 then Iz_sklica(sklic2);

  if doLog then Write(logFile, ';NAJDEN SKLIC REZ:');

  if Result = 0 then begin
    if doLog then Write(logFile, 'NE')
  end else
  begin
    // Že tu naredimo kontrolo èe rezervacija obstaja
    dmSQL.Query('SELECT REZERVACIJA_ID FROM REZERVACIJA WHERE REZERVACIJA_ID='+IntToStr(Result), 'dbRecepc');
    if (dmSQL.Prazno) then
    begin
      if doLog then Write(logFile, 'DA;REZERVACIJA_ID:' + IntToStr(Result) + ' NE OBSTAJA');
      Result := 0;
    end else
    begin
      if doLog then Write(logFile, 'DA;REZERVACIJA_ID:' + IntToStr(Result));
    end;
  end;
//  end;

  //Ali gre za Phobs sklic -05
  if Result = 0 then
  begin
    // Polje SKLIC
    Iz_sklicaPhobs(sklic);

    // Polje SKLIC2 - obièajno sem zapisujejo sklice od tujih plaèil
    if tuja_sifra = '' then Iz_sklicaPhobs(sklic2);

    // Èe smo našli tujo šifro poišèimo rezervacijo
    if tuja_sifra <> '' then Iz_TujeSifre(tuja_sifra);

    if doLog then
    begin
      Write(logFile, ';NAJDEN SKLIC PHOBS REZ:');
      if Result = 0 
        then Write(logFile, 'NE;TUJA_SIFRA:' + tuja_sifra)
        else Write(logFile, 'DA;TUJA_SIFRA:' + tuja_sifra + ';REZERVACIJA_ID:' + IntToStr(Result));
    end;
  end;

  // Èe ni uspelo: vèasih dajo sklice ali pa tujo šifro v polje namen
  pNamen := Trim(pNamen);
  if (Result = 0) and (pNamen <> '') then
  begin

    //PH+tuja_sifra
    if (Result = 0) and (PosEx('PH', pNamen, 1) > 0) then
    begin
      regExSearchStr := '(?i)PH\s*\d+(?=\D|$)';
      matches := TRegEx.Matches(pNamen, regExSearchStr);
      for m in matches do
      begin
        temp := Trim(m.Value);
        //Poèistimo presledke, èe je za PH presledek
        temp := temp.Replace(' ','');
        if doLog then Write(logFile, ';TUJA SIFRA V NAMENU:' + temp);
        // Najdi rezervacijo iz sklica
        Iz_TujeSifre(temp);
        // Našli smo rezervacijo
        if Result <> 0 then
        begin
          tuja_sifra := temp;
          if doLog then Write(logFile, ';TUJA SIFRA: ' + tuja_sifra + ' REZERVACIJA_ID:' + IntToStr(Result));
          Break;
        end else
        begin
          if doLog then Write(logFile, ';REZERVACIJA S TUJO SIFRO' + temp + ' NE OBSTAJA');
        end;
      end;
    end;

    // SI00 št.sklica-03
    if (Result = 0) and (sufixesRez.Count > 0) then
    begin
      parts := nil;
      regExSearchStr := '';
      for s := 0 to sufixesRez.Count - 1 do
      begin
  //      SL[i] := Trim(SL[i]);
        if Trim(sufixesRez[s]) = '' then Continue;

        // escape uporabniškega vnosa, da posebni regex znaki ne povzroèijo težav
        esc := TRegEx.Escape(sufixesRez[s]);

        // dodaj v seznam (uporabi non-capturing group kasneje)
        parts := Concat(parts, [esc]);
      end;

      if Length(parts) > 0 then
      begin

        // sestavi alternacijo: (?:-03|-3|03)
        joined := '(?:' + String.Join('|', parts) + ')';

        // sestavi konèni pattern:
        // (?i) - case-insensitive
        // [A-Z]{2,}(?:00|99) - najmanj dve èrki in "00" ali "99"
        // \s? - presledek ni obvezen
        // \d+ - ena ali veè številk
        // joined - alternacija zakljuèkov (kot uporabnik poda)
        // \b - opcijsko: word boundary, da se ujame konec niza
        regExSearchStr := '(?i)[A-Z]{2,}(?:00|99)\s?\d+' + joined; // + '\b';

        matches := TRegEx.Matches(pNamen, regExSearchStr);
        for m in matches do
        begin
          // ÈIŠÈENJE SKLICA
          temp := m.Value;
          // Èišèenje države + 00/99
          temp := Trim(temp.Substring(4));
          // Èišèenje sufixa
          for s := 0 to sufixesRez.Count - 1 do
          begin
            // Preverimo èe sufix obstaja na koncu
            if EndsStr(sufixesRez[s], temp) then
            begin
                // Odrežemo od najdenega dalje
                temp := LeftStr(temp, Length(temp) - Length(sufixesRez[s]));
//                  najden_sufix := sufixesRez[i];
                Break; // Ne išèi veè dalje.
            end;
          end;
          if doLog then Write(logFile, ';NAJDEN SKLIC V NAMENU:' + temp);
          // Najdi rezervacijo èe obstaja
          try // zaradi konverzije temp v integer
            dmSQL.Query('SELECT REZERVACIJA_ID FROM REZERVACIJA WHERE REZERVACIJA_ID=' + temp, 'dbRecepc');
            if (dmSQL.Prazno) then
            begin
              if doLog then Write(logFile, ';REZERVACIJA_ID:' + temp + ' NE OBSTAJA');
              Result := 0;
            end else
            begin
              Result := dmSQL.SQL.Fields[0].AsInteger;
              if doLog then Write(logFile, ';REZERVACIJA_ID:' + IntToStr(Result));
              Break;   // ne išèe veè po matches
            end;
          except

          end;
          // if Result <> 0 then Break;
//          Writeln('Najdeno: ' + m.Value);
//          Edit12.Text := Edit12.Text + ';' + temp;
        end;

      end;
    end;

    // SI00 št.sklica-05
    if (Result = 0) and (sufixesRezPhobs.Count > 0) then
    begin
      parts := nil;
      regExSearchStr := '';
      for s := 0 to sufixesRezPhobs.Count - 1 do
      begin
  //      SL[i] := Trim(SL[i]);
        if Trim(sufixesRezPhobs[s]) = '' then Continue;

        // escape uporabniškega vnosa, da posebni regex znaki ne povzroèijo težav
        esc := TRegEx.Escape(sufixesRezPhobs[s]);

        // dodaj v seznam (uporabi non-capturing group kasneje)
        parts := Concat(parts, [esc]);
      end;

      if Length(parts) > 0 then
      begin

        // sestavi alternacijo: (?:-03|-3|03)
        joined := '(?:' + String.Join('|', parts) + ')';

        // sestavi konèni pattern:
        // (?i) - case-insensitive
        // [A-Z]{2,}(?:00|99) - najmanj dve èrki in "00" ali "99"
        // \s? - presledek ni obvezen
        // \d+ - ena ali veè številk
        // joined - alternacija zakljuèkov (kot uporabnik poda)
        // \b - opcijsko: word boundary, da se ujame konec niza
        regExSearchStr := '(?i)[A-Z]{2,}(?:00|99)\s?\d+' + joined; // + '\b';

        matches := TRegEx.Matches(pNamen, regExSearchStr);
        for m in matches do
        begin
          // ÈIŠÈENJE SKLICA
          temp := m.Value;
          // Èišèenje države + 00/99
          temp := Trim(temp.Substring(4));
          // Èišèenje sufixa
          for s := 0 to sufixesRezPhobs.Count - 1 do
          begin
            // Preverimo èe sufix obstaja na koncu
            if EndsStr(sufixesRezPhobs[s], temp) then
            begin
                // Odrežemo od najdenega dalje
                temp := LeftStr(temp, Length(temp) - Length(sufixesRezPhobs[s]));
//                  najden_sufix := sufixesRez[i];
                Break; // Ne išèi veè dalje.
            end;
          end;
          temp := 'PH' + temp;
          tuja_sifra := temp;
          if doLog then Write(logFile, ';NAJDEN SKLIC V NAMENU:' + temp);
          // Najdi rezervacijo po tuji šifri èe obstaja
          Iz_TujeSifre(temp);
          if Result <> 0 then
          begin
            if doLog then Write(logFile, ';TUJA SIFRA: ' + tuja_sifra + ' REZERVACIJA_ID:' + IntToStr(Result));
            Break;   // ne išèe veè po matches
          end else
          begin
            if doLog then Write(logFile, ';REZERVACIJA S TUJO SIFRO' + tuja_sifra + ' NE OBSTAJA');
          end;
        end;
      end;
    end;


//    pNamen.Replace('  ',' ');
//    pNamen.Replace('  ',' ');
//    pNamen.Replace('  ',' ');
//    if CountOfStringOccurrences('SI00', pNamen) = 1 then    // Lahko obstaja samo ena ponovitev SI00!!!
//    begin
//      // Najdi zaèetek
//      s := PosEx('SI00', pNamen, 1);
//      temp := pNamen.Substring(s - 1);
//      if Length(temp) > 6 then
//      begin
//        // Najdi konec - za ziher zaènemo z 5 znakom, èe so sluèajno dali presledek za SI00
//        k := FindCharsInString (';, |abcèdðefghijklmnoprsštuvzžxywq', temp, 6);
//        if k > 0 then temp := temp.Substring(0, k - 1);
//
//        Iz_sklica(temp);
//
//        if doLog then
//        begin
//          Write(logFile, ';NAJDEN SKLIC V NAMENU:');
//          if Result = 0
//            then Write(logFile, 'NE;NAMEN:' + pNamen)
//            else Write(logFile, 'DA;NAMEN:' + pNamen + ';REZERVACIJA_ID:' + IntToStr(Result));
//        end;
//      end;
//    end else
//    begin
//      // Najdi zaèetek
//      s := PosEx('PH', pNamen, 1);  // Za enkrat samo Phobs, ker se zaène z PH
//      if s > 0 then
//      begin
//        temp := pNamen.Substring(s - 1);
//        if Length(temp) > 4 then
//        begin
//          // Najdi konec - za ziher zaènemo z 5 znakom, èe so sluèajno dali presledek za SI00
//          k := FindCharsInString (';, |abcèdðefghijklmnoprsštuvzžxywq', temp, 4);
//          if k > 0 then temp := temp.Substring(0, k - 1);
//
//          Iz_TujeSifre(temp);
//
//          if doLog then
//          begin
//            Write(logFile, ';NAJDEN SKLIC V NAMENU:');
//            if Result = 0
//              then Write(logFile, 'NE;NAMEN:' + pNamen)
//              else Write(logFile, 'DA;NAMEN:' + pNamen + ';REZERVACIJA_ID:' + IntToStr(Result));
//          end;
//        end;
//      end;
//    end;
  end;

  if Result <> 0 then begin
    dmGlaveRezervacij.AktivnaRezerv := Result;
    dmGlaveRezervacij.tblGlaveRezervacij.Close;
    dmGlaveRezervacij.tblGlaveRezervacij.Open;

    OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=Result;

    if doLog then
    begin
      Write(logFile, ';NAJDENA REZERVACIJA:');
      if OK 
        then Write(logFile, 'DA;REZERVACIJA_ID:' + IntToStr(Result))
        else Write(logFile, 'NE');
    end;

    if OK then begin
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                        'SELECT Max(DATUM_KON) DATUM FROM REZERV_DOLOCILA '+
                        ' WHERE REZERVACIJA_ID='+IntToStr(Result)+
                          ' AND COALESCE(STATUS,'''+' '+''')<>'''+'S'''), 'dbRecepc');

      if (dmSQL.Prazno) OR (dmSQL.SQL.FieldByName('DATUM').AsDateTime < (Date - PrenosAvans_DniNazaj_prm)) then
      begin
        if ID>0 then
          Application.MessageBox(PChar(PrevedenTekst('Rezervacija s številko ')+IntToStr(Result)+PrevedenTekst(' je že potekla!')),
                                 PChar(PrevedenTekst('Napaka')),
                                 MB_ICONHAND+MB_OK);

        Result := 0;
        Exit;
      end;

      OK := ZnesekRezervacijeOK(ID, Result, Valuta, Znesek, ZnB,ZnN);
      if not OK then
      begin
        Result := 0;
        Exit;
      end;
    end
    else
      Result := 0;
  end;

  if Result = 0 then
  begin
    if doLog then Write(logFile, ';NAJDEN V PLACNIKU:');;
    
    Iz_placnika;

    if doLog then
    begin
      if Result = 0 
        then Write(logFile, 'NE')
        else Write(logFile, 'DA;REZERVACIJA_ID:' + IntToStr(Result));
    end;
  end;

  if doLog then WriteLn(logFile, ';KONEC ISKANJA');

end;

//function Rez_iz_sklica_placnika(sklic,placnik : string) : Integer;
//
//  procedure Iz_sklica;
//  var
//    S : string;
//    I,P,L : Integer;
//  begin
//    try
//      S := Sklic;
//      {for I:=1 to 2 do begin}
//        P := Pos('-',S);
//        if P=1 then exit;
//        L := Length(S)-P;
//        S := Copy(S, P+1, L);
//        {S := Copy(S, Pos('-',S)+1, Length(S)-Pos('-',S)-1);}
//      {end;}
//
//      P := Pos('-',S);
//      if P=1 then exit;
//
//      L := Length(S)-P;
//      if Trim(Copy(S, P+1, L)) <> PriponaSlikca_prm {'9'} then Exit;
//
//      S := Copy(S, 1, P-1);
//      Result := StrToInt(Trim(S));
//
//    except
//    end;
//  end;
//
//  procedure Iz_placnika;
//  begin
//  end;
//
//begin
//// #16 – #38- #06-#37
//// #16#38- #06-#37
//  Result := 0;
//
//  if Result = 0 then
//    Iz_placnika;
//
//end;

function TfrmAvansiTRR.ZnesekRezervacijeOK(ID, Rez,Valuta : integer; Znesek : double; var ZB,ZN : double) : boolean;
var
  VredRez,NetoVredRez,Proc,ProcPop,Vred_Dajatev : Double;
  Val,ValT : Integer;
begin
  Result := false;

  VredRez := dmDolocila.PodajVrednostRezervacije(Rez ,0, 0,0,0, Val, -1);
  ProcPop := dmDolocila.DolociProcentPop_ProvPartnerja;

  if ProcPop<>0 then begin
    if dmStoritveRezervacije.DajatevZeIzbrana(Rez,1) then
      Vred_Dajatev := dmDolocila.PodajVrednostRezervacije(Rez,0, 4,0,0, ValT, -1)
    else
      Vred_Dajatev := 0;

    NetoVredRez := VredRez - ((VredRez-Vred_Dajatev) * ProcPop / 100);
  end
  else
    NetoVredRez := VredRez;



  dmSQL.Query('SELECT PROC_AVANS, ZNES_AVANS from REZERVACIJA '+
                    ' WHERE REZERVACIJA_ID='+IntToStr(Rez), 'dbRecepc');

  if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('PROC_AVANS').AsFloat<>0) then
    Proc := dmSQL.SQL.FieldByName('PROC_AVANS').AsFloat
  else
    Proc := 100;

  VredRez := VredRez * Proc / 100;
  NetoVredRez := NetoVredRez * Proc / 100;

  if Valuta <> Val then begin
    if Val <> VodilnaValuta_prm then begin
      VredRez := VredRez * dmTecaji.VrniTec(Date,1, Val);
      NetoVredRez := NetoVredRez * dmTecaji.VrniTec(Date,1, Val);
    end;

    if Valuta <> VodilnaValuta_prm then
      Znesek := Znesek * dmTecaji.VrniTec(Date,1, Valuta);
  end;

  ZB := VredRez;
  ZN := NetoVredRez;

  if ID=2 then begin
    if (ABS(NetoVredRez - Znesek) > Toleranca_prm*10) OR (NetoVredRez=0) then
      Result := false
    else
      Result := true;
  end
  else begin

    if PreplaciloAvans_prm then
      Result := Znesek >= NetoVredRez
    else
      Result := ABS(NetoVredRez - Znesek) <= Toleranca_prm;

    if (not Result) AND (ID=1) then begin
      if VredRez <> NetoVredRez then
        Result := MessageDlg(PrevedenTekst('Znesek avansa (')+FormatFloat('###,###,##0.00',Znesek)+
                             PrevedenTekst(' EUR) se ne ujema z neto vrednostjo avansa rezervacije številka ')+IntToStr(Rez)+' - '+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+
                             ' ('+FormatFloat('###,###,##0.00',NetoVredRez)+' EUR) !' +#13+#13+
                             PrevedenTekst('ALI NADALJUJEMO S PRENOSOM? '),
                             mtConfirmation, [mbYes, mbNo], 0) = mrYes
      else
        Result := MessageDlg(PrevedenTekst('Znesek avansa (')+FormatFloat('###,###,##0.00',Znesek)+
                             PrevedenTekst(' EUR) se ne ujema z vrednostjo avansa rezervacije številka ')+IntToStr(Rez)+' - '+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+
                             ' ('+FormatFloat('###,###,##0.00',VredRez)+' EUR) !' +#13+#13+
                             PrevedenTekst('ALI NADALJUJEMO S PRENOSOM? '),
                             mtConfirmation, [mbYes, mbNo], 0) = mrYes
    end;
  end;
end;

function TfrmAvansiTRR.ZapisiAvans(Rez,Valuta : integer; Znesek : double; DatPlac : TDateTime) : boolean;
begin
  Result := ZapisiAvans(Rez, Valuta, Znesek, DatPlac, '');
end;

function TfrmAvansiTRR.ZapisiAvans(Rez,Valuta : integer; Znesek : double; DatPlac : TDateTime; StIzpiska: string) : boolean;
var
  Plac_id,Part_id,Poz, Status : integer;
  Bruto, Vred_Dajatev, ProcPop : Double;
  Bruto_str, Neto_str, ProcPop_str : string;
  PrejStatus : string;
  StevilkaIzpiska, poljeStevilka: string;
  tipAvansa: Integer;

//Igor 20.07.2020
  procedure ZapisiRacun_Avansi;
  const
    Tar_id : integer = 10;
  var
    Znesek_str,Saldo_str, DavekProc_str,Davek_str : string;
    Tar_proc,Davek : Double;
    AvansID : LongInt;
  begin
    if (Plac_id = AvansWEB_prm) OR
       (Plac_id = AvansDNZ_prm) then begin

      AvansID := dmAIOsnovaSeqRCP.NovaSifra('RACUN_AVANSI_ID');

      dmSQL.Exec('UPDATE RACUNI_PLACILA SET STATUS=1 '+
                                         ', DATUM_UPDATE='+FormatSQLDateTime(Int(DatPlac) + EncodeTime(12,0,0,0))+
                                         ', RACUN_AVANSI_ID='+IntToStr(AvansID)+
                 ' WHERE RACUN_ID=0 AND RACUN_ZAP=0 '+
                   ' AND POZICIJA='+IntToStr(Poz), 'DBRECEPC');


      str(Znesek:13:2,Znesek_str);
      Saldo_str := '0.0';

      Tar_proc := 0;
      Davek := 0;
      dmSQL.Query('select DAVEK_PROC from TARIFA where TARIFA_ID = '+IntToStr(Tar_id), 'DBRECEPC');
      if (not dmSQL.Prazno) then
        Tar_proc := dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat;

      Davek := Znesek * Tar_proc / (100 + Tar_proc);

      str(Tar_proc:13:2,DavekProc_str);
      str(Davek:13:2,Davek_str);

      dmSQL.Exec('insert into RACUN_AVANSIGL '+
                   '(RACUN_AVANSI_ID, '+
                    'DATUM, IZVOR, NAMEN, '+
                    'RACUN_ID, RACUN_ZAP, REZERVACIJA_ID, '+
                    'TIP_PLACILO_ID, NAZIV_GOST, PARTNER_ID, OBRAT_ID, '+
                    'VALUTA_ID, SKLICNASTEVILKO, VEZA_ERP, '+
                    'ZNESEK_RACUNA, SALDO) '+
                   'values ('+IntToStr(AvansID)+','+
                              FormatSQLDateTime(DatPlac)+','+
                              IntToStr(2)+','+
                              IntToStr(1)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+','+
                              IntToStr(Plac_id)+','+
                              {#39+}QuotedStr(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString){+#39}+','+
                              IntToStr(Part_id)+','+
                              IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+
                              IntToStr(Valuta)+','+
                              //{#39+}QuotedStr(sqlAvansiSTIZPISKA.AsString + '/' + IntToStr(Rez)){+#39}+','+
                              //{#39+}QuotedStr(StevilkaIzpiska + '/' + IntToStr(Rez)){+#39}+','+   // ZL 22.9.2020
                              {#39+}QuotedStr(poljeStevilka){#39+} +','+
                              'null'+','+
                              Znesek_str+','+
                              Saldo_str+')', 'DBRECEPC');

      dmSQL.Exec('insert into RACUN_AVANSIVR '+
                   '(RACUN_AVANSI_ID, '+
                    'TARIFA_ID, DAVEK_PROC, DAVEK) '+
                   'values ('+IntToStr(AvansID)+','+
                              IntToStr(Tar_id)+','+
                              DavekProc_str+','+
                              Davek_str+')', 'DBRECEPC');

//      dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger, AppGlob.Uporabnik, Now,
//                                     'TEST PLACILA -2- REZ:' + IntToStr(Rez) +
//                                     ' PARAM: '+ StIzpiska + ', poljeStevilka:' + poljeStevilka + ', StevilkaIzpiska:' + StevilkaIzpiska + ', sqlAvPL_AI:' + sqlAvPLACILO_AI.AsString + ', sqlAvansPL_AI:' + sqlAvansiPLACILO_AI.AsString);

    end;
//    else if Plac_id = AvansREC_prm then begin
//
//      AvansID := dmPlacilaRez.sqlPlacilaRACUN_AVANSI_ID.AsInteger;
//      if AvansID<>0 then begin
//        str(Znesek:13:2,Znesek_str);
//        dmSQL.Exec('update RACUN_AVANSIGL set SALDO = SALDO - '+Znesek_str+' where RACUN_AVANSI_ID = '+IntToStr(AvansID), 'DBRECEPC');
//      end;
//
//    end;
  end;


begin
  Result := false;

  dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'SELECT Max(DATUM_KON) DATUM FROM REZERV_DOLOCILA '+
                    ' WHERE REZERVACIJA_ID='+IntToStr(Rez)+
                      ' AND COALESCE(STATUS,'''+' '+''')<>'''+'S'''), 'dbRecepc');

  if (dmSQL.Prazno) OR (dmSQL.SQL.FieldByName('DATUM').AsDateTime < (Date - PrenosAvans_DniNazaj_prm)) then Exit;

  // ZL 22.9.2020 - napaka da je po avtomatkem knjiženju plaèilo lahko dobilo napaèen izpisek
  // Doloèimo številko izpiska:
  // - èe je podana skozi parameter potem je uporabljena za avtomatski prenos
  // - èe ni skozi parameter pa za tiste izpiske, ki so izbrani v gridu (roèno knjiženje)
  if (StIzpiska = '')
    then StevilkaIzpiska := sqlAvSTIZPISKA.AsString
    else StevilkaIzpiska := StIzpiska;

  //TODO:  poišèi pogodbo in preveri kateri tip avansa so izbrali in tega uporabi. Èe je tip avansa 0 potem uporabo postopek spodaj
  tipAvansa := 0;
  if dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger > 0 then
  begin
    dmSQL.Query('SELECT TIP_AVANSA FROM POGODBA WHERE POGODBA_ID = ' + dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsString, 'dbRecepc');
    // Prešifriramo TIP_AVANSA iz pgodbe
    if not (dmSQL.Prazno) then
    begin
      if dmSQL.SQL.Fields[0].AsString = '' then tipAvansa := 0
      else if dmSQL.SQL.Fields[0].AsInteger = 0 then tipAvansa := AvansDNZ_prm
      else if dmSQL.SQL.Fields[0].AsInteger = 1 then tipAvansa := AvansDZ_prm;
    end;
  end;

  if (tipAvansa = 0) or (tipAvansa = AvansDZ_prm) then
  begin
    // Èe obstaja plaènik zapišemo plaènika kot partnerja v plaèilu
    if dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger <> 0 then
    begin
      Plac_id := AvansDZ_prm;
      Part_id := dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger;
    end
    // Èe ne obstaja plaènik in obstaja partner ga zapišemo kot partnerja v plaèilu
    else if dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger <>0 then begin
      Plac_id := AvansDZ_prm;
      Part_id := dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger;
    end
    else begin
      Plac_id := AvansDNZ_prm;
      Part_id := 0;
    end;
  end else
  begin
    // Èe je izbran davèni nezavezanec vseeno upoštevaj plaènika na rezervaciji èe obstaja - Fatima ŽL - 22.7.2024 - èakam na potrditev
    if dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger <> 0 then
    begin
      Plac_id := AvansDZ_prm;
      Part_id := dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger;
    end else
    begin
      Plac_id := AvansDNZ_prm;
      Part_id := 0;
    end;
  end;

  // èe imamo partnerja (kot plaènik ali partner) mora biti aktiven. Èe ni, plaèilo preskoèimo - ZL (Klemen) 5.7.2021
  if Part_id > 0 then
  begin
    dmSQL.Query('SELECT PARTNER_ID FROM PARTNER WHERE PARTNER_ID = ' + IntToStr(Part_id) + ' AND COALESCE(V_UPORABI, 0) <> 2', 'dbRecepc');
    if (dmSQL.Prazno) then Exit;
  end;

  ProcPop := dmDolocila.DolociProcentProvPartnerja;

  if (ProcPop=0) OR (ProcPop=100) then
    Bruto := Znesek

  else begin
    if dmStoritveRezervacije.DajatevZeIzbrana(Rez,1) then
      Vred_Dajatev := dmDolocila.PodajVrednostRezervacije(Rez,0, 4,0,0, valuta, -1)
    else
      Vred_Dajatev := 0;

    Bruto := ((Znesek * 100) - (Vred_Dajatev * ProcPop)) / (100 - ProcPop);
  end;

  str(Bruto:13:2,Bruto_str);
  str(Znesek:13:2,Neto_str);
  str(ProcPop:13:2,ProcPop_str);

  if AvansDnevnaBlokada_prm then
    Status := 1
  else
    Status := 0;

  if DatPlac = 0 then
    DatPlac := Date;

  if Frac(DatPlac) = 0 then
    DatPlac := Int(DatPlac) + EncodeTime(12,0,0,0);

  Poz := dmPlacilaRez.NovaPozicijaPlacila(0,0);


  if VPoljeStevikaZapisiBesedilo_prm
    then poljeStevilka := sqlAvBESEDILO.AsString
    else poljeStevilka := StevilkaIzpiska + '/' + IntToStr(Rez);

//  dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger, AppGlob.Uporabnik, Now,
//                                 'TEST PLACILA -1- REZ:' + IntToStr(Rez) +
//                                 ' PARAM: '+ StIzpiska + ', poljeStevilka:' + poljeStevilka + ', StevilkaIzpiska:' + StevilkaIzpiska + ', sqlAvPL_AI:' + sqlAvPLACILO_AI.AsString + ', sqlAvansPL_AI:' + sqlAvansiPLACILO_AI.AsString);

//Igor 12.02.2013 >>
  dmSQL.Exec('INSERT INTO RACUNI_PLACILA '+
                    '( RACUN_ID, RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, PARTNER_ID, '+
                      'ZNESEK, NETO_ZNESEK, DATUM_PLAC, STATUS, OBRAT_ID, OSEBA_ID, '+
                      'REZERVACIJA_ID, DEVIZNI_ZNESEK, DEVIZNI_NETO_ZNESEK, PROVIZIJA, VALUTA_ID, STEVILKA, LIKVIDATOR, DATUM_UPDATE ) '+
             'VALUES ( 0, 0,'+
                       IntToStr(Poz)+','+
                       IntToStr(Plac_id)+','+
                       IntToStr(Part_id)+','+
                       Bruto_str+','+
                       Neto_str+','+
                       FormatSQLDate(0)+','+
                       IntToStr(Status)+','+
                       IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+
                       IntToStr(AppGlob.Uporabnik)+','+
                       IntToStr(Rez)+','+
                       Bruto_str+','+
                       Neto_str+','+
                       ProcPop_str+','+
                       IntToStr(Valuta)+','+
                       //sqlAvansiBESEDILO.AsString+','+
                       //QuotedStr(sqlAvansiSTIZPISKA.AsString + '/' + IntToStr(Rez)) + ','+
                       //QuotedStr(StevilkaIzpiska + '/' + IntToStr(Rez)) + ','+  // ZL 22.9.2020
                       QuotedStr(poljeStevilka) + ','+  // ZL 24.8.2023 - KRKA zapisuje v Polje RACUNI_PLACILA.STEVILKA polje EUVOZPLACIL.BESEDILO, Sava pa ŠT.IZPISKA/ŠT.REZERVACIJE
                       IntToStr(sqlAvPLACILO_AI.AsInteger)+','+
                       FormatSQLDateTime(DatPlac{Now})+')', 'DBRECEPC');
//Igor 12.02.2013 <<

  if dmSQL.SQL.RowsAffected > 0 then begin

//Igor 20.07.2020
    if Racun_Avansi_prm then
      ZapisiRacun_Avansi;

     PrejStatus := dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString;

     dmSQL.Exec('UPDATE REZERVACIJA SET STATUS='+'''P'''+',DAT_OPCIJA=null WHERE REZERVACIJA_ID='+IntToStr(Rez), 'DBRECEPC');

     if dmSQL.SQL.RowsAffected > 0 then begin
       Result := true;

       { postavi inverte }
       if (PrejStatus <> 'P') then begin { sprememba }
         dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger, AppGlob.Uporabnik, Now,
                                        'SPREMEMBA STATUSA REZERVACIJE - REZ:' + IntToStr(Rez) +
                                        ' PO KLJIŽENJU PLAÈILA IZ '+ PrejStatus + ' NA P');

         dmDolocila.TekociPrikaz := Null;
         dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];
         dmDolocila.SpremembaStatusaDolocilRezervacije(PrejStatus,'P', true);
       end;
     end
     else
       dmSQL.Exec('DELETE FROM RACUNI_PLACILA '+
                  'WHERE REZERVACIJA_ID='+IntToStr(Rez)+
                   ' AND RACUN_ID=0 AND RACUN_ZAP=0 '+
                   ' AND POZICIJA='+IntToStr(Poz), 'DBRECEPC');

  end;
end;


function TfrmAvansiTRR.ZapisiAvansDogodek(pDogodekID: Integer; pPlacnikID: Integer; Valuta: integer; Znesek: double; DatPlac: TDateTime; StIzpiska: string; Sklic: string): boolean;
var
  PogID: Integer;
  StevilkaIzpiska, poljeStevilka: string;
//  Plac_id, tipAvansa: Integer;
  plAi, stat: Integer;
  Znesek_str: string;

begin
  Result := false;

  // ZL 22.9.2020 - napaka da je po avtomatkem knjiženju plaèilo lahko dobilo napaèen izpisek
  // Doloèimo številko izpiska:
  // - èe je podana skozi parameter potem je uporabljena za avtomatski prenos
  // - èe ni skozi parameter pa za tiste izpiske, ki so izbrani v gridu (roèno knjiženje)
  if (StIzpiska = '')
    then StevilkaIzpiska := sqlAvSTIZPISKA.AsString
    else StevilkaIzpiska := StIzpiska;

  // poišèemo pogodbo
  dmSQL.Query('SELECT POGODBA_ID FROM MICE_GL WHERE MICEGL_AI = '+IntToStr(pDogodekID), 'dbRecepc');
  if not dmSQL.Prazno
    then PogID := dmSQL.SQL.Fields[0].AsInteger
    else
  begin
    Exit;
  end;

// V mice plaèilo ni vedno avans
//  tipAvansa := 0;
//  dmSQL.Query('SELECT TIP_AVANSA FROM POGODBA WHERE POGODBA_ID = ' + IntToStr(PogID), 'dbRecepc');
//  // Prešifriramo TIP_AVANSA iz pgodbe
//  if not (dmSQL.Prazno) then
//  begin
//    if dmSQL.SQL.Fields[0].AsString = '' then tipAvansa := 0
//    else if dmSQL.SQL.Fields[0].AsInteger = 0 then tipAvansa := AvansDNZ_prm
//    else if dmSQL.SQL.Fields[0].AsInteger = 1 then tipAvansa := AvansDZ_prm;
//  end;
//
//  // Tip avansa je za enkrat vedno DZ
//  Plac_id := AvansDZ_prm;

  // plaènik mora biti aktiven. Èe ni, plaèilo preskoèimo - ZL (Klemen) 5.7.2021
  if pPlacnikID > 0 then
  begin
    dmSQL.Query('SELECT PARTNER_ID FROM PARTNER WHERE PARTNER_ID = ' + IntToStr(pPlacnikID) + ' AND COALESCE(V_UPORABI, 0) <> 2', 'dbRecepc');
    if (dmSQL.Prazno) then Exit;
  end;

  str(Znesek:13:2,Znesek_str);

  if DatPlac = 0 then
    DatPlac := Date;

  if Frac(DatPlac) = 0 then
    DatPlac := Int(DatPlac) + EncodeTime(12,0,0,0);

  if VPoljeStevikaZapisiBesedilo_prm
    then poljeStevilka := sqlAvBESEDILO.AsString
    else poljeStevilka := StevilkaIzpiska + '/' + IntToStr(pDogodekID); // IntToStr(PogID) + + '/' + IntToStr(pPlacnikID);  /// <-????

  if MSSQL
      then dmSQL.Query('SELECT NEXT VALUE FOR MICEPLACILO_AI', 'DBRECEPC')
      else dmSQL.Query('SELECT MICEPLACILO_AI.NEXTVAL FROM DUAL', 'DBRECEPC');
  if not dmSQL.Prazno
      then plAi := dmSQL.SQL.Fields[0].AsInteger
      else raise Exception.Create('Napaka pri dodajajnju zapisa');

  dmSQL.Exec('INSERT INTO MICE_PLACILA ( '+
                 'MICEPLACILO_AI, MICEGL_AI, PARTNER_ID, '+
                 'POGODBA_ID, ZNESEK, KORISCENO, '+
                 'DATUM_PLAC, VALUTA_ID, SKLIC, '+
                 'OSEBA_ID, DATUM_KREIRANJA, '+
                 'TIP_VNOSA, '+
                 'TEKST, '+
                 'ZAHTEVANO, STEVILKA, LIKVIDATOR) '+
              'VALUES ('+ IntToStr(plAi) + ','+
  (* MICEGL_AI *)    IntToStr(pDogodekID) + ','+
  (* PARTNER_ID *)   IntToStr(pPlacnikID) + ','+
  (* POGODBA_ID *)   IntToStr(PogID) + ', '+
  (* ZNESEK *)       Znesek_str + ', '+
  (* KORISCENO *)    '0, ' +
  (* DATUM_PLAC *)   FormatSQLDateTime(DatPlac) + ',' +
  (* VALUTA_ID *)    IntToStr(Valuta) + ',' +
  (* SKLIC *)        QuotedStr(Sklic) + ',' +
  (* OSEBA_ID *)     IntToStr(AppGlob.Uporabnik) + ',' +
  (* DATUM_KREIRANJA *)  FormatSQLDateTime(Now) + ',' +
  (* TIP_VNOSA *)    '1, '+
  (* TEKST *)        QuotedStr('') + ',' +
  (* ZAHTEVANO *)    '0,'+
  (* STEVILKA *)     QuotedStr(poljeStevilka) + ',' +
  (* LIKVIDATOR *)   IntToStr(sqlAvPLACILO_AI.AsInteger) +' )', 'DBRECEPC');

  if dmSQL.SQL.RowsAffected > 0 then
  begin
//    if Racun_Avansi_prm then
//      ZapisiRacun_Avansi;

//    // Nastavi status na potrjeno èe še ni
//    dmSQL.Query('SELECT STATUS FROM MICE_GL WHERE MICEGL_AI = ' + IntToStr(pDogodekID), 'DBRECEPC');
//    if (not (dmSQL.Prazno)) and (dmSQL.SQL.Fields[0].AsInteger <> 3) then
//    begin
//      stat := dmSQL.SQL.Fields[0].AsInteger;
//      dmSQL.Exec('UPDATE MICE_GL SET STATUS = 3 WHERE MICEGL_AI = ' + IntToStr(pDogodekID), 'DBRECEPC');
//      dmKronologija.VpisiKronologijo(0,
//                                     AppGlob.Uporabnik,Now,
//                                     'SPREMEMBA STATUS DOGODKA PO PLAÈILU        -DOG:'+
//                                     IntToStr(pDogodekID) + ' PLAÈNIK:'+ IntToStr(pPlacnikID) +
//                                     ' Sprememba status iz ' + IntToStr(stat) + ' v 3');
//
//    end;

    Result := True;
  end;
end;

// Igor 20.07.2020
function TfrmAvansiTRR.PobrisiAvansRezervacija(Rez,Poz,RacAvansId,TipPlacila : integer; Znesek : double) : boolean;
var
  PrejStatus, Znesek_str : string;
begin
  Result := false;

  dmSQL.Exec('DELETE FROM RACUNI_PLACILA '+
             'WHERE REZERVACIJA_ID='+IntToStr(Rez)+
                   ' AND RACUN_ID=0 AND RACUN_ZAP=0 '+
                   ' AND POZICIJA='+IntToStr(Poz), 'DBRECEPC');

  if dmSQL.SQL.RowsAffected > 0 then
  begin

    if Racun_Avansi_prm AND (RacAvansId<>0) then begin
      if TipPlacila = AvansREC_prm then begin
        str(Znesek:13:2,Znesek_str);
        dmSQL.Exec('update RACUN_AVANSIGL set SALDO = SALDO + '+Znesek_str+' where RACUN_AVANSI_ID = '+IntToStr(RacAvansId), 'DBRECEPC');
      end
      else begin
        dmSQL.Exec('delete RACUN_AVANSIGL where RACUN_AVANSI_ID = '+IntToStr(RacAvansId), 'DBRECEPC');
        dmSQL.Exec('delete RACUN_AVANSIVR where RACUN_AVANSI_ID = '+IntToStr(RacAvansId), 'DBRECEPC');
      end;
    end;

    PrejStatus := dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString;

    if PrejStatus = 'P' then MessageDlg('Status rezervacije je ostal na Potrjeno!' + sLineBreak + 'V kolikor želite spremeniti status lahko naredite to v oknu Rezervacije.', mtInformation, [mbOK],0 , mbOK);
    Result := True;

// Komentirano, ker je postavljal status na N, ki ni definiran v tabeli STATUS_REZ (Sava) zato so gostje izgubljali rezervacije ZL-15.9.2021

//    dmSQL.Exec('UPDATE REZERVACIJA SET STATUS='+'''N'''+' WHERE REZERVACIJA_ID='+IntToStr(Rez), 'DBRECEPC');
//
//    if dmSQL.SQL.RowsAffected > 0 then begin
//      Result := true;
//
//      { postavi inverte }
//      if (PrejStatus <> 'N') then begin { sprememba }
//        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger, AppGlob.Uporabnik, Now,
//                                  'SPREMEMBA STATUSA REZERVACIJE - REZ:' + IntToStr(Rez) +
//                                  ' PO BRISANJU AVANSA IZ '+ PrejStatus + ' NA N');
//        dmDolocila.TekociPrikaz := Null;
//        dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];
//        dmDolocila.SpremembaStatusaDolocilRezervacije(PrejStatus,'N', false);
//      end;
//    end
  end;
end;

function TfrmAvansiTRR.PobrisiAvansDogodek(pDogID, pPlacnikID, pPlaciloAi, valuta: integer; Znesek : double) : boolean;
var
  Znesek_str : string;
begin
  Result := false;
  str(Znesek:13:2,Znesek_str);
  dmSQL.Exec('DELETE FROM MICE_PLACILA '+
             'WHERE MICEGL_AI = '+IntToStr(pDogID)+
                   ' AND PARTNER_ID = '+IntToStr(pPlacnikID)+ ' AND LIKVIDATOR = '+IntToStr(pPlaciloAi) + ' AND VALUTA_ID = ' + IntToStr(valuta) +
                   ' AND ZNESEK = ' + Znesek_str, 'DBRECEPC');

  if dmSQL.SQL.RowsAffected > 0 then Result := True;
end;

procedure TfrmAvansiTRR.brRocniPrenosDogodekClick(Sender: TObject);
var
  DogID, StrmID: Integer;
  dogodek_naziv, partner_naziv: string;

  Id1,RId, PId, Pogodba,Nosilec : LongInt;
  OK : boolean;
  partner_id, stat: Integer;

  procedure PoisciDogodekInPrenos;
//  var
//    Naziv : string;
  begin

    if ListaMiceDogodkovPoPlacnikih(DogID, partner_id, dogodek_naziv, partner_naziv) then
    begin

      if (DogID <> 0) and (partner_id <> 0) then begin

        dmSQL:=TdmSql.Create(nil);
        dmSQL.Query('SELECT DISTINCT * FROM ( ' +
                     'SELECT MICE_GL.POGODBA_ID, MICE_GL_PLACNIKI.MICEGL_AI, MICE_GL.NAZIV, MICE_GL_PLACNIKI.PLACNIK_ID, PARTNER.NAZIV AS PLACNIK_NAZIV, MICE_GL.STRM_ID FROM MICE_GL_PLACNIKI ' +
                     'LEFT JOIN MICE_GL ON MICE_GL.MICEGL_AI = MICE_GL_PLACNIKI.MICEGL_AI ' +
                     'LEFT JOIN PARTNER ON PARTNER.PARTNER_ID = MICE_GL_PLACNIKI.PLACNIK_ID ' +
                     'WHERE MICE_GL_PLACNIKI.MICEGL_AI = ' + IntToStr(DogID) + ' AND MICE_GL_PLACNIKI.PLACNIK_ID = ' + IntToStr(partner_id) +
                     ' UNION ALL ' +
                     'SELECT MICE_GL.POGODBA_ID, MICE_GL.MICEGL_AI, MICE_GL.NAZIV, MICE_GL.PLACNIK_ID, PARTNER.NAZIV AS PLACNIK_NAZIV, MICE_GL.STRM_ID FROM MICE_GL '+
                     'LEFT JOIN PARTNER ON PARTNER.PARTNER_ID = MICE_GL.PLACNIK_ID '+
                     'WHERE MICE_GL.MICEGL_AI = ' + IntToStr(DogID) + ' AND MICE_GL.PLACNIK_ID = ' + IntToStr(partner_id) +
                    ') X ', 'dbRecepc');
        OK := not (dmSQL.Prazno);

        if OK then begin
          Pogodba := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
          StrmID := dmSQL.SQL.FieldByName('STRM_ID').AsInteger;
          OK := ZapisiAvansDogodek(DogID,
                                   partner_id,
                                   sqlAvansiVALUTA_ID.AsInteger,
                                   sqlAvansiZNESEK.AsFloat,
                                   sqlAvansiDATUM_PLACILA.AsDateTime,
                                   sqlAvansiSTIZPISKA.AsString,
                                   sqlAvansiSKLIC.AsString);

          if OK then begin
            dmsql.Exec('update EUVOZPLACIL set STATUS=3 '+
                                            ', REZERVACIJA_ID=0'+
                                            ', MICEGL_AI = '+IntToStr(DogID)+
                                            ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                            ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                                            ', PARTNER_ID = '+IntToStr(partner_id)+
                       ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

            // Oblikujemo in shranimo opombo
            if Prenos_avansov_v_NAV_prm then
            begin
              PripraviPodatkeZaNAVdogodek(Id1, Pogodba, DogID, partner_id, StrmID);
            end;

            dmKronologija.VpisiKronologijo(StrmID,
                                           AppGlob.Uporabnik,Now,
                                           'ROÈNI PRENOS AVANSA        -DOG:'+
                                           IntToStr(DogID)+ '-' + dogodek_naziv + '  PLAÈNIK:'+ IntToStr(partner_id) + '-' + partner_naziv + ' ' +
                                           FormatFloat('###,###,##0.00',sqlAvansiZNESEK.AsFloat));
            // Nastavi status na potrjeno èe še ni
            dmSQL.Query('SELECT STATUS FROM MICE_GL WHERE MICEGL_AI = ' + IntToStr(DogID), 'DBRECEPC');
            if (not (dmSQL.Prazno)) and (dmSQL.SQL.Fields[0].AsInteger <> 3) then
            begin
              stat := dmSQL.SQL.Fields[0].AsInteger;
              dmSQL.Exec('UPDATE MICE_GL SET STATUS = 3 WHERE MICEGL_AI = ' + IntToStr(DogID), 'DBRECEPC');
              dmKronologija.VpisiKronologijo(StrmID,
                                             AppGlob.Uporabnik,Now,
                                             'SPREMEMBA STATUSA DOGODKA PO PLAÈILU        -DOG:'+
                                             IntToStr(DogID)+ '-' + dogodek_naziv + ' PLAÈNIK:'+ IntToStr(partner_id) + '-' + partner_naziv + ' ' +
                                             IntToStr(stat) + ' -> 3');
            end;
          end
          else
            Application.MessageBox(PChar(PrevedenTekst('Prenos avansa na dogodek ')+ IntToStr(DogID)+ ' - ' + dogodek_naziv + '  in plaènika '+ IntToStr(partner_id) + '-' + partner_naziv + PrevedenTekst(' ni uspel!')),
                                   PChar(PrevedenTekst('Napaka')),
                                   MB_ICONHAND+MB_OK);
        end;
      end;
    end;
  end;

begin

  doLog := False;
  
  if cbStatus.ItemIndex = 3 then Exit;

  Id1 := sqlAvansiPLACILO_AI.AsInteger;
  OK := false;
  // ------- Za vsak sluèaj tukaj poišèem zapis izbranega plaèila v sqlAv za proceduro ZapisiAvans
  sqlAv.Close;
  SqlAv.SQL.Text := 'select PLACILO_AI, SKLIC, SKLIC2, PLACNIK,ZNESEK, VALUTA_ID, DATUM_PLACILA, STIZPISKA, NAV_STATUS, BESEDILO, NAMEN '+
                    'from EUVOZPLACIL '+
                    'where PLACILO_AI = ' + IntToStr(Id1);
  sqlAv.Open;
  // --------
  ShraniPozicijoVGridu;

  if (sqlAvansiSTATUS.AsInteger in [0,1]) then begin

    dogodek_naziv := '';
    partner_naziv := '';
    DogID := PoisciDogodek(sqlAvSKLIC.AsString,
                           sqlAvSKLIC2.AsString,
                           partner_id,
                           sqlAvVALUTA_ID.AsInteger,
                           sqlAvZNESEK.AsFloat,
                           sqlAvNAMEN.AsString,
                           dogodek_naziv,
                           partner_naziv,
                           Pogodba,
                           StrmID);

    if (DogID > 0) and (partner_id > 0) then
    begin
      OK := ZapisiAvansDogodek(DogID,
                               partner_id,
                               sqlAvVALUTA_ID.AsInteger,
                               sqlAvZNESEK.AsFloat,
                               sqlAvDATUM_PLACILA.AsDateTime,
                               sqlAvSTIZPISKA.AsString,
                               sqlAvSKLIC.AsString);
      if OK then begin
        dmsql.Exec('update EUVOZPLACIL set STATUS = 2 '+
                                        ', REZERVACIJA_ID = 0'+
                                        ', MICEGL_AI = '+IntToStr(DogID)+
                                        ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                        ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                                        ', PARTNER_ID = '+IntToStr(partner_id)+
                   ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

        // Oblikujemo in shranimo opombo - tole še ni prirejeno za mice
        if Prenos_avansov_v_NAV_prm then
        begin
          PripraviPodatkeZaNAVdogodek(Id1, Pogodba, DogID, partner_id, StrmID);
        end;

        dmKronologija.VpisiKronologijo(StrmID, // Gre za pogodbo
                                       AppGlob.Uporabnik,Now,
                                       'AUTO PRENOS AVANSA        -DOG:'+
                                       IntToStr(DogID)+ '-' + dogodek_naziv + '  PLAÈNIK:'+ IntToStr(partner_id) + '-' + partner_naziv + ' ' +
                                       FormatFloat('###,###,##0.00',sqlAVZNESEK.AsFloat));
        // Nastavi status na potrjeno èe še ni
        dmSQL.Query('SELECT STATUS FROM MICE_GL WHERE MICEGL_AI = ' + IntToStr(DogID), 'DBRECEPC');
        if (not (dmSQL.Prazno)) and (dmSQL.SQL.Fields[0].AsInteger <> 3) then
        begin
          stat :=  dmSQL.SQL.Fields[0].asInteger;
          dmSQL.Exec('UPDATE MICE_GL SET STATUS = 3 WHERE MICEGL_AI = ' + IntToStr(DogID), 'DBRECEPC');
          dmKronologija.VpisiKronologijo(StrmID,
                                         AppGlob.Uporabnik,Now,
                                         'SPREMEMBA STATUSA DOGODKA PO PLAÈILU        -DOG:'+
                                         IntToStr(DogID)+ '-' + dogodek_naziv + ' PLAÈNIK:'+ IntToStr(partner_id) + '-' + partner_naziv + ' ' +
                                         IntToStr(stat) + ' -> 3');
        end;
      end else
      begin
        Application.MessageBox(PChar(PrevedenTekst('Prenos avansa na dogodek št. ')+IntToStr(DogID)+PrevedenTekst(' ni uspel!')),
                               PChar(PrevedenTekst('Napaka')),
                               MB_ICONHAND+MB_OK);
        dmsql.Exec('update EUVOZPLACIL set STATUS=1 '+
                   ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      end;
    end
    else begin
      SplosnaNapaka('Neprepoznan dogodek!');
      dmsql.Exec('update EUVOZPLACIL set STATUS=1 '+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
    end;

    if not OK then
      PoisciDogodekInPrenos;

    PostaviPregled;
    NaloziPozicijoVGridu;

  end
  else if (sqlAvansiSTATUS.AsInteger = 1) then begin

    PoisciDogodekInPrenos;

    PostaviPregled;
    NaloziPozicijoVGridu;

  end;
end;

procedure TfrmAvansiTRR.btnAvansiClick(Sender: TObject);
var
//  IdCurr,
  Id1, RId, partner_id, dogID, pogID, StrmID: LongInt;
  OK : boolean;
  sklic, znesek_str, naziv_dog, naziv_partner: string;
  stat: Integer;
begin
  if cbStatus.ItemIndex = 3 then Exit;

  // Kontrola èe obstajata oba partnerja iz parametrov
  OK := True;
  if (SifraEnkratniKupecDomac_prm > 0) then
  begin
    dmSQL.Query('SELECT PARTNER_ID FROM PARTNER WHERE PARTNER_ID = ' + IntToStr(SifraEnkratniKupecDomac_prm), 'dbRecepc');
    if dmSQL.Prazno then
    begin
      ShowMessage('Vnesen partner ' + IntToStr(SifraEnkratniKupecDomac_prm) + ' v INI parameter SIFRA ENKRATNI KUPEC DOMAC ne obstaja v bazi!');
      OK := False;
    end;
  end;
  if (SifraEnkratniKupecTuj_prm > 0) then
  begin
    dmSQL.Query('SELECT PARTNER_ID FROM PARTNER WHERE PARTNER_ID = ' + IntToStr(SifraEnkratniKupecTuj_prm), 'dbRecepc');
    if dmSQL.Prazno then
    begin
      ShowMessage('Vnesen partner ' + IntToStr(SifraEnkratniKupecTuj_prm) + ' v INI parameter SIFRA ENKRATNI KUPEC TUJ ne obstaja v bazi!');
      OK := False;
    end;
  end;
  if not OK then Exit;

  if MessageDlg(PrevedenTekst('Ali ste preprièani, da želite prenos vseh nerazporejenih avansov?'), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin

    try
      // LOG za debug
      doLog := PrenosAvansLogirajIskanjeIzSklica_prm;
      if doLog and ((PrenosAvansLogirajIskanjeIzSklicaPot_prm = '') or (DirectoryExists(PrenosAvansLogirajIskanjeIzSklicaPot_prm) = False))
        then doLog := False;

      if doLog then
      begin
        AssignFile(logFile, PrenosAvansLogirajIskanjeIzSklicaPot_prm +'AvansIskanjePoSklicu_log.txt');
        ReWrite(logFile);
        WriteLn(logFile, 'SKLICI ZA REZERVACIJO: ' + SufixSklicaZaRezervacijo_prm);
        WriteLn(logFile, 'SKLICI ZA MICE: ' + SufixSklicaZaMice_prm);
        WriteLn(logFile, 'SKLICI ZA PHOBS: ' + SufixSklicaZaRezervacijoPhobs_prm);
      end;

  //    IdCurr := sqlAvansiPLACILO_AI.AsInteger;
      OK := False;
      sqlAv.Close;
      SqlAv.SQL.Text := 'select PLACILO_AI, SKLIC, SKLIC2, PLACNIK,ZNESEK, VALUTA_ID, DATUM_PLACILA, STIZPISKA, NAV_STATUS, BESEDILO, NAMEN '+
                        'from EUVOZPLACIL '+
                        'where COALESCE(STATUS,0) = 0';
      if edtSearch.Text <> '' then
      begin
        SqlAv.sql.Text := SqlAv.sql.Text + ' AND (UPPER(PLACNIK) LIKE ''%' + edtSearch.Text + '%'' OR UPPER(SKLIC) LIKE ''%' + edtSearch.Text + '%'' OR UPPER(STIZPISKA) LIKE ''%' + edtSearch.Text + '%'' OR UPPER(SKLIC2) LIKE ''%' + edtSearch.Text + '%'')';
      end;
      sqlAv.Open;
      ShraniPozicijoVGridu;
      while not sqlAv.EOF do
      begin

        // Èe je že bil poslan v NAV potem ne dovoli knjiženja. Tak bi moral biti izloèen.
        if Prenos_avansov_v_NAV_prm then
        begin
          if sqlAvNAV_STATUS.AsInteger = 5 then sqlAvansi.Next;
        end;

        Id1 := sqlAvPLACILO_AI.AsInteger;


        //--------TEST-----------
          // 3091
          //6167
          //6293
          //6294


//        if //(Id1 <> 3043) and
//           //(Id1 <> 3090) and
////           (Id1 <> 3091) and
////           (Id1 <> 6167) and
//           // MICE
////           (Id1 <> 6294) and
////           (Id1 <> 6295) and
////            (Id1 <> 6293) and
//            (Id1 <> 6297)
//        then
//        begin
//          sqlAV.Next;
//          Continue;
//        end;

        if doLog then
        begin
          Write(logFile, 'PLACILO_AI:' + IntToStr(Id1) + ';SKLIC:' + sqlAvSKLIC.AsString + ';SKLIC2:' + sqlAvSKLIC2.AsString + ';NAMEN:' + sqlAvNAMEN.AsString);
        end;

        //--------TEST-----------

        RId := PoisciRezervacijo(sqlAvSKLIC.AsString,
                                 sqlAvSKLIC2.AsString,
                                 sqlAvPLACNIK.AsString,
                                 0,
                                 sqlAvVALUTA_ID.AsInteger,
                                 sqlAvZNESEK.AsFloat,
                                 sqlAvNAMEN.AsString);

        {$IFDEF PROGRAM_PRODAJA}
        if MICE_funkcija and (RId = 0) then
        begin
          DogID := PoisciDogodek(sqlAvSKLIC.AsString,
                                 sqlAvSKLIC2.AsString,
                                 partner_id,
                                 sqlAvVALUTA_ID.AsInteger,
                                 sqlAvZNESEK.AsFloat,
                                 sqlAvNAMEN.AsString,
                                 naziv_dog,
                                 naziv_partner,
                                 pogID,
                                 strmID);
        end;
        {$ENDIF}

        if RId <> 0 then
        begin

          OK := ZapisiAvans(RId,
                            sqlAvVALUTA_ID.AsInteger,
                            sqlAvZNESEK.AsFloat,
                            sqlAvDATUM_PLACILA.AsDateTime,
                            sqlAvSTIZPISKA.AsString);

          if OK then begin
            dmsql.Exec('update EUVOZPLACIL set STATUS=2 '+
                                            ', REZERVACIJA_ID='+IntToStr(RId)+
                                            ', MICEGL_AI = 0'+
                                            ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                            ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                       ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');


            partner_id := 0;
            // Poišèemo in zapišemo PARTNER_ID iz faktur --TO JE ZA ENKRAT OPUŠÈENO  KLEMEN - ZL 22.9.2022
  //          if (Length(sqlAVSKLIC.AsString) > 4) then
  //          begin
  //            sklic := Copy(sqlAVSKLIC.AsString, 4, Length(sqlAVSKLIC.AsString) - 4);
  //            // Dodano v try/except, èe sluèajno ne obstaja synonim na FAKTGL
  //            try
  //              str(sqlAvansiZNESEK.AsFloat:13:2, znesek_str);
  //              dmSQL.Query('SELECT PARTNER_ID FROM FAKTGL ON USER_FAKTURA_ID = ' + QuotedStr(sklic) +' AND ZAPLACILO=' + znesek_str, 'dbRecepc');
  //              if not dmSQL.Prazno then partner_id := dmSQL.SQL.Fields[0].AsInteger;
  //              if partner_id > 0 then
  //              begin
  //                dmsql.Exec('update EUVOZPLACIL set PARTNER_ID = '+IntToStr(partner_id)+
  //                           ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
  //              end;
  //            except
  //
  //            end;
  //          end;
            // Èe ni našel partnerja iz faktur probaj poiskat med rezervacijami
            if partner_id = 0 then
            begin
              dmSQL.Query('SELECT NAR_PARTNER_ID, PARTNER_ID, DRZAVA_ID FROM REZERVACIJA WHERE REZERVACIJA_ID = ' + IntToStr(RId), 'dbRecepc');
              if not dmSQL.Prazno then
              begin
                // Plaènik
                partner_id := dmSQL.SQL.FieldByName('NAR_PARTNER_ID').AsInteger;
                // Èe plaènika ni potem partner
                if (partner_id = 0) and (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger > 0)
                  then partner_id := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
                // Èe partnerja še vedno ni potem zapišemo kodo za ENKRATNEGA KUPCA (domaè, tuj)
                if (partner_id = 0) and
                   (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger > 0) and
                   (SifraEnkratniKupecDomac_prm > 0) and
                   (SifraEnkratniKupecTuj_prm > 0) then
                begin
                  if dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger = DrzavaDomaci_prm
                    then partner_id := SifraEnkratniKupecDomac_prm
                    else partner_id := SifraEnkratniKupecTuj_prm;
                end;

                // Zapišemo partnerja
                if partner_id > 0 then
                begin
                  dmsql.Exec('update EUVOZPLACIL set PARTNER_ID = '+IntToStr(partner_id)+
                             ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
                end;
              end;
            end;

            // Oblikujemo in shranimo opombo
            if Prenos_avansov_v_NAV_prm then
            begin
              PripraviPodatkeZaNAV(Id1, RId);
            end;

            dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                           AppGlob.Uporabnik,Now,
                                           'AUTO PRENOS AVANSA        -REZ:'+
                                           IntToStr(RId)+' -'+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+'  '+
                                           FormatFloat('###,###,##0.00',sqlAVZNESEK.AsFloat));
          end;
        end else
        // MICE plaèilo
        if (DogID > 0) and (partner_id > 0) then
        begin
          OK := ZapisiAvansDogodek(DogID,
                                   partner_id,
                                   sqlAvVALUTA_ID.AsInteger,
                                   sqlAvZNESEK.AsFloat,
                                   sqlAvDATUM_PLACILA.AsDateTime,
                                   sqlAvSTIZPISKA.AsString,
                                   sqlAvSKLIC.AsString);
          if OK then begin
            dmsql.Exec('update EUVOZPLACIL set STATUS = 2 '+
                                            ', REZERVACIJA_ID = 0'+
                                            ', MICEGL_AI = '+IntToStr(DogID)+
                                            ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                            ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                                            ', PARTNER_ID = '+IntToStr(partner_id)+
                       ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

            // Oblikujemo in shranimo opombo - tole še ni prirejeno za mice
            if Prenos_avansov_v_NAV_prm then
            begin
              PripraviPodatkeZaNAVdogodek(Id1, pogID, DogID, partner_id, strmID);
            end;

            dmKronologija.VpisiKronologijo(strmID, // Dogodek ni vezan na STRM
                                           AppGlob.Uporabnik,Now,
                                           'AUTO PRENOS AVANSA        -DOG:'+
                                           IntToStr(DogID)+ ' - ' + naziv_dog + '  PLAÈNIK:'+ IntToStr(partner_id)+ ' - ' + naziv_partner + ' ' +
                                           FormatFloat('###,###,##0.00',sqlAVZNESEK.AsFloat));
            // Nastavi status na potrjeno èe še ni
            dmSQL.Query('SELECT STATUS FROM MICE_GL WHERE MICEGL_AI = ' + IntToStr(DogID), 'DBRECEPC');
            if (not (dmSQL.Prazno)) and (dmSQL.SQL.Fields[0].AsInteger <> 3) then
            begin
              stat := dmSQL.SQL.Fields[0].AsInteger;
              dmSQL.Exec('UPDATE MICE_GL SET STATUS = 3 WHERE MICEGL_AI = ' + IntToStr(DogID), 'DBRECEPC');
              dmKronologija.VpisiKronologijo(strmID,
                                             AppGlob.Uporabnik,Now,
                                             'SPREMEMBA STATUSA DOGODKA PO PLAÈILU        -DOG:'+
                                             IntToStr(DogID)+ '-' + naziv_dog + ' PLAÈNIK:'+ IntToStr(partner_id) + '-' + naziv_partner + ' ' +
                                             IntToStr(stat) + ' -> 3');
            end;
          end;
        end
        else
          dmsql.Exec('update EUVOZPLACIL set STATUS=1 '+
                     ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

        sqlAv.Next;
      end;

      PostaviPregled;
      NaloziPozicijoVGridu;

    finally
      if doLog then CloseFile(logFile);
    end;
  end;
end;

procedure TfrmAvansiTRR.btnRocniPrenosClick(Sender: TObject);
var
  Id1,RId, PId, Pogodba,Nosilec : LongInt;
  OK : boolean;
  partner_id: Integer;

  procedure PoisciRezervacijoInPrenos;
  var
    Naziv : string;
  begin
    if ListaVsehRezervacij(0, RId, PId,Pogodba,Nosilec, Naziv) then begin
      if RId <> 0 then begin
        dmGlaveRezervacij.AktivnaRezerv := RId;
        dmGlaveRezervacij.tblGlaveRezervacij.Close;
        dmGlaveRezervacij.tblGlaveRezervacij.Open;

        OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=RId;
        if OK then begin

          OK := ZapisiAvans(RId,
                            sqlAvansiVALUTA_ID.AsInteger,
                            sqlAvansiZNESEK.AsFloat,
                            sqlAvansiDATUM_PLACILA.AsDateTime,
                            sqlAvansiSTIZPISKA.AsString);

          if OK then begin
            dmsql.Exec('update EUVOZPLACIL set STATUS=3 '+
                                            ', REZERVACIJA_ID='+IntToStr(RId)+
                                            ', MICEGL_AI = 0'+
                                            ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                            ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                       ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

            // Oblikujemo in shranimo opombo
            if Prenos_avansov_v_NAV_prm then
            begin
              PripraviPodatkeZaNAV(Id1, RId);
            end;

            // Poišèemo partnerja
            partner_id := 0;
            dmSQL.Query('SELECT NAR_PARTNER_ID, PARTNER_ID, DRZAVA_ID FROM REZERVACIJA WHERE REZERVACIJA_ID = ' + IntToStr(RId), 'dbRecepc');
            if not dmSQL.Prazno then
            begin
              // Plaènik
              partner_id := dmSQL.SQL.FieldByName('NAR_PARTNER_ID').AsInteger;
              // Èe paènika ni potem partner
              if (partner_id = 0) and (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger > 0)
                then partner_id := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
              // Èe partnerja še vedno ni potem zapišemo kodo za ENKRATNEGA KUPCA (domaè, tuj)
              if (partner_id = 0) and
                 (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger > 0) and
                 (SifraEnkratniKupecDomac_prm > 0) and
                 (SifraEnkratniKupecTuj_prm > 0) then
              begin
                if dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger = DrzavaDomaci_prm
                  then partner_id := SifraEnkratniKupecDomac_prm
                  else partner_id := SifraEnkratniKupecTuj_prm;
              end;
              // Zapišemo partnerja
              if partner_id > 0 then
              begin
                dmsql.Exec('update EUVOZPLACIL set PARTNER_ID = '+IntToStr(partner_id)+
                           ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
              end;
            end;

            dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                           AppGlob.Uporabnik,Now,
                                           'ROÈNI PRENOS AVANSA        -REZ:'+
                                           IntToStr(RId)+' -'+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+'  '+
                                           FormatFloat('###,###,##0.00',sqlAvansiZNESEK.AsFloat));
          end
          else
            Application.MessageBox(PChar(PrevedenTekst('Prenos avansa v rezervacijo številka ')+IntToStr(RId)+PrevedenTekst(' ni uspel!')),
                                   PChar(PrevedenTekst('Napaka')),
                                   MB_ICONHAND+MB_OK);
        end;
      end;
    end;
  end;

begin

  doLog := False;
  
  if cbStatus.ItemIndex = 3 then Exit;

  Id1 := sqlAvansiPLACILO_AI.AsInteger;
  OK := false;
  // ------- Za vsak sluèaj tukaj poišèem zapis izbranega plaèila v sqlAv za proceduro ZapisiAvans
  sqlAv.Close;
  SqlAv.SQL.Text := 'select PLACILO_AI, SKLIC, SKLIC2, PLACNIK,ZNESEK, VALUTA_ID, DATUM_PLACILA, STIZPISKA, NAV_STATUS, BESEDILO, NAMEN '+
                    'from EUVOZPLACIL '+
                    'where PLACILO_AI = ' + IntToStr(Id1);
  sqlAv.Open;
  // --------
  ShraniPozicijoVGridu;

  if (sqlAvansiSTATUS.AsInteger in [0,1]) then begin

    RId := PoisciRezervacijo(sqlAvansiSKLIC.AsString,
                             sqlAvansiSKLIC2.AsString,
                             sqlAvansiPLACNIK.AsString,
                             1,
                             sqlAvansiVALUTA_ID.AsInteger,
                             sqlAvansiZNESEK.AsFloat,
                             sqlAvansiNAMEN.AsString);

    if RId <> 0 then begin

      OK := ZapisiAvans(RId,
                        sqlAvansiVALUTA_ID.AsInteger,
                        sqlAvansiZNESEK.AsFloat,
                        sqlAvansiDATUM_PLACILA.AsDateTime,
                        sqlAvansiSTIZPISKA.AsString);

      if OK then begin
        dmsql.Exec('update EUVOZPLACIL set STATUS=2 '+
                                        ', REZERVACIJA_ID='+IntToStr(RId)+
                                        ', MICEGL_AI = 0'+
                                        ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                        ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                   ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

        // Oblikujemo in shranimo podatke za NAV
        if Prenos_avansov_v_NAV_prm
          then PripraviPodatkeZaNAV(Id1, RId);

        // Poišèemo partnerja
        partner_id := 0;
        dmSQL.Query('SELECT NAR_PARTNER_ID, PARTNER_ID FROM REZERVACIJA WHERE REZERVACIJA_ID = ' + IntToStr(RId), 'dbRecepc');
        if not dmSQL.Prazno then
        begin
          // Plaènik
          partner_id := dmSQL.SQL.FieldByName('NAR_PARTNER_ID').AsInteger;
          // Èe paènika ni potem partner
          if (partner_id = 0) and (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger > 0)
            then partner_id := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
          // Zapišemo partnerja
          if partner_id > 0 then
          begin
            dmsql.Exec('update EUVOZPLACIL set PARTNER_ID = '+IntToStr(partner_id)+
                       ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
          end;
        end;

        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                       AppGlob.Uporabnik,Now,
                                       'AUTO PRENOS AVANSA        -REZ:'+
                                       IntToStr(RId)+' -'+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+'  '+
                                       FormatFloat('###,###,##0.00',sqlAvansiZNESEK.AsFloat));
      end
      else begin
        Application.MessageBox(PChar(PrevedenTekst('Prenos avansa v rezervacijo številka ')+IntToStr(RId)+PrevedenTekst(' ni uspel!')),
                               PChar(PrevedenTekst('Napaka')),
                               MB_ICONHAND+MB_OK);
        dmsql.Exec('update EUVOZPLACIL set STATUS=1 '+
                   ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      end;
    end
    else begin
      SplosnaNapaka('Neprepoznavna rezervacija!');
      dmsql.Exec('update EUVOZPLACIL set STATUS=1 '+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
    end;

    if not OK then
      PoisciRezervacijoInPrenos;

    PostaviPregled;
    NaloziPozicijoVGridu;

  end
  else if (sqlAvansiSTATUS.AsInteger = 1) then begin

    PoisciRezervacijoInPrenos;

    PostaviPregled;
    NaloziPozicijoVGridu;

  end;
end;

procedure TfrmAvansiTRR.btnRocnoUrejenClick(Sender: TObject);
var
  Id1 : LongInt;
begin
  Id1 := sqlAvansiPLACILO_AI.AsInteger;

  if not (sqlAvansiSTATUS.AsInteger in [0,7]) then Exit;
  ShraniPozicijoVGridu;
  if (sqlAvansiSTATUS.AsInteger = 7) then begin
    if MessageDlg(PrevedenTekst('Ali ste preprièani, da želite izbrani avans oznaèiti kot Odprt?'),
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      dmsql.Exec('update EUVOZPLACIL set STATUS = 0 '+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      PostaviPregled;
      NaloziPozicijoVGridu;
    end;
  end
  else begin
    if MessageDlg(PrevedenTekst('Ali ste preprièani, da želite izbrani avans oznaèiti kot Roèno urejen?'),
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      dmsql.Exec('update EUVOZPLACIL set STATUS = 7 '+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      PostaviPregled;
      NaloziPozicijoVGridu;
    end;
  end;
end;

procedure TfrmAvansiTRR.btNavIzberiVseClick(Sender: TObject);
begin
  ShraniPozicijoVGridu;
  dmsql.Exec('UPDATE EUVOZPLACIL set NAV_STATUS = 1 WHERE NAV_STATUS = 0 AND PLACILO_AI IN (SELECT PLACILO_AI FROM ( ' + sqlAvansi.SQL.Text + ') X ) ', 'dbRecepc');
  PostaviPregled;
  NaloziPozicijoVGridu;
  PostaviGumbe;
end;

procedure TfrmAvansiTRR.btNavPocistiVseClick(Sender: TObject);
begin
  ShraniPozicijoVGridu;
  dmsql.Exec('UPDATE EUVOZPLACIL set NAV_STATUS = 0 WHERE NAV_STATUS = 1 AND PLACILO_AI IN (SELECT PLACILO_AI FROM ( ' + sqlAvansi.SQL.Text + ') X ) ', 'dbRecepc');
  PostaviPregled;
  NaloziPozicijoVGridu;
  PostaviGumbe;
end;

procedure TfrmAvansiTRR.btnBrisanjeClick(Sender: TObject);
var
  Id1,RId,Pozic,RacunAvansiId,TipPlacilaId, dogID, placnikID : LongInt;
  OK : boolean;
  Znes_str, ngl, npl : string;
begin
  if cbStatus.ItemIndex = 3 then Exit;

  Id1 := sqlAvansiPLACILO_AI.AsInteger;
  ShraniPozicijoVGridu;
  if (sqlAvansiSTATUS.AsInteger > 0) then
  begin
    // Brisanje avansa rezervacije
    if (sqlAvansiREZERVACIJA_ID.AsInteger <> 0) then
    begin

      RId := sqlAvansiREZERVACIJA_ID.AsInteger;
      if RId <> 0 then
      begin
        dmGlaveRezervacij.AktivnaRezerv := RId;
        dmGlaveRezervacij.tblGlaveRezervacij.Close;
        dmGlaveRezervacij.tblGlaveRezervacij.Open;

        OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=RId;
        if OK then
        begin

          str(sqlAvansiZNESEK.AsFloat:13:2,Znes_str);

          dmSQL.Query('SELECT POZICIJA, RACUN_AVANSI_ID, TIP_PLACILO_ID FROM RACUNI_PLACILA '+
                      ' WHERE REZERVACIJA_ID='+IntToStr(RId)+
                        ' AND RACUN_ID=0 AND RACUN_ZAP=0 '+
                        ' AND VALUTA_ID='+IntToStr(sqlAvansiVALUTA_ID.AsInteger)+
                        ' AND DEVIZNI_NETO_ZNESEK='+Znes_str, 'dbRecepc');

          if (not dmSQL.Prazno) AND
             (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
          begin
            Pozic := dmSQL.SQL.FieldByName('POZICIJA').AsInteger;
            RacunAvansiId := dmSQL.SQL.FieldByName('RACUN_AVANSI_ID').AsInteger;
            TipPlacilaId := dmSQL.SQL.FieldByName('TIP_PLACILO_ID').AsInteger;

            if MessageDlg(PrevedenTekst('Potrdi brisanje avansa v znesku ')+Trim(FormatFloat('###,###,##0.00',sqlAvansiZNESEK.AsFloat))+
                          PrevedenTekst(' iz rezervacije številka ')+IntToStr(RId)+' - '+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString + '!',
                          mtConfirmation, [mbYes, mbNo], 0) = mrYes then
            begin

              OK := PobrisiAvansRezervacija(RId,Pozic,RacunAvansiId,TipPlacilaId,sqlAvansiZNESEK.AsFloat);

              if OK then
              begin
                //dmsql.Exec('update EUVOZPLACIL set STATUS=1, REZERVACIJA_ID=null, DATUM_UPDATE=null'+  <== to lahko povzroèi napako pri pošiljanju v NAV -   5.1.2023
                dmsql.Exec('update EUVOZPLACIL set STATUS=1, REZERVACIJA_ID=null, DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                              ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                           ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

                dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                               AppGlob.Uporabnik,Now,
                                               'BRISANJE PRENEŠENEGA AVANSA        -REZ:'+
                                               IntToStr(RId)+' -'+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+'  '+
                                               FormatFloat('###,###,##0.00',sqlAvansiZNESEK.AsFloat));
              end
              else
                Application.MessageBox(PChar(PrevedenTekst('Prenos avansa v rezervacijo številka ')+IntToStr(RId)+PrevedenTekst(' ni uspel!')),
                                       PChar(PrevedenTekst('Napaka')),
                                       MB_ICONHAND+MB_OK);
            end;
          end
          else
            Application.MessageBox(PChar(PrevedenTekst('Avans v rezervaciji številka ')+IntToStr(RId)+PrevedenTekst(' ne obstaja!')),
                                   PChar(PrevedenTekst('Napaka')),
                                   MB_ICONHAND+MB_OK);

        end
        else
          Application.MessageBox(PChar(PrevedenTekst('Rezervacija številka ')+IntToStr(RId)+PrevedenTekst(' ne obstaja!')),
                                 PChar(PrevedenTekst('Napaka')),
                                 MB_ICONHAND+MB_OK);

      end;

      PostaviPregled;
      NaloziPozicijoVGridu;

    end else

    // Brianje MICE plaèila
    if (sqlAvansiMICEGL_AI.AsInteger <> 0) then
    begin

//      RId := sqlAvansiREZERVACIJA_ID.AsInteger;
      dogID := sqlAvansiMICEGL_AI.AsInteger;
      placnikID := sqlAvansiPARTNER_ID.AsInteger;

      dmSQL:=TdmSql.Create(nil);
      dmSQL.Query('SELECT MICE_GL_PLACNIKI.MICEGL_AI, MICE_GL.NAZIV FROM MICE_GL_PLACNIKI ' +
                   'LEFT JOIN MICE_GL ON MICE_GL.MICEGL_AI = MICE_GL_PLACNIKI.MICEGL_AI ' +
                   'WHERE MICE_GL_PLACNIKI.MICEGL_AI = ' + IntToStr(dogID) + ' AND MICE_GL_PLACNIKI.PLACNIK_ID = ' + IntToStr(placnikID), 'dbRecepc');
      OK :=  not (dmSQL.Prazno);

      if OK then
      begin

        str(sqlAvansiZNESEK.AsFloat:13:2,Znes_str);

        dmSQL.Query('SELECT MICE_PLACILA.MICEGL_AI, MICE_GL.NAZIV AS DOGODEK_NAZIV, MICE_PLACILA.PARTNER_ID, PARTNER.NAZIV AS PARTNER_NAZIV, MICE_PLACILA.VALUTA_ID, MICE_PLACILA.ZNESEK '+
                    'FROM MICE_PLACILA ' +
                    'LEFT JOIN MICE_GL ON MICE_GL.MICEGL_AI = MICE_PLACILA.MICEGL_AI ' +
                    'LEFT JOIN PARTNER ON PARTNER.PARTNER_ID = MICE_PLACILA.PARTNER_ID ' +
                    ' WHERE MICE_PLACILA.MICEGL_AI = '+IntToStr(dogID)+
                      ' AND MICE_PLACILA.PARTNER_ID = '+IntToStr(placnikID)+ ' AND MICE_PLACILA.LIKVIDATOR = '+IntToStr(Id1) +
                      ' AND MICE_PLACILA.VALUTA_ID ='+IntToStr(sqlAvansiVALUTA_ID.AsInteger)+
                      ' AND MICE_PLACILA.ZNESEK ='+Znes_str, 'dbRecepc');

        if (not dmSQL.Prazno) then
        begin
          ngl := dmSQL.SQL.FieldByName('DOGODEK_NAZIV').AsString;
          npl := dmSQL.SQL.FieldByName('PARTNER_NAZIV').AsString;

          if MessageDlg(PrevedenTekst('Potrdi brisanje plaèila v znesku ')+Trim(FormatFloat('###,###,##0.00',sqlAvansiZNESEK.AsFloat))+
                        PrevedenTekst(' iz dogodka ')+IntToStr(dogID)+'-'+ngl + '  za plaènika ' + IntToStr(placnikID) + '-' + npl + '!',
                        mtConfirmation, [mbYes, mbNo], 0) = mrYes then
          begin

            OK := PobrisiAvansDogodek(dogID, placnikID, Id1, sqlAvansiVALUTA_ID.AsInteger, sqlAvansiZNESEK.AsFloat);

            if OK then
            begin
              dmsql.Exec('update EUVOZPLACIL set STATUS=1, MICEGL_AI=null, DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                            ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                         ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');

              dmKronologija.VpisiKronologijo(0,
                                             AppGlob.Uporabnik,Now,
                                             'BRISANJE PRENEŠENEGA AVANSA        -DOG:'+
                                             IntToStr(dogID) + '-' + ngl + '  PLAÈNIK:'+ IntToStr(placnikID) + '-' + npl + ' ' +
                                             FormatFloat('###,###,##0.00',sqlAvansiZNESEK.AsFloat));
            end
            else
              Application.MessageBox(PChar(PrevedenTekst('Brisanje plaèila na dogodku ')+IntToStr(dogID)+PrevedenTekst(' ni uspel!')),
                                     PChar(PrevedenTekst('Napaka')),
                                     MB_ICONHAND+MB_OK);
          end;
        end
        else
          Application.MessageBox(PChar(PrevedenTekst('Plaèilo v dogodku ') + IntToStr(dogID) + '-' + ngl + ' z plaènikom ' + IntToStr(placnikID) + '-' + npl + PrevedenTekst(' ne obstaja!')),
                                 PChar(PrevedenTekst('Napaka')),
                                 MB_ICONHAND+MB_OK);

      end
      else
        Application.MessageBox(PChar(PrevedenTekst('Dogodek ') + IntToStr(dogID) + '-' + ngl + ' z plaènikom ' + IntToStr(placnikID) + '-' + npl + PrevedenTekst(' ne obstaja!')),
                               PChar(PrevedenTekst('Napaka')),
                               MB_ICONHAND+MB_OK);

      PostaviPregled;
      NaloziPozicijoVGridu;

    end;
  end;
end;

procedure TfrmAvansiTRR.btnPocistiIskanjeClick(Sender: TObject);
begin
  DatumOd.Date := 0;
  DatumDo.Date := 0;
  edtSearch.Text := '';
  PostaviPregled;
  flgReloadGridOnEnter := False;
end;

procedure TfrmAvansiTRR.btnVsebinaDogodekClick(Sender: TObject);
var dogID: Integer;
begin
  {$IFDEF PROGRAM_PRODAJA}
  if grdPlacila_tv.Controller.FocusedRow.Values[grdPlacila_tvMICEGL_AI.Index] <> null
    then dogID := Integer(grdPlacila_tv.Controller.FocusedRow.Values[grdPlacila_tvMICEGL_AI.Index]);

  dmSQL.Query('SELECT MICEGL_AI FROM MICE_GL WHERE MICEGL_AI = ' + IntToStr(dogID), 'DBRECEPC');
  if not dmSQL.Prazno then
  begin
    // Preklopi na Dataset za urejanje ene glave dmMICE.sqlMICE_gl_edit
    dmMICE.sqlMICE_gl_edit.Close;
    dmMICE.sqlMICE_gl_edit.ParamByName('MICEGL_AI').AsInteger := dogID;
    dmMICE.sqlMICE_gl_edit.Active := True;
    dmMice.dsMICE_gl.DataSet := dmMICE.sqlMICE_gl_edit;
    dlgMiceGl.pTipOperacije := 3;  // Readonly
    dlgMiceGl.pVirKlica := 2;
    dlgMiceGl.pnlPogodba.Visible := True;
    dlgMiceGl.ShowModal;
  end;
  {$ENDIF}
end;

procedure TfrmAvansiTRR.btnVsebinaRezClick(Sender: TObject);
var
  Id1,RId : LongInt;
  OK : boolean;
begin
  OK := false;
  Id1 := sqlAvansiPLACILO_AI.AsInteger;
  if (sqlAvansiSTATUS.AsInteger > 0) AND
     (sqlAvansiREZERVACIJA_ID.AsInteger <> 0) then begin

    RId := sqlAvansiREZERVACIJA_ID.AsInteger;
    dmGlaveRezervacij.AktivnaRezerv := RId;
    dmGlaveRezervacij.tblGlaveRezervacij.Close;
    dmGlaveRezervacij.tblGlaveRezervacij.Open;

    OK := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger=RId;
  end;

  if OK then begin
    try
      dmGlaveRezervacij.IzNapotnice := false;
      dmGlaveRezervacij.TekociStatus := '';
      dmDolocila.OperacijaStorno := True;  // Da lahko vidijo storno doloèila drugaèe je program zmrznil ZL, Igor - 16.6.2021
      if dlgRezervacije.Spreminjanje then
      begin
        ShraniPozicijoVGridu;
        PostaviPregled;
//        sqlAvansi.Locate('PLACILO_AI',Id1,[]);
        NaloziPozicijoVGridu;
      end;
    except
      on E: Exception do
      begin
        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,
                                       AppGlob.Uporabnik,Now,
                                       'NAPAKA PRI ODPORANJU REZERVACIJE IZ AVANSOV  -REZ:'+
                                       IntToStr(RId)+' -'+dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+'  '+
                                       'Napaka:' + E.Message);
      end;
    end;
  end;
  flgReloadGridOnEnter := False;
end;

procedure TfrmAvansiTRR.btnPrekliciCakanjeClick(Sender: TObject);
begin
  pnlOpomba.Hide;
end;

procedure TfrmAvansiTRR.cbNavStatusChange(Sender: TObject);
begin
  PostaviPregled;
  PostaviGumbe;
end;

procedure TfrmAvansiTRR.cbStatusChange(Sender: TObject);
begin
  PostaviPregled;
  PostaviGumbe;
end;

procedure TfrmAvansiTRR.chkBrezPartnerjaPropertiesEditValueChanged(Sender: TObject);
begin
  PostaviPregled;
  PostaviGumbe;
end;

procedure TfrmAvansiTRR.PostaviGumbe;
var
  statusAvans, rezervID, miceGlID: Integer;
begin
  statusAvans := 0;
  rezervID := 0;
  miceGlID := 0;
  if (not grdPlacila_tv.Controller.IsFilterRowFocused) and
     (grdPlacila_tv.Controller.SelectedRecordCount > 0) then
  begin
    // Izbira podatkov ne glede na sort
//    if grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvSTATUS.Index] <> Null
//      then statusAvans := grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvSTATUS.Index];
    if grdPlacila_tv.Controller.FocusedRow.Values[grdPlacila_tvSTATUS.Index] <> Null
      then statusAvans := grdPlacila_tv.Controller.FocusedRow.Values[grdPlacila_tvSTATUS.Index];

//    if grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvREZERVACIJA_ID.Index] <> null
//      then rezervID := grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvREZERVACIJA_ID.Index];
    if grdPlacila_tv.Controller.FocusedRow.Values[grdPlacila_tvREZERVACIJA_ID.Index] <> null
      then rezervID := Integer(grdPlacila_tv.Controller.FocusedRow.Values[grdPlacila_tvREZERVACIJA_ID.Index]);


    if grdPlacila_tvMICEGL_AI.Visible then
    begin
      if grdPlacila_tv.Controller.FocusedRow.Values[grdPlacila_tvMICEGL_AI.Index] <> null
        then miceGlID := Integer(grdPlacila_tv.Controller.FocusedRow.Values[grdPlacila_tvMICEGL_AI.Index]);

//      if grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvMICEGL_AI.Index] <> null
//        then miceGlID := grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvMICEGL_AI.Index];
    end;
  end;

  case cbStatus.ItemIndex of
    // Odprti
    0:
    begin
      btnAvansi.Enabled := True;
      btnRocniPrenos.Enabled := True;
      btnBrisanje.Enabled := False;
      btnCakanje.Enabled := True;
      if statusAvans = 6
        then btnCakanje.Caption := 'Odstrani iz èakanja'
        else btnCakanje.Caption := 'Dodaj na èakanje';
      btnIzlociAvans.Enabled := True;
      btnIzlociAvans.Caption := 'Izloèi avans';
      btnRocnoUrejen.Enabled := (statusAvans in [0,1,7]);
      if statusAvans = 7
        then btnRocnoUrejen.Caption := 'Na Odprt'
        else btnRocnoUrejen.Caption := 'Roèno urejen';
      btnVsebinaRez.Enabled := (rezervID > 0);
      btnSeznamRez.Enabled := True;

      {$IFDEF PROGRAM_PRODAJA}
      if MICE_funkcija then
      begin
        brRocniPrenosDogodek.Enabled := True;
        btnVsebinaDogodek.Enabled := (miceGlID > 0);
        btnSeznamDog.Enabled := True;
      end;
      {$ENDIF}
    end;
    // Zakljuèeni avansi
    1:
    begin
      btnAvansi.Enabled := False;
      btnRocniPrenos.Enabled := False;
      btnBrisanje.Enabled := True;
      btnCakanje.Enabled := False;
      btnIzlociAvans.Enabled := False;
      btnIzlociAvans.Caption := 'Izloèi avans';
      btnRocnoUrejen.Enabled := (statusAvans in [0,1,7]);
      if statusAvans = 7
        then btnRocnoUrejen.Caption := 'Na Odprt'
        else btnRocnoUrejen.Caption := 'Roèno urejen';
      btnVsebinaRez.Enabled := (rezervID > 0);
      btnSeznamRez.Enabled := True;

      {$IFDEF PROGRAM_PRODAJA}
      if MICE_funkcija then
      begin
        brRocniPrenosDogodek.Enabled := False;
        btnVsebinaDogodek.Enabled := (miceGlID > 0);
        btnSeznamDog.Enabled := True;
      end;
      {$ENDIF}
    end;
    // Vsi avansi
    2:
    begin
      btnAvansi.Enabled := True;
      btnRocniPrenos.Enabled := (statusAvans in [0,1,5,6]);
      btnBrisanje.Enabled :=  (statusAvans in [2,3]);;
      btnCakanje.Enabled :=  not (statusAvans in [2,3]);
      if statusAvans = 6
        then btnCakanje.Caption := 'Odstrani iz èakanja'
        else btnCakanje.Caption := 'Dodaj na èakanje';
      btnIzlociAvans.Enabled := not (statusAvans in [2,3]);
      btnIzlociAvans.Caption := 'Izloèi avans';
      btnRocnoUrejen.Enabled := (statusAvans in [0,7]);
      if statusAvans = 7
        then btnRocnoUrejen.Caption := 'Na Odprt'
        else btnRocnoUrejen.Caption := 'Roèno urejen';
      btnVsebinaRez.Enabled := (rezervID > 0);
      btnSeznamRez.Enabled := True;

      {$IFDEF PROGRAM_PRODAJA}
      if MICE_funkcija then
      begin
        brRocniPrenosDogodek.Enabled := (statusAvans in [0,1,5,6]);
        btnVsebinaDogodek.Enabled := (miceGlID > 0);
        btnSeznamDog.Enabled := True;
      end;
      {$ENDIF}
    end;
    // Izloèeni avansi
    3:
    begin
      btnAvansi.Enabled := False;
      btnRocniPrenos.Enabled := False;
      btnBrisanje.Enabled := False;
      btnCakanje.Enabled := False;
      btnIzlociAvans.Enabled := True;
      btnIzlociAvans.Caption := 'Vkljuèi avans';
      btnRocnoUrejen.Enabled := False;
      btnVsebinaRez.Enabled := (rezervID > 0);
      btnSeznamRez.Enabled := True;

      {$IFDEF PROGRAM_PRODAJA}
      if MICE_funkcija then
      begin
        brRocniPrenosDogodek.Enabled := False;
        btnVsebinaDogodek.Enabled := (miceGlID > 0);
        btnSeznamDog.Enabled := False;
      end;
      {$ENDIF}
    end;
  end;

  btNavIzberiVse.Enabled := cbNavStatus.ItemIndex in [0,1];
  btNavPocistiVse.Enabled := cbNavStatus.ItemIndex in [0,2];
end;

procedure TfrmAvansiTRR.DatumDoChange(Sender: TObject);
begin
  flgReloadGridOnEnter := True;
end;

procedure TfrmAvansiTRR.DatumOdChange(Sender: TObject);
begin
  flgReloadGridOnEnter := True;
end;

procedure TfrmAvansiTRR.edOpombaChange(Sender: TObject);
begin
  if edOpomba.Text <> sqlAvansiOPOMBA.AsString
  then pnlOpomba.Tag := 1; //0/1=Ni/Je spremembe na opomb
end;

procedure TfrmAvansiTRR.edOpombaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_ESCAPE : begin
                  Key := 0;
                  if pnlOpomba.Visible then btnPrekliciCakanje.Click;
                end;
  end;
end;

procedure TfrmAvansiTRR.edtSearchChange(Sender: TObject);
begin
  flgReloadGridOnEnter := True;
end;

procedure TfrmAvansiTRR.FormCreate(Sender: TObject);
begin
  frmShowModal := True;
  pnlFilterNAV.Visible := Prenos_avansov_v_NAV_prm;
  grdPlacila_tvNAV_SEND.Visible := Prenos_avansov_v_NAV_prm;
  grdPlacila_tvNAV_STATUS_DESC.Visible := Prenos_avansov_v_NAV_prm;
  grdPlacila_tvPARTNER_ID.Visible := Prenos_avansov_v_NAV_prm;
  grdPlacila_tvPARTNER_DESCR.Visible := Prenos_avansov_v_NAV_prm;
  grdPlacila_tvKNJ_KUPEC.Visible := Prenos_avansov_v_NAV_prm;
  grdPlacila_tvKNJIG_SIFRA.Visible := Prenos_avansov_v_NAV_prm;
  if Prenos_avansov_v_NAV_prm
    then pnlFilter.Align := alLeft
    else pnlFilter.Align := alClient;

  {$IFDEF PROGRAM_PRODAJA}
    grdPlacila_tvMICEGL_AI.Visible := MICE_funkcija;
  {$ELSE}
    grdPlacila_tvMICEGL_AI.Visible := False;
  {$ENDIF}
end;

procedure TfrmAvansiTRR.FormShow(Sender: TObject);
begin
  // Knjiženje mice je vidno samo v Prodaji - definirana je direktiva v nastavitvah compilerja PROGRAM_PRODAJA
  {$IFDEF PROGRAM_PRODAJA}
    brRocniPrenosDogodek.Visible := MICE_funkcija;
    btnVsebinaDogodek.Visible := MICE_funkcija;
    btnSeznamDog.Visible := MICE_funkcija;
    grdPlacila_tvMICEGL_AI.Visible := MICE_funkcija;
  {$ELSE}
    brRocniPrenosDogodek.Visible := False;
    btnVsebinaDogodek.Visible := False;
    btnSeznamDog.Visible := False;
    grdPlacila_tvMICEGL_AI.Visible := False;
  {$ENDIF}

// TEST samo za razvoj
//  brRocniPrenosDogodek.Visible := false;
//  btnVsebinaDogodek.Visible := false;

  if brRocniPrenosDogodek.Visible = False then
  begin
    brRocniPrenosDogodek.Width := 0;
    gpGumbi.ColumnCollection[2].SizeStyle := ssAbsolute;
    gpGumbi.ColumnCollection[2].Value := 0;
  end;
  if btnVsebinaDogodek.Visible = False then
  begin
    btnVsebinaDogodek.Width := 0;
    gpGumbi.ColumnCollection[9].SizeStyle := ssAbsolute;
    gpGumbi.ColumnCollection[9].Value := 0;
  end;
  if btnSeznamDog.Visible = False then
  begin
    btnVsebinaDogodek.Width := 0;
    gpGumbi.ColumnCollection[10].SizeStyle := ssAbsolute;
    gpGumbi.ColumnCollection[10].Value := 0;
  end;

end;

procedure TfrmAvansiTRR.btnSeznamDogClick(Sender: TObject);
var
  DogID, partner_id: Integer;
  dogodek_naziv, partner_naziv: string;
begin
  {$IFDEF PROGRAM_PRODAJA}
  if ListaMiceDogodkovPoPlacnikih(DogID, partner_id, dogodek_naziv, partner_naziv) then
  begin
    if (DogID <> 0) and (partner_id <> 0) then
    begin
      // Preklopi na Dataset za urejanje ene glave dmMICE.sqlMICE_gl_edit
      dmMICE.sqlMICE_gl_edit.Close;
      dmMICE.sqlMICE_gl_edit.ParamByName('MICEGL_AI').AsInteger := dogID;
      dmMICE.sqlMICE_gl_edit.Active := True;
      dmMice.dsMICE_gl.DataSet := dmMICE.sqlMICE_gl_edit;
      dlgMiceGl.pTipOperacije := 3;  // Readonly
      dlgMiceGl.pVirKlica := 2;
      dlgMiceGl.pnlPogodba.Visible := True;
      dlgMiceGl.ShowModal;
    end;
  end;
  {$ENDIF}
end;

procedure TfrmAvansiTRR.btnSeznamRezClick(Sender: TObject);
var
  Id1 : LongInt;
begin
  Id1 := sqlAvansiPLACILO_AI.AsInteger;

  dmGlaveRezervacij.IzNapotnice := false;
  dmGlaveRezervacij.UpostevajOpcijo := False;
  dmGlaveRezervacij.TekociStatus := '';
  frmRezervacije.VnosRezervacij(RecpGlob.TekociObrat,True,True,1);
  frmRezervacije.ShowModal;
  ShraniPozicijoVGridu;
  PostaviPregled;
  NaloziPozicijoVGridu;
//  sqlAvansi.Locate('PLACILO_AI',Id1,[]);
end;

procedure TfrmAvansiTRR.sqlAvansiCalcFields(DataSet: TDataSet);
begin
  case sqlAvansiSTATUS.AsInteger of
    1    :  sqlAvansiStats_opis.AsString := 'Nepovezan';
    2    :  sqlAvansiStats_opis.AsString := 'Avtomatski prenos';
    3    :  sqlAvansiStats_opis.AsString := 'Roèni prenos';
    4    :  sqlAvansiStats_opis.AsString := 'Neaktualno';
    5    :  sqlAvansiStats_opis.AsString := 'Izloèen';
    6    :  sqlAvansiStats_opis.AsString := 'V èakanju';
    7    :  sqlAvansiStats_opis.AsString := 'Roèno urejen';
    else    sqlAvansiStats_opis.AsString := 'Odprt';
  end;
end;

procedure TfrmAvansiTRR.grdNapotTitleButtonClick(Sender: TObject;
  AFieldName: String);
var
  Id1 : LongInt;
begin
//  if AFieldName='Stats_opis' then Exit;

  Id1 := sqlAvansiPLACILO_AI.AsInteger;
  OrderBy := AFieldName;

  PostaviPregled;
  sqlAvansi.Locate('PLACILO_AI',Id1,[]);
end;

procedure TfrmAvansiTRR.grdPlacilaEnter(Sender: TObject);
begin
  if flgReloadGridOnEnter then
  begin
    ShraniPozicijoVGridu;
    PostaviPregled;
    NaloziPozicijoVGridu;
  end;
  flgReloadGridOnEnter := True;
end;

procedure TfrmAvansiTRR.grdPlacila_tvCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  AColumn: TcxGridDBColumn;
  partnerID, statusNAV: Integer;
  pnt: TPoint;
begin
  pmMeniPocistiPartnerja.Visible := True;
  AColumn := ACellViewInfo.Item as TcxGridDBColumn;
  partnerID := 0;
  statusNAV := 0;
  if (not grdPlacila_tv.Controller.IsFilterRowFocused) and
     (grdPlacila_tv.Controller.SelectedRecordCount > 0) then
  begin
    if grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvPARTNER_ID.Index] <> null
      then partnerID := grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvPARTNER_ID.Index];
    if grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvNAV_STATUS.Index] <> null
      then statusNAV := grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvNAV_STATUS.Index];
  end;

  // Desni klik na partnerja
  if ((TcxGridDBColumn(AColumn) = grdPlacila_tvPARTNER_ID) or (TcxGridDBColumn(AColumn) = grdPlacila_tvPARTNER_DESCR)) and
     (AButton = mbRight) and
     (partnerID > 0) and
     (statusNAV = 0) then
  begin
    pmMeniPocistiPartnerja.Visible := True;
    if GetCursorPos(pnt) then pmMeni.Popup(pnt.X, pnt.Y);
  end
  else pmMeniPocistiPartnerja.Visible := False;
end;

procedure TfrmAvansiTRR.grdPlacila_tvCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  AColumn: TcxGridDBColumn;
  placAi, navStatus, avStatus: Integer;
  Sif : LongInt;
  Naz, placnik : string;
begin
  AColumn := ACellViewInfo.Item as TcxGridDBColumn;

  ShraniPozicijoVGridu;

  // Dvoklik na partnerja odpre okno za iskanje partnerja èe že ni poslano v NAV
  if (grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvNAV_STATUS.Index] <= 1) and
     ((TcxGridDBColumn(AColumn) = grdPlacila_tvPARTNER_ID) or
      (TcxGridDBColumn(AColumn) = grdPlacila_tvPARTNER_DESCR) or
      (TcxGridDBColumn(AColumn) = grdPlacila_tvKNJ_KUPEC)) then
  begin
    if ListaPartnerjev(Sif,Naz) then
    begin
      placAi := ACellViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('PLACILO_AI').Index];
      dmsql.Exec('update EUVOZPLACIL set PARTNER_ID = '+IntToStr(Sif)+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                 ' where PLACILO_AI=' + IntToStr(placAi), 'dbRecepc');
      PostaviPregled;
      NaloziPozicijoVGridu;
    end;
  end
  // Dvoklik na opombo
  else if (TcxGridDBColumn(AColumn) = grdPlacila_tvOPOMBA) then
  begin
    pnlOpomba.Visible := true;
    pnlOpomba.Left := (Self.Width div 2) - (pnlOpomba.Width div 2);
    btnPotrdiCakanje.Tag := 1;  // 0 = Opomba pred postavitvijo na èakanje, 1=Samo vnos opombe
    edOpomba.Text := sqlAvansiOPOMBA.AsString;
//    ActiveControl := edOpomba;
    edOpomba.SetFocus;
  end
  // Dvoklik pošlji v PLAÈNIKA oznaèi vse za pošiljanje v NAV ki imajo enakega plaènika
  else if (TcxGridDBColumn(AColumn) = grdPlacila_tvPLACNIK) then
  begin
    placAi := ACellViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('PLACILO_AI').Index];
    dmSQL.Query('SELECT NAV_STATUS, PLACNIK FROM EUVOZPLACIL WHERE PLACILO_AI = ' + IntToStr(placAi), 'dbRecepc');
    if not dmSQL.Prazno then
    begin
      placnik := UpperCase(dmSQL.SQL.FieldByName('PLACNIK').asString);
      navStatus := dmSQL.SQL.FieldByName('NAV_STATUS').AsInteger;
      if (placnik <> '') and (navStatus < 5) then
      begin
        dmsql.Exec('update EUVOZPLACIL set NAV_STATUS = '+IntToStr(navStatus)+
                                        ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                        ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                   ' where PLACILO_AI IN (SELECT PLACILO_AI FROM (' + sqlAvansi.sql.Text + ') x ) AND NAV_STATUS < 5 AND PLACILO_AI <> ' + IntToStr(placAi) +
                   '   AND UPPER(PLACNIK) LIKE ' + QuotedStr(placnik) + ' AND NAV_STATUS <> '+IntToStr(navStatus), 'dbRecepc');
        PostaviPregled;
        NaloziPozicijoVGridu;
      end;
    end;
  end
  // Dvoklik na STATUS AVANSA oznaèi vse za pošiljanje v NAV ki imajo enak status
  else if (TcxGridDBColumn(AColumn) = grdPlacila_tvSTATS_OPIS) then
  begin
    placAi := ACellViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('PLACILO_AI').Index];
    dmSQL.Query('SELECT NAV_STATUS, STATUS FROM EUVOZPLACIL WHERE PLACILO_AI = ' + IntToStr(placAi), 'dbRecepc');
    if not dmSQL.Prazno then
    begin
      avStatus := dmSQL.SQL.FieldByName('STATUS').AsInteger;
      navStatus := dmSQL.SQL.FieldByName('NAV_STATUS').AsInteger;
      if navStatus < 5 then
      begin
        dmsql.Exec('update EUVOZPLACIL set NAV_STATUS = '+IntToStr(navStatus)+
                                        ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                        ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                   ' where PLACILO_AI IN (SELECT PLACILO_AI FROM (' + sqlAvansi.sql.Text + ') x ) AND NAV_STATUS < 5 AND PLACILO_AI <> ' + IntToStr(placAi) +
                   '   AND COALESCE(STATUS,  0) = ' + IntToStr(avStatus) + ' AND NAV_STATUS <> '+IntToStr(navStatus), 'dbRecepc');
        PostaviPregled;
        NaloziPozicijoVGridu;
      end;
    end;
  end;
end;

procedure TfrmAvansiTRR.grdPlacila_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  status, nav_status, checked: Integer;
  CBVI : TcxCustomCheckBoxViewInfo;
begin
  // Èe je filter preskoèimo
  if AViewInfo.GridRecord.RecordIndex < 0 then Exit;

  // Barvanje vrstic glede na status
  status := 0;
  if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('STATUS').Index] <> Null
    then status := AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('STATUS').Index];

  if not AViewInfo.Selected then
  begin
//    ACanvas.Brush.Color := clDefault;
    case status of
      1    :  ACanvas.Font.Color := clRed;
      2    :  ACanvas.Font.Color := clBlue;
      3,7  :  ACanvas.Font.Color := clGreen;
      6    :  ACanvas.Font.Color := clGray; //clOlive;//clFuchsia;
      else ;
    end;
  end else
  begin
    ACanvas.Brush.Color := rgb(0,120,215);
    case status of
      1    :  ACanvas.Font.Color := rgb(255, 235, 230); //clRed;
      2    :  ACanvas.Font.Color := rgb(230, 245, 255); //clBlue;
      3,7  :  ACanvas.Font.Color := rgb(230, 255, 242); //clGreen;
      6    :  ACanvas.Font.Color := rgb(242, 242, 242); //clGray; //clOlive;//clFuchsia;
      else ;
    end;
  end;

  if AViewInfo.Item.Name = 'grdPlacila_tvNAV_SEND' then
  begin
    nav_status := 0;
    if TcxGridDBTableView(Sender).DataController.Values[AViewInfo.GridRecord.RecordIndex, TcxGridDBTableView(Sender).GetColumnByFieldName('NAV_STATUS').Index] <> Null
      then nav_status := TcxGridDBTableView(Sender).DataController.Values[AViewInfo.GridRecord.RecordIndex, TcxGridDBTableView(Sender).GetColumnByFieldName('NAV_STATUS').Index];

    CBVI := AViewInfo.EditViewInfo as TcxCustomCheckBoxViewInfo;
    // Èe je že poslan naredimo, da je checkbox disablan
    if nav_status > 1 then
    begin
      CBVI.CheckBoxState := ecsDisabled;
    end else
    begin
      checked := TcxGridDBTableView(Sender).DataController.Values[AViewInfo.GridRecord.RecordIndex, TcxGridDBTableView(Sender).GetColumnByFieldName('NAV_SEND').Index];
      // Èe še ni poslan in je oznaèen ga pobarvamo
      if checked = 1 then
      begin
        ACanvas.Brush.Color := rgb(36,58,94);
        ACanvas.Font.Color := clWhite;
      end;
    end;
  end;
  if AViewInfo.Item.Name = 'grdPlacila_tvNAV_STATUS_DESC' then
  begin
    nav_status := 0;
    if TcxGridDBTableView(Sender).DataController.Values[AViewInfo.GridRecord.RecordIndex, TcxGridDBTableView(Sender).GetColumnByFieldName('NAV_STATUS').Index] <> Null
      then nav_status := TcxGridDBTableView(Sender).DataController.Values[AViewInfo.GridRecord.RecordIndex, TcxGridDBTableView(Sender).GetColumnByFieldName('NAV_STATUS').Index];

    // Èe še ni poslan in je oznaèen ga pobarvamo
    if nav_status <= 1 then
    begin
      checked := TcxGridDBTableView(Sender).DataController.Values[AViewInfo.GridRecord.RecordIndex, TcxGridDBTableView(Sender).GetColumnByFieldName('NAV_SEND').Index];
      if checked = 1 then
      begin
        ACanvas.Brush.Color := rgb(36,58,94);
        ACanvas.Font.Color := clWhite;
      end;
    end;
  end;
end;

procedure TfrmAvansiTRR.grdPlacila_tvEditing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  // Aktivacija za prenos v NAV samo èe že ni bil poslan
  if (grdPlacila_tv.Controller.SelectedRecordCount > 0) and
     (grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvNAV_STATUS.Index] <= 1)
  then AAllow := True
  else AAllow := False;
end;

procedure TfrmAvansiTRR.grdPlacila_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  PostaviGumbe;
end;

procedure TfrmAvansiTRR.grdPlacila_tvKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Delete : begin
                  Key := 0;
                  btnBrisanjeClick(Sender);
                end;
    VK_Insert : begin
                  Key := 0;
                  btnRocniPrenosClick(Sender);
                end;
    VK_RETURN : begin
                  Key := 0;
                  btnVsebinaRezClick(Sender);
                end;
//    VK_SPACE : begin
//                  Key := 0;
//                  grdPlacila_tvCellDblClick(Sender);
//                end;
  end;
end;

procedure TfrmAvansiTRR.grdPlacila_tvKeyPress(Sender: TObject; var Key: Char);
  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

   { if IsNumber(Niz) then
      sqlAvansi.Locate('ZNESEK',StrToInt(Niz),[])
    else }
      Result := sqlAvansi.Locate('PLACNIK',Niz,[loPartialKey]);
  end;

begin
  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
    edtSearch.Text := edtSearch.Text+Key;
    edtSearch.SelStart := Length(edtSearch.Text)+1;
    if not SearchSQL(edtSearch.Text) then
      edtSearch.Text := '';
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edtSearch.Text<>'' then begin
      edtSearch.Text := '';
      Key := #0;
    end;
  end;
end;

procedure TfrmAvansiTRR.grdPlacila_tvNAV_SENDPropertiesEditValueChanged(Sender: TObject);
var
  placilo_ai, value_chk_new:Integer;
  statDesc: string;
begin
  if not (grdPlacila_tv.Controller.IsFilterRowFocused) then
  begin
    grdPlacila_tv.DataController.Post(True);

    if grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvNAV_SEND.Index] <> Null
    then value_chk_new := grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvNAV_SEND.Index]
    else value_chk_new := 0;
    placilo_ai := grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvPLACILO_AI .Index];
    dmsql.Exec('update EUVOZPLACIL set NAV_STATUS= '+ IntToStr(value_chk_new) +
                                  ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                  ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
               ' where PLACILO_AI='+IntToStr(placilo_ai), 'dbRecepc');
    if value_chk_new = 0
      then statDesc := 'Neposlan'
      else statDesc := 'Za pošiljanje';

    grdPlacila_tv.DataController.SetEditValue(grdPlacila_tvNAV_STATUS_DESC.Index, statDesc, evsValue);
  end;
end;

procedure TfrmAvansiTRR.Panel2Exit(Sender: TObject);
begin
  flgReloadGridOnEnter := False;
end;

procedure TfrmAvansiTRR.grdNapotCalcTitleAttributes(Sender: TObject;
  AFieldName: String; AFont: TFont; ABrush: TBrush;
  var ATitleAlignment: TAlignment);
begin
  if AFieldName=OrderBy then
    AFont.Style := [fsBold]
  else
    AFont.Style := [];
end;

procedure TfrmAvansiTRR.btnIzlociAvansClick(Sender: TObject);
var
  Id1 : LongInt;
begin
  Id1 := sqlAvansiPLACILO_AI.AsInteger;

  if not (sqlAvansiSTATUS.AsInteger in [0,1,5]) then
    Exit;

  ShraniPozicijoVGridu;
  if (sqlAvansiSTATUS.AsInteger = 5) then begin
    if MessageDlg(PrevedenTekst('Aktiviranje avansa v seznama prejetih avansov? '),
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      dmsql.Exec('update EUVOZPLACIL set STATUS=0 '+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      PostaviPregled;
      NaloziPozicijoVGridu;
    end;
  end
  else begin
    if MessageDlg(PrevedenTekst('Izloèitev avansa iz seznama prejetih avansov? '),
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      dmsql.Exec('update EUVOZPLACIL set STATUS=5 '+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      PostaviPregled;
      NaloziPozicijoVGridu;
    end;
  end;
end;

procedure TfrmAvansiTRR.btnNavPosljiClick(Sender: TObject);
begin

  if MessageDlg(PrevedenTekst('Ali ste preprièani, da želite poslati vse oznaèene zapise v NAVISION?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    if wsNew = nil then wsNew := GetService1Soap;
    try
      // Klic R16 servisa
      odgovorws := wsNew.HisEUvozPlacil2Nav;
      if odgovorws <> nil then
      begin
       if odgovorws.fault <> '' then
         ShowMessage(odgovorWS.fault);
      end;
//      // TEST - SIMULACIJA POSLENEGA V NAV
//      dmsql.Exec('UPDATE EUVOZPLACIL SET NAV_STATUS = 5 WHERE NAV_STATUS = 1', 'dbRecepc');
//      // TEST
      // Za vse kar je uspešno poslano v NAV in kar je novo nastavimo da je IZLOÈENO.
      // To bi moral že delat Miran pri pošiljanju v NAV a ne deluje - ZL 17.10.2022
//      dmsql.Exec('UPDATE EUVOZPLACIL SET STATUS = 5 WHERE NAV_STATUS = 5 AND COALESCE(STATUS,0) = 0', 'dbRecepc');
      ShraniPozicijoVGridu;
      PostaviPregled;
      NaloziPozicijoVGridu;
      flgReloadGridOnEnter := False;
    finally
    end;
  end;
end;

procedure TfrmAvansiTRR.btnCakanjeClick(Sender: TObject);
var
  Id1 : LongInt;
begin
  Id1 := sqlAvansiPLACILO_AI.AsInteger;

  if not (sqlAvansiSTATUS.AsInteger in [0,1,6]) then
    Exit;
  ShraniPozicijoVGridu;
  if (sqlAvansiSTATUS.AsInteger = 6) then begin
    if MessageDlg(PrevedenTekst('Aktiviranje avansa? '),
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      dmsql.Exec('update EUVOZPLACIL set STATUS=0 '+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      PostaviPregled;
      NaloziPozicijoVGridu;
    end;
  end
  else begin
    btnPotrdiCakanje.Tag := 0;  // 0 = Opomba pred postavitvijo na èakanje, 1=Samo vnos opombe
    pnlOpomba.Left := (Self.Width div 2) - (pnlOpomba.Width div 2);
    pnlOpomba.Tag := 0; //0/1=Ni/Je spremembe na opomb
    pnlOpomba.Visible := true;
    edOpomba.Text := sqlAvansiOPOMBA.AsString;
//    pnlOpomba.Top :=
//    ActiveControl := edOpomba;
    edOpomba.SetFocus;
{
    if MessageDlg(PrevedenTekst('Postavitev avansa v èakanje? '),
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      dmsql.Exec('update EUVOZPLACIL set STATUS=6 '+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
      PostaviPregled;
      sqlAvansi.Locate('PLACILO_AI',Id1,[]);
    end;  }
  end;
end;

procedure TfrmAvansiTRR.btnPotrdiCakanjeClick(Sender: TObject);
var
  Id1 : LongInt;
begin
  Id1 := sqlAvansiPLACILO_AI.AsInteger;
  ShraniPozicijoVGridu;

  if btnPotrdiCakanje.Tag = 0 then
  begin
    if MessageDlg(PrevedenTekst('Postavitev avansa v èakanje? '),
                    mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      dmsql.Exec('update EUVOZPLACIL set STATUS=6 '+
                                      ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                                      ', OPOMBA='+''''+edOpomba.Text+''''+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
    end;
  end
  else if btnPotrdiCakanje.Tag = 1 then
  begin
    dmsql.Exec('update EUVOZPLACIL set DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                      ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
                                      ', OPOMBA='+''''+edOpomba.Text+''''+
                 ' where PLACILO_AI='+IntToStr(Id1), 'dbRecepc');
  end;
//  ActiveControl := grdPlacila;
  pnlOpomba.Tag := 0;
  pnlOpomba.Hide;
  grdPlacila.SetFocus;
  PostaviPregled;
  NaloziPozicijoVGridu;
end;

procedure TfrmAvansiTRR.pmMeniPocistiPartnerjaClick(Sender: TObject);
var
  placAi: Integer;
begin
  if grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvPLACILO_AI.Index] <> Null then
  begin
    ShraniPozicijoVGridu;

    placAi := grdPlacila_tv.DataController.Values[grdPlacila_tv.Controller.SelectedRecords[0].Index, grdPlacila_tvPLACILO_AI.Index];
    dmsql.Exec('update EUVOZPLACIL set PARTNER_ID = NULL '+
                                    ', DATUM_UPDATE='+FormatSQLDateTime(Now)+
                                    ', OSEBA_ID='+IntToStr(AppGlob.Uporabnik)+
               ' where PLACILO_AI=' + IntToStr(placAi), 'dbRecepc');
    PostaviPregled;
    NaloziPozicijoVGridu;
  end;
end;

procedure TfrmAvansiTRR.pnlGlavaEnter(Sender: TObject);
begin
  flgReloadGridOnEnter := False;
end;

procedure TfrmAvansiTRR.pnlOpombaExit(Sender: TObject);
begin
  if (pnlOpomba.Tag = 1) and (btnPotrdiCakanje.Tag = 1) then
  begin
    if MessageDlg(PrevedenTekst('Opomba je spremenjena!' + sLineBreak + ' Ali jo želite shraniti?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes
      then btnPotrdiCakanje.Click
      else btnPrekliciCakanje.Click;
    pnlOpomba.Tag := 0;
  end else pnlOpomba.Visible := false;
end;

procedure TfrmAvansiTRR.PripraviSklicSuffixesRez();
var i: Integer;
begin
  sufixesRez := TStringList.Create;
  if Trim(SufixSklicaZaRezervacijo_prm) <> '' then
  begin
    SufixSklicaZaRezervacijo_prm := Trim(SufixSklicaZaRezervacijo_prm);
    if Pos(',', SufixSklicaZaRezervacijo_prm) > 0 then
    begin
       sufixesRez.Clear;
       sufixesRez.Delimiter       := ',';
       sufixesRez.StrictDelimiter := True; // Requires D2006 or newer.
       sufixesRez.DelimitedText   := SufixSklicaZaRezervacijo_prm;
    end else sufixesRez.Add(SufixSklicaZaRezervacijo_prm);

//    for i := 0 to sufixesRez.Count - 1 do
//    begin
//      sufixesRez[i] := Trim(sufixesRez[i]);
//    end;
  end;
end;

procedure TfrmAvansiTRR.PripraviSklicSuffixesRezPhobs();
var i: Integer;
begin
  sufixesRezPhobs := TStringList.Create;
  if Trim(SufixSklicaZaRezervacijoPhobs_prm) <> ''then
  begin
    SufixSklicaZaRezervacijoPhobs_prm := Trim(SufixSklicaZaRezervacijoPhobs_prm);
    if Pos(',', SufixSklicaZaRezervacijoPhobs_prm) > 0 then
    begin
       sufixesRezPhobs.Clear;
       sufixesRezPhobs.Delimiter       := ',';
       sufixesRezPhobs.StrictDelimiter := True; // Requires D2006 or newer.
       sufixesRezPhobs.DelimitedText   := SufixSklicaZaRezervacijoPhobs_prm;
    end else sufixesRezPhobs.Add(SufixSklicaZaRezervacijoPhobs_prm);

//    for i := 0 to sufixesRezPhobs.Count - 1 do
//    begin
//      sufixesRezPhobs[i] := Trim(sufixesRezPhobs[i]);
//    end;
  end;
end;



procedure TfrmAvansiTRR.PripraviSklicSuffixesMice();
var i: Integer;
begin
  sufixesMice := TStringList.Create;
  if Trim(SufixSklicaZaMice_prm) <> '' then
  begin
    SufixSklicaZaMice_prm := Trim(SufixSklicaZaMice_prm);
    if Pos(',', SufixSklicaZaMice_prm) > 0 then
    begin
       sufixesMice.Clear;
       sufixesMice.Delimiter       := ',';
       sufixesMice.StrictDelimiter := True; // Requires D2006 or newer.
       sufixesMice.DelimitedText   := SufixSklicaZaMice_prm;
    end else sufixesMice.Add(SufixSklicaZaMice_prm);

//    for i := 0 to sufixesMice.Count - 1 do
//    begin
//      sufixesMice[i] := Trim(sufixesMice[i]);
//    end;
  end;
end;



procedure TfrmAvansiTRR.rgOblikaClick(Sender: TObject);
begin
  flgReloadGridOnEnter := True;
end;

procedure TfrmAvansiTRR.PripraviPodatkeZaNAV(pAvansAi: Integer; pRezervacijaId: Integer);
var
  opomba, placnik, termin, obrat_naziv, knjig_sifra: string;
  dolocilo_id, obrat_id: Integer;
begin
  // Poišèemo plaènika
  placnik := '';
  dmSQL.Query('SELECT PLACNIK FROM EUVOZPLACIL WHERE PLACILO_AI = ' + IntToStr(pAvansAi), 'dbRecepc');
  if not dmSQL.Prazno then placnik := dmSQL.SQL.Fields[0].asString;
  if placnik <> '' then
  begin
    if Pos(',',placnik) > 0
      then placnik := Trim(Copy(placnik, 0, Pos(',',placnik) - 1))
    else if Length(placnik) > 20 then placnik := Trim(Copy(placnik, 0, 17)) + '...';
  end;
  //TODO: Oèistimo znak & iz teksta, da ne povzroèa težav

  // Poišèemo OBRAT_ID in kratki naziv obrata iz prvega doloèila
  obrat_id := 0;
  dmSQL.Query('SELECT REZERV_DOLOCILA.OBRAT_ID,  COALESCE(SM.KRATEK_NAZIV, TO_CHAR(OBRAT_ID)) AS OBRAT_NAZIV ' +
              'FROM REZERV_DOLOCILA ' +
              'LEFT JOIN STR_MESTO SM ON REZERV_DOLOCILA.OBRAT_ID = SM.STR_MESTO_ID ' +
              'WHERE REZERVACIJA_ID = ' + IntToStr(pRezervacijaId) +
              'AND DOLOCILO_ID IN (SELECT MIN(DOLOCILO_ID) FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID = ' + IntToStr(pRezervacijaId) + ' AND COALESCE(STATUS,'' '') <> ''S'') ', 'dbRecepc');
  if not dmSQL.Prazno then
  begin
    obrat_id := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
    // Vrne kratki naziv èe obstaja, drugaèe pa obrat_id
    obrat_naziv := dmSQL.SQL.FieldByName('OBRAT_NAZIV').AsString;
  end;

  // Poišèemo knjigovodsko šifro
  if (obrat_id > 0) then
  begin
    dmSQL.Query('SELECT KNJIG_SIFRA FROM STR_MESTO WHERE STR_MESTO_ID = ' + IntToStr(obrat_id) , 'dbRecepc');
    if not dmSQL.Prazno then knjig_sifra := dmSQL.SQL.Fields[0].AsString;
  end;

  // Poišèemo termin bivanja MIN, MAX DATUM V DOLOÈILU
  dmSQL.Query('SELECT MIN(DATUM_ZAC) AS DATUM_ZAC, MAX(DATUM_KON) AS DATUM_KON FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID = ' + IntToStr(pRezervacijaId) + ' AND COALESCE(STATUS,'' '') <> ''S'' ', 'dbRecepc');
  if not dmSQL.Prazno
    then termin := FormatDateTime('dd', dmSQL.SQL.Fields[0].AsDateTime) + '-' + FormatDateTime('dd.mm.yy', dmSQL.SQL.Fields[1].AsDateTime);

  // Sestavimo opombo
  opomba := IntToStr(pRezervacijaId) + '|' + placnik + '|' + obrat_naziv + '|' + termin;

  // Shranimo podatke za NAV
  dmsql.Exec('UPDATE EUVOZPLACIL SET OPOMBA=' + QuotedStr(opomba) + ', KNJIG_SIFRA = '+ QuotedStr(knjig_sifra) +', OBRAT_ID = '  + IntToStr(obrat_id) + '  where PLACILO_AI='+IntToStr(pAvansAi), 'dbRecepc');
end;

procedure TfrmAvansiTRR.PripraviPodatkeZaNAVdogodek(pAvansAi, pPogodbaID, pMiceGlaAI, pPlacnikID, pStrmID: Integer);
var
  opomba, knjig_sifra, termin: string;
begin
  // Poišèemo knjigovodsko šifro
  if (pStrmID > 0) then
  begin
    dmSQL.Query('SELECT KNJIG_SIFRA FROM STR_MESTO WHERE STR_MESTO_ID = ' + IntToStr(pStrmID) , 'dbRecepc');
    if not dmSQL.Prazno then knjig_sifra := dmSQL.SQL.Fields[0].AsString;
  end;

  if (pMiceGlaAI > 0) then
  begin
    dmSQL.Query('SELECT DATUM_URA_OD, DATUM_URA_DO FROM MICE_GL WHERE MICEGL_AI = ' + IntToStr(pMiceGlaAI) , 'dbRecepc');
    if not dmSQL.Prazno
    then termin := FormatDateTime('dd', dmSQL.SQL.Fields[0].AsDateTime) + '-' + FormatDateTime('dd.mm.yy', dmSQL.SQL.Fields[1].AsDateTime);
  end;

  // Sestavimo opombo
  opomba := IntToStr(pMiceGlaAI) + '|' +IntToStr(pPogodbaID) + '|' +  IntToStr(pStrmID) + '|' + termin;

  // Shranimo podatke za NAV
  dmsql.Exec('UPDATE EUVOZPLACIL SET OPOMBA=' + QuotedStr(opomba) + ', KNJIG_SIFRA = '+ QuotedStr(knjig_sifra) +', OBRAT_ID = '  + IntToStr(pStrmID) + '  where PLACILO_AI='+IntToStr(pAvansAi), 'dbRecepc');
end;

procedure TfrmAvansiTRR.ShraniPozicijoVGridu;
begin
  // Zapomni si pozicijo v gridu
  curTopRec := grdPlacila_tv.Controller.TopRecordIndex;
  curRec := sqlAvansi.RecNo;
end;

procedure TfrmAvansiTRR.NaloziPozicijoVGridu;
begin
  // Postavi se nazaj na pozicijo v gridu
  sqlAvansi.RecNo := curRec;
  grdPlacila_tv.Controller.TopRecordIndex := curTopRec;
end;

function TfrmAvansiTRR.CountOfStringOccurrences(const SubStr, s: string): integer;
var
  offset: integer;
begin
  result := 0;
  offset := PosEx(SubStr, s, 1);
  while offset > 0 do
  begin
    inc(result);
    offset := PosEx(SubStr, s, offset + length(SubStr));
  end;
end;

function TfrmAvansiTRR.FindCharsInString(const Chars, s: string; startWithPos: Integer): integer;
var
  i, fnd, poz, offset: integer;
begin
  poz := 0;
  result := 0;
  for i := 0 to Length(Chars) - 1 do
  begin
    fnd := PosEx(Chars[i], s, startWithPos);
    if poz = 0 then poz := fnd
    else
    begin
      if (fnd < poz) and (fnd > 0) then poz := fnd;
    end;
  end;
  result := poz;
end;

end.

