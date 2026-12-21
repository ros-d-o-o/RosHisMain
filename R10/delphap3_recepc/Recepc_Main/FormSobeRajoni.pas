unit FormSobeRajoni;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, StdCtrls, Buttons, ComCtrls, Mask, wwdbedit, ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData, cxButtonEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, cxContainer, cxTextEdit, Menus,
  cxButtons, FloatingWindow, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxGridExportLink, cxDBExtLookupComboBox, cxDBLookupComboBox, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, dxCore, cxDateUtils, cxCalendar, System.Generics.Collections;

const
  WM_REFRESH_AFTER_DELETE = WM_USER + 777;

type
  TfrmSobeRajoni = class(TForm)
    pnlGlava: TPanel;
    StatusBar1: TStatusBar;
    pnlButtons: TPanel;
    grdProstori: TcxGrid;
    grdProstori_tv: TcxGridDBTableView;
    grdProstori_lv: TcxGridLevel;
    btn_zapripaketinfo: TcxButton;
    sqlProstori: TFDQuery;
    sqlProstoriPROSTOR_ID: TFloatField;
    sqlProstoriNAZIV: TStringField;
    sqlProstoriNADSTROPJE: TFloatField;
    sqlProstoriRAJON: TStringField;
    sqlProstoriOPIS_LEGE: TStringField;
    sqlProstoriOPREMA: TStringField;
    dsProstori: TDataSource;
    btRajonSave: TcxButton;
    pnl_KK: TROS_L_okno;
    Panel1: TPanel;
    cxButton1: TcxButton;
    Panel8: TPanel;
    Label4: TLabel;
    edSt: TcxTextEdit;
    cxButton3: TcxButton;
    sqlProstoriStatus: TStringField;
    sqlProstoriSTATUS_PROSTOR: TFloatField;
    sqlProstoriSTATUS_Z: TFloatField;
    sqlProstoriSTATUS_N: TFloatField;
    sqlProstoriDAT_NEUPORAB_OD: TDateTimeField;
    sqlProstoriDAT_NEUPORAB_DO: TDateTimeField;
    sqlProstoriVRSTA_PROSTORA: TFloatField;
    sqlProstoriNeuporabna: TStringField;
    grdProstori_tvPROSTOR_ID: TcxGridDBColumn;
    grdProstori_tvNAZIV: TcxGridDBColumn;
    grdProstori_tvNADSTROPJE: TcxGridDBColumn;
    grdProstori_tvRAJON: TcxGridDBColumn;
    grdProstori_tvStatus: TcxGridDBColumn;
    grdProstori_tvNeuporabna: TcxGridDBColumn;
    grdProstori_tvOPIS_LEGE: TcxGridDBColumn;
    grdProstori_tvOPREMA: TcxGridDBColumn;
    grdProstori_tvSTATUS_PROSTOR: TcxGridDBColumn;
    grdProstori_tvSTATUS_Z: TcxGridDBColumn;
    grdProstori_tvSTATUS_N: TcxGridDBColumn;
    grdProstori_tvDAT_NEUPORAB_OD: TcxGridDBColumn;
    grdProstori_tvDAT_NEUPORAB_DO: TcxGridDBColumn;
    grdProstori_tvVRSTA_PROSTORA: TcxGridDBColumn;
    sqlProstoriOPOMBA: TStringField;
    BitBtn1: TBitBtn;
    sqlProstoriStanje: TFDQuery;
    dsProstorStanje: TDataSource;
    grdProstori_tv_stanje: TcxGridDBTableView;
    grdProstori_tv_stanjePROSTOR_STANJE_AI: TcxGridDBColumn;
    grdProstori_tv_stanjeOBRAT_ID: TcxGridDBColumn;
    grdProstori_tv_stanjeVRSTA_PROSTORA: TcxGridDBColumn;
    grdProstori_tv_stanjePROSTOR_ID: TcxGridDBColumn;
    grdProstori_tv_stanjeSTATUS: TcxGridDBColumn;
    grdProstori_tv_stanjeDATUM_OD: TcxGridDBColumn;
    grdProstori_tv_stanjeDATUM_DO: TcxGridDBColumn;
    grdProstori_tv_stanjeRAZLOG: TcxGridDBColumn;
    grdProstori_tv_stanjeOSEBA_ID: TcxGridDBColumn;
    sqlProstoriOBRAT_ID: TFloatField;
    grdProstorStanje_lv: TcxGridLevel;
    grdProstoriStanje_tv: TcxGridDBTableView;
    grdProstoriStanje_tvAI: TcxGridDBColumn;
    grdProstoriStanje_tvOBRAT_ID: TcxGridDBColumn;
    grdProstoriStanje_tvVRSTA_PROSTORA: TcxGridDBColumn;
    grdProstoriStanje_tvPROSTOR_ID: TcxGridDBColumn;
    grdProstoriStanje_tvSTATUS: TcxGridDBColumn;
    grdProstoriStanje_tvDATUM_OD: TcxGridDBColumn;
    grdProstoriStanje_tvDATUM_DO: TcxGridDBColumn;
    grdProstoriStanje_tvRAZLOG: TcxGridDBColumn;
    grdProstoriStanje_tvOSEBA_ID: TcxGridDBColumn;
    sqlStanje: TFDQuery;
    dsStanje: TDataSource;
    grdProstoriStanje_tvOSEBA_NAZIV: TcxGridDBColumn;
    pnlIzbira: TPanel;
    pnlIzbiraHead: TPanel;
    Label2: TLabel;
    pnlRajon: TPanel;
    pnlStanSet: TPanel;
    sqlStanjeSTANJE_ID: TFloatField;
    sqlStanjeSTANJE_NAZIV: TStringField;
    cbStanje: TcxLookupComboBox;
    dtStanAddOd: TcxDateEdit;
    dtStanAddDo: TcxDateEdit;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    btStanAdd: TcxButton;
    PageControl1: TPageControl;
    tsNastRajonov: TTabSheet;
    tsNastStanja: TTabSheet;
    tsBrisanjeStanja: TTabSheet;
    Label1: TLabel;
    edRajon: TcxTextEdit;
    btIzberiVse: TcxButton;
    btPocistiVse: TcxButton;
    edStanRazlog: TEdit;
    Label3: TLabel;
    sqlProstoriStanjeNextAi: TFDQuery;
    grdProstoriStanje_tvBT_DELETE: TcxGridDBColumn;
    btRazsiri: TcxButton;
    btSkrci: TcxButton;
    lblInfo: TLabel;
    sqlProstoriTIP_PROSTOR_ID: TFloatField;
    grdProstori_tvTIP_PROSTOR_ID: TcxGridDBColumn;
    sqlProstoriStanjeAI: TFloatField;
    sqlProstoriStanjeOBRAT_ID: TFloatField;
    sqlProstoriStanjeVRSTA_PROSTORA: TFloatField;
    sqlProstoriStanjePROSTOR_ID: TFloatField;
    sqlProstoriStanjeSTATUS: TFloatField;
    sqlProstoriStanjeDATUM_OD: TDateTimeField;
    sqlProstoriStanjeDATUM_DO: TDateTimeField;
    sqlProstoriStanjeRAZLOG: TStringField;
    sqlProstoriStanjeOBLIKA: TStringField;
    sqlProstoriStanjeOSEBA_ID: TFloatField;
    sqlProstoriStanjeOSEBA_NAZIV: TStringField;
    grdProstoriStanje_tvOBLIKA: TcxGridDBColumn;
    cbOblika: TcxComboBox;
    lblOblika: TLabel;
    cbBrisiStanje: TcxLookupComboBox;
    Label10: TLabel;
    dtBrisiDatumOd: TcxDateEdit;
    Label11: TLabel;
    dtBrisiDatumDo: TcxDateEdit;
    btDelete: TcxButton;
    Label12: TLabel;
    Label5: TLabel;
    btRajonClear: TcxButton;
    btRefresh: TcxButton;
    procedure grdProstori_tvCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
    procedure grdPromGostDBTableView1OPERACIJAPropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
    procedure grdProstori_tvKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btRajonSaveClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure pnl_KKShow(Sender: TObject);
    procedure sqlProstoriCalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btIzberiVseClick(Sender: TObject);
    procedure btPocistiVseClick(Sender: TObject);
    procedure btStanAddClick(Sender: TObject);
    procedure grdProstoriStanje_tvBT_DELETEPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure btRazsiriClick(Sender: TObject);
    procedure btSkrciClick(Sender: TObject);
    procedure cbStanjePropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dtStanAddOdExit(Sender: TObject);
    procedure btDeleteClick(Sender: TObject);
    procedure dtBrisiDatumOdExit(Sender: TObject);
    procedure btRajonClearClick(Sender: TObject);
    procedure sqlProstoriStanjeBeforePost(DataSet: TDataSet);
    procedure grdProstori_tvStylesGetContentStyle(Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure grdProstoriStanje_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure grdProstori_tvSelectionChanged(Sender: TcxCustomGridTableView);
    procedure grdProstoriStanje_tvMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure btRefreshClick(Sender: TObject);
  private
    { Private declarations }
    PRajon : string;
    PObrat : Integer;
    SelectedSobe: TList<string>;

    procedure PostaviPodatke;
    procedure PostaviOznaceneSobe(pPocisti: Boolean);
    function VrniPROSTOR_STANJE_AI: Integer;

    procedure InsertInvertov(Obrat,Tip,Soba,Kapaciteta : integer; D1,D2 : TDateTime);
    procedure UpdateInvertov_tip(Obrat,Tip,Soba,Kapaciteta : integer; D1,D2 : TDateTime);
    procedure DeleteInvertov(Obrat,Tip,Soba : integer; D1,D2 : TDateTime);
    function KapacitetaTipa(Sifra : LongInt) : LongInt;
    procedure WMRefreshAfterDelete(var Msg: TMessage); message WM_REFRESH_AFTER_DELETE;

//    procedure RefreshGridWithSelection(AView: TcxGridDBTableView;AKeyField: string; ARefreshProc: TProc);
  public
    { Public declarations }
    procedure ObdelajSobeRajoni(Obrat : Integer);
  end;

var
  frmSobeRajoni: TfrmSobeRajoni;

const
  c_stanje_neuporabna = 3; // zapisuje se v tabelo PROSTOR_STANJE s statusom 3
  c_stanje_blokirana = 4; // zapisuje se v tabelo BLOKIRANE_SOBE

implementation

uses
  Appglob, UnitListeREC, Rezervacije, DialogDodatneStoritve, Globals,
  Global_params, DataSQL, UnitPrevod, OdjavaGlob, DataListe, FormStylesRcp, DataProstori, DataBlokirane,
  DataAutoincBlokirane, DataCheckPTT, StrFunc;

{$R *.dfm}

procedure TfrmSobeRajoni.WMRefreshAfterDelete(var Msg: TMessage);
begin
  btRefresh.Click; // ali RefreshData
end;

procedure TfrmSobeRajoni.PostaviPodatke;
begin
  sqlProstori.Close;
  sqlProstori.paramByName('Obrat').AsInteger := PObrat;
  sqlProstori.Open;

  if Vnos_stanja_sob_prm then
  begin
    sqlProstoriStanje.Close;
    sqlProstoriStanje.paramByName('OBRAT_ID').AsInteger := PObrat;
    sqlProstoriStanje.paramByName('PRIKAZ_OD_DATUMA').AsDateTime := Date;
    sqlProstoriStanje.Open;
  end;

end;

procedure TfrmSobeRajoni.sqlProstoriCalcFields(DataSet: TDataSet);
begin
  case sqlProstoriSTATUS_PROSTOR.AsInteger of
    0 : begin
          if sqlProstoriSTATUS_Z.AsInteger = -1 then
            sqlProstoriStatus.AsString := 'Brezhibna'
          else
            sqlProstoriStatus.AsString := 'Prosta';
        end;
    1 : if Zasedena_StatusSobe_prm then begin
          if sqlProstoriSTATUS_Z.AsInteger = 1 then
            sqlProstoriStatus.AsString := 'Zasedena - očiščena'
          else
            sqlProstoriStatus.AsString := 'Zasedena - neočiščena';
        end
        else
          sqlProstoriStatus.AsString := 'Zasedena';
    2 : sqlProstoriStatus.AsString := 'Neočiščena';
    3 : sqlProstoriStatus.AsString := 'Neuporabna';
    4 : sqlProstoriStatus.AsString := 'Urgentno čiščenje';
  end;

  if sqlProstoriSTATUS_N.AsInteger = 3 then
    sqlProstoriNeuporabna.AsString := FormatDateTime('dd.mm.yyyy',sqlProstoriDAT_NEUPORAB_OD.AsDateTime)+' - '+FormatDateTime('dd.mm.yyyy',sqlProstoriDAT_NEUPORAB_DO.AsDateTime);
end;

procedure TfrmSobeRajoni.sqlProstoriStanjeBeforePost(DataSet: TDataSet);
var
  updSql, newOpomba: string;
  newDatumOd, newDatumDo: TDateTime;
  isOK: Boolean;
  Napaka, M_Z, Prosto_L: Integer;
  dtOd, dtDo, D1, D2: TDateTime;
begin

  if (sqlProstoriStanje.FieldByName('RAZLOG').OldValue <> sqlProstoriStanje.FieldByName('RAZLOG').NewValue) or
     (sqlProstoriStanje.FieldByName('DATUM_OD').OldValue <> sqlProstoriStanje.FieldByName('DATUM_OD').NewValue) or
     (sqlProstoriStanje.FieldByName('DATUM_DO').OldValue <> sqlProstoriStanje.FieldByName('DATUM_DO').NewValue) then
  begin

    if (sqlProstoriStanje.FieldByName('DATUM_OD').NewValue = Null) or (sqlProstoriStanje.FieldByName('DATUM_DO').NewValue = Null) then
    begin
      ShowMessage('Začetni ali končni datum ne sme biti prazen!');
      Abort;
    end;

    newDatumOd := sqlProstoriStanje.FieldByName('DATUM_OD').NewValue;
    newDatumDo := sqlProstoriStanje.FieldByName('DATUM_DO').NewValue;

    if sqlProstoriStanje.FieldByName('RAZLOG').NewValue = Null
      then newOpomba := ''
      else newOpomba := sqlProstoriStanje.FieldByName('RAZLOG').NewValue;

    // Kontrole
    if (newDatumOd < Date) or (newDatumDo < Date) then
    begin
      ShowMessage('Začetni in končni datum mora biti v prihodnost!');
      Abort;
    end;
    if (newDatumOd = newDatumDo) then
    begin
      ShowMessage('Med začetnim in končnim datumom mora biti vsaj en dan razlike!');
      Abort;
    end;
    if (newDatumOd > newDatumDo) then
    begin
      ShowMessage('Začetni datum mora biti manjši od končnega!');
      Abort;
    end;


    if sqlProstoriStanje.FieldByName('STATUS').AsInteger = c_stanje_neuporabna then
    begin
      // Kontrole pred spremembo in popravljanjem invertov

      // Za NEUPORBNE kontroliramo če niso  že BLOKIRANE že v novem obdobju
      dmsql.Query('SELECT DISTINCT PROSTOR_ID FROM BLOKIRANE_SOBE WHERE OBRAT_ID = ' + IntToStr(PObrat) +
                                                                ' AND TIP_PROSTOR_ID = ' + sqlProstori.FieldByName('TIP_PROSTOR_ID').AsString +
                                                                ' AND PROSTOR_ID = ' + sqlProstori.FieldByName('PROSTOR_ID').AsString +
                                                                ' AND VRSTA_PROSTORA = ' + sqlProstori.FieldByName('VRSTA_PROSTORA').AsString +
                                                                ' AND DATUM_ZAC <= ' + FormatSQLDate(newDatumDo) + ' AND DATUM_KON >= ' + FormatSQLDate(newDatumOd), 'dbRecepc');
      if not dmsql.Prazno then
      begin
          ShowMessage('Prostor št. ' + sqlProstori.FieldByName('PROSTOR_ID').AsString + ' je že označen kot BLOKIRAN za to obdobje!');
        Abort;
      end;

      if (sqlProstoriStanje.FieldByName('DATUM_OD').OldValue <> sqlProstoriStanje.FieldByName('DATUM_OD').NewValue) or
         (sqlProstoriStanje.FieldByName('DATUM_DO').OldValue <> sqlProstoriStanje.FieldByName('DATUM_DO').NewValue) then
      begin

        M_Z := $FF;

        // Najprej resetiraj zaradi neuporabnosti izrisane inverte
//        dtOd := sqlProstoriStanje.FieldByName('DATUM_OD').OldValue;
//        dtDo := sqlProstoriStanje.FieldByName('DATUM_DO').OldValue;

//        if dtOd > Date then
//          D1 := dtOd
//        else
//          D1 := Date;
//
//        if dtDo > Date then
//          D2 := dtDo
//        else
//          D2 := Date;

        InsertInvertov(PObrat,
                       sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger,
                       sqlProstori.FieldByName('PROSTOR_ID').AsInteger,
                       KapacitetaTipa(sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger),
                       sqlProstoriStanje.FieldByName('DATUM_OD').OldValue,
                       sqlProstoriStanje.FieldByName('DATUM_DO').OldValue);
        UpdateInvertov_tip(PObrat,
                           sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger,
                           0,
                           1,
                           sqlProstoriStanje.FieldByName('DATUM_OD').OldValue,
                           sqlProstoriStanje.FieldByName('DATUM_DO').OldValue);

        // Izvede kontrolo zasedenost, zakupov,... glede na novi datum
        isOK := Invert_Prosto(PObrat,
                              sqlProstori.FieldByName('VRSTA_PROSTORA').AsInteger,
                              sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger,
                              sqlProstori.FieldByName('PROSTOR_ID').AsInteger,
                              0,
                              newDatumOd,
                              newDatumDo,
                              0, { operacija zasedanja }
                              1, { koliko oseb }
                              M_Z,
                              Napaka, Prosto_L,
                              False { ne dovolimo prebukiranja }
                              );

        if not isOK then
        begin
          if Napaka > 0 then
          begin
            ShowMessage('Prostoru ' + sqlProstori.FieldByName('PROSTOR_ID').AsString + ' ni možno popraviti datum neuporanosti, ker je v tem obdobju že zaseden!');

            // Nove kapacitete niso na voljo zato vrni nazaj stare inverte
            DeleteInvertov(PObrat,
                           sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger,
                           sqlProstori.FieldByName('PROSTOR_ID').AsInteger,
                           sqlProstoriStanje.FieldByName('DATUM_OD').OldValue,
                           sqlProstoriStanje.FieldByName('DATUM_DO').OldValue);
            UpdateInvertov_tip(PObrat,
                               sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger,
                               0,
                               -1,
                               sqlProstoriStanje.FieldByName('DATUM_OD').OldValue,
                               sqlProstoriStanje.FieldByName('DATUM_DO').OldValue);
            Abort;
          end;
        end;

        // Nastavi na novi datum
        DeleteInvertov(PObrat,
                       sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger,
                       sqlProstori.FieldByName('PROSTOR_ID').AsInteger,
                       sqlProstoriStanje.FieldByName('DATUM_OD').NewValue,
                       sqlProstoriStanje.FieldByName('DATUM_DO').NewValue);
        UpdateInvertov_tip(PObrat,
                           sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger,
                           0,
                           -1,
                           sqlProstoriStanje.FieldByName('DATUM_OD').NewValue,
                           sqlProstoriStanje.FieldByName('DATUM_DO').NewValue);
      end;

      updSql := 'UPDATE PROSTOR_STANJE SET DATUM_OD = ' + FormatSQLDate(newDatumOd) +
                                        ', DATUM_DO = ' + FormatSQLDate(newDatumDo) +
                                        ', RAZLOG = ' + QuotedStr(newOpomba) +
//                                        ', OSEBA_ID = '  +
                               ' WHERE PROSTOR_STANJE_AI = ' + sqlProstoriStanje.FieldByName('AI').AsString;
      dmsql.exec(updSql, 'dbRecepc');

      // Če je današnji dan znotraj vnesenega datumskega obsega neuporabnosti nastavi neuporabnost v tabeli PROSTOR
      if (newDatumOd <= Date) and (newDatumDo >= Date) then
      begin
        dmsql.exec('UPDATE PROSTOR SET STATUS_PROSTOR = 3, STATUS_Z = 3, STATUS_N = 3, ' +
                   '                   DAT_NEUPORAB_OD = ' + FormatSQLDate(newDatumOd) + ', DAT_NEUPORAB_DO =  ' + FormatSQLDate(newDatumDo) +
                   ' WHERE OBRAT_ID = ' + IntToStr(PObrat) +
                   '   AND TIP_PROSTOR_ID =  ' + sqlProstori.FieldByName('TIP_PROSTOR_ID').AsString +
                   '   AND PROSTOR_ID = ' + sqlProstori.FieldByName('PROSTOR_ID').AsString, 'dbRecepc');
      end else
      begin
        dmsql.exec('UPDATE PROSTOR SET STATUS_PROSTOR = ' + IntToStr(StatusSobeOdjava_prm) + ', STATUS_Z = ' + IntToStr(StatusSobeOdjava_prm) + ', STATUS_N = NULL, ' +
                   '                   DAT_NEUPORAB_OD = NULL, DAT_NEUPORAB_DO = NULL, OPOMBA = NULL' +
                   ' WHERE OBRAT_ID = ' + IntToStr(PObrat) +
                   '   AND TIP_PROSTOR_ID =  ' + sqlProstori.FieldByName('TIP_PROSTOR_ID').AsString +
                   '   AND PROSTOR_ID = ' + sqlProstori.FieldByName('PROSTOR_ID').AsString, 'dbRecepc');
      end;

      if Facility then
      begin
        {zapisi RESET:  neuporabna --> uporabna}
        dmCheckPTT.ZapisiStatusSobeFacility(0,
                                            PObrat,
                                            sqlProstori.FieldByName('PROSTOR_ID').AsInteger,
                                            sqlProstoriStanje.FieldByName('DATUM_OD').OldValue,
                                            sqlProstoriStanje.FieldByName('DATUM_DO').OldValue,
                                            '');
        {brisi:  uporabna --> neuporabna}
        dmCheckPTT.ZapisiStatusSobeFacility(3,
                                            PObrat,
                                            sqlProstori.FieldByName('PROSTOR_ID').AsInteger,
                                            sqlProstoriStanje.FieldByName('DATUM_OD').NewValue,
                                            sqlProstoriStanje.FieldByName('DATUM_DO').NewValue,
                                            newOpomba);
      end;
    end else
    if sqlProstoriStanje.FieldByName('STATUS').AsInteger = c_stanje_blokirana then
    begin

      // Naredimo kontrolo, če nima kateri od izbrnih prostorov že vnešen za to obdobje

      // Za BLOKIRANE kontroliramo če niso  že NEUPORBNE v novem obdobju že
      dmsql.Query('SELECT DISTINCT PROSTOR_ID FROM PROSTOR_STANJE WHERE OBRAT_ID = ' + IntToStr(PObrat) +
                                                                ' AND PROSTOR_ID = ' + sqlProstori.FieldByName('PROSTOR_ID').AsString +
                                                                ' AND VRSTA_PROSTORA = ' + sqlProstori.FieldByName('VRSTA_PROSTORA').AsString+
                                                                ' AND STATUS = ' + IntToStr(c_stanje_neuporabna) +
                                                                ' AND DATUM_OD <= ' + FormatSQLDate(newDatumDo) + ' AND DATUM_DO >= ' + FormatSQLDate(newDatumOd), 'dbRecepc');
      if not dmsql.Prazno then
      begin
          ShowMessage('Prostor št. ' + sqlProstori.FieldByName('PROSTOR_ID').AsString + ' je že označen kot NEUPORABEN za to obdobje!');
        Abort;
      end;
      updSql := 'UPDATE BLOKIRANE_SOBE SET DATUM_ZAC = ' + FormatSQLDate(newDatumOd) +
                                        ', DATUM_KON = ' + FormatSQLDate(newDatumDo) +
                                        ', OPOMBA = ' + QuotedStr(newOpomba) +
                               ' WHERE BLOKIRANA_AI = ' + sqlProstoriStanje.FieldByName('AI').AsString;
      dmsql.exec(updSql, 'dbRecepc');
    end;
    DataSet.Cancel;
    sqlProstoriStanje.Refresh;
    sqlProstori.Refresh;


//    ShowMessage('Polje NAZIV se je spremenilo');
  end;
  //DataSet.Cancel;
end;

procedure TfrmSobeRajoni.ObdelajSobeRajoni(Obrat : Integer);
begin
  PObrat := Obrat;
  pnl_KK.visible := false;

  PostaviPodatke;

  ShowModal;
end;

procedure TfrmSobeRajoni.pnl_KKShow(Sender: TObject);
begin
  edSt.SetFocus;
end;

procedure TfrmSobeRajoni.grdProstoriStanje_tvBT_DELETEPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  i, ai, stanje_id, tip_prostor_id, prostor_id, TopRec, rec: Integer;
  dtOd, dtDo, D1, D2: TDateTime;
  //Rec: TcxCustomGridRecord;
  s: string;
begin
  if MessageDlg('Ali ste prepričani, da želite izbrisati željeno stanje prostora?' ,mtConfirmation,[mbYes,mbNo],0) = mrYes then
  begin

    TopRec := grdProstori_tv.Controller.TopRowIndex;
    Rec := grdProstori_tv.Controller.FocusedRowIndex; // SelectedRecords[i];
    ai := sqlProstoriStanje.FieldByName('AI').AsInteger;
    stanje_id := sqlProstoriStanje.FieldByName('STATUS').AsInteger; // Integer(Rec.Values[grdProstoriStanje_tvSTANJE_ID.Index]);

    // Povrnimo kapacitete za neuporabne
    if stanje_id = c_stanje_neuporabna then // Neuporabne
    begin

      tip_prostor_id := sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger;
      prostor_id := sqlProstoriStanje.FieldByName('PROSTOR_ID').AsInteger;
      dtOd := sqlProstoriStanje.FieldByName('DATUM_OD').AsDateTime;
      dtDo := sqlProstoriStanje.FieldByName('DATUM_DO').AsDateTime;

      if dtOd > Date then
        D1 := dtOd
      else
        D1 := Date;

      if dtDo > Date then
        D2 := dtDo
      else
        D2 := Date;

      InsertInvertov(PObrat,
                     tip_prostor_id,
                     prostor_id,
                     KapacitetaTipa(tip_prostor_id),
                     D1,
                     D2);
      UpdateInvertov_tip(PObrat,
                         tip_prostor_id,
                         0,
                         1,
                         D1,
                         D2);

      dmsql.exec('DELETE FROM PROSTOR_STANJE WHERE PROSTOR_STANJE_AI = ' + IntToStr(ai) , 'dbRecepc');


      // Če je današnji dan znotraj vnesenega datumskega obsega brisanja neuporabnosti pobriši neuporabnost v tabeli PROSTOR
      if (dtOd <= Date) and (dtDo >= Date) then
      begin
        dmsql.exec('UPDATE PROSTOR SET STATUS_PROSTOR = ' + IntToStr(StatusSobeOdjava_prm) + ', STATUS_Z = ' + IntToStr(StatusSobeOdjava_prm) + ', STATUS_N = NULL, ' +
                   '                   DAT_NEUPORAB_OD = NULL, DAT_NEUPORAB_DO = NULL, OPOMBA = NULL' +
                   ' WHERE OBRAT_ID = ' + IntToStr(PObrat) +
                   '   AND TIP_PROSTOR_ID =  ' + IntToStr(tip_prostor_id) +
                   '   AND PROSTOR_ID = ' + IntToStr(prostor_id), 'dbRecepc');
        //sqlProstori['Neuporabna'] := Null;
//        sqlProstori.Edit;
//        sqlProstoriNeuporabna.AsString := '';
//        sqlProstori.CalculateFields(sqlProstori.ActiveRecord);
      end;

      if Facility then
      begin
        {zapisi:  neuporabna --> uporabna}
        dmCheckPTT.ZapisiStatusSobeFacility(0,
                                            PObrat,
                                            prostor_id,
                                            D1,
                                            D2,
                                            '');
      end;

    end else
    begin
      dmsql.exec('DELETE FROM BLOKIRANE_SOBE WHERE BLOKIRANA_AI = ' + IntToStr(ai) , 'dbRecepc');
    end;

    // samo delete, brez refresh tukaj
    sqlProstoriStanje.Delete;

    // odloži refresh OUT OF message loop (to prepreči AV)
    PostMessage(Self.Handle, WM_REFRESH_AFTER_DELETE, 0, 0);


//    sqlProstoriStanje.Delete;
//
//    sqlProstoriStanje.CancelUpdates;
//    sqlProstoriStanje.Refresh;
//
//    //PostaviPodatke;
//
////    // Skči in razširi če lahko. S tem naredi osvežitev
////    grdProstori_tv.ViewData.Records[Rec].Expanded := False;
////    if grdProstori_tv.ViewData.Records[Rec].Expandable then grdProstori_tv.ViewData.Records[Rec].Expand(False);
////
////    grdProstori_tv.Controller.TopRowIndex := TopRec;
//
//    btRefresh.SetFocus;
//    btRefresh.Click;
  end;
end;

procedure TfrmSobeRajoni.grdProstoriStanje_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
//  if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('STATUS').Index] = c_stanje_blokirana then
//  begin
//
//  end;
end;

procedure TfrmSobeRajoni.grdProstoriStanje_tvMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var s: string;
begin
  s := 'sdasdasda';
  Exit;
end;

procedure TfrmSobeRajoni.grdProstori_tvCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
//var
//  oper,status: string;
//  prij: integer;
begin

//  if AViewInfo.GridRecord.Expandable then ACanvas.Canvas.Font.Style := [fsBold];
  if AViewInfo.GridRecord.Expandable then
  begin
    if AViewInfo.GridRecord.Selected then
    begin
      if AViewInfo.GridRecord.Focused
        then ACanvas.Canvas.Font.Color := clBlack
        else ACanvas.Canvas.Font.Color := RGB(255,155,75); //ACanvas.Canvas.Font.Color := RGB(238,238,238);
    end else ACanvas.Canvas.Font.Color := RGB(221,96,0);
  end;

//  oper := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1OPERACIJA.Index], varString)

(*  try
    if AViewInfo.GridRecord.Focused then
      Exit;

{    oper := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1OPERACIJA.Index], varString);
    status := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1STATUS.Index], varString);
    prij := VarAsType(AViewInfo.GridRecord.DisplayTexts[grdPromGostDBTableView1PRIJ.Index], varInteger);
 }
    if (status = 'S') then begin
      ACanvas.Canvas.Brush.Color := clWhite;
      ACanvas.Canvas.Font.Color := clSilver;
    end

    else if (prij = 0) then begin
      ACanvas.Canvas.Brush.Color := clWhite;
      //ACanvas.Canvas.Font.Color := clSilver;
      ACanvas.Canvas.Font.Color := clRed;
      ACanvas.Canvas.Font.Style := [fsItalic]
    end

    else if oper = 'R' then begin
      ACanvas.Canvas.Brush.Color := clMoneyGreen;
      ACanvas.Canvas.Font.Color := clBlack;
    end

    else begin
      ACanvas.Canvas.Brush.Color := clSilver; //$00DFDFDF;
      ACanvas.Canvas.Font.Color := clBlack;
    end;

  except
  end;      *)
