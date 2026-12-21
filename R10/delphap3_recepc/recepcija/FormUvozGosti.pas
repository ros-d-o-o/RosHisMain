unit FormUvozGosti;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Datasnap.DBClient, cxGrid,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, cxStyles,
  cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxContainer, Vcl.StdCtrls, cxTextEdit,
  cxMaskEdit, cxButtonEdit, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, dxCore,
  dxCoreClasses, dxHashUtils, dxSpreadSheetCore,
  dxSpreadSheetCoreStrs,
  dxSpreadSheetConditionalFormattingRules,
  dxSpreadSheetClasses, dxSpreadSheetContainers,
  dxSpreadSheetFunctions,
  dxSpreadSheetGraphics, dxSpreadSheetPrinting, dxSpreadSheetTypes,
  dxSpreadSheetFormattedTextUtils, dxBarBuiltInMenu,
  dxSpreadSheet, dxmdaset, cxCheckBox, cxDropDownEdit, cxEditRepositoryItems,
  System.Generics.Collections, System.Rtti, Vcl.Menus, cxButtons, Vcl.ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, CommCtrl,
  FireDAC.Phys.SQLiteVDataSet, FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.VCLUI.Wait, cxDBExtLookupComboBox, cxLabel, cxImageComboBox,
  cxColorComboBox, Clipbrd, cxCustomData, cxFilter, cxData, dxDateRanges, dxScrollbarAnnotations, dxSpreadSheetCoreFormulas, dxSpreadSheetCoreHistory,
  dxSpreadSheetCoreStyles, dxSpreadSheetConditionalFormatting, dxSpreadSheetFormulas, dxSpreadSheetHyperlinks, dxSpreadSheetStyles, dxSpreadSheetUtils,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Phys.SQLiteDef ;

//type
//  TStoritev = class
//    POLJE_NAZIV: string;
//    STORITEV_VNOS: string;
//    STORITEV_AI: Integer;
//    STORITEV_TIP: Byte;
//  end;

type
  TExcelPolja = class
    COLUMN_NUM: Integer;
    COLUMN_OZNAKA: string;
    COLUMN_PRVA_VRSTICA_DESC: string;
  end;

type
  TPodatkiPolja = class
    Naziv: string;
    Tip0_vidnost: Boolean;
    Tip0_obvezno: Boolean;
    Tip1_vidnost: Boolean;
    Tip1_obvezno: Boolean;
  end;

type
  TLog = class
    Celica: string;
    Text: string;
    Poz:string;
    JeNapaka: Boolean;
  end;

type
  TVrstica = class
  private
    fPRIIMEK: string;
    fIME: string;
    fSPOL: string;
    fDAT_ROJSTVA: TDate;
    fDRZAVA_ID: Integer;
    fDRZAVA_NAZIV: string;
    fTIP_OS_DOK: string;
    fID_OS_DOK: string;
    fOBRAT_ID: Integer;
    fTIP_PROSTOR_ID: Integer;
    fBIVA_OD: TDate;
    fBIVA_DO: TDate;
    fPLACNIK_ID: Integer;
    fEMAIL: string;
    fTELEFON: string;
    fULICA: string;
    fPOSTA_ID: string;
    fKRAJ: string;
    procedure SetPRIIMEK(AValue: string);
    procedure SetIME(AValue: string);
    procedure SetSPOL(AValue: string);
    procedure SetDAT_ROJSTVA(AValue: TDate);
    procedure SetDRZAVA_ID(AValue: Integer);
//    procedure SetDRZAVA_NAZIV(AValue: string);
    procedure SetTIP_OS_DOK(AValue: string);
    procedure SetID_OS_DOK(AValue: string);
    procedure SetOBRAT_ID(AValue: Integer);
    procedure SetTIP_PROSTOR_ID(AValue: Integer);
    procedure SetBIVA_OD(AValue: TDate);
    procedure SetBIVA_DO(AValue: TDate);
    procedure SetPLACNIK_ID(AValue: Integer);
    procedure SetEMAIL(AValue: string);
    procedure SetTELEFON(AValue: string);
    procedure SetULICA(AValue: string);
    procedure SetPOSTA_ID(AValue: string);
    procedure SetKRAJ(AValue: string);
  public
    property PRIIMEK: string Read fPRIIMEK Write SetPRIIMEK;
    property IME: string Read fIME Write SetIME;
    property SPOL: string Read fSPOL Write SetSPOL;
    property DAT_ROJSTVA: TDate Read fDAT_ROJSTVA Write SetDAT_ROJSTVA;
    property DRZAVA_ID: integer Read fDRZAVA_ID Write SetDRZAVA_ID;
//    property DRZAVA_NAZIV: string Read fDRZAVA_NAZIV Write SetDRZAVA_NAZIV;
    property TIP_OS_DOK: string Read fTIP_OS_DOK Write SetTIP_OS_DOK;
    property ID_OS_DOK: string Read fID_OS_DOK Write SetID_OS_DOK;
    property OBRAT_ID: Integer Read fOBRAT_ID Write SetOBRAT_ID;
    property TIP_PROSTOR_ID: Integer Read fTIP_PROSTOR_ID Write SetTIP_PROSTOR_ID;
    property BIVA_OD: TDate Read fBIVA_OD Write SetBIVA_OD;
    property BIVA_DO: TDate Read fBIVA_DO Write SetBIVA_DO;
    property PLACNIK_ID: Integer Read fPLACNIK_ID Write SetPLACNIK_ID;
    property EMAIL: string Read fEMAIL Write SetEMAIL;
    property TELEFON: string Read fTELEFON Write SetTELEFON;
    property ULICA: string Read fULICA Write SetULICA;
    property POSTA_ID: string Read fPOSTA_ID Write SetPOSTA_ID;
    property KRAJ: string Read fKRAJ Write SetKRAJ;
 end;