end;

procedure TfrmSobeRajoni.grdProstori_tvKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
//  if Key=VK_RETURN then
//    cxButton2Click(Self);
end;

procedure TfrmSobeRajoni.grdProstori_tvSelectionChanged(Sender: TcxCustomGridTableView);
//var
//  i: Integer;
//  Rec: TcxCustomGridRecord;
//  s: string;
begin
//  if not Assigned(SelectedSobe)
//    then SelectedSobe := TList<string>.Create
//    else SelectedSobe.Clear;
//  for i := 0 to grdProstori_tv.Controller.SelectedRecordCount - 1 do
//  begin
//    Rec := grdProstori_tv.Controller.SelectedRecords[i];
//    s := VarToStr(Rec.Values[grdProstori_tvVRSTA_PROSTORA.Index]) + '-' +
//         VarToStr(Rec.Values[grdProstori_tvTIP_PROSTOR_ID.Index]) + '-' +
//         VarToStr(Rec.Values[grdProstori_tvPROSTOR_ID.Index]);
//    SelectedSobe.Add(s);
//  end;
end;

procedure TfrmSobeRajoni.grdProstori_tvStylesGetContentStyle(Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
  var AStyle: TcxStyle);
begin
//  if ARecord.Expandable then AStyle := cxStyleBold;
end;

procedure TfrmSobeRajoni.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmListe.PodajImeExcel_xls(PotGosti_prm, 'SEZNAM_SOB_RAJONI', ImeDat) then begin
//        ExportGridToExcel(ImeDat,cxGrid1,TRUE,TRUE,TRUE,'xls');
        ExportGridToXLSX(ImeDat,grdProstori);
        SplosnoSporocilo('Postopek je zaključen');
      end;
    end
    else begin
      ExportGridToXLSX('SEZNAM_SOB_RAJONI.xlsx',grdProstori);
      SplosnoSporocilo('Postopek je zaključen');
    end;

  except
  end;
end;

procedure TfrmSobeRajoni.cbStanjePropertiesChange(Sender: TObject);
begin
  if cbStanje.EditValue = c_stanje_neuporabna
    then lblInfo.Caption := '(Izbriše kapacitete)'
    else lblInfo.Caption := '(Ne izbriše kapacitet)';
  cbOblika.Visible := cbStanje.EditValue = c_stanje_blokirana;
  lblOblika.Visible := cbStanje.EditValue = c_stanje_blokirana;
  if cbOblika.Visible and ((cbOblika.EditValue = Null) or (cbOblika.EditValue = '')) then cbOblika.ItemIndex := 0;
end;

procedure TfrmSobeRajoni.cxButton1Click(Sender: TObject);
begin
  pnl_KK.Hide;