type
  TfrmUvozGosti = class(TForm)
    cxGridViewRepository1: TcxGridViewRepository;
    dsUvoz: TDataSource;
    grd_seriali: TcxGrid;
    grd_seriali_tv: TcxGridDBTableView;
    grd_seriali_lvl: TcxGridLevel;
    filename: TcxButtonEdit;
    btnFileImport: TButton;
    grid: TdxSpreadSheet;
    openFile: TOpenDialog;
    grd_stolpci: TcxGrid;
    grd_stolpci_tv: TcxGridDBTableView;
    grd_stolpci_lvl: TcxGridLevel;
    memPolja: TdxMemData;
    memPoljaXLS_STOLPEC: TStringField;
    memPoljaXLS_STOLPEC_NAZIV: TStringField;
    memPoljaPOLJE: TStringField;
    chkPrvaJeNaslovna: TcxCheckBox;
    dsPolja: TDataSource;
    grd_stolpci_tvRecId: TcxGridDBColumn;
    grd_stolpci_tvXLS_STOLPEC: TcxGridDBColumn;
    grd_stolpci_tvXLS_STOLPEC_NAZIV: TcxGridDBColumn;
    grd_stolpci_tvPOLJE: TcxGridDBColumn;
    editRepos: TcxEditRepository;
    editReposCmbPolja: TcxEditRepositoryComboBoxItem;
    memUvoz: TdxMemData;
    memUvozOBRAT_ID: TIntegerField;
    memUvozTIP_PROSTOR_ID: TIntegerField;
    memUvozBIVA_OD: TDateField;
    memUvozBIVA_DO: TDateField;
    cds_import: TClientDataSet;
    grd_seriali_tvColumn1: TcxGridDBColumn;
    memUvozDRZAVA_ID: TIntegerField;
    Label1: TLabel;
    lvErrors: TListView;
    btClose: TcxButton;
    btnUvozPodatkov: TcxButton;
    btnPoveziPodatke: TcxButton;
    btUvozGostov: TcxButton;
    btOsvezi: TButton;
    sqlWork: TFDQuery;
    sqlOsnovnaStoritev: TFDQuery;
    memUvozVRSTICA: TIntegerField;
    sqlPogodba: TFDQuery;
    sqlPartner: TFDQuery;
    LocalDatasets: TFDLocalSQL;
    sqlLocUvozRezervacije: TFDQuery;
    sqlLocUvozDolocila: TFDQuery;
    ConnLocal: TFDConnection;
    sqlPreveriStatus: TFDQuery;
    sqlPopust: TFDQuery;
    Popust_GW: TcxGridViewRepository;
    Popust_tv: TcxGridDBTableView;
    dsPopust: TDataSource;
    sqlPopustPOPUST_ID: TFloatField;
    sqlPopustNAZIV: TStringField;
    Popust_tvPOPUST_ID: TcxGridDBColumn;
    Popust_tvNAZIV: TcxGridDBColumn;
    Label3: TLabel;
    sqlLocWork: TFDQuery;
    editReposCmbExcelPolja: TcxEditRepositoryImageComboBoxItem;
    memPoljaXLS_STOLPEC_ST: TIntegerField;
    chkOnlyErrors: TcxCheckBox;
    memUvozIME: TStringField;
    memUvozPRIIMEK: TStringField;
    memUvozPLACNIK_ID: TIntegerField;
    memUvozPLACNIK_NAZIV: TStringField;
    memUvozDAT_ROJSTVA: TDateField;
    memUvozSPOL: TStringField;
    memUvozTIP_OS_DOK: TStringField;
    memUvozID_OS_DOK: TStringField;
    memUvozEMAIL: TStringField;
    memUvozTELEFON: TStringField;
    memUvozULICA: TStringField;
    memUvozPOSTA_ID: TStringField;
    memUvozKRAJ: TStringField;
    memPoljaOBVEZNO: TBooleanField;
    grd_stolpci_tvOBVEZNO: TcxGridDBColumn;
    sqlOsnovnaStoritev_ms: TFDQuery;
    sqlGetGostAi: TFDQuery;
    sqlGetPogodbaGostAi: TFDQuery;
    procedure btnFileImportClick(Sender: TObject);
    procedure filenamePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure openFileCanClose(Sender: TObject; var CanClose: Boolean);
    procedure btnPoveziPodatkeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnUvozPodatkovClick(Sender: TObject);
    procedure btOsveziClick(Sender: TObject);
    procedure lvErrorsDblClick(Sender: TObject);
    procedure btUvozGostovClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure grd_stolpci_tvEditValueChanged(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure chkPrvaJeNaslovnaPropertiesEditValueChanged(Sender: TObject);
    procedure lvErrorsCustomDrawItem(Sender: TCustomListView; Item: TListItem; State: TCustomDrawState; var DefaultDraw: Boolean);
    procedure chkOnlyErrorsPropertiesEditValueChanged(Sender: TObject);
    procedure lvErrorsCustomDrawSubItem(Sender: TCustomListView; Item: TListItem; SubItem: Integer; State: TCustomDrawState; var DefaultDraw: Boolean);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
    function OcistiXlsPolje(pPolje: string): string;
    var SeznamPolj: TStringList;
    procedure PripraviPoljaPodatkov;
    procedure LogirajNapako(pCelica, pText, pPoz: string);
//    procedure ZapisiRezervacijo(Stat: integer);
    var sqlOsnovnaStoritev_osnovaSQL: string;
    var maxStorZap: Integer;
//    procedure ZapisiRezervacije(var cntRez: Integer; var cntDol: Integer);
    procedure EnablDisableButton_UvozGostov;
    var LogsList: TObjectList<TLog>;
    procedure PocistiLog();
    procedure PrikaziLog(pSamoNapake: boolean);
    function GetPoljaPodatkovProps (pPolje: string): TPodatkiPolja;
    function JePoljeObvezno (pPolje: string): Boolean;
    function JePoljeVidno (pPolje: string): Boolean;
    function CheckSQLNull(pInput: string): string;
    procedure VpisiGoste (var cntGostov: Integer);
    function VrniNextGostAi: Integer;
    function VrniNextPogodbaGostAi: Integer;
    var PodatkiPoljaList: TObjectList<TPodatkiPolja>;
        pPogodbaVeljaOd: TDateTime;
        pPogodbaVeljaDo: TDateTime;
  public
    { Public declarations }
    var
      pTipUvoza: Byte;  // 0 = Uvoz gostov iz rezervacije za hitro prijavo, 1 = Rooming lista iz pogodbe

      // Ostali parametri
      pRezervacijaID: Integer;
      pPogodbaID: Integer;
      doRefresh: Boolean;
  end;

var
  frmUvozGosti: TfrmUvozGosti;

const
  NullDate = 0.0; // -700000.0;

implementation

{$R *.dfm}

uses BazeRos, FormStylesRcp, AppGlob, DataSQL, DataKronologija;

procedure TVrstica.SetPRIIMEK(AValue: string);
begin
  if fPRIIMEK=AValue then Exit;
  fPRIIMEK:=AValue;
end;

procedure TVrstica.SetIME(AValue: string);
begin
  if fIME=AValue then Exit;
  fIME:=AValue;
end;

procedure TVrstica.SetSPOL(AValue: string);
begin
  if fSPOL=AValue then Exit;
  fSPOL:=AValue;
end;

procedure TVrstica.SetDAT_ROJSTVA(AValue: TDate);
begin
  if fDAT_ROJSTVA=AValue then Exit;
  fDAT_ROJSTVA:=AValue;
end;

procedure TVrstica.SetDRZAVA_ID(AValue: Integer);
begin
  if fDRZAVA_ID=AValue then Exit;
  fDRZAVA_ID:=AValue;
end;

//procedure TVrstica.SetDRZAVA_NAZIV(AValue: string);
//begin
//  if fDRZAVA_NAZIV=AValue then Exit;
//  fDRZAVA_NAZIV:=AValue;
//end;

procedure TVrstica.SetTIP_OS_DOK(AValue: string);
begin
  if fTIP_OS_DOK=AValue then Exit;
  fTIP_OS_DOK:=AValue;
end;

procedure TVrstica.SetID_OS_DOK(AValue: string);
begin
  if fID_OS_DOK=AValue then Exit;
  fID_OS_DOK:=AValue;
end;

procedure TVrstica.SetOBRAT_ID(AValue: Integer);
begin
  if fOBRAT_ID=AValue then Exit;
  fOBRAT_ID:=AValue;
end;

procedure TVrstica.SetTIP_PROSTOR_ID(AValue: Integer);
begin
  if fTIP_PROSTOR_ID=AValue then Exit;
  fTIP_PROSTOR_ID:=AValue;
end;

procedure TVrstica.SetBIVA_OD(AValue: TDate);
begin
  if fBIVA_OD=AValue then Exit;
  fBIVA_OD:=AValue;
end;

procedure TVrstica.SetBIVA_DO(AValue: TDate);
begin
  if fBIVA_DO=AValue then Exit;
  fBIVA_DO:=AValue;
end;

procedure TVrstica.SetPLACNIK_ID(AValue: Integer);
begin
  if fPLACNIK_ID=AValue then Exit;
  fPLACNIK_ID:=AValue;
end;

procedure TVrstica.SetEMAIL(AValue: string);
begin
  if fEMAIL=AValue then Exit;
  fEMAIL:=AValue;
end;

procedure TVrstica.SetTELEFON(AValue: string);
begin
  if fTELEFON=AValue then Exit;
  fTELEFON:=AValue;
end;

procedure TVrstica.SetULICA(AValue: string);
begin
  if fULICA=AValue then Exit;
  fULICA:=AValue;
end;

procedure TVrstica.SetPOSTA_ID(AValue: string);
begin
  if fPOSTA_ID=AValue then Exit;
  fPOSTA_ID:=AValue;
end;

procedure TVrstica.SetKRAJ(AValue: string);
begin
  if fKRAJ=AValue then Exit;
  fKRAJ:=AValue;
end;

procedure TfrmUvozGosti.VpisiGoste (var cntGostov: Integer);
var sql: string;
begin

  cntGostov := 0;
  memUvoz.First;
  while not MemUvoz.Eof do
  begin
    // TODO tole v MSSQL ne bo delovalo, ker je v uraclu trigger za pridobivanje AI
    // TODO: Tisto kar je lahko null daj v variablo
    if pTipUvoza = 0 then
    begin
      sql :=  'INSERT INTO REZERV_GOSTI (';
      if MSSQL then sql := sql + 'REZERV_GOSTI_AI ,';
      sql := sql + ' REZERVACIJA_ID, PRIIMEK, IME, SPOL, DAT_ROJSTVA, ' +
                   'DRZAVA_ID, TIP_OS_DOK, ID_OS_DOK, OSEBA_ID, DATUM_VPISA) VALUES (';
      if MSSQL then sql := sql + IntToStr(VrniNextGostAi) + ',';
      sql := sql +  IntToStr(pRezervacijaID) + ',' +
                              QuotedStr(MemUvoz.FieldByName('PRIIMEK').AsString) + ',' +
                              QuotedStr(MemUvoz.FieldByName('IME').AsString) + ',' +
                              QuotedStr(MemUvoz.FieldByName('SPOL').AsString) + ',' +
                              FormatSQLDate(MemUvoz.FieldByName('DAT_ROJSTVA').AsDateTime) + ',' +
                              MemUvoz.FieldByName('DRZAVA_ID').AsString + ',' +
                              QuotedStr(MemUvoz.FieldByName('TIP_OS_DOK').AsString) + ',' +
                              QuotedStr(MemUvoz.FieldByName('ID_OS_DOK').AsString) + ',' +
                              IntToStr(AppGlob.Uporabnik) + ',' +  FormatSQLDateTime(Now) +
                          ')';
      dmSQL.Exec(sql, 'DBRECEPC');

//      dmSQL.Exec( 'INSERT INTO REZERV_GOSTI (REZERVACIJA_ID, PRIIMEK, IME, SPOL, DAT_ROJSTVA, ' +
//                                            'DRZAVA_ID, TIP_OS_DOK, ID_OS_DOK, OSEBA_ID, DATUM_VPISA) ' +
//                   'VALUES (' + IntToStr(pRezervacijaID) + ',' +
//                                QuotedStr(MemUvoz.FieldByName('PRIIMEK').AsString) + ',' +
//                                QuotedStr(MemUvoz.FieldByName('IME').AsString) + ',' +
//                                QuotedStr(MemUvoz.FieldByName('SPOL').AsString) + ',' +
//                                FormatSQLDate(MemUvoz.FieldByName('DAT_ROJSTVA').AsDateTime) + ',' +
//                                MemUvoz.FieldByName('DRZAVA_ID').AsString + ',' +
//                                QuotedStr(MemUvoz.FieldByName('TIP_OS_DOK').AsString) + ',' +
//                                QuotedStr(MemUvoz.FieldByName('ID_OS_DOK').AsString) + ',' +
//                                IntToStr(AppGlob.Uporabnik) + ',' +  FormatSQLDate(Date) +
//                          ')',
//                  'DBRECEPC');
      Inc(cntGostov);
    end
    else if pTipUvoza = 1 then
    begin
      sql :=  'INSERT INTO POGODBA_GOSTI (';
      if MSSQL then sql := sql + 'POGODBA_GOSTI_AI, ';
      sql := sql + ' POGODBA_ID, PRIIMEK, IME, SPOL, DAT_ROJSTVA, DRZAVA_ID, TIP_OS_DOK, ' +
                           'ID_OS_DOK, OBRAT_ID, TIP_PROSTORA, DATUM_ZAC, DATUM_KON, PLACNIK_ID, EMAIL, TEL, NAS_ULICA, '+
                           'POSTA_ID, NAS_POSTA, OSEBA_ID, DATUM_VPISA) VALUES (';
      if MSSQL then sql := sql + IntToStr(VrniNextPogodbaGostAi) + ',';
      sql := sql + IntToStr(pPogodbaID) + ',' +
                    QuotedStr(MemUvoz.FieldByName('PRIIMEK').AsString) + ',' +
                    QuotedStr(MemUvoz.FieldByName('IME').AsString) + ',' +
                    QuotedStr(MemUvoz.FieldByName('SPOL').AsString) + ',' +
                    FormatSQLDate(MemUvoz.FieldByName('DAT_ROJSTVA').AsDateTime) + ',' +
                    MemUvoz.FieldByName('DRZAVA_ID').AsString + ',' +
                    QuotedStr(MemUvoz.FieldByName('TIP_OS_DOK').AsString) + ',' +
                    QuotedStr(MemUvoz.FieldByName('ID_OS_DOK').AsString) + ',' +
                    MemUvoz.FieldByName('OBRAT_ID').AsString + ',' +
                    MemUvoz.FieldByName('TIP_PROSTOR_ID').AsString + ',' +
                    FormatSQLDate(MemUvoz.FieldByName('BIVA_OD').AsDateTime) + ',' +
                    FormatSQLDate(MemUvoz.FieldByName('BIVA_DO').AsDateTime) + ',' +
                    MemUvoz.FieldByName('PLACNIK_ID').AsString + ',' +
                    CheckSQLNull(MemUvoz.FieldByName('EMAIL').AsString) + ',' +
                    CheckSQLNull(MemUvoz.FieldByName('TELEFON').AsString) + ',' +
                    CheckSQLNull(MemUvoz.FieldByName('ULICA').AsString) + ',' +
                    CheckSQLNull(MemUvoz.FieldByName('POSTA_ID').AsString) + ',' +
                    CheckSQLNull(MemUvoz.FieldByName('KRAJ').AsString) + ',' +
                    IntToStr(AppGlob.Uporabnik) + ',' +
                    FormatSQLDateTime(Now) + ')';

      dmSQL.Exec(sql, 'DBRECEPC');

//      dmSQL.Exec( 'INSERT INTO POGODBA_GOSTI (POGODBA_ID, PRIIMEK, IME, SPOL, DAT_ROJSTVA, DRZAVA_ID, TIP_OS_DOK, ' +
//                           'ID_OS_DOK, OBRAT_ID, TIP_PROSTORA, DATUM_ZAC, DATUM_KON, PLACNIK_ID, EMAIL, TEL, NAS_ULICA, '+
//                           'POSTA_ID, NAS_POSTA, OSEBA_ID, DATUM_VPISA) ' +
//                   'VALUES (' + IntToStr(pPogodbaID) + ',' +
//                                QuotedStr(MemUvoz.FieldByName('PRIIMEK').AsString) + ',' +
//                                QuotedStr(MemUvoz.FieldByName('IME').AsString) + ',' +
//                                QuotedStr(MemUvoz.FieldByName('SPOL').AsString) + ',' +
//                                FormatSQLDate(MemUvoz.FieldByName('DAT_ROJSTVA').AsDateTime) + ',' +
//                                MemUvoz.FieldByName('DRZAVA_ID').AsString + ',' +
//                                QuotedStr(MemUvoz.FieldByName('TIP_OS_DOK').AsString) + ',' +
//                                QuotedStr(MemUvoz.FieldByName('ID_OS_DOK').AsString) + ',' +
//                                MemUvoz.FieldByName('OBRAT_ID').AsString + ',' +
//                                MemUvoz.FieldByName('TIP_PROSTOR_ID').AsString + ',' +
//                                FormatSQLDate(MemUvoz.FieldByName('BIVA_OD').AsDateTime) + ',' +
//                                FormatSQLDate(MemUvoz.FieldByName('BIVA_DO').AsDateTime) + ',' +
//                                MemUvoz.FieldByName('PLACNIK_ID').AsString + ',' +
//                                CheckSQLNull(MemUvoz.FieldByName('EMAIL').AsString) + ',' +
//                                CheckSQLNull(MemUvoz.FieldByName('TELEFON').AsString) + ',' +
//                                CheckSQLNull(MemUvoz.FieldByName('ULICA').AsString) + ',' +
//                                CheckSQLNull(MemUvoz.FieldByName('POSTA_ID').AsString) + ',' +
//                                CheckSQLNull(MemUvoz.FieldByName('KRAJ').AsString) + ',' +
//                                IntToStr(AppGlob.Uporabnik) + ',' +
//                                FormatSQLDate(Date) +
//                   ')', 'DBRECEPC');

      Inc(cntGostov);
    end;
    MemUvoz.Next;
  end;

  if pTipUvoza = 0 then // Rezervacija
  begin
    // GDPR
    dmKronologija.gdpr_rezervacija(AppGlob.Uporabnik, pRezervacijaID, 1, 'HIS', 'Uvoz seznama gostov v rezervacijo');
  end
  else if pTipUvoza = 1 then  // Pogodba
  begin
    // GDPR - kam sodijo ti gosti???
    //dmKronologija.gdpr_rezervacija(AppGlob.Uporabnik, pRezervacijaID, 1, 'HIS', 'Uvoz gostov v rezervacijo');
  end;
end;

function TfrmUvozGosti.CheckSQLNull(pInput: string): string;
begin
  if pInput = ''
    then Result := 'NULL'
    else Result := QuotedStr(pInput);
end;

function TfrmUvozGosti.VrniNextGostAi: Integer;
var i: Integer;
begin
  sqlGetGostAi.Close;
  sqlGetGostAi.Active := True;
  i := sqlGetGostAi.Fields[0].AsInteger;
  sqlGetGostAi.Close;
  Result := i;
end;

function TfrmUvozGosti.VrniNextPogodbaGostAi: Integer;
var i: Integer;
begin
  sqlGetPogodbaGostAi.Close;
  sqlGetPogodbaGostAi.Active := True;
  i := sqlGetPogodbaGostAi.Fields[0].AsInteger;
  sqlGetPogodbaGostAi.Close;
  Result := i;
end;

procedure TfrmUvozGosti.btUvozGostovClick(Sender: TObject);
var
  isOK: Boolean;
  i, cntGost, cntErr, cntWarn: Integer;
  msg: string;
begin
  if (pTipUvoza = 1) then
  begin
    if (pPogodbaID > 0) and (sqlPogodba.Active = False) or (sqlPogodba.RecordCount = 0) then
    begin
      ShowMessage('Pogodba ' + IntToStr(pPogodbaID) + ' ne obstaja! Uvoz je prekinjen');
      Exit;
    end;
  end;

  // Kontrola:
  // - Èe so napake o tem opozori in ne dovoli uvoza
  // - Èe so samo opozorila opozori in vprašaj èe želi uvoz
  cntErr := 0;
  cntWarn := 0;
  for i := 0 to lvErrors.Items.Count - 1 do
  begin
    if lvErrors.Items[i].SubItems[0].Contains('[NAPAKA]') then
    begin
      Inc(cntErr);
    end
    else if lvErrors.Items[i].SubItems[0].Contains('[OPOZORILO]') then
    begin
      Inc(cntWarn);
    end;
  end;
  isOK := False;
  if cntErr = 0
    then isOK := True
    else ShowMessage('Uvoz gostov vsebuje napake! ' + sLineBreak + sLineBreak +
                     'Popravite napake ali odstranite vrstice z napakami in poskusite znova.');

  dmKronologija.VpisiKronologijo(memUvoz.FieldByName('OBRAT_ID').AsInteger, AppGlob.Uporabnik, Now,
                         'START UVOZ GOSTOV ST_NAPAK:' + IntToStr(cntErr) + ', ST_OPOZORIL:' + IntToStr(cntWarn));

  if isOK then
  begin
    if cntWarn > 0
      then msg := 'Uvoz vsebuje opozorila!' + sLineBreak + sLineBreak + 'Ali ste preprièani, da vseeno želite uvoziti goste?'
      else msg := 'Ali ste preprièani, da želite uvoziti goste?';

    if MessageDlg(msg, mtWarning,[mbYes,mbNo],0) = mrYes then
    begin
      dmBazeRos.dbRecepcija.StartTransaction;
      try
        cntGost := 0;
        VpisiGoste(cntGost);
        doRefresh := True;
        dmBazeRos.dbRecepcija.Commit;
        if cntGost > 0
          then ShowMessage('Uvoz gostov je zakljuèen!' +  sLineBreak + sLineBreak + 'Uvoženih je ' + IntToStr(cntGost) + ' gostov.')
          else ShowMessage('Uvoz gostov je zakljuèen!' +  sLineBreak + sLineBreak + 'Niè ni bilo uvoženo.');

        // Èe je uvoženo naredimo reset in zapri okno
        if cntGost > 0 then
        begin
//          lvErrors.Clear;
          PocistiLog;
          try
            memUvoz.DisableControls;

            if memUvoz.RecordCount > 0 then
            begin
              memUvoz.First;
              while not memUvoz.Eof do
                memUvoz.Delete;
            end;
            memUvoz.EnableControls;
            Self.Close;
          finally

          end;
        end;

      except
        on E: Exception do
        begin
          ShowMessage(E.Message);
          dmBazeRos.dbRecepcija.Rollback;
        end;
      end;
    end;
  end;
end;

procedure TfrmUvozGosti.btnFileImportClick(Sender: TObject);

  function preverivrstico(vrstica: Integer): Boolean;
  var
    i: Integer;
  var
    rez, st: Integer;
  begin
    rez := 0;
    st := 0;
    try
    st := grid.ActiveSheetAsTable.Rows[vrstica].CellCount;
    for i := 0 to grid.ActiveSheetAsTable.Rows[vrstica].CellCount - 1 do
    Begin
      try // marjan 27.11.2018 za Sava uvoz cenikov polje v excelu je NULL. Odprto : kaj narediti result := false ali Result:=True ?
	      if grid.ActiveSheetAsTable.Rows[vrstica].Cells[i].AsString.trim.length = 0 then
	      rez := rez + 1;
      except
      end;
    End;
    // prazna vrstica
    except
    end;
    result := rez <> st;
  end;

var
  i, j, s: Integer;
  varia: Variant;
  vpolje, vcell: String;
  err: dxSpreadSheetTypes.TdxSpreadSheetFormulaErrorCode;
begin
  try

    Screen.Cursor := crHourGlass;

//    lvErrors.Clear;
    PocistiLog;

    grid.ClearAll;
    grid.LoadFromFile(filename.Text);

    cds_import.Close;
    cds_import.FieldDefs.Clear;

    // polja
    for i := 0 to grid.ActiveSheetAsTable.Columns.Count - 1 do
    begin
      if chkPrvaJeNaslovna.Checked  then
      begin
        grid.ActiveSheetAsTable.GetCellValue(0, i, varia, err);
        if varia <> Null then
        begin
          vpolje := varia;
          if (trim(vpolje) <> '') then
          begin
            try
              cds_import.FieldDefs.Add(trim(vpolje), ftString, 255, False);
            except
            end;
          end;
        end;
          // else if grid.ActiveSheet.Cols.Visible[i] then
          // cds_import.FieldDefs.Add('NP' + IntToStr(i), ftString, 255, False);
      end else
      begin
        vpolje := grid.ActiveSheetAsTable.Columns[i].DisplayText;
        if (trim(vpolje) <> '')
        then Begin
          try
            cds_import.FieldDefs.Add(trim(vpolje), ftString, 255, False);
          except
          end;
        End;
      end;
    end;

    cds_import.CreateDataSet;
    cds_import.open;

    if chkPrvaJeNaslovna.Checked
      then s := 1
      else s := 0;

    // podatki
    try
      for i := s to grid.ActiveSheetAsTable.Rows.Count - 1 do
      begin
        if preverivrstico(i) then
        begin
          cds_import.Append;
          // for j := 0 to grid.ActiveSheet.ColumnCount - 1 do begin
          for j := 0 to cds_import.FieldCount - 1 do
          begin
            try
              grid.ActiveSheetAsTable.GetCellValue(i, j, varia, err);
              if varia <> Null then
                vcell := varia
              else
                vcell := EmptyStr;
            except
              on e: Exception do
              begin
                ShowMessage('Napaka pri uvozu celice [' + i.ToString + ',' + j.ToString + '] DATA:' + vcell + #13 + e.Message);
              end;
            end;
          end;
          cds_import.Post;
        end;
      end;
    except
      on e: Exception do
      begin
        ShowMessage('Napaka pri uvozu celice [' + i.ToString + ',' + j.ToString + '] DATA:' + vcell + #13 + e.Message);
      end;
    end;
    cds_import.First;

//    sqlPopust.Close;
//    sqlPopust.Active := True;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmUvozGosti.btnUvozPodatkovClick(Sender: TObject);
var
  s, c, i, j, f, r, storZap, bivaDni, rez, dol: Integer;
  varia: Variant;
  oznaka, polje, oznakaCell, stat, statOpis, tempSQL, postrezbaStr, koda: string;
  err: dxSpreadSheetTypes.TdxSpreadSheetFormulaErrorCode;
  valInteger: Integer;
  valFloat: Double;
  valString: string;
  valDate: TDateTime;
  DataVrstica: TVrstica;
  skipRow, imaOsnStoritev, fnd: Boolean;

  ctx : TRttiContext;
  rt : TRttiType;
  prop : TRttiProperty;
  value : TValue;

  iValue, iCode: Integer;

  jeObvezno: Boolean;

begin

  if (not memPolja.Active) then Exit;
  if (not memUvoz.Active) then Exit;

  ctx := TRttiContext.Create();
//  lvErrors.Clear;
  PocistiLog;

  try
    memPolja.DisableControls;
    memUvoz.DisableControls;

    if memUvoz.RecordCount > 0 then
    begin
      memUvoz.First;
      while not memUvoz.Eof do
        memUvoz.Delete;
    end;

    // Naredimo uvoz podatkov v lokalno tabelo
    if chkPrvaJeNaslovna.Checked then s := 1 else s := 0;

    for r := s to grid.ActiveSheetAsTable.Rows.Count - 1 do
    begin
      DataVrstica := TVrstica.Create;
      rt := ctx.GetType(DataVrstica.ClassType);
      skipRow := False;
//      stat := '';
//      statOpis := '';
//      storitevList := TObjectList<TStoritev>.Create;
//      storZap := 0;
      for c := 0 to grid.ActiveSheetAsTable.Columns.Count - 1 do
      begin
        if skipRow then Break;

        oznaka := grid.ActiveSheetAsTable.Columns[c].DisplayText;
        oznakaCell := oznaka + IntToStr(r + 1);
        polje := '';
        // Najdemo pripadajoèe polje (ki ga je uporabnik priredil)
        memPolja.First;
        while not memPolja.Eof do
        begin
          if memPoljaXLS_STOLPEC.AsString = oznaka then
          begin
            polje := memPoljaPOLJE.AsString;
            Break;
          end;
          memPolja.Next;
        end;

        // Polje je nastavljeno. Poišèimo njegov tip in vrednost
        if polje <> '' then
        begin
          for f := 0 to memUvoz.FieldCount - 1 do
          begin
            if memUvoz.Fields[f].FieldName = polje then
            begin
              grid.ActiveSheetAsTable.GetCellValue(r, c, varia, err);

//              if polje = 'STATUS_OPIS' then Continue;


              if memUvoz.Fields[f].DataType = ftString then
              begin
                if varia <> Null
                  then valString := Trim(varia)
                  else valString := EmptyStr;

                // Kjuèno polje je REFERENCA_REZERVACIJA. Èe je prazno preskoèimo celo vrstico
//                if (polje = 'REFERENCA_REZERVACIJA') and (valString = EmptyStr) then skipRow := True;
                if skipRow
                  then Break;

                jeObvezno := JePoljeObvezno(polje);

                if (valString = '') and jeObvezno then
                begin
                  LogirajNapako(oznakaCell, '[NAPAKA] - podatek ' + polje + ' je obvezen', IntToStr(c) + ';' + IntToStr(r));
                end;

                // Kontrola tipa dokumenta
                if (polje = 'TIP_OS_DOK') and jeObvezno then
                begin
                  if (valString <> 'OI') and
                     (valString <> 'PL') and
                     (valString <> 'VD') and
                     (valString <> 'OT') and
                     (valString <> 'PR') and
                     (valString <> 'DP') and
                     (valString <> 'BD')
                  then LogirajNapako(oznakaCell, '[NAPAKA] Vnešen tip dokumenta ' + valString + ' je nepravilen', IntToStr(c) + ';' + IntToStr(r));
                end;

                // Kontrola SPOLA
                if (polje = 'SPOL') and jeObvezno  then
                begin
                  if (valString <> 'M') and
                     (valString <> 'Ž') and
                     (valString <> ' ')
                  then LogirajNapako(oznakaCell, '[NAPAKA] Vnešen spol ' + valString + ' je nepravilen', IntToStr(c) + ';' + IntToStr(r));
                end;

                for prop in rt.GetProperties() do
                begin
                  if prop.Name = polje then
                  begin
//                    if (valString = '') and not jeObvezno
//                      then value := Empty
//                      else value := valString;
                    value := valString;
                    prop.SetValue(DataVrstica, value);
                    Break;
                  end;
                end;
              end
              else if memUvoz.Fields[f].DataType = ftInteger then
              begin
                if varia <> Null then
                begin
                  try
                    valInteger := varia
                  except
                    // Napaka pri konverziji številke
                    LogirajNapako(oznakaCell, '[NAPAKA] - Vnešena vrednost ' + varia + '" ni številka', IntToStr(c) + ';' + IntToStr(r));
                    valInteger := 0;
                  end;
                end
                else valInteger := 0;

                if (valInteger = 0) and JePoljeObvezno(polje) then
                begin
                  LogirajNapako(oznakaCell, '[NAPAKA] - podatek ' + polje + ' je obvezen', IntToStr(c) + ';' + IntToStr(r));
                end;

                // Kontrola obrata
                if polje = 'OBRAT_ID' then
                begin
                  if valInteger > 0 then
                  begin
                    sqlWork.Close;
                    sqlWork.SQL.Text := 'SELECT STR_MESTO_ID FROM STR_MESTO WHERE STR_MESTO_ID = ' + IntToStr(valInteger);
                    sqlWork.Active := True;
                    if sqlWork.RecordCount = 0
                      then LogirajNapako(oznakaCell, '[NAPAKA] Vnešen obrat ' + IntToStr(valInteger) + ' ne obstaja', IntToStr(c) + ';' + IntToStr(r));
                    sqlWork.Close;
                  end;
                end;

                // Kontrola tip prostora
                if polje = 'TIP_PROSTORA_ID' then
                begin
                  if valInteger > 0 then
                  begin
                    sqlWork.Close;
                    sqlWork.SQL.Clear;
                    if MSSQL
                      then sqlWork.SQL.Text := 'SELECT TOP 1 TIP_PROSTOR_ID FROM PROSTOR WHERE TIP_PROSTOR_ID = ' + IntToStr(valInteger)
                      else sqlWork.SQL.Text := 'SELECT TIP_PROSTOR_ID FROM PROSTOR WHERE TIP_PROSTOR_ID = ' + IntToStr(valInteger) + ' AND ROWNUM = 1';
                    sqlWork.Active := True;
                    if sqlWork.RecordCount = 0
                      then LogirajNapako(oznakaCell, '[NAPAKA] - Vnešen tip prostora ' + IntToStr(valInteger) + ' ne obstaja', IntToStr(c) + ';' + IntToStr(r));
                    sqlWork.Close;
                  end;
                end;

                // Kontrola drzava_id
                if polje = 'DRZAVA_ID' then
                begin
                  if valInteger > 0 then
                  begin
                    sqlWork.Close;
                    sqlWork.SQL.Text := 'SELECT DRZAVA_ID, NAZIV FROM DRZAVA WHERE DRZAVA_ID = ' + IntToStr(valInteger);
                    sqlWork.Active := True;
                    if sqlWork.RecordCount = 0
                      then LogirajNapako(oznakaCell, '[NAPAKA] - Vnešena država ID ' + IntToStr(valInteger) + ' ne obstaja', IntToStr(c) + ';' + IntToStr(r));
                    sqlWork.Close;
                  end;
                end;

                // RTTI poišèe objekt in mu priredi vrednost
                for prop in rt.GetProperties() do
                begin
                  if prop.Name = polje then
                  begin
                    value := valInteger;
                    prop.SetValue(DataVrstica, value);
                    Break;
                  end;
                end;
              end
              else if memUvoz.Fields[f].DataType = ftDate then
              begin
                if varia <> Null then
                begin
                  try
                    valDate := varia
                  except
                    // Napaka pri konverziji datum
                    LogirajNapako(oznakaCell, '[NAPAKA] - Vnešena vrednost ' + varia + ' ni datum', IntToStr(c) + ';' + IntToStr(r));
//                    valDate := Null;
                    valDate := NullDate;
                  end;
                end
                  else valDate := NullDate; //valDate := Null;

                if (valDate = NullDate) and JePoljeObvezno(polje) then
                begin
                  LogirajNapako(oznakaCell, '[NAPAKA] - podatek ' + polje + ' je obvezen', IntToStr(c) + ';' + IntToStr(r));
                end;

                // Opozorila na datumu
                if valDate <> NullDate then
                begin
                  if polje <> 'DAT_ROJSTVA' then
                  begin
                    if valDate < Date then
                    begin
                      LogirajNapako(oznakaCell, '[NAPAKA] - Vnešen datum ' + DateToStr(valDate)  + ' je v preteklost', IntToStr(c) + ';' + IntToStr(r));
                    end;
                    if valDate > Date then
                    begin
                      if valDate > (Date + 1095) then
                        LogirajNapako(oznakaCell, '[NAPAKA] - Vnešen datum ' + DateToStr(valDate)  + ' je veè kot tri leta v prihodnost', IntToStr(c) + ';' + IntToStr(r))
                      else if valDate > (Date + 365) then
                        LogirajNapako(oznakaCell, '[OPOZORILO] - Vnešen datum ' + DateToStr(valDate)  + ' je eno leto v prihodnost', IntToStr(c) + ';' + IntToStr(r));
                    end;
                  end;

                  // Kontrola èe so datumi bivanja v okviru pogodbenih datumov
                  if polje = 'BIVA_DO' then
                  begin
                    if (pPogodbaID > 0) and (valDate > pPogodbaVeljaDo)
                      then LogirajNapako(oznakaCell, '[NAPAKA] - Datum bivanja Do je veèji od datuma pogodbe Do', IntToStr(c) + ';' + IntToStr(r));
                  end;
                  if polje = 'BIVA_OD' then
                  begin
                    if (pPogodbaID > 0) and (valDate < pPogodbaVeljaOd)
                      then LogirajNapako(oznakaCell, '[NAPAKA] - Datum bivanja Od je manjši od datuma pogodbe Od', IntToStr(c) + ';' + IntToStr(r));
                  end;
                end;
//                 else
//                begin
//                  // Oznaèi za napako datume, ki ne smejo biti prazni
//                  if (polje = 'BIVA_DO') and (JePoljeObvezno(polje)) then LogirajNapako(oznakaCell, '[NAPAKA] - Datum bivanja Do ne sme biti prazen', IntToStr(c) + ';' + IntToStr(r));
//                  if (polje = 'BIVA_OD') and (JePoljeObvezno(polje)) then LogirajNapako(oznakaCell, '[NAPAKA] - Datum bivanja Od ne sme biti prazen', IntToStr(c) + ';' + IntToStr(r));
//                end;

                // RTTI poišèe objekt in mu priredi vrednost
                for prop in rt.GetProperties() do
                begin
                  if prop.Name = polje then
                  begin
                    value := valDate;
                    prop.SetValue(DataVrstica, value);
                    Break;
                  end;
                end;
              end
              else if memUvoz.Fields[f].DataType = ftFloat then
              begin
                if varia <> Null then
                begin
                  try
                    valFloat := varia
                  except
                    // Napaka pri konverziji datum
                    LogirajNapako(oznakaCell, '[NAPAKA] - Vnešena vrednost ' + varia + ' ni decimalno število', IntToStr(c) + ';' + IntToStr(r));
                    valFloat := 0;
                  end;
                end
                  else valFloat := 0;

                if (valFloat = 0) and JePoljeObvezno(polje) then
                begin
                  LogirajNapako(oznakaCell, '[NAPAKA] - podatek ' + polje + ' je obvezen', IntToStr(c) + ';' + IntToStr(r));
                end;

                // RTTI poišèe objekt in mu priredi vrednost
                for prop in rt.GetProperties() do
                begin
                  if prop.Name = polje then
                  begin
                    value := valFloat;
                    prop.SetValue(DataVrstica, value);
                    Break;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
      // Dodamo zapis v bazo
      if (Assigned(DataVrstica) and (skipRow = False)) then
      begin
        // Dodamo dobljene storitve v Objekt
//        DataVrstica.fSTORITVE := storitevList;

        // Ko so zbrani vsi podatki naredi kontrolo podatkov

        // Kombinacijo Obrat - Tip prostor
        if (DataVrstica.fOBRAT_ID > 0) then
        begin
          sqlWork.Close;
          if MSSQL
            then sqlWork.SQL.Text := 'SELECT TOP 1 TIP_PROSTOR_ID FROM PROSTOR WHERE TIP_PROSTOR_ID = ' + IntToStr(DataVrstica.fTIP_PROSTOR_ID) + ' AND OBRAT_ID = ' +  IntToStr(DataVrstica.fOBRAT_ID)
            else sqlWork.SQL.Text := 'SELECT TIP_PROSTOR_ID FROM PROSTOR WHERE TIP_PROSTOR_ID = ' + IntToStr(DataVrstica.fTIP_PROSTOR_ID) + ' AND ROWNUM = 1 AND OBRAT_ID = ' +  IntToStr(DataVrstica.fOBRAT_ID);
          sqlWork.Active := True;
          if sqlWork.RecordCount = 0
            then LogirajNapako('Vrstica ' + IntToStr(r + 1), '[NAPAKA] - Kombinacija obrata ' + IntToStr(DataVrstica.fOBRAT_ID) + ' in tipa prostora ' + IntToStr(DataVrstica.fTIP_PROSTOR_ID) + ' ne obstaja', IntToStr(r));
          sqlWork.Close;
        end;

        memUvoz.append;
        memUvozVRSTICA.AsInteger := (r + 1);
        memUvozPRIIMEK.AsString := DataVrstica.fPRIIMEK;
        memUvozIME.AsString := DataVrstica.fIME;
        memUvozSPOL.AsString := DataVrstica.fSPOL;
        memUvozDAT_ROJSTVA.AsDateTime := DataVrstica.fDAT_ROJSTVA;
        memUvozDRZAVA_ID.AsInteger := DataVrstica.fDRZAVA_ID;
//        memUvozDRZAVA_NAZIV.AsString := DataVrstica.fDRZAVA_NAZIV;
        memUvozTIP_OS_DOK.AsString := DataVrstica.fTIP_OS_DOK;
        memUvozID_OS_DOK.AsString := DataVrstica.fID_OS_DOK;
        memUvozOBRAT_ID.AsInteger := DataVrstica.fOBRAT_ID;
        memUvozTIP_PROSTOR_ID.AsInteger := DataVrstica.fTIP_PROSTOR_ID;
        memUvozBIVA_OD.AsDateTime := DataVrstica.fBIVA_OD;
        memUvozBIVA_DO.AsDateTime := DataVrstica.fBIVA_DO;
        memUvozPLACNIK_ID.AsInteger := DataVrstica.fPLACNIK_ID;
        memUvozEMAIL.AsString := DataVrstica.fEMAIL;
        memUvozTELEFON.AsString := DataVrstica.fTELEFON;
        memUvozULICA.AsString := DataVrstica.fULICA;
        memUvozPOSTA_ID.AsString := DataVrstica.fPOSTA_ID;
        memUvozKRAJ.AsString := DataVrstica.fKRAJ;

        // Dodajmo še storitve
//        if Assigned(DataVrstica.fSTORITVE) and (DataVrstica.fSTORITVE.Count > 0) then
//        begin
//          imaOsnStoritev := False;
//          for i := 0 to DataVrstica.fSTORITVE.Count - 1 do
//          begin
//            memUvoz.FieldByName(DataVrstica.fSTORITVE[i].POLJE_NAZIV).AsString := DataVrstica.fSTORITVE[i].STORITEV_VNOS;
//
//            if (imaOsnStoritev = False) and (DataVrstica.fSTORITVE[i].STORITEV_TIP = 0) then imaOsnStoritev := True;
//
//            // Naredimo kontrolo, èe OSNOVNA storitev obstaja v ceniku in ustreza
//            // TODO: test kaj èe je null
//            bivaDni := DaysBetween(DataVrstica.fBIVA_DO, DataVrstica.fBIVA_OD);
//            sqlOsnovnaStoritev.Close;
//            if (DataVrstica.fSTORITVE[i].STORITEV_VNOS = 'RE')
//              then postrezbaStr := '--'
//              else postrezbaStr := DataVrstica.fSTORITVE[i].STORITEV_VNOS;
//            tempSQL := sqlOsnovnaStoritev_osnovaSQL;
//            tempSQL := Replace(tempSQL, 'POSTREZBA_replace', QuotedStr(postrezbaStr), False);
//            sqlOsnovnaStoritev.SQL.Text := tempSQL;
//            sqlOsnovnaStoritev.ParamByName('DATUMOD').AsDateTime := DataVrstica.fBIVA_OD;
//            sqlOsnovnaStoritev.ParamByName('STNOCITEV').AsInteger := bivaDni;
//            sqlOsnovnaStoritev.ParamByName('POGODBA_ID').AsInteger := pPogodbaID;
//            sqlOsnovnaStoritev.ParamByName('OBRAT_ID').AsInteger := DataVrstica.fOBRAT_ID;
////            sqlOsnovnaStoritev.ParamByName('TIP_STORITVE').AsString := DataVrstica.fSTORITVE[i].STORITEV_VNOS;
//            sqlOsnovnaStoritev.ParamByName('TIP_PROSTOR_ID').AsInteger := DataVrstica.fTIP_PROSTORA_ID;
//            sqlOsnovnaStoritev.Active := True;
//            if (sqlOsnovnaStoritev.RecordCount = 0)
//              then LogirajNapako('Vrstica ' + IntToStr(r + 1), '[NAPAKA] - Storitev:' + DataVrstica.fSTORITVE[i].STORITEV_VNOS + ', Obrat:' + IntToStr(DataVrstica.fOBRAT_ID) + ', Tip prostor:' + IntToStr(DataVrstica.fTIP_PROSTORA_ID) + ', Datum od:' + DateToStr(DataVrstica.fBIVA_OD) + '+' + IntToStr(bivaDni) + 'dni ne obstaja', IntToStr(r));
//          end;
//          if imaOsnStoritev = False
//            then LogirajNapako('Vrstica ' + IntToStr(r + 1), '[NAPAKA] - Nima definirane osnovne storitve', IntToStr(r));

//        end else
//        begin
//          // Nima vnešenih storitev
//          LogirajNapako('Vrstica ' + IntToStr(r + 1), '[NAPAKA] - Vrstica nima definirane nobene storitve', IntToStr(r));
//        end;
        memUvoz.Post;
        DataVrstica := nil;
      end;
    end;

    // Pripravimo podatek o rezervaciji in doloèilu
//    koda := '';
//    rez := 0;
//    dol := 0;
//    memUvoz.SortedField := 'REFERENCA_REZERVACIJA;VRSTICA';
    memUvoz.First;
//    while not memUvoz.Eof do
//    begin
//      if koda = '' then // Prva vrstica
//      begin
//        koda := memUvozREFERENCA_REZERVACIJA.AsString;
//        rez := 1
//      end;
//      if (koda = memUvozREFERENCA_REZERVACIJA.AsString) then // Dodamo doloèilo, rezervacija ostane
//      begin
//        Inc(dol);
//        memUvoz.Edit;
//        memUvozREZERVACIJA_ID.AsInteger :=  rez;
//        memUvozDOLOCILO_ID.AsInteger := dol;
//        memUvoz.Post;
//      end else
//      begin
//        koda := memUvozREFERENCA_REZERVACIJA.AsString;
//        Inc(rez);
//        dol := 1;
//        memUvoz.Edit;
//        memUvozREZERVACIJA_ID.AsInteger :=  rez;
//        memUvozDOLOCILO_ID.AsInteger := dol;
//        memUvoz.Post;
//      end;
//      memUvoz.Next;
//    end;
    // Nastavim sort na vrstico, da lažje urejajo spremembe
    memUvoz.SortedField := 'VRSTICA';

  finally
    ctx.Free();
    FreeAndNil(DataVrstica);
    memPolja.EnableControls;
    memUvoz.EnableControls;
    lvErrors.Columns[0].Width := LVSCW_AUTOSIZE;
    PrikaziLog(chkOnlyErrors.Checked);
    EnablDisableButton_UvozGostov;
  end;

end;

procedure TfrmUvozGosti.EnablDisableButton_UvozGostov;
var
  i: Integer;
  fnd: Boolean;
begin
  // enable gumba za uvoz - samo èe ni napak, lahko so opozorila
  btUvozGostov.Enabled := True;
  fnd := False;
//  if memUvoz.RecordCount > 0 then
//  begin
//    for i := 0 to lvErrors.Items.Count - 1 do
//    begin
//      if lvErrors.Items[i].SubItems[0].Contains('[NAPAKA]') then
//      begin
//        fnd := True;
//        Break;
//      end;
//    end;
  if LogsList.Count > 0 then
  begin
    for i := 0 to LogsList.Count - 1 do
    begin
      if LogsList[i].JeNapaka then
      begin
        fnd := True;
        Break;
      end;
    end;
    btUvozGostov.Enabled := not fnd;
  end;
end;

procedure TfrmUvozGosti.LogirajNapako(pCelica, pText, pPoz: string);
var Itm: TListItem;
  log: TLog;
begin
  log := TLog.Create;
  log.Celica := pCelica;
  log.Text := pText;
  log.Poz := pPoz;
  if pText.Contains('[NAPAKA]')
    then log.JeNapaka := True
    else log.JeNapaka := False;
  LogsList.Add(log);

//  Itm := lvErrors.Items.Add;
//  Itm.Caption := pCelica;
//  Itm.SubItems.Add(pText);
//  Itm.SubItems.Add(pPoz);
end;

procedure TfrmUvozGosti.PocistiLog();
begin
  LogsList.Clear;
  lvErrors.Clear;
end;

procedure TfrmUvozGosti.PrikaziLog(pSamoNapake: boolean);
var
  s: Integer;
  Itm: TListItem;
begin
  lvErrors.Items.BeginUpdate;
  lvErrors.Clear;
  for s := 0 to LogsList.Count - 1 do
  begin
    if pSamoNapake then
    begin
      if LogsList[s].JeNapaka = False then Continue;
    end;

    Itm := TListItem.Create(lvErrors.Items);
    with lvErrors.Items.Add do
    begin
      Caption := LogsList[s].Celica;
      SubItems.Add(LogsList[s].Text);
      SubItems.Add(LogsList[s].Poz);
    end;
  end;
  lvErrors.Items.EndUpdate;
end;

procedure TfrmUvozGosti.lvErrorsCustomDrawItem(Sender: TCustomListView; Item: TListItem; State: TCustomDrawState; var DefaultDraw: Boolean);
begin
  if (lvErrors.Items[Item.Index].SubItems.Count > 0) then
  begin
    if lvErrors.Items[Item.Index].SubItems[0].Contains('[NAPAKA]') then
    begin
      if Item.Selected
        then lvErrors.Canvas.Brush.Color :=  $00C8C8FF
        else lvErrors.Canvas.Brush.Color :=  $00C8C8FF;
      if cdsHot in State then
      begin
        lvErrors.Canvas.Brush.Color :=  $00C8C8FF;
      end;
    end else lvErrors.Canvas.Brush.Color :=  clWhite;
  end;
end;

procedure TfrmUvozGosti.lvErrorsCustomDrawSubItem(Sender: TCustomListView; Item: TListItem; SubItem: Integer; State: TCustomDrawState;
  var DefaultDraw: Boolean);
begin
//  if (lvErrors.Items[Item.Index].SubItems.Count > 0) then
//  begin
//    if lvErrors.Items[Item.Index].SubItems[0].Contains('[NAPAKA]') then
//    begin
//
//      if Item.Selected
//        then lvErrors.Canvas.Brush.Color :=  $00C8C8FF
//        else lvErrors.Canvas.Brush.Color :=  $00C8C8FF;
//      if cdsHot in State then
//      begin
//        lvErrors.Canvas.Brush.Color :=  $00C8C8FF;
//      end;
//    end else lvErrors.Canvas.Brush.Color :=  clWhite;
//  end;
end;

procedure TfrmUvozGosti.lvErrorsDblClick(Sender: TObject);
var
  cel, temp: string;
  row, col: Integer;
  List: TStrings;
begin
  if Assigned(lvErrors.Selected) then
  begin
    cel := lvErrors.Selected.Caption;
    if cel <> '' then
    begin
      if cel.StartsWith('Vrstica ') then
      begin
        try
          row := StrToInt(lvErrors.Selected.SubItems[1]);
//          grid.ActiveSheetAsTable.Selection.FocusedCell := grid.ActiveSheetAsTable.CreateCell('3:3');
          grid.ActiveSheetAsTable.Selection.SelectRows(row,row, []);
          grid.ActiveSheetAsTable.MakeFocusedCellVisible;
        except
        end;
      end else
      begin
        temp := lvErrors.Selected.SubItems[1];
        if temp <> '' then
        begin
          List := TStringList.Create;
          ExtractStrings([';'], [' '], PChar(temp), List);
          if List.Count = 2 then
          begin
            try
              col := StrToInt(List[0]);
              row := StrToInt(List[1]);
              grid.ActiveSheetAsTable.Selection.FocusedColumn := col;
              grid.ActiveSheetAsTable.Selection.FocusedRow := row;
              grid.ActiveSheetAsTable.MakeFocusedCellVisible;
            except
            end;
          end;
        end;
//        grid.ActiveSheetAsTable.Selection.fo
      end;
    end;
  end;
end;

procedure TfrmUvozGosti.btOsveziClick(Sender: TObject);
begin
  if FileExists(filename.Text) then
  begin
    btnFileImport.Click;
//    btnPoveziPodatke.Click;
    btnUvozPodatkov.Click;
  end;
end;

procedure TfrmUvozGosti.chkOnlyErrorsPropertiesEditValueChanged(Sender: TObject);
begin
  PrikaziLog(chkOnlyErrors.Checked);
end;

procedure TfrmUvozGosti.chkPrvaJeNaslovnaPropertiesEditValueChanged(Sender: TObject);
var
  i: Integer;
  oznaka, vrednost:string;
  excelPolje:TExcelPolja;
  ExcelPoljaList: TObjectList<TExcelPolja>;
  err: dxSpreadSheetTypes.TdxSpreadSheetFormulaErrorCode;
  varia: Variant;
  Item: TcxImageComboBoxItem;
  Items: TcxImageComboBoxItems;
begin
  // Naredimo listo polj v Excelu
  ExcelPoljaList := TObjectList<TExcelPolja>.Create;
  for i := 0 to grid.ActiveSheetAsTable.Columns.Count - 1 do
  begin
    oznaka := grid.ActiveSheetAsTable.Columns[i].DisplayText;
    vrednost := '';
    if chkPrvaJeNaslovna.Checked then
    begin
      grid.ActiveSheetAsTable.GetCellValue(0, i, varia, err);
      if varia <> Null then
      begin
        vrednost := varia;
      end;
    end;
    excelPolje := TExcelPolja.Create;
    excelPolje.COLUMN_NUM := i + 1;
    excelPolje.COLUMN_OZNAKA := oznaka;
    excelPolje.COLUMN_PRVA_VRSTICA_DESC := vrednost;
    ExcelPoljaList.Add(excelPolje);
  end;

  // Napolnimo Combo z polji v Excelu v gridu
  try
//    grd_stolpci_tvXLS_STOLPEC.RepositoryItem := nil;
    Items := editReposCmbExcelPolja.Properties.Items;
    Items.BeginUpdate;
    Items.Clear;
    Item := Items.Add as TcxImageComboBoxItem;
    Item.Value := 0;
    Item.Description := '';
    for i := 0 to ExcelPoljaList.Count - 1 do
    begin
        Item := Items.Add as TcxImageComboBoxItem;
        Item.Value := ExcelPoljaList[i].COLUMN_NUM;
        if (chkPrvaJeNaslovna.Checked)
          then Item.Description := ExcelPoljaList[i].COLUMN_OZNAKA + '-' + ExcelPoljaList[i].COLUMN_PRVA_VRSTICA_DESC
          else Item.Description := ExcelPoljaList[i].COLUMN_OZNAKA;
    end;
  finally
    Items.EndUpdate;
//    grd_stolpci_tvXLS_STOLPEC.RepositoryItem := editReposCmbExcelPolja;
  end;
end;

procedure TfrmUvozGosti.btnPoveziPodatkeClick(Sender: TObject);
var
  i, j, iValue, iCode: Integer;
  varia: Variant;
  oznaka, vrednost, polje, excelPolje_desc: string;
  err: dxSpreadSheetTypes.TdxSpreadSheetFormulaErrorCode;
//  Items: TcxImageComboBoxItems;
  Item: TcxImageComboBoxItem;
  Items: TcxImageComboBoxItems;
  excelPolje:TExcelPolja;
  ExcelPoljaList: TObjectList<TExcelPolja>;
begin
  memPolja.Close;
  memPolja.Active := True;

  for i := 0 to PodatkiPoljaList.Count - 1 do
  begin
    if ((pTipUvoza = 0) and (PodatkiPoljaList[i].Tip0_vidnost)) or
       ((pTipUvoza = 1) and (PodatkiPoljaList[i].Tip1_vidnost)) then
    begin
      memPolja.Append;
      if (pTipUvoza = 0) then memPoljaOBVEZNO.AsBoolean := PodatkiPoljaList[i].Tip0_obvezno
      else if (pTipUvoza = 1) then memPoljaOBVEZNO.AsBoolean := PodatkiPoljaList[i].Tip1_obvezno;
      memPoljaPOLJE.AsString := PodatkiPoljaList[i].Naziv;
      memPoljaXLS_STOLPEC.AsString := '';
      memPoljaXLS_STOLPEC_NAZIV.AsString := '';
      memPoljaXLS_STOLPEC_ST.AsInteger := 0;
      memPolja.Post;
    end;
  end;

  // Naredimo listo polj v Excelu
  ExcelPoljaList := TObjectList<TExcelPolja>.Create;
  for i := 0 to grid.ActiveSheetAsTable.Columns.Count - 1 do
  begin
    oznaka := grid.ActiveSheetAsTable.Columns[i].DisplayText;
    vrednost := '';
    if chkPrvaJeNaslovna.Checked then
    begin
      grid.ActiveSheetAsTable.GetCellValue(0, i, varia, err);
      if varia <> Null then
      begin
        vrednost := varia;
      end;
    end;
    excelPolje := TExcelPolja.Create;
    excelPolje.COLUMN_NUM := i + 1;
    excelPolje.COLUMN_OZNAKA := oznaka;
    excelPolje.COLUMN_PRVA_VRSTICA_DESC := vrednost;
    ExcelPoljaList.Add(excelPolje);
  end;

  // Napolnimo Combo z polji v Excelu v gridu
  try
//    grd_stolpci_tvXLS_STOLPEC.RepositoryItem := nil;
    Items := editReposCmbExcelPolja.Properties.Items;
    Items.BeginUpdate;
    Items.Clear;
    Item := Items.Add as TcxImageComboBoxItem;
    Item.Value := 0;
    Item.Description := '';
    for i := 0 to ExcelPoljaList.Count - 1 do
    begin
        Item := Items.Add as TcxImageComboBoxItem;
        Item.Value := ExcelPoljaList[i].COLUMN_NUM;
        if (chkPrvaJeNaslovna.Checked)
          then Item.Description := ExcelPoljaList[i].COLUMN_OZNAKA + '-' + ExcelPoljaList[i].COLUMN_PRVA_VRSTICA_DESC
          else Item.Description := ExcelPoljaList[i].COLUMN_OZNAKA;
    end;
  finally
    Items.EndUpdate;
//    grd_stolpci_tvXLS_STOLPEC.RepositoryItem := editReposCmbExcelPolja;
  end;

  //Poskusi zmapirat polja èe imamo naslovno vrstico
  if (chkPrvaJeNaslovna.Checked) then
  begin
    memPolja.First;
    while not memPolja.Eof do
    begin

      for i := 0 to ExcelPoljaList.Count - 1 do
      begin
        excelPolje_desc := OcistiXlsPolje(ExcelPoljaList[i].COLUMN_PRVA_VRSTICA_DESC);
        if excelPolje_desc = memPoljaPOLJE.AsString then
        begin
          memPolja.Edit;
          memPoljaXLS_STOLPEC_ST.AsInteger := ExcelPoljaList[i].COLUMN_NUM;
          memPoljaXLS_STOLPEC.AsString := ExcelPoljaList[i].COLUMN_OZNAKA;
          memPoljaXLS_STOLPEC_NAZIV.AsString := ExcelPoljaList[i].COLUMN_PRVA_VRSTICA_DESC;
          memPolja.Post;
          Break;
        end
        else if (memPoljaPOLJE.AsString = 'STORITEV_BIVANJA') and (excelPolje_desc = 'STORITEV_ID1') then  // and (excelPolje_desc.StartsWith('STORITEV_ID') or excelPolje_desc.StartsWith('STORITEV_ID1')) then
        begin
          memPolja.Edit;
          memPoljaXLS_STOLPEC_ST.AsInteger := ExcelPoljaList[i].COLUMN_NUM;
          memPoljaXLS_STOLPEC.AsString := ExcelPoljaList[i].COLUMN_OZNAKA;
          memPoljaXLS_STOLPEC_NAZIV.AsString := ExcelPoljaList[i].COLUMN_PRVA_VRSTICA_DESC;
          memPolja.Post
        end
        else if (memPoljaPOLJE.AsString = 'BIVA_OD') and (excelPolje_desc = 'OD') then
        begin
          memPolja.Edit;
          memPoljaXLS_STOLPEC_ST.AsInteger := ExcelPoljaList[i].COLUMN_NUM;
          memPoljaXLS_STOLPEC.AsString := ExcelPoljaList[i].COLUMN_OZNAKA;
          memPoljaXLS_STOLPEC_NAZIV.AsString := ExcelPoljaList[i].COLUMN_PRVA_VRSTICA_DESC;
          memPolja.Post;
          Break;
        end
        else if (memPoljaPOLJE.AsString = 'BIVA_DO') and (excelPolje_desc = 'DO')  then
        begin
          memPolja.Edit;
          memPoljaXLS_STOLPEC_ST.AsInteger := ExcelPoljaList[i].COLUMN_NUM;
          memPoljaXLS_STOLPEC.AsString := ExcelPoljaList[i].COLUMN_OZNAKA;
          memPoljaXLS_STOLPEC_NAZIV.AsString := ExcelPoljaList[i].COLUMN_PRVA_VRSTICA_DESC;
          memPolja.Post;
          Break;
        end;
      end;
      memPolja.Next;
    end;
  end;
  grd_seriali_tv.ClearItems;
  grd_seriali_tv.DataController.CreateAllItems();

  PripraviPoljaPodatkov;

end;

function TfrmUvozGosti.OcistiXlsPolje(pPolje: string): string;
var
  tempStr, tempStr1: string;
  i, p: Cardinal;
const
  InvalidChars : SET OF CHAR = [',','.','/','!','@','#','$','^','&','*','''','"',';','(',')',':','|','[',']'];
  OldChars = 'ŠÐÈÆŽšðèæž';
  NewChars = 'SDCCZSDCCZ';
begin
  // Oèistimo napaènih znakov
  tempStr := '';
  for i := 1 to Length(pPolje) do
    if not (pPolje[i] in InvalidChars) then tempStr := tempStr + pPolje[i];

  tempStr := Trim(UpperCase(tempStr));

  tempStr1 := '';
  // Zamenjamo šumnike
  for i := 1 to Length(tempStr) do
  begin
    p := Pos(tempStr[i], OldChars);
    if (p > 0)
      then tempStr1 := tempStr1 + NewChars[p]
      else tempStr1 := tempStr1 + tempStr[i];
  end;

  // Zamenjamo presledke z _
  tempStr1 := StringReplace(tempStr1, '  ', ' ', [rfReplaceAll]);
  tempStr1 := StringReplace(tempStr1, '  ', ' ', [rfReplaceAll]);
  tempStr1 := StringReplace(tempStr1, '  ', ' ', [rfReplaceAll]);
  tempStr1 := StringReplace(tempStr1, '  ', ' ', [rfReplaceAll]);
  tempStr1 := StringReplace(tempStr1, '  ', ' ', [rfReplaceAll]);
  tempStr1 := StringReplace(tempStr1, ' ', '_', [rfReplaceAll]);
  tempStr1 := StringReplace(tempStr1, ':', '', [rfReplaceAll]);
  tempStr1 := StringReplace(tempStr1, '%', 'PROCENT', [rfReplaceAll]);
  Result := tempStr1;
end;

//function TfrmUvozSerialov.PobrisiPresledke(pText: string): string;
//var
//  tempStr, tempStr1: string;
//  i, p: Cardinal;
//const
//  InvalidChars : SET OF CHAR = [',','.','/','!','@','#','$','^','&','*','''','"',';','(',')',':','|','[',']'];
//  OldChars = 'ŠÐÈÆŽšðèæž';
//  NewChars = 'SDCCZSDCCZ';
//begin
//  // Oèistimo napaènih znakov
//  tempStr := '';
//  for i := 1 to Length(pPolje) do
//    if not (pPolje[i] in InvalidChars) then tempStr := tempStr + pPolje[i];
//
//  tempStr := Trim(UpperCase(tempStr));
//
//  tempStr1 := '';
//  p := Pos(' ', OldChars);
//  for i := 1 to Length(tempStr) do
//  begin
//    p := Pos(tempStr[i], OldChars);
//    if (p > 0)
//      then tempStr1 := tempStr1 + NewChars[p]
//      else tempStr1 := tempStr1 + tempStr[i];
//  end;
//
//  // Zamenjamo presledke z _
//  tempStr1 := StringReplace(tempStr1, '  ', ' ', [rfReplaceAll]);
//  tempStr1 := StringReplace(tempStr1, '  ', ' ', [rfReplaceAll]);
//  tempStr1 := StringReplace(tempStr1, '  ', ' ', [rfReplaceAll]);
//  tempStr1 := StringReplace(tempStr1, '  ', ' ', [rfReplaceAll]);
//  tempStr1 := StringReplace(tempStr1, '  ', ' ', [rfReplaceAll]);
//  tempStr1 := StringReplace(tempStr1, ' ', '_', [rfReplaceAll]);
//  tempStr1 := StringReplace(tempStr1, ':', '', [rfReplaceAll]);
//  tempStr1 := StringReplace(tempStr1, '%', 'PROCENT', [rfReplaceAll]);
//  Result := tempStr1;
//end;

procedure TfrmUvozGosti.filenamePropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
//  filename.Text := PotDoCenikov;
//  open.InitialDir := PotDoCenikov;
  openFile.Execute;
end;

procedure TfrmUvozGosti.FormCreate(Sender: TObject);
var
  i: Integer;
  podatkiPOlje: TPodatkiPolja;
begin

  PodatkiPoljaList := TObjectList<TPodatkiPolja>.Create;
  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'PRIIMEK';
  podatkiPolje.Tip0_vidnost := True;
  podatkiPolje.Tip0_obvezno := True;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := True;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'IME';
  podatkiPolje.Tip0_vidnost := True;
  podatkiPolje.Tip0_obvezno := True;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := True;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'SPOL';
  podatkiPolje.Tip0_vidnost := True;
  podatkiPolje.Tip0_obvezno := True;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := False;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'DAT_ROJSTVA';
  podatkiPolje.Tip0_vidnost := True;
  podatkiPolje.Tip0_obvezno := True;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := False;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'DRZAVA_ID';
  podatkiPolje.Tip0_vidnost := True;
  podatkiPolje.Tip0_obvezno := True;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := False;
  PodatkiPoljaList.Add(podatkiPolje);

//  podatkiPolje := TPodatkiPolja.Create;
//  podatkiPolje.Naziv := 'DRZAVA_NAZIV';
//  podatkiPolje.Tip0_vidnost := True;
//  podatkiPolje.Tip0_obvezno := True;
//  podatkiPolje.Tip1_vidnost := True;
//  podatkiPolje.Tip1_obvezno := False;
//  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'TIP_OS_DOK';
  podatkiPolje.Tip0_vidnost := True;
  podatkiPolje.Tip0_obvezno := True;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := False;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'ID_OS_DOK';
  podatkiPolje.Tip0_vidnost := True;
  podatkiPolje.Tip0_obvezno := True;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := False;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'OBRAT_ID';
  podatkiPolje.Tip0_vidnost := False;
  podatkiPolje.Tip0_obvezno := False;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := True;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'TIP_PROSTOR_ID';
  podatkiPolje.Tip0_vidnost := False;
  podatkiPolje.Tip0_obvezno := False;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := True;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'BIVA_OD';
  podatkiPolje.Tip0_vidnost := False;
  podatkiPolje.Tip0_obvezno := False;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := True;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'BIVA_DO';
  podatkiPolje.Tip0_vidnost := False;
  podatkiPolje.Tip0_obvezno := False;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := True;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'PLACNIK_ID';
  podatkiPolje.Tip0_vidnost := False;
  podatkiPolje.Tip0_obvezno := False;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := True;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'EMAIL';
  podatkiPolje.Tip0_vidnost := False;
  podatkiPolje.Tip0_obvezno := False;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := False;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'TELEFON';
  podatkiPolje.Tip0_vidnost := False;
  podatkiPolje.Tip0_obvezno := False;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := False;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'ULICA';
  podatkiPolje.Tip0_vidnost := False;
  podatkiPolje.Tip0_obvezno := False;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := False;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'POSTNA_ST';
  podatkiPolje.Tip0_vidnost := False;
  podatkiPolje.Tip0_obvezno := False;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := False;
  PodatkiPoljaList.Add(podatkiPolje);

  podatkiPolje := TPodatkiPolja.Create;
  podatkiPolje.Naziv := 'KRAJ';
  podatkiPolje.Tip0_vidnost := False;
  podatkiPolje.Tip0_obvezno := False;
  podatkiPolje.Tip1_vidnost := True;
  podatkiPolje.Tip1_obvezno := False;
  PodatkiPoljaList.Add(podatkiPolje);


//  // Napolnimo Combo z polji v gridu
//  editReposCmbPolja.Properties.Items.Clear;
//  for i := 0 to SeznamPolj.Count -1 do
//  begin
//    editReposCmbPolja.Properties.Items.Add(SeznamPolj[i]);
//  end;

  LogsList := TObjectList<TLog>.Create;
  lvErrors.Clear;
  btOsvezi.Enabled :=  ((filename.Text <> '') and FileExists(filename.Text));

//  sqlOsnovnaStoritev_osnovaSQL := sqlOsnovnaStoritev.SQL.Text;
  ConnLocal.Connected := True;

//  sqlPopust.SQL.Clear;
//  sqlPopust.SQL.Text := 'SELECT 0 AS POPUST_ID, '' BREZ POPUSTA'' AS NAZIV ';
//  if not MsSQL then  sqlPopust.SQL.Append('FROM DUAL ');
//  sqlPopust.SQL.Append('UNION ALL SELECT P.POPUST_ID, P.NAZIV FROM POPUST P WHERE COALESCE(P.NEAKTIVNO, ''0'') <> ''1'' ORDER BY NAZIV');
//  sqlPopust.Active := True;
//  cmbPopust.SelectedItem := 0; // EditValue := 0;

//  ConnLocal.Connected := True;
//  sqlLocUvozRezervacije.Active := False;
//  sqlLocUvozDolocila.Active := False;
  // TEST TEST TEST
//  pPogodbaID := 770;
  // TEST TEST TEST
end;

procedure TfrmUvozGosti.FormDestroy(Sender: TObject);
begin
  sqlLocWork.Active := False;
  sqlLocUvozRezervacije.Active := False;
  sqlLocUvozDolocila.Active := False;
end;

procedure TfrmUvozGosti.FormResize(Sender: TObject);
begin
  Label3.Top := lvErrors.Top - 21;
  chkOnlyErrors.Top := lvErrors.Top - 21;
end;

procedure TfrmUvozGosti.FormShow(Sender: TObject);
var
  i: Integer;
begin
  // 0 = Uvoz gostov iz rezervacije za hitro prijavo, 1 = Rooming lista iz pogodbe
  // Èe je tip uvoza = 0 potem ne sme imeti pogodbe in obratno
  if pTipUvoza = 0 then pPogodbaID := 0;
  if pTipUvoza = 1 then pRezervacijaID := 0;

  if (pPogodbaID = 0) and (pRezervacijaID = 0) then
  begin
    ShowMessage('Pogodba ID in Rezervacija ID sta enaki 0! Napaka v implementaciji. Okno se bo zaprlo!');
    Self.Close;
    Exit;
  end;


    // Napolnimo Combo z polji v gridu
  editReposCmbPolja.Properties.Items.Clear;

//  for i := 0 to SeznamPolj.Count -1 do
//  begin
//    editReposCmbPolja.Properties.Items.Add(SeznamPolj[i]);
//  end;
  for i := 0 to PodatkiPoljaList.Count -1 do
  begin
    if (PodatkiPoljaList[i].Tip0_vidnost and (pTipUvoza = 0)) or
       (PodatkiPoljaList[i].Tip1_vidnost and (pTipUvoza = 1)) then

    editReposCmbPolja.Properties.Items.Add(PodatkiPoljaList[i].Naziv);
  end;

  btnPoveziPodatke.Click;
  PocistiLog;


  if pPogodbaID > 0 then
  begin
    sqlPogodba.Close;
    sqlPogodba.ParamByName('POGODBA_ID').AsInteger := pPogodbaID;
    sqlPogodba.Active := True;
    pPogodbaVeljaOd := sqlPogodba.FieldByName('DAT_VELJ_OD').AsDateTime;
    pPogodbaVeljaDo := sqlPogodba.FieldByName('DAT_VELJ_DO').AsDateTime;
  end;
//
//  if (sqlPogodba.Active) and (sqlPogodba.FieldByName('POG_PARTNER_ID').AsInteger > 0) then
//  begin
//    sqlPartner.Close;
//    sqlPartner.ParamByName('PARTNER_ID').AsInteger := sqlPogodba.FieldByName('POG_PARTNER_ID').AsInteger;
//    sqlPartner.Active := True;
//  end;
  EnablDisableButton_UvozGostov;
end;

procedure TfrmUvozGosti.grd_stolpci_tvEditValueChanged(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
var
 val: Integer;
 oznaka, excelStolpec: string;
 varia: Variant;
 err: dxSpreadSheetTypes.TdxSpreadSheetFormulaErrorCode;
begin
  if AItem.Name = 'grd_stolpci_tvXLS_STOLPEC' then
  begin
    val := Integer(grd_stolpci_tv.Controller.FocusedRecord.Values[grd_stolpci_tvXLS_STOLPEC.Index]);
    if val > 0
      then oznaka := grid.ActiveSheetAsTable.Columns[val - 1].DisplayText
      else oznaka := '';
    if chkPrvaJeNaslovna.Checked then
    begin
      grid.ActiveSheetAsTable.GetCellValue(0, val, varia, err);
      excelStolpec := varia;
    end else excelStolpec := '';
    memPolja.Edit;
    memPoljaXLS_STOLPEC_ST.AsInteger := val;
    memPoljaXLS_STOLPEC.AsString := oznaka;
    memPoljaXLS_STOLPEC_NAZIV.AsString := excelStolpec;
    memPolja.Post;
  end;
end;

procedure TfrmUvozGosti.openFileCanClose(Sender: TObject;
  var CanClose: Boolean);
begin
  filename.Text := openFile.filename;
  if FileExists(filename.Text) then btnFileImport.Click;
  btOsvezi.Enabled :=  ((filename.Text <> '') and FileExists(filename.Text));
  btnPoveziPodatke.Click;
//  cmbPopust.SelectedItem := 0;
end;


procedure TfrmUvozGosti.PripraviPoljaPodatkov;
var
  i: Integer;
  fld: string;
begin

  if memUvoz.Active then memUvoz.Close;

  // Skrije/prikaže polja    glede na to kateri uvoz je izbran
  for i := 0 to memUvoz.FieldCount - 1 do
  begin
    memUvoz.Fields[i].Visible := JePoljeVidno(memUvoz.Fields[i].FieldName);
  end;

  memUvoz.Active := True;

  grd_seriali_tv.ClearItems;
  grd_seriali_tv.DataController.CreateAllItems();

end;

function TfrmUvozGosti.GetPoljaPodatkovProps (pPolje: string) : TPodatkiPolja;
var i: Integer;
begin
  Result := nil;
  for i := 0 to PodatkiPoljaList.Count - 1 do
  begin
    if PodatkiPoljaList[i].Naziv = pPolje then
    begin
      Result := PodatkiPoljaList[i];
      Break;
    end;
  end;
end;

function TfrmUvozGosti.JePoljeObvezno (pPolje: string): Boolean;
var i: Integer;
begin
  Result := False;
  for i := 0 to PodatkiPoljaList.Count - 1 do
  begin
    if PodatkiPoljaList[i].Naziv = pPolje then
    begin
      if pTipUvoza = 0 then Result := PodatkiPoljaList[i].Tip0_obvezno
      else if pTipUvoza = 1 then Result := PodatkiPoljaList[i].Tip1_obvezno;
      Break;
    end;
  end;
end;

function TfrmUvozGosti.JePoljeVidno (pPolje: string): Boolean;
var i: Integer;
begin
  Result := False;
  for i := 0 to PodatkiPoljaList.Count - 1 do
  begin
    if PodatkiPoljaList[i].Naziv = pPolje then
    begin
      if pTipUvoza = 0 then Result := PodatkiPoljaList[i].Tip0_vidnost
      else if pTipUvoza = 1 then Result := PodatkiPoljaList[i].Tip1_vidnost;
      Break;
    end;
  end;
end;


end.