end;

procedure TfrmSobeRajoni.btDeleteClick(Sender: TObject);
var
  i, stanje_id, vrsta_prostora, tip_prostor_id, prostor_id: Integer;
  dtOd, dtDo, D1, D2: TDateTime;
  ARowIndex, TopRec: Integer;
  ARowInfo: TcxRowInfo;
  s: string;
  Rec: TcxCustomGridRecord;
begin

  TopRec := grdProstori_tv.Controller.TopRowIndex;

  if not Assigned(SelectedSobe)
  then SelectedSobe := TList<string>.Create
  else SelectedSobe.Clear;
  for i := 0 to grdProstori_tv.Controller.SelectedRecordCount - 1 do
  begin
    Rec := grdProstori_tv.Controller.SelectedRecords[i];
    s := VarToStr(Rec.Values[grdProstori_tvVRSTA_PROSTORA.Index]) + '-' +
         VarToStr(Rec.Values[grdProstori_tvTIP_PROSTOR_ID.Index]) + '-' +
         VarToStr(Rec.Values[grdProstori_tvPROSTOR_ID.Index]);
    SelectedSobe.Add(s);
  end;

  // Kontrole
  if (grdProstori_tv.DataController.GetSelectedCount = 0) then
  begin
    ShowMessage('Izberite prostore katerih stanje želite pobrisati!');
    Abort;
  end;
  if cbBrisiStanje.EditValue = Null then
  begin
    ShowMessage('Iz spustnega seznama izberite stanje prostora, ki ga želite pobrisati!');
    Abort;
  end;
  if (dtBrisiDatumOd.EditValue = Null) or (dtBrisiDatumDo.EditValue = Null) then
  begin
    ShowMessage('Začetni ali končni datum stanja ne sme biti prazen!');
    Abort;
  end;

  if MessageDlg('Ali ste prepričani, da želite izbrisati željeno stanje za izbrane prostore?' ,mtConfirmation,[mbYes,mbNo],0) = mrYes then
  begin

    for I := 0 to grdProstori_tv.DataController.GetSelectedCount - 1 do
    begin

      ARowIndex := grdProstori_tv.DataController.GetSelectedRowIndex(I);
      ARowInfo := grdProstori_tv.DataController.GetRowInfo(ARowIndex);

//      ai := sqlProstoriStanje.FieldByName('AI').AsInteger;
      stanje_id := Integer(cbBrisiStanje.EditValue); // sqlProstoriStanje.FieldByName('STATUS').AsInteger; // Integer(Rec.Values[grdProstoriStanje_tvSTANJE_ID.Index]);

      vrsta_prostora := Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex,grdProstori_tvVRSTA_PROSTORA.Index));
      tip_prostor_id := Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex,grdProstori_tvTIP_PROSTOR_ID.Index)); // sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger;
      prostor_id := Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex,grdProstori_tvPROSTOR_ID.Index)); //sqlProstoriStanje.FieldByName('PROSTOR_ID').AsInteger;
      dtOd := dtBrisiDatumOd.Date; // sqlProstoriStanje.FieldByName('DATUM_OD').AsDateTime;
      dtDo := dtBrisiDatumDo.Date; // sqlProstoriStanje.FieldByName('DATUM_DO').AsDateTime;

      // Povrnimo kapacitete za neuporabne
      if stanje_id = c_stanje_neuporabna then // Neuporabne
      begin
        // Najprej kontrola če sploh obstaja zapis v PROSTOR_STANJE
        dmsql.Query('SELECT PROSTOR_ID FROM PROSTOR_STANJE WHERE OBRAT_ID = ' + IntToStr(PObrat) + ' AND VRSTA_PROSTORA = ' + IntToStr(vrsta_prostora) + ' AND PROSTOR_ID = ' + IntToStr(prostor_id) + ' AND STATUS = ' + IntToStr(stanje_id) + ' AND DATUM_OD = ' + FormatSQLDate(dtOd) + ' AND DATUM_DO = ' + FormatSQLDate(dtDo) , 'dbRecepc');
        if not dmsql.Prazno then
        begin

          if dtOd > Date then
            D1 := dtOd
          else
            D1 := Date;

          if dtDo > Date then
            D2 := dtDo
          else
            D2 := Date;

          InsertInvertov(PObrat,
                         tip_prostor_id,
                         prostor_id,
                         KapacitetaTipa(tip_prostor_id),
                         D1,
                         D2);

          UpdateInvertov_tip(PObrat,
                             tip_prostor_id,
                             0,
                             1,
                             D1,
                             D2);

          dmsql.exec('DELETE FROM PROSTOR_STANJE WHERE OBRAT_ID = ' + IntToStr(PObrat) + ' AND VRSTA_PROSTORA = ' + IntToStr(vrsta_prostora) + ' AND PROSTOR_ID = ' + IntToStr(prostor_id) + ' AND STATUS = ' + IntToStr(stanje_id) + ' AND DATUM_OD = ' + FormatSQLDate(dtOd) + ' AND DATUM_DO = ' + FormatSQLDate(dtDo) , 'dbRecepc');

          // Če je današnji dan znotraj vnesenega datumskega obsega brisanja neuporabnosti pobriši neuporabnost v tabeli PROSTOR
          if (dtOd <= Date) and (dtDo >= Date) then
          begin
            dmsql.exec('UPDATE PROSTOR SET STATUS_PROSTOR = ' + IntToStr(StatusSobeOdjava_prm) + ', STATUS_Z = ' + IntToStr(StatusSobeOdjava_prm) + ', STATUS_N = NULL, ' +
                       '                   DAT_NEUPORAB_OD = NULL, DAT_NEUPORAB_DO = NULL, OPOMBA = NULL' +
                       ' WHERE OBRAT_ID = ' + IntToStr(PObrat) +
                       '   AND TIP_PROSTOR_ID =  ' + IntToStr(tip_prostor_id) +
                       '   AND PROSTOR_ID = ' + IntToStr(prostor_id), 'dbRecepc');
          end;

          if Facility then
          begin
            {zapisi:  neuporabna --> uporabna}
            dmCheckPTT.ZapisiStatusSobeFacility(0,
                                                PObrat,
                                                prostor_id,
                                                D1,
                                                D2,
                                                '');
          end;
        end;
      end else
      begin
        dmsql.exec('DELETE FROM BLOKIRANE_SOBE WHERE OBRAT_ID = ' + IntToStr(PObrat) + ' AND VRSTA_PROSTORA = ' + IntToStr(vrsta_prostora) + ' AND PROSTOR_ID = ' + IntToStr(prostor_id) + ' AND DATUM_ZAC = ' + FormatSQLDate(dtOd) + ' AND DATUM_KON = ' + FormatSQLDate(dtDo) , 'dbRecepc');
      end;

    end;

    sqlProstoriStanje.CancelUpdates;
    //sqlProstoriStanje.Refresh;
    sqlProstori.Close;
    sqlProstori.Open;

    sqlProstoriStanje.Close;
    sqlProstoriStanje.Open;

    if SelectedSobe.Count > 0 then
    begin
      grdProstori_tv.Controller.ClearSelection;
      for i := 0 to grdProstori_tv.ViewData.RowCount - 1 do
      begin
        s := VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvVRSTA_PROSTORA.Index]) + '-' +
             VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvTIP_PROSTOR_ID.Index]) + '-' +
             VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvPROSTOR_ID.Index]);
        if SelectedSobe.Contains(s)
        then grdProstori_tv.ViewData.Rows[i].Selected := True;
      end;
    end;
    grdProstori_tv.Controller.TopRowIndex := TopRec;

  end;
end;

procedure TfrmSobeRajoni.btIzberiVseClick(Sender: TObject);
begin
  grdProstori_tv.DataController.SelectAll;
end;

procedure TfrmSobeRajoni.btPocistiVseClick(Sender: TObject);
begin
  grdProstori_tv.DataController.ClearSelection;
end;

procedure TfrmSobeRajoni.btRajonClearClick(Sender: TObject);
begin
  PostaviOznaceneSobe(True);
end;

procedure TfrmSobeRajoni.btRajonSaveClick(Sender: TObject);
begin
//  pnl_KK.Show;
  PostaviOznaceneSobe(False);
end;

procedure TfrmSobeRajoni.btRazsiriClick(Sender: TObject);
begin
  grdProstori_tv.ViewData.Expand(False);
end;

procedure TfrmSobeRajoni.btRefreshClick(Sender: TObject);
var
  TopRec, i, j, id: Integer;
  s: string;
  Rec: TcxCustomGridRecord;
  isExpandedList: TStringList;
begin
  TopRec := grdProstori_tv.Controller.TopRowIndex;

  // Zabeležim izbrane
  if not Assigned(SelectedSobe)
    then SelectedSobe := TList<string>.Create
    else SelectedSobe.Clear;
  for i := 0 to grdProstori_tv.Controller.SelectedRecordCount - 1 do
  begin
    Rec := grdProstori_tv.Controller.SelectedRecords[i];
    s := VarToStr(Rec.Values[grdProstori_tvVRSTA_PROSTORA.Index]) + '-' +
         VarToStr(Rec.Values[grdProstori_tvTIP_PROSTOR_ID.Index]) + '-' +
         VarToStr(Rec.Values[grdProstori_tvPROSTOR_ID.Index]);
    SelectedSobe.Add(s);
  end;

  // Zabeležim Expanded
  isExpandedList := TStringList.Create;
  for i := 0 to grdProstori_tv.ViewData.RowCount - 1 do
  begin
    if grdProstori_tv.ViewData.Rows[i].Expanded then isExpandedList.Add(IntToStr(i));
  end;

  PostaviPodatke;

  // Nastavim Expanded
  if isExpandedList.Count > 0 then
  begin
    for j := 0 to grdProstori_tv.ViewData.RowCount - 1 do
    begin
      for i := 0 to isExpandedList.Count - 1 do
      begin
        id := StrToInt(isExpandedList[i]);
        if (j = id) and grdProstori_tv.ViewData.Rows[id].Expandable
        then grdProstori_tv.ViewData.Rows[id].Expand(False);
      end;
    end;
  end;

  // Nastavim izbrane
  if SelectedSobe.Count > 0 then
  begin
    for i := 0 to grdProstori_tv.ViewData.RowCount - 1 do
    begin

      s := VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvVRSTA_PROSTORA.Index]) + '-' +
           VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvTIP_PROSTOR_ID.Index]) + '-' +
           VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvPROSTOR_ID.Index]);
      if SelectedSobe.Contains(s)
      then grdProstori_tv.ViewData.Rows[i].Selected := True;
    end;
  end
end;

procedure TfrmSobeRajoni.btSkrciClick(Sender: TObject);
begin
  grdProstori_tv.ViewData.Collapse(False);
end;

procedure TfrmSobeRajoni.btStanAddClick(Sender: TObject);
var
  Tekst,SeznamSob, SeznamSobEx, s: string;
  I,SobaSave : integer;
  ARowIndex, TopRec: Integer;
  ARowInfo: TcxRowInfo;
  Rec: TcxCustomGridRecord;

  next_ai, prostor_id, vrsta_prostora, tip_prostor_id, stanje: Integer;
  Napaka, M_Z, Prosto_L: Integer;
  isOK: Boolean;

begin

  //SobaSave := sqlProstoriPROSTOR_ID.AsInteger;
  TopRec := grdProstori_tv.Controller.TopRowIndex;

  if not Assigned(SelectedSobe)
    then SelectedSobe := TList<string>.Create
    else SelectedSobe.Clear;
  for i := 0 to grdProstori_tv.Controller.SelectedRecordCount - 1 do
  begin
    Rec := grdProstori_tv.Controller.SelectedRecords[i];
    s := VarToStr(Rec.Values[grdProstori_tvVRSTA_PROSTORA.Index]) + '-' +
         VarToStr(Rec.Values[grdProstori_tvTIP_PROSTOR_ID.Index]) + '-' +
         VarToStr(Rec.Values[grdProstori_tvPROSTOR_ID.Index]);
    SelectedSobe.Add(s);
  end;

  // Kontrole
  if cbStanje.EditValue = Null then
  begin
    ShowMessage('Iz spustnega seznama izberite stanje prostora!');
    Abort;
  end;
  if (dtStanAddOd.Date < Date) or (dtStanAddDo.Date < Date) then
  begin
    ShowMessage('Začetni in končni datum mora biti v prihodnost!');
    Abort;
  end;
  if (dtStanAddOd.Date = dtStanAddDo.Date) then
  begin
    ShowMessage('Med začetnim in končnim datumom mora biti vsaj en dan razlike!');
    Abort;
  end;
  if (dtStanAddOd.Date > dtStanAddDo.Date) then
  begin
    ShowMessage('Začetni datum mora biti manjši od končnega!');
    Abort;
  end;

  // Zberemo vse prostore za kontrolo
  with grdProstori_tv.DataController do begin
    BeginUpdate;
    SeznamSob := '';
    try
      for I := 0 to GetSelectedCount - 1 do begin
        if I>0 then
          SeznamSob := SeznamSob + ',';

        ARowIndex := GetSelectedRowIndex(I);
        ARowInfo := GetRowInfo(ARowIndex);
        //Test whether a row is a grouping row
        if ARowInfo.Level < Groups.GroupingItemCount then
          Continue
        else begin
          //unbound or provider mode
          SeznamSob := SeznamSob + IntToStr(GetValue(ARowInfo.RecordIndex,grdProstori_tvPROSTOR_ID.Index));

         end;
      end;

    finally
      EndUpdate;
    end;
  end;

  if (SeznamSob = '') then
  begin
    ShowMessage('Noben prostor ni izbran!');
    Abort;
  end;

  stanje := Integer(cbStanje.EditValue);

  // Naredimo kontrolo, če nima kateri od izbrnih prostorov že vnešen za to obdobje
  if stanje = c_stanje_blokirana then // Blokirane
  begin
    dmsql.Query('SELECT DISTINCT PROSTOR_ID FROM BLOKIRANE_SOBE WHERE OBRAT_ID = '+ IntToStr(PObrat) +
                                                              ' AND PROSTOR_ID IN ('+SeznamSob+') ' +
                                                              ' AND DATUM_ZAC <= ' + FormatSQLDate(dtStanAddOd.Date) + ' AND DATUM_KON >= ' + FormatSQLDate(dtStanAddDo.Date), 'dbRecepc');
  end
  else if stanje = c_stanje_neuporabna then // Neuporabne
  begin
    dmsql.Query('SELECT DISTINCT PROSTOR_ID FROM PROSTOR_STANJE WHERE OBRAT_ID = '+ IntToStr(PObrat) +
                                                              ' AND PROSTOR_ID IN ('+SeznamSob+') AND STATUS = '+ IntToStr(cbStanje.EditValue) +
                                                              ' AND DATUM_OD <= ' + FormatSQLDate(dtStanAddOd.Date) + ' AND DATUM_DO >= ' + FormatSQLDate(dtStanAddDo.Date), 'dbRecepc');
  end;

  SeznamSobEx := '';
  if not dmsql.Prazno then
  begin
    while not dmsql.SQL.Eof do
    begin
      if SeznamSobEx <> '' then SeznamSobEx := SeznamSobEx + ',';
      SeznamSobEx := SeznamSobEx + dmsql.SQL.Fields[0].AsString;
      dmsql.SQL.Next;
    end;
  end;
  if SeznamSobEx <> '' then
  begin
    ShowMessage('Naslenji prostori že imajo vneseno stanje ' + cbStanje.EditText + ': ' + SeznamSobEx);
    Abort;
  end;

  // Kontrola če je prostor zaseden. To velja samo, če se vnaša obdobje, ki zajema današnji dan
  if (dtStanAddOd.Date <= Date) and (dtStanAddDo.Date >= Date) then
  begin
    SeznamSobEx := '';
    for I := 0 to grdProstori_tv.DataController.GetSelectedCount - 1 do
    begin

      ARowIndex := grdProstori_tv.DataController.GetSelectedRowIndex(I);
      ARowInfo := grdProstori_tv.DataController.GetRowInfo(ARowIndex);

      vrsta_prostora := Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex, grdProstori_tvVRSTA_PROSTORA.Index));
      prostor_id := Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex, grdProstori_tvPROSTOR_ID.Index));

      dmsql.Query('SELECT PROSTOR_ID, STATUS_PROSTOR FROM PROSTOR WHERE OBRAT_ID = '+ IntToStr(PObrat) +
                                                                  ' AND PROSTOR_ID = '+ IntToStr(prostor_id) +
                                                                  ' AND VRSTA_PROSTORA = ' +IntToStr(vrsta_prostora) +
                                                                  ' AND STATUS_PROSTOR = 1', 'dbRecepc');
      if not dmsql.Prazno then
      begin
        while not dmsql.SQL.Eof do
        begin
          if SeznamSobEx <> '' then SeznamSobEx := SeznamSobEx + ',';
          SeznamSobEx := SeznamSobEx + dmsql.SQL.Fields[0].AsString;
          dmsql.SQL.Next;
        end;
      end;

    end;
    if SeznamSobEx <> '' then
    begin
      if CountSubstring(SeznamSobEx, ',') = 0
        then ShowMessage('Prostor št. ' + SeznamSobEx + ' je že ZASEDEN za današnji dan zato določitev stanja ' + cbStanje.EditText + ' ni možno!')
        else ShowMessage('Naslenji prostori so že ZASEDENI zato določitev stanja ' + cbStanje.EditText + ' za današnji dan ni možno:' + SeznamSobEx);
      Abort;
    end;
  end;

  // Kontrola, če je že neuporabno ali blokirano
  if stanje = c_stanje_blokirana then // Blokirane
  begin
    // Za blokirane kontroliram če so že neuporabne
    SeznamSobEx := '';
    for I := 0 to grdProstori_tv.DataController.GetSelectedCount - 1 do
    begin

      ARowIndex := grdProstori_tv.DataController.GetSelectedRowIndex(I);
      ARowInfo := grdProstori_tv.DataController.GetRowInfo(ARowIndex);

      vrsta_prostora := Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex, grdProstori_tvVRSTA_PROSTORA.Index));
      prostor_id := Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex, grdProstori_tvPROSTOR_ID.Index));

      dmsql.Query('SELECT DISTINCT PROSTOR_ID FROM PROSTOR_STANJE WHERE OBRAT_ID = ' + IntToStr(PObrat) +
                                                                ' AND PROSTOR_ID = ' + IntToStr(prostor_id) +
                                                                ' AND VRSTA_PROSTORA = ' + IntToStr(vrsta_prostora) +
                                                                ' AND STATUS = ' + IntToStr(c_stanje_neuporabna) +
                                                                ' AND DATUM_OD <= ' + FormatSQLDate(dtStanAddDo.Date) + ' AND DATUM_DO >= ' + FormatSQLDate(dtStanAddOd.Date), 'dbRecepc');
      if not dmsql.Prazno then
      begin
        while not dmsql.SQL.Eof do
        begin
          if SeznamSobEx <> '' then SeznamSobEx := SeznamSobEx + ',';
          SeznamSobEx := SeznamSobEx + dmsql.SQL.Fields[0].AsString;
          dmsql.SQL.Next;
        end;
      end;
    end;

    if SeznamSobEx <> '' then
    begin
      if CountSubstring(SeznamSobEx, ',') = 0
        then ShowMessage('Prostor št. ' + SeznamSobEx + ' je že označen kot NEUPORABEN zato BLOKIRANJE ni možno!')
        else ShowMessage('Naslenji prostori so že označeni kot NEUPORABNI zato BLOKIRANJE ni možno:' + SeznamSobEx);
      Abort;
    end;
  end
  else if stanje = c_stanje_neuporabna then // Neuporabne
  begin
    // Za neuporabne kontroliram če so že blokirane
    SeznamSobEx := '';
    for I := 0 to grdProstori_tv.DataController.GetSelectedCount - 1 do
    begin

      ARowIndex := grdProstori_tv.DataController.GetSelectedRowIndex(I);
      ARowInfo := grdProstori_tv.DataController.GetRowInfo(ARowIndex);

      vrsta_prostora := Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex, grdProstori_tvVRSTA_PROSTORA.Index));
      prostor_id := Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex, grdProstori_tvPROSTOR_ID.Index));
      tip_prostor_id :=  Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex,grdProstori_tvTIP_PROSTOR_ID.Index));

      dmsql.Query('SELECT DISTINCT PROSTOR_ID FROM BLOKIRANE_SOBE WHERE OBRAT_ID = ' + IntToStr(PObrat) +
                                                                ' AND TIP_PROSTOR_ID = ' + IntToStr(tip_prostor_id) +
                                                                ' AND PROSTOR_ID = ' + IntToStr(prostor_id) +
                                                                ' AND VRSTA_PROSTORA = ' +IntToStr(vrsta_prostora) +
                                                                ' AND DATUM_ZAC <= ' + FormatSQLDate(dtStanAddDo.Date) + ' AND DATUM_KON >= ' + FormatSQLDate(dtStanAddOd.Date), 'dbRecepc');
      if not dmsql.Prazno then
      begin
        while not dmsql.SQL.Eof do
        begin
          if SeznamSobEx <> '' then SeznamSobEx := SeznamSobEx + ',';
          SeznamSobEx := SeznamSobEx + dmsql.SQL.Fields[0].AsString;
          dmsql.SQL.Next;
        end;
      end;
    end;

    if SeznamSobEx <> '' then
    begin
      if CountSubstring(SeznamSobEx, ',') = 0
        then ShowMessage('Prostor št. ' + SeznamSobEx + ' je že označen kot BLOKIRAN zato označevanje kot NEUPORABNO ni možno!')
        else ShowMessage('Naslenji prostori so že označeni kot BLOKIRANI zato označevanje kot NEUPORABNO ni možno:' + SeznamSobEx);
      Abort;
    end;
  end;

  // Vnos
  if MessageDlg('Ali ste prepričani, da želite dodati stanje ' + cbStanje.EditText + ' za izbrane prostore?' ,mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    M_Z := $FF;

//    with grdProstori_tv.DataController do
//    begin
//      BeginUpdate;
      try

        for I := 0 to grdProstori_tv.DataController.GetSelectedCount - 1 do
        begin

          ARowIndex := grdProstori_tv.DataController.GetSelectedRowIndex(I);
          ARowInfo := grdProstori_tv.DataController.GetRowInfo(ARowIndex);

          vrsta_prostora := Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex,grdProstori_tvVRSTA_PROSTORA.Index));
          tip_prostor_id :=  Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex,grdProstori_tvTIP_PROSTOR_ID.Index));
          prostor_id := Integer(grdProstori_tv.DataController.GetValue(ARowInfo.RecordIndex,grdProstori_tvPROSTOR_ID.Index));

          // Izvede kontrolo zasedenost, zakupov,...
          isOK := Invert_Prosto(PObrat,
                                vrsta_prostora,
                                tip_prostor_id,
                                prostor_id,
                                0,
                                dtStanAddOd.Date,
                                dtStanAddDo.Date,
                                0, { operacija zasedanja }
                                1, { koliko oseb }
                                M_Z,
                                Napaka, Prosto_L,
                                False { ne dovolimo prebukiranja }
                                );

          if not isOK then
          begin
            if Napaka > 0 then
            begin
              ShowMessage('Prostor ' + IntToStr(prostor_id) + ' bo preskočen pri postavitvi stanja na ' + cbStanje.EditText + ', ker je v tem obdobju že zaseden!');
              Continue;
            end;
          end;

          if stanje = c_stanje_neuporabna then // Neuporabne
          begin
            // Iz uporabno v Neuporabno
            DeleteInvertov(PObrat,
                           tip_prostor_id,
                           prostor_id,
                           dtStanAddOd.Date,
                           dtStanAddDo.Date);
            UpdateInvertov_tip(PObrat,
                               tip_prostor_id,
                               0,
                               -1,
                               dtStanAddOd.Date,
                               dtStanAddDo.Date);

            next_ai := VrniPROSTOR_STANJE_AI;

            dmsql.exec('INSERT INTO PROSTOR_STANJE ( ' +
                        '   PROSTOR_STANJE_AI, OBRAT_ID, VRSTA_PROSTORA, ' +
                        '   PROSTOR_ID, STATUS, DATUM_OD, ' +
                        '   DATUM_DO, RAZLOG, OSEBA_ID) ' +
                        'VALUES ('+ IntToStr(next_ai) +', ' +
                                    IntToStr(PObrat) + ', ' +
                                    IntToStr(vrsta_prostora) + ', ' +
                                    IntToStr(prostor_id) + ', ' +
                                    IntToStr(stanje) + ', ' +
                                    FormatSQLDate(dtStanAddOd.Date) + ', ' +
                                    FormatSQLDate(dtStanAddDo.Date) + ', ' +
                                    QuotedStr(edStanRazlog.Text) + ', ' +
                                    IntToStr(AppGlob.Uporabnik) + ')' , 'dbRecepc');

            // Če je današnji dan znotraj vnesenega datumskega obsega neuporabnosti nastavi neuporabnost v tabeli PROSTOR
            if (dtStanAddOd.Date <= Date) and (dtStanAddDo.Date >= Date) then
            begin
              dmsql.exec('UPDATE PROSTOR SET STATUS_PROSTOR = 3, STATUS_Z = 3, STATUS_N = 3, ' +
                         '                   DAT_NEUPORAB_OD = ' + FormatSQLDate(dtStanAddOd.Date) + ', DAT_NEUPORAB_DO =  ' + FormatSQLDate(dtStanAddDo.Date) +
                         ' WHERE OBRAT_ID = ' + IntToStr(PObrat) +
                         '   AND TIP_PROSTOR_ID =  ' + IntToStr(tip_prostor_id) +
                         '   AND PROSTOR_ID = ' + IntToStr(prostor_id), 'dbRecepc');
            end;

            if Facility then
            begin
               {brisi:  uporabna --> neuporabna}
              dmCheckPTT.ZapisiStatusSobeFacility(3,
                                                  PObrat,
                                                  prostor_id,
                                                  dtStanAddOd.Date,
                                                  dtStanAddDo.Date,
                                                  edStanRazlog.Text);
            end;

          end else
          if stanje = c_stanje_blokirana then
          begin
            next_ai := dmAIBlokirane.NovaSifra('BLOKIRANA_AI');

            dmsql.exec('INSERT INTO BLOKIRANE_SOBE ( ' +
                           'BLOKIRANA_AI, OBRAT_ID, VRSTA_PROSTORA, ' +
                           'TIP_PROSTOR_ID, PROSTOR_ID, DATUM_ZAC, ' +
                           'DATUM_KON, GOST_ID, NAZIV_OSEBA, ' +
                           'OPOMBA, OBLIKA, STATUS, ' +
                           'OSEBA_ID) ' +
                       'VALUES ('+ IntToStr(next_ai) +', ' +
                                   IntToStr(PObrat) + ', ' +
                                   IntToStr(vrsta_prostora) + ', ' +
                                   IntToStr(tip_prostor_id) + ', ' +
                                   IntToStr(prostor_id) + ', ' +
                                   FormatSQLDate(dtStanAddOd.Date) + ', ' +
                                   FormatSQLDate(dtStanAddDo.Date) + ', ' +
                                   'NULL, ' +
                                   'NULL, ' +
                                   QuotedStr(edStanRazlog.Text) + ', ' +
                                   QuotedStr(IntToStr(cbOblika.ItemIndex)) + ', ' +
                                   'NULL, ' +
                                   IntToStr(AppGlob.Uporabnik) + ')', 'dbRecepc');
          end;

        end;

      finally
//        EndUpdate;
      end;
//    end;

    PostaviPodatke;

    if SelectedSobe.Count > 0 then
    begin
      for i := 0 to grdProstori_tv.ViewData.RowCount - 1 do
      begin
        s := VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvVRSTA_PROSTORA.Index]) + '-' +
             VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvTIP_PROSTOR_ID.Index]) + '-' +
             VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvPROSTOR_ID.Index]);
        if SelectedSobe.Contains(s)
        then grdProstori_tv.ViewData.Rows[i].Selected := True;
      end;
    end
    else sqlProstori.Locate('PROSTOR_ID',SobaSave,[]);
    grdProstori_tv.Controller.TopRowIndex := TopRec;

  end;
end;

procedure TfrmSobeRajoni.cxButton3Click(Sender: TObject);
begin
  pnl_KK.Hide;
  PostaviOznaceneSobe(False);
end;

procedure TfrmSobeRajoni.dtBrisiDatumOdExit(Sender: TObject);
begin
  if (dtBrisiDatumDo.Date = Null) or (dtBrisiDatumDo.Date < dtBrisiDatumOd.Date) then dtBrisiDatumDo.Date := dtBrisiDatumOd.Date;
end;

procedure TfrmSobeRajoni.dtStanAddOdExit(Sender: TObject);
begin
  if (dtStanAddDo.Date = Null) or (dtStanAddDo.Date <= dtStanAddOd.Date) then dtStanAddDo.Date := dtStanAddOd.Date + 1;
end;

procedure TfrmSobeRajoni.FormCreate(Sender: TObject);
begin
  if MSSQL then
  begin
    sqlStanje.SQL.Text := StringReplace(sqlStanje.SQL.Text, 'FROM DUAL', ' ', [rfReplaceAll, rfIgnoreCase]);
    sqlProstoriStanjeNextAi.SQL.Text := 'SELECT NEXT VALUE FOR PROSTOR_STANJE_AI_SEQ';
  end;
  sqlStanje.Active := True;
end;

procedure TfrmSobeRajoni.FormShow(Sender: TObject);
begin
  if cbStanje.EditValue = Null then cbStanje.ItemIndex := 1;
  if dtStanAddOd.EditValue = Null then dtStanAddOd.Date := Date;
  if dtStanAddDo.EditValue = Null then dtStanAddDo.Date := Date + 1;

  if cbBrisiStanje.EditValue = Null then cbBrisiStanje.ItemIndex := 1;
  if dtBrisiDatumOd.EditValue = Null then dtBrisiDatumOd.Date := Date;
  if dtBrisiDatumDo.EditValue = Null then dtBrisiDatumDo.Date := Date;

  PageControl1.ActivePageIndex := 0;
  tsNastStanja.TabVisible := Vnos_stanja_sob_prm;
  tsBrisanjeStanja.TabVisible := Vnos_stanja_sob_prm;

  btRazsiri.Visible := Vnos_stanja_sob_prm;
  btSkrci.Visible := Vnos_stanja_sob_prm;

end;

function TfrmSobeRajoni.VrniPROSTOR_STANJE_AI: Integer;
begin
  sqlProstoriStanjeNextAi.Close;
  sqlProstoriStanjeNextAi.Active := True;
  Result := sqlProstoriStanjeNextAi.Fields[0].AsInteger;
  sqlProstoriStanjeNextAi.Close;
end;

procedure TfrmSobeRajoni.grdPromGostDBTableView1OPERACIJAPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
{   if sqlPromGostOPERACIJA.AsString = 'R' then
     Rezervacije.VsebinaRezervacije(sqlPromGostR_ID.AsInteger)
   else begin
      try
        if DlgDodatneStoritve = nil then begin
           DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
           Prevedi_formo(11, DlgDodatneStoritve);
        end;

        TekociObrat := sqlPromGostOBRAT_ID.AsInteger;
        Tekocaprijava := sqlPromGostP_ID.AsInteger;
        DlgDodatneStoritve.IzpisDodatnih:=False;
        DlgDodatneStoritve.Showmodal;

      finally
        DlgDodatneStoritve.Free;
        DlgDodatneStoritve:=Nil;
      end;
   end;}
end;

procedure TfrmSobeRajoni.PostaviOznaceneSobe(pPocisti: Boolean);
var
  Tekst,SeznamSob, S : string;
  I,SobaSave, TopRec : integer;
  ARowIndex: Integer;
  ARowInfo: TcxRowInfo;
  Rec: TcxCustomGridRecord;
begin
//  PRajon := edSt.Text;
  PRajon := edRajon.Text;
  SobaSave := sqlProstoriPROSTOR_ID.AsInteger;

  TopRec := grdProstori_tv.Controller.TopRowIndex;

  if not Assigned(SelectedSobe)
    then SelectedSobe := TList<string>.Create
    else SelectedSobe.Clear;
  for i := 0 to grdProstori_tv.Controller.SelectedRecordCount - 1 do
  begin
    Rec := grdProstori_tv.Controller.SelectedRecords[i];
    s := VarToStr(Rec.Values[grdProstori_tvVRSTA_PROSTORA.Index]) + '-' +
         VarToStr(Rec.Values[grdProstori_tvTIP_PROSTOR_ID.Index]) + '-' +
         VarToStr(Rec.Values[grdProstori_tvPROSTOR_ID.Index]);
    SelectedSobe.Add(s);
  end;

  with grdProstori_tv.DataController do begin
    BeginUpdate;
    SeznamSob := '';
    try
      for I := 0 to GetSelectedCount - 1 do
      begin

        if I > 0 then SeznamSob := SeznamSob + ',';

        ARowIndex := GetSelectedRowIndex(I);
        ARowInfo := GetRowInfo(ARowIndex);
        //Test whether a row is a grouping row
        if ARowInfo.Level < Groups.GroupingItemCount then
          Continue
        else begin
          //unbound or provider mode
          SeznamSob := SeznamSob + IntToStr(GetValue(ARowInfo.RecordIndex,grdProstori_tvPROSTOR_ID.Index));

         end;
      end;

    finally
      EndUpdate;
    end;
  end;

  if pPocisti
    then Tekst := 'Ali ste prepričani, da želite počistiti rajone za izbrane sobe?'
  else
  begin
    if Prevedi_prm then
      Tekst := 'Ali ste prepričani, da želite spremeniti rajone za izbrane sobe?'
    else
      Tekst := 'Ali ste prepričani, da želite spremeniti rajone za izbrane sobe?';
  end;

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
  begin

    if pPocisti
      then dmsql.exec('update PROSTOR set RAJON = NULL '+
                      ' where OBRAT_ID='+IntToStr(PObrat) +
                       '  and PROSTOR_ID in ('+SeznamSob+')', 'dbRecepc')
      else dmsql.exec('update PROSTOR set RAJON = '''+Copy(PRajon,1,5)+''''+
                      ' where OBRAT_ID='+IntToStr(PObrat) +
                       '  and PROSTOR_ID in ('+SeznamSob+')', 'dbRecepc');

    PostaviPodatke;
    //sqlProstori.Locate('PROSTOR_ID',SobaSave,[]);

  end;

  if SelectedSobe.Count > 0 then
  begin
    for i := 0 to grdProstori_tv.ViewData.RowCount - 1 do
    begin
      s := VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvVRSTA_PROSTORA.Index]) + '-' +
           VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvTIP_PROSTOR_ID.Index]) + '-' +
           VarToStr(grdProstori_tv.ViewData.Rows[i].Values[grdProstori_tvPROSTOR_ID.Index]);
      if SelectedSobe.Contains(s)
      then grdProstori_tv.ViewData.Rows[i].Selected := True;
    end;
  end
  else sqlProstori.Locate('PROSTOR_ID',SobaSave,[]);

end;


procedure TfrmSobeRajoni.InsertInvertov(Obrat,Tip,Soba,Kapaciteta : integer; D1,D2 : TDateTime);
var
  TekociDatum,KoncniDatum : TDateTime;
  KljucPolje : Double;
  Kapac,Kapac_L : Integer;

  procedure PodajZac_KonDatum;
  var
    Year, Month, Day : word;
  begin
    {TekociDatum := Date;
    DecodeDate(TekociDatum, Year, Month, Day);
    KoncniDatum := EncodeDate(Year+1, 1, 1);}

    TekociDatum := D1;
    KoncniDatum := D2-1;
  end;

  procedure KopirajDoKonca;
  begin
    with dmProstori do begin
      while TekociDatum <= KoncniDatum do begin
        try
          sqlInvr_insert.Close;
          sqlInvr_insert.ParamByName('KLJUCNO_POLJE').AsExtended := KljucPolje;
          sqlInvr_insert.ParamByName('OBRAT_ID').AsInteger := Obrat;
          sqlInvr_insert.ParamByName('TIP_PROSTOR_ID').AsInteger := Tip;
          sqlInvr_insert.ParamByName('PROSTOR_ID').AsInteger := Soba;
          sqlInvr_insert.ParamByName('DATUM').AsDateTime := TekociDatum;
          sqlInvr_insert.ParamByName('KAPACITETA').AsInteger := Kapac;
          sqlInvr_insert.ParamByName('KAPACITETA_L').AsInteger := Kapac_L;
          sqlInvr_insert.execSQL;
        except
        end;

        TekociDatum := TekociDatum + 1;
        KljucPolje := KljucPolje + 1;

      end;
    end;
  end;

begin
  with dmProstori do begin
    PodajZac_KonDatum;

    if Soba=0 then begin
      Kapac := 0;
      Kapac_L := Kapaciteta;
    end
    else begin
      Kapac := Kapaciteta;
      Kapac_L := 0;
    end;

    KljucPolje := PostaviKljucnoPolje(Obrat,Tip,Soba,TekociDatum);

    KopirajDoKonca;
  end;
end;

procedure TfrmSobeRajoni.UpdateInvertov_tip(Obrat,Tip,Soba,Kapaciteta : integer; D1,D2 : TDateTime);
begin
  with dmProstori do begin
    sqlInvr_update.close;
    sqlInvr_update.sql.clear;
    sqlInvr_update.sql.add('update INVERTI set KAPACITETA=KAPACITETA+' + IntToStr(Kapaciteta) +
                           ' where OBRAT_ID=' + IntToStr(Obrat) +
                           ' AND TIP_PROSTOR_ID=' + IntToStr(Tip) +
                           ' AND PROSTOR_ID=' + IntToStr(Soba) +
                           ' AND DATUM>='+FormatSQLDate(D1) +
                           ' AND DATUM< '+FormatSQLDate(D2));
    sqlInvr_update.execSQL;
  end;
end;

procedure TfrmSobeRajoni.DeleteInvertov(Obrat,Tip,Soba : integer; D1,D2 : TDateTime);
begin
  with dmProstori do begin
    sqlInvr_update.close;
    sqlInvr_update.sql.clear;
    sqlInvr_update.sql.add('delete INVERTI ' +
                           ' where OBRAT_ID=' + IntToStr(Obrat) +
                           ' AND TIP_PROSTOR_ID=' + IntToStr(Tip) +
                           ' AND PROSTOR_ID=' + IntToStr(Soba) +
                           ' AND DATUM>='+FormatSQLDate(D1) +
                           ' AND DATUM< '+FormatSQLDate(D2));
    sqlInvr_update.execSQL;
  end;
end;

function TfrmSobeRajoni.KapacitetaTipa(Sifra : LongInt) : LongInt;
begin
  Result := 0;
  try
    dmSQL.Query('select ST_LEZISC,ST_POM_LEZISC from TIP_PROSTOR where '+
                       'VRSTA_PROSTORA=0 and '+
                       'TIP_PROSTOR_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger +
                dmSQL.SQL.FieldByName('ST_POM_LEZISC').AsInteger;
  except
  end;
end;

//procedure TfrmSobeRajoni.RefreshGridWithSelection(
//  AView: TcxGridDBTableView;
//  AKeyField: string;
//  ARefreshProc: TProc);
//var
//  SelectedIDs: TList<Variant>;
//  i: Integer;
//  Rec: TcxCustomGridRecord;
//  KeyIndex: Integer;
//  Value: Variant;
//begin
//  SelectedIDs := TList<Variant>.Create;
//  try
//    // 🔹 1. shrani izbrane ID-je
//    KeyIndex := AView.GetColumnByFieldName(AKeyField).Index;
//
//    for i := 0 to AView.Controller.SelectedRecordCount - 1 do
//    begin
//      Rec := AView.Controller.SelectedRecords[i];
//      SelectedIDs.Add(Rec.Values[KeyIndex]);
//    end;
//
//    // 🔹 2. refresh (ali karkoli podaš)
//    ARefreshProc();
//
//    // 🔹 3. povrni selection
//    AView.Controller.ClearSelection;
//
//    for i := 0 to AView.DataController.RecordCount - 1 do
//    begin
//      Value := AView.DataController.Values[i, KeyIndex];
//
//      if SelectedIDs.Contains(Value) then
//        AView.Controller.SelectedRows[i];
//        //AView.Controller.SelectRecord(i, True);
//    end;
//
//    // 🔹 4. fokus na prvi najden
//    if AView.Controller.SelectedRecordCount > 0 then
//      AView.Controller.FocusedRecord :=
//        AView.Controller.SelectedRecords[0];
//
//  finally
//    SelectedIDs.Free;
//  end;
//end;

end.
