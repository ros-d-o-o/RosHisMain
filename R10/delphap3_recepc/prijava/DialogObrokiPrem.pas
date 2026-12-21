unit DialogObrokiPrem;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Mask, DBCtrls, ExtCtrls, ComCtrls, Buttons, Grids, 
  Wwdbigrd, Wwdbgrid, Db, Wwdatsrc, wwdbedit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxDBLookupComboBox, cxContainer, cxGroupBox, cxRadioGroup, cxDBEdit, Generics.Collections, System.UITypes,
  cxDropDownEdit, cxSplitter, cxImageComboBox, cxLabel, cxColorComboBox, Vcl.Menus, dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteWrapper.Stat,
  FireDAC.VCLUI.Wait, FireDAC.Phys.SQLiteVDataSet, FireDAC.Stan.StorageXML, FireDAC.Stan.StorageBin, cxTextEdit, cxMaskEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBExtLookupComboBox;

type
  TDlgObrokiPrem = class(TForm)
    ScrollBox1: TScrollBox;
    lblGostInfo: TLabel;
    edGostInfo: TEdit;
    pnlButtons: TPanel;
    StatusBar: TStatusBar;
    lblStSobe: TLabel;
    edStSobe: TEdit;
    lblBivaOd: TLabel;
    edBivaOd: TEdit;
    lblBivaDo: TLabel;
    edBivaDo: TEdit;
    btnN_G: TBitBtn;
    btnN_S: TBitBtn;
    btnExit: TBitBtn;
    sqlObroki_old: TFDQuery;
    dsObroki: TwwDataSource;
    sqlObroki_oldDATUM: TDateTimeField;
    sqlObroki_oldKOLICINA_Z: TFloatField;
    sqlObroki_oldKOLICINA_K: TFloatField;
    sqlObroki_oldKOLICINA_V: TFloatField;
    sqlObroki_oldDIETA: TStringField;
    sqlObroki_oldFLAMBE: TStringField;
    sqlObroki_oldSTORITEV_ID_Z: TFloatField;
    sqlObroki_oldSTORITEV_ID_K: TFloatField;
    sqlObroki_oldSTORITEV_ID_V: TFloatField;
    sqlPrijave_v_skupini: TFDQuery;
    sqlStor_obr: TFDQuery;
    dsStor_obr: TwwDataSource;
    wwDBGrid1: TwwDBGrid;
    sqlStor_obrSTORITEV_ID: TFloatField;
    sqlStor_obrNAZIV: TStringField;
    sqlStor_obrDAT_ZAC: TDateTimeField;
    sqlStor_obrKOLICINA: TFloatField;
    sqlStor_obrCENA_SIT: TFloatField;
    sqlStor_obrCENA_VLT: TFloatField;
    sqlStor_obrVALUTA_ID: TFloatField;
    sqlStor_obrOZNAKA: TStringField;
    sqlStor_obrOSEBA_ID: TFloatField;
    sqlStor_obrCena: TFloatField;
    sqlStor_obrZnesek: TFloatField;
    sqlStor_obrOseba: TStringField;
    sqlStor_obrPlacilo: TStringField;
    sqlStor_obrDAT_PLACILO: TDateTimeField;
    sqlStor_obrRACUN_ID_PLACILO: TFloatField;
    sqlStor_obrRACUN_ZAP_PLACILO: TFloatField;
    sqlStor_obrOBRACUN: TStringField;
    sqlStor_obrOBLIKA: TStringField;
    sqlObroki_oldDIETA_ID: TFloatField;
    sqlStor_obrRECEPTOR_ID: TFloatField;
    sqlStor_obrObrat: TStringField;
    sqlPrijave_v_sobi: TFDQuery;
    sqlObroki_oldNazivDieta: TStringField;
    sqlObroki_oldOBRAT_ID: TFloatField;
    sqlObroki_oldPRIJAVA_ID: TFloatField;
    sqlObroki: TFDQuery;
    grdObroki: TcxGrid;
    grdObroki_tv: TcxGridDBTableView;
    grdObroki_lv: TcxGridLevel;
    grdObroki_tvDATUM: TcxGridDBColumn;
    grdObroki_tvZ: TcxGridDBColumn;
    grdObroki_tvK: TcxGridDBColumn;
    grdObroki_tvV: TcxGridDBColumn;
    grdObroki_tvDIETA_ID: TcxGridDBColumn;
    sqlDiete: TFDQuery;
    dsDiete: TwwDataSource;
    sqlDieteDIETA_ID: TFloatField;
    sqlDieteNAZIV: TStringField;
    Label1: TLabel;
    pnlFilter: TPanel;
    sqlObrokiPrijaveMSSQL: TFDQuery;
    sqlObrokiPrijaveORACLE: TFDQuery;
    rgPodatkiZa: TcxRadioGroup;
    sqlObrokiPrijavePrefix: TFDQuery;
    pnlObrokiGrid: TPanel;
    pnlObrokiPrijave: TPanel;
    grdObrokiPrijava: TcxGrid;
    grdObrokiPrijava_tv: TcxGridDBTableView;
    grdObrokiPrijava_lv: TcxGridLevel;
    pnlDodatneStoritve: TPanel;
    Label8: TLabel;
    sqlObrokiPrijave: TFDQuery;
    dsObrokiPrijave: TwwDataSource;
    sqlObrokiPrijavePRIJAVA_ID: TFloatField;
    sqlObrokiPrijaveNAZIV: TStringField;
    sqlObrokiPrijavePREMESTITEV_ID: TFloatField;
    sqlObrokiPrijaveDAT_ZAC: TDateTimeField;
    sqlObrokiPrijaveDIETA_ID: TFloatField;
    grdObrokiPrijava_tvPRIJAVA_ID: TcxGridDBColumn;
    grdObrokiPrijava_tvNAZIV: TcxGridDBColumn;
    grdObrokiPrijava_tvPREMESTITEV_ID: TcxGridDBColumn;
    grdObrokiPrijava_tvDAT_ZAC: TcxGridDBColumn;
    grdObrokiPrijava_tvZ: TcxGridDBColumn;
    grdObrokiPrijava_tvK: TcxGridDBColumn;
    grdObrokiPrijava_tvV: TcxGridDBColumn;
    grdObrokiPrijava_tvDIETA_ID: TcxGridDBColumn;
    grdObroki_tvTIP_OBROK_O: TcxGridDBColumn;
    grdObrokiPrijava_tvTIP_OBROK_O: TcxGridDBColumn;
    sqlObrokiPrijaveTIP_OBROK_O: TStringField;
    pnlFilterInfo: TPanel;
    sqlPrijave_v_sobiPRIJAVA_ID: TFloatField;
    sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField;
    sqlWork: TFDQuery;
    sqlStor_obrPRIJAVA_ID: TFloatField;
    chlKnjDSbrezObvestila: TCheckBox;
    Label2: TLabel;
    cxSplitter1: TcxSplitter;
    grdObroki_tvCNT_V_ODHODU: TcxGridDBColumn;
    grdObroki_tvCNT_Z: TcxGridDBColumn;
    grdObroki_tvCNT_K: TcxGridDBColumn;
    grdObroki_tvCNT_V: TcxGridDBColumn;
    sqlObrokiPrijaveV_ODHODU: TFloatField;
    grdObrokiPrijava_tvV_ODHODU: TcxGridDBColumn;
    pnlData: TPanel;
    pnlObroki: TPanel;
    grdObroki_tvV_ODHODU_OPIS: TcxGridDBColumn;
    sqlObrokiPrijaveV_ODHODU_OPIS: TStringField;
    grdObrokiPrijava_tvV_ODHODU_OPIS: TcxGridDBColumn;
    cxSplitter2: TcxSplitter;
    grdObroki_tvCNT_PRIJAVA: TcxGridDBColumn;
    popMenu: TPopupMenu;
    menuNastaviizbranodietozavsedni: TMenuItem;
    menuPocistidietezavsedni: TMenuItem;
    grdObrokiPopupMenu: TcxGridPopupMenu;
    ConnLocal: TFDConnection;
    memObrokiPrijave: TFDMemTable;
    LocalDatasets: TFDLocalSQL;
    sqlObrokiPrijaveMemLoad: TFDQuery;
    sqlObrokiPrijaveMemLoadPRIJAVA_ID: TFloatField;
    sqlObrokiPrijaveMemLoadGOSTNAZIV: TStringField;
    sqlObrokiPrijaveMemLoadPREMESTITEV_ID: TFloatField;
    sqlObrokiPrijaveMemLoadDATUM: TDateTimeField;
    sqlObrokiPrijaveMemLoadZ: TFloatField;
    sqlObrokiPrijaveMemLoadK: TFloatField;
    sqlObrokiPrijaveMemLoadV: TFloatField;
    sqlObrokiPrijaveMemLoadDIETA_ID: TFloatField;
    sqlObrokiPrijaveMemLoadTIP_OBROK_O: TStringField;
    sqlObrokiPrijaveMemLoadV_ODHODU: TFloatField;
    sqlObrokiPrijaveMemLoadPROSTOR_ID: TFloatField;
    sqlObrokiPrijaveMemLoadTIP_OBROK_P: TStringField;
    sqlObrokiTIP_OBROK_O: TStringField;
    sqlObrokiV_ODHODU_OPIS: TStringField;
    sqlObrokiDIETA_ID: TFloatField;
    sqlObrokiCNT_Z: TFloatField;
    sqlObrokiCNT_K: TFloatField;
    sqlObrokiCNT_V: TFloatField;
    sqlObrokiCNT_V_ODHODU: TFloatField;
    sqlObrokiCNT_PRIJAVA: TLargeintField;
    sqlObrokiDATUM: TDateTimeField;
    FDStanStorageXMLLink1: TFDStanStorageXMLLink;
    sqlObrokiDieteCalc: TFDQuery;
    sqlObrokiZ: TStringField;
    sqlObrokiK: TStringField;
    sqlObrokiV: TStringField;
    sqlObrokiPrijaveZ: TFloatField;
    sqlObrokiPrijaveK: TFloatField;
    sqlObrokiPrijaveV: TFloatField;
    sqlWordLocal: TFDQuery;
    pnlObrokiPrijaveSoba: TPanel;
    grdObrokiPrijaveSoba: TcxGrid;
    grdObrokiPrijaveSoba_tv: TcxGridDBTableView;
    grdObrokiPrijaveSoba_lv: TcxGridLevel;
    dsPrijaveVSobi: TDataSource;
    sqlPrijaveVSobi: TFDQuery;
    FloatField1: TFloatField;
    sqlPrijaveVSobiNAZIV: TStringField;
    sqlPrijaveVSobiDAT_PRI: TDateTimeField;
    sqlPrijaveVSobiDAT_ODH: TDateTimeField;
    grdObrokiPrijaveSoba_tvPRIJAVA_ID: TcxGridDBColumn;
    grdObrokiPrijaveSoba_tvNAZIV: TcxGridDBColumn;
    grdObrokiPrijaveSoba_tvDAT_PRI: TcxGridDBColumn;
    grdObrokiPrijaveSoba_tvDAT_ODH: TcxGridDBColumn;
    cbDietaAllDates: TcxLookupComboBox;
    Label3: TLabel;
    pnlObrokiAllDates: TPanel;
    btObrokiNastaviAllDates: TBitBtn;
    sqlDiete1: TFDQuery;
    FloatField2: TFloatField;
    StringField1: TStringField;
    dsDiete1: TwwDataSource;
    grdObrokiPrijava_tvZst: TcxGridDBColumn;
    grdObrokiPrijava_tvKst: TcxGridDBColumn;
    grdObrokiPrijava_tvVst: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnExitClick(Sender: TObject);
    procedure btnN_GClick(Sender: TObject);
    procedure btnN_SClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure sqlStor_obrCalcFields(DataSet: TDataSet);
    procedure sqlObrokiBeforeEdit(DataSet: TDataSet);
    procedure sqlObrokiAfterEdit(DataSet: TDataSet);
    procedure sqlObrokiAfterPost(DataSet: TDataSet);
    procedure grdObroki_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure rgPodatkiZaPropertiesEditValueChanged(Sender: TObject);
    procedure grdObroki_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure grdObroki_tvZGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure grdObroki_tvKGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure grdObroki_tvVGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure sqlObrokiPrijaveAfterPost(DataSet: TDataSet);
    procedure grdObrokiPrijava_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure grdObrokiPrijava_tvEditing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grdObrokiExit(Sender: TObject);
    procedure grdObrokiPrijavaExit(Sender: TObject);
    procedure sqlObrokiPrijaveBeforeEdit(DataSet: TDataSet);
    procedure grdObroki_tvEditing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure popMenuPopup(Sender: TObject);
    procedure menuNastaviizbranodietozavsedniClick(Sender: TObject);
    procedure menuPocistidietezavsedniClick(Sender: TObject);
    procedure grdObrokiPopupMenuPopup(ASenderMenu: TComponent; AHitTest: TcxCustomGridHitTest; X, Y: Integer; var AllowPopup: Boolean);
    procedure grdObrokiPrijaveSoba_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btObrokiNastaviAllDatesClick(Sender: TObject);
    procedure grdObroki_tvCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure grdObroki_tvInitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
    procedure grdObrokiPrijava_tvInitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
  private
    { Private declarations }
    JezikId:integer;
    Z_old,K_old,V_old : Variant;
    Z_oldOne, K_oldOne, V_oldOne, Did_old, Did_oldOne: Integer;
    FF_old,D_old : integer;
    DatumObracuna : TDateTime;
    DatumZadnjeIzbire: TDateTime;
    SkupinaID,RezervacID : LongInt;

    JeStorno: boolean;
    VpisStoritve: boolean;
    PrijavaOsn: Integer;
    Datum : TDateTime;
    koliko:integer;
    cenikai,storitevId:longint;
    CenaZaVnos:Double;
    tekstkronolog:string;
    isInit: Boolean;
    vsePrijave: string;
//    zObrokiSQL: string;

    procedure OsveziPodatke;
    procedure OsveziStoritveObroki;
    procedure PrikaziPodatke;
    function SifraObrokaOK(Obrok:string; FF : integer; var Sif : integer) : boolean;
    function ObdelajCeloSkupino : boolean;
    function ObdelajCeloSobo : boolean;
    procedure ShraniObroke(pPodatkiZa: Integer; pKlicIz: string; pDatum: TDateTime; pZ, pK, pV: string; pPrijavaSelect: string);
    procedure ShraniDieto(pPodatkiZa: Integer; pKlicIz: string; pDatum: TDateTime; pDietaID: Integer; pPrijavaSelect: string);
    procedure ShraniZadnjoStoritev(pPodatkiZa: Integer; pKlicIz: string; pStoritev: string; pPrijavaSelect: string);
    function CenaObrokaIzBivanjaOK(var Cena : Double; var Valuta : Integer) : boolean;
    procedure PomocZapisa;
    procedure OdbelajZapisovanje;
    procedure NaloziIzBaze_v_CDS;
    procedure NaloziPrijave(pDatum: TDateTime);
    procedure NaloziObrokeIzCDS;
  public
    { Public declarations }
    // 0=Izbrani gost, 1=Cela soba, 2= Cela skupina
    Privzeto_Prikaz_za: Byte;
    ProstorId:integer;
    ImaSpremembeStoritev: Boolean;
    dsGostiVSobi: TDataSource;
  end;

type TMemObrokiSpremembe = class
  private
    FPrijavaID: Integer;
    FDatum: TDateTime;
    FZ_Old: string;
    FK_Old: string;
    FV_Old: string;
    FZ_New: string;
    FK_New: string;
    FV_New: string;
  public
    constructor Create(const pPrijavaID: Integer; const pDatum: TDateTime; const pZ_Old, pK_Old, pV_Old, pZ_New, pK_New, pV_New: string);
    destructor Destroy(); override;
  end;

type
  TcxViewInfoAcess = class(TcxGridTableDataCellViewInfo);
  TcxPainterAccess = class(TcxGridTableDataCellPainter);

var
  DlgObrokiPrem: TDlgObrokiPrem;
  MemObrokiSpremembeList: TObjectList<TMemObrokiSpremembe>;
  minDatum, maxDatum: TDateTime;

implementation

uses
  UnitListeREC, DataStor_Cenik, Globals, DataPremestitve, DataSQL,
  DataKronologija, AppGlob, Global_params, DataPrijava, UnitKonvertSQL, 
  UnitPrevod, FormStylesRcp;

{$R *.DFM}

constructor TMemObrokiSpremembe.Create(const pPrijavaID: Integer; const pDatum: TDateTime; const pZ_Old, pK_Old, pV_Old, pZ_New, pK_New, pV_New: string);
begin
  FPrijavaID := pPrijavaID;
  FDatum := pDatum;
  FZ_Old := pZ_Old;
  FK_Old := pK_Old;
  FV_Old := pV_Old;
  FZ_New := pZ_New;
  FK_New := pK_New;
  FV_New := pV_New;
end;

destructor TMemObrokiSpremembe.Destroy;
begin
  inherited;
end;

function TDlgObrokiPrem.ObdelajCeloSkupino : boolean;
var
  Tekst : string;
begin
  Result := false;

  if (SkupinaID <> 0) then begin
    sqlPrijave_v_skupini.Close;
    sqlPrijave_v_skupini.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPrijave_v_skupini.paramByName('Skup').AsInteger:=SkupinaID;
    sqlPrijave_v_skupini.paramByName('Rez').AsInteger:=RezervacID;
    sqlPrijave_v_skupini.Open;

    if not sqlPrijave_v_skupini.EOF then begin
      sqlPrijave_v_skupini.Next;
      if not sqlPrijave_v_skupini.EOF then begin
        if Prevedi_prm then
          Tekst := 'Gost je èlan grupe! Obrada èitave grupe?'
        else
          Tekst := 'Gost je èlan skupine! Obdelava cele skupine?';

        Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
        if Result then
          sqlPrijave_v_skupini.First;
      end;
    end;
  end;
end;

function TDlgObrokiPrem.ObdelajCeloSobo : boolean;
var
  Tekst : string;
begin
  Result := false;

  sqlPrijave_v_sobi.Close;
  sqlPrijave_v_sobi.paramByName('Obrat').AsInteger:=TekociObrat;
  sqlPrijave_v_sobi.paramByName('Soba').AsInteger:=ProstorId;
  sqlPrijave_v_sobi.Open;

  if not sqlPrijave_v_sobi.EOF then begin
    sqlPrijave_v_sobi.Next;
    if not sqlPrijave_v_sobi.EOF then begin
      if Prevedi_prm then
        Tekst := 'U sobi ime više gostiju! Obrada èitave sobe?'
      else
        Tekst := 'V sobi je veè gostov! Obdelava cele sobe?';

      Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
      if Result then
        sqlPrijave_v_sobi.First;
    end;
  end;
end;


procedure TDlgObrokiPrem.grdObrokiExit(Sender: TObject);
begin
  if sqlObroki.State in [dsInsert, dsEdit] then sqlObroki.Post;
end;

procedure TDlgObrokiPrem.grdObrokiPopupMenuPopup(ASenderMenu: TComponent; AHitTest: TcxCustomGridHitTest; X, Y: Integer; var AllowPopup: Boolean);
var ColIndex,ARecIndex : integer;
begin
  // Tukaj definiramo kdaj se bo odprl popup
  if (rgPodatkiZa.EditValue = 0) and (AHitTest.HitTestCode = htCell) then
  begin
    with TcxGridRecordCellHitTest(AHitTest) do
    begin
      ColIndex := TcxGridRecordCellHitTest(AHitTest).Item.Index;
      ARecIndex := TcxGridRecordCellHitTest(AHitTest).GridRecord.RecordIndex; // Index;

      if((ColIndex = grdObroki_tvDIETA_ID.Index) and (ARecIndex >= 0))
      then AllowPopup := True
      else AllowPopup := False;
    end;

  end
  else AllowPopup := false;
end;

procedure TDlgObrokiPrem.grdObrokiPrijavaExit(Sender: TObject);
begin
  if sqlObrokiPrijave.State in [dsInsert, dsEdit] then sqlObrokiPrijave.Post;
end;

procedure TDlgObrokiPrem.grdObrokiPrijava_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  CBVI: TcxCustomCheckBoxViewInfo;
  CMBVI: TcxImageComboBoxViewInfo;
  vOdhodu: Boolean;
  APainter: TcxPainterAccess;
begin
  // Naredi checkboxe enabled/disabled dejansko readonly pa v OnEditing eventu
  if (AViewInfo.Item.Name = 'grdObrokiPrijava_tvZ') or
     (AViewInfo.Item.Name = 'grdObrokiPrijava_tvK') or
     (AViewInfo.Item.Name = 'grdObrokiPrijava_tvV')then
  begin
    vOdhodu := False;
    if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('V_ODHODU').Index] <> Null
      then vOdhodu := (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('V_ODHODU').Index] = 1);
    CBVI := AViewInfo.EditViewInfo as TcxCustomCheckBoxViewInfo;

    if vOdhodu
      then CBVI.CheckBoxState := ecsDisabled
      else CBVI.CheckBoxState := ecsNormal;

    if vOdhodu then
    begin
      APainter := TcxPainterAccess(TcxViewInfoAcess(AViewInfo).GetPainterClass.Create(ACanvas, AViewInfo));
      with APainter do
      begin
        try
          // Barva celice
          ACanvas.FillRect(AViewInfo.Bounds, $00E1E1E1);
          DrawBorders;
        finally
          Free;
        end;
      end;
    end;
  end
  else if AViewInfo.Item.Name = 'grdObrokiPrijava_tvTIP_OBROK_O' then
  begin
    vOdhodu := False;
    if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('V_ODHODU').Index] <> Null
      then vOdhodu := (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('V_ODHODU').Index] = 1);
    CMBVI := AViewInfo.EditViewInfo as TcxImageComboBoxViewInfo;

    if vOdhodu
      then CMBVI.Enabled := True
      else CMBVI.Enabled := False;

    if not vOdhodu then
    begin
      APainter := TcxPainterAccess(TcxViewInfoAcess(AViewInfo).GetPainterClass.Create(ACanvas, AViewInfo));
      with APainter do
      begin
        try
          // Barva celice
          ACanvas.FillRect(AViewInfo.Bounds, $00E1E1E1);
          // Barva texta
          //ACanvas.Font.Color := clGray;
          // Text v celici
          //ACanvas.DrawTexT(AViewInfo.Text, TcxCustomTextEditViewInfo(AViewInfo.EditViewInfo).TextRect, cxAlignRight or cxAlignVCenter);
          // Okvir celice
          DrawBorders;
          // Na trenuten datum naredimo rdeèo èrto na desni strani
//            if curDatum  = Date then
          //ACanvas.DrawComplexFrame(AViewInfo.Bounds, $00E0DFFF, $00E0DFFF, [bRight, bLeft, bTop, bBottom], 1);
        finally
          Free;
        end;
      end;
    end;
  end;
  ADone := False;

end;

procedure TDlgObrokiPrem.grdObrokiPrijava_tvEditing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  vOdhodu: Boolean;
begin
  // Zadnji obrok dovolimo urejat le za gosta, ki na ta dan gre domov
  vOdhodu := False;
  if grdObrokiPrijava_tv.DataController.Values[grdObrokiPrijava_tv.Controller.FocusedRecordIndex, grdObrokiPrijava_tvV_ODHODU.Index] <> Null
    then vOdhodu := (Integer(grdObrokiPrijava_tv.DataController.Values[grdObrokiPrijava_tv.Controller.FocusedRecordIndex, grdObrokiPrijava_tvV_ODHODU.Index]) = 1);

  if AItem.Name = 'grdObrokiPrijava_tvTIP_OBROK_O' then
  begin
    AAllow := vOdhodu;
  end else if (AItem.Name = 'grdObrokiPrijava_tvZ') or
              (AItem.Name = 'grdObrokiPrijava_tvK') or
              (AItem.Name = 'grdObrokiPrijava_tvV') then
  begin
    AAllow := not vOdhodu;
  end
  else AAllow := True;
end;

procedure TDlgObrokiPrem.grdObrokiPrijava_tvInitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
begin
  If AEdit is TcxLookupComboBox then
    TcxLookupComboBox(AEdit).Properties.UseMouseWheel := False;
end;

procedure TDlgObrokiPrem.grdObrokiPrijaveSoba_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  TekocaPrijava := sqlPrijaveVSobi.FieldByName('PRIJAVA_ID').AsInteger;
//  NaloziObrokeIzCDS;
  PrikaziPodatke;
end;

procedure TDlgObrokiPrem.grdObroki_tvCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var dat: TDateTime;
begin
  if (grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRowIndex, grdObroki_tvDATUM.Index] <> Null) then
  begin
    dat := Integer(grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRowIndex, grdObroki_tvDATUM.Index]);
    DatumZadnjeIzbire := dat;
  end;
end;

procedure TDlgObrokiPrem.grdObroki_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  CBVI: TcxCustomCheckBoxViewInfo;
  CMBVI: TcxImageComboBoxViewInfo;
  CCBVI: TcxCustomComboBoxViewInfo;
  vOdhodu, jePoteklo, disabl: Boolean; //jeEnako
  APainter: TcxPainterAccess;
  i, j: Integer;
begin
  // Za potekle storitve obarvamo sivo
  jePoteklo := False;
  if ObrokiPrikazZaNazaj_prm then
  begin
    if (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('DATUM').Index] <> Null) and
       (VarToDateTime(AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('DATUM').Index]) < Int(DatumObracuna)) then
    begin
      jePoteklo := True;
      if AViewInfo.Selected //and
        then ACanvas.Font.Color := clblack // TColor(rgb(235, 235, 235))
        else ACanvas.Font.Color := TColor(rgb(129, 129, 129));
    end
  end;

  // Naredi checkboxe enabled/disabled dejansko readonly pa v OnEditing eventu
  if (AViewInfo.Item.Name = 'grdObroki_tvZ') or
     (AViewInfo.Item.Name = 'grdObroki_tvK') or
     (AViewInfo.Item.Name = 'grdObroki_tvV')then
  begin
    if not jePoteklo then
    begin
      i := 0;
      if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CNT_V_ODHODU').Index] <> Null
        then i := (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CNT_V_ODHODU').Index]);

      j := 0;
      if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CNT_PRIJAVA').Index] <> Null
        then j := (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CNT_PRIJAVA').Index]);
//      jeEnako := (i = j);

      // Èe je število gostov enako številu gostov v odhodu potem ne dovoli veè sprememb
      disabl := (i = j);
    end else
    begin
      // Datum je že potekel. Ne dovolim urejanja
      disabl := jePoteklo;
    end;

    CBVI := AViewInfo.EditViewInfo as TcxCustomCheckBoxViewInfo;
    if disabl
      then CBVI.CheckBoxState := ecsDisabled
      else CBVI.CheckBoxState := ecsNormal;

    if disabl then
    begin
      APainter := TcxPainterAccess(TcxViewInfoAcess(AViewInfo).GetPainterClass.Create(ACanvas, AViewInfo));
      with APainter do
      begin
        try
          // Barva celice
          ACanvas.FillRect(AViewInfo.Bounds, $00E1E1E1);
          DrawBorders;
        finally
          Free;
        end;
      end;
    end;
  end
  else if AViewInfo.Item.Name = 'grdObroki_tvTIP_OBROK_O' then
  begin
    vOdhodu := False;
    if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CNT_V_ODHODU').Index] <> Null
      then vOdhodu := (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CNT_V_ODHODU').Index] = 1);
    CMBVI := AViewInfo.EditViewInfo as TcxImageComboBoxViewInfo;

    if vOdhodu
      then CMBVI.Enabled := True
      else CMBVI.Enabled := False;

    if not vOdhodu then
    begin
      APainter := TcxPainterAccess(TcxViewInfoAcess(AViewInfo).GetPainterClass.Create(ACanvas, AViewInfo));
      with APainter do
      begin
        try
          // Barva celice
          ACanvas.FillRect(AViewInfo.Bounds, $00E1E1E1);
          // Barva texta
          //ACanvas.Font.Color := clGray;
          // Text v celici
          //ACanvas.DrawTexT(AViewInfo.Text, TcxCustomTextEditViewInfo(AViewInfo.EditViewInfo).TextRect, cxAlignRight or cxAlignVCenter);
          // Okvir celice
          DrawBorders;
          // Na trenuten datum naredimo rdeèo èrto na desni strani
//            if curDatum  = Date then
          //ACanvas.DrawComplexFrame(AViewInfo.Bounds, $00E0DFFF, $00E0DFFF, [bRight, bLeft, bTop, bBottom], 1);
        finally
          Free;
        end;
      end;
    end;
  end
  else if AViewInfo.Item.Name = 'grdObroki_tvDIETA_ID' then
  begin
    if not jePoteklo then
    begin
      i := 0;
      if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CNT_V_ODHODU').Index] <> Null
        then i := (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CNT_V_ODHODU').Index]);

      j := 0;
      if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CNT_PRIJAVA').Index] <> Null
        then j := (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CNT_PRIJAVA').Index]);
//      jeEnako := (i = j);
      // Èe je število gostov enako številu gostov v odhodu potem ne dovoli veè sprememb
      disabl := (i = j);
    end else
    begin
      // Datum je že potekel. Ne dovolim urejanja
      disabl := jePoteklo;
    end;

    CCBVI := AViewInfo.EditViewInfo as TcxCustomComboBoxViewInfo;  // TcxImageComboBoxViewInfo;
    CCBVI.Enabled := not disabl;

    if disabl then
    begin
      APainter := TcxPainterAccess(TcxViewInfoAcess(AViewInfo).GetPainterClass.Create(ACanvas, AViewInfo));
      with APainter do
      begin
        try
          // Barva celice
          ACanvas.FillRect(AViewInfo.Bounds, $00E1E1E1);
          // Barva texta
          //ACanvas.Font.Color := clGray;
          // Text v celici
          //ACanvas.DrawTexT(AViewInfo.Text, TcxCustomTextEditViewInfo(AViewInfo.EditViewInfo).TextRect, cxAlignRight or cxAlignVCenter);
          // Okvir celice
          DrawBorders;
          // Na trenuten datum naredimo rdeèo èrto na desni strani
//            if curDatum  = Date then
          //ACanvas.DrawComplexFrame(AViewInfo.Bounds, $00E0DFFF, $00E0DFFF, [bRight, bLeft, bTop, bBottom], 1);
        finally
          Free;
        end;
      end;
    end;
  end;
  ADone := False;

end;

procedure TDlgObrokiPrem.grdObroki_tvEditing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  allowEdit, jePoteklo: Boolean;
  i, j: Integer;
begin
  // Za potekle storitve obarvamo sivo
  jePoteklo := False;
  if ObrokiPrikazZaNazaj_prm then
  begin
    if (grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvDATUM.Index] <> Null) and
       (VarToDateTime(grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvDATUM.Index]) < Int(DatumObracuna))
    then jePoteklo := True;
  end;

  if jePoteklo then AAllow := False
  else
  begin

    // Zadnji obrok dovolimo urejat le èe obstaja kak gost, ki na ta dan gre domov
    if AItem.Name = 'grdObroki_tvTIP_OBROK_O' then
    begin
      allowEdit := False;
      if grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_V_ODHODU.Index] <> Null
        then allowEdit := (Integer(grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_V_ODHODU.Index]) > 0);

      AAllow := allowEdit;

    end;
    // Urejanje obrokov
    if ((AItem.Name = 'grdObroki_tvZ') or
        (AItem.Name = 'grdObroki_tvK') or
        (AItem.Name = 'grdObroki_tvV'))  then
    begin
      allowEdit := True;
      // Obroke ne dovolimo urejat le èe urejamo enega gosta , ki na ta dan gre domov
      if (rgPodatkiZa.EditValue = 0) then
      begin
        if grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_V_ODHODU.Index] <> Null
          then allowEdit := (Integer(grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_V_ODHODU.Index]) = 0);
      end else
      // Pri urejnju veèih gostov, èe je v ozadju samo en gost, ki gre domov
      begin
        i := 0;
        if grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_V_ODHODU.Index] <> Null
          then i := Integer(grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_V_ODHODU.Index]);
        j := 0;
        if grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_PRIJAVA.Index] <> Null
          then j := Integer(grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_PRIJAVA.Index]);
        allowEdit := not (i = j);
      end;
      AAllow := allowEdit;
    end;
    if AItem.Name = 'grdObroki_tvTIP_OBROK_O' then
    begin
      allowEdit := False;
      if grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_V_ODHODU.Index] <> Null
        then allowEdit := (Integer(grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_V_ODHODU.Index]) > 0);

      AAllow := allowEdit;

    end;
    if AItem.Name = 'grdObroki_tvDIETA_ID' then
    begin
      // Diete urejamo samo èe ne gredo domov
      allowEdit := False;
      if grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_V_ODHODU.Index] <> Null
        then allowEdit := (Integer(grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvCNT_V_ODHODU.Index]) = 0);

      AAllow := allowEdit;

    end;
  end;

end;

procedure TDlgObrokiPrem.grdObroki_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
var
  sql: string;
  dat: TDateTime;
begin

  // Èe je za trenutno prijavo ni potrebno osveževat prijav, ker je samo ena
  if (rgPodatkiZa.EditValue = 0) then
  begin
    vsePrijave := IntToStr(TekocaPrijava);
    Exit;
  end;

  if (grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRowIndex, grdObroki_tvDATUM.Index] <> Null) then
  begin
    dat := Integer(grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRowIndex, grdObroki_tvDATUM.Index]);
//    DatumZadnjeIzbire := dat;
    NaloziPrijave(sqlObrokiDATUM.AsDateTime);

    Label8.Caption := 'Prijave na dan: ' + FormatDateTime('dd.mm.yyyy', dat);
  end
  else Label8.Caption := 'Prijave na dan: ';
end;

procedure TDlgObrokiPrem.grdObroki_tvInitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
begin
  If AEdit is TcxLookupComboBox then
    TcxLookupComboBox(AEdit).Properties.UseMouseWheel := False;
end;

procedure TDlgObrokiPrem.grdObroki_tvKGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
begin
  // Tri stopenjski checkbox omogoèimo le ko delamo z veèimi gostu hkrati
  TcxCheckBoxProperties(AProperties).AllowGrayed := (rgPodatkiZa.EditValue > 0);
end;

procedure TDlgObrokiPrem.grdObroki_tvVGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
begin
  // Tri stopenjski checkbox omogoèimo le ko delamo z veèimi gostu hkrati
  TcxCheckBoxProperties(AProperties).AllowGrayed := (rgPodatkiZa.EditValue > 0);
end;

procedure TDlgObrokiPrem.grdObroki_tvZGetProperties(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
begin
  // Tri stopenjski checkbox omogoèimo le ko delamo z veèimi gostu hkrati
  TcxCheckBoxProperties(AProperties).AllowGrayed := (rgPodatkiZa.EditValue > 0);
end;

procedure TDlgObrokiPrem.menuNastaviizbranodietozavsedniClick(Sender: TObject);
var
  prijava_id, dieta_id: Integer;
  sql: string;
  memPrijava: Integer;
  memDatum: TDateTime;
begin
  if rgPodatkiZa.EditValue = 0 then
  begin
    if sqlObroki.State in [dsEdit, dsInsert] then sqlObroki.Post;

    dieta_id := 0;
    if grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvDIETA_ID.Index] <> Null
      then dieta_id := Integer(grdObroki_tv.DataController.Values[grdObroki_tv.Controller.FocusedRecordIndex, grdObroki_tvDIETA_ID.Index]);

    sql := 'UPDATE PREMESTITEV SET DIETA_ID = ' + IntToStr(dieta_id) + ' WHERE PRIJAVA_ID = ' + IntToStr(TekocaPrijava) + ' AND VRSTA_STORITVE = 3';

    sqlWork.Close;
    sqlWork.SQL.Clear;
    sqlWork.SQL.Text := sql;
    sqlWork.ExecSQL;

    memDatum := sqlObrokiDATUM.AsDateTime;
    OsveziPodatke;
    sqlObroki.Locate('DATUM',Int(memDatum),[]);
  end;
end;

procedure TDlgObrokiPrem.menuPocistidietezavsedniClick(Sender: TObject);
var
  sql: string;
  memPrijava: Integer;
  memDatum: TDateTime;
begin
  if rgPodatkiZa.EditValue = 0 then
  begin
    if sqlObroki.State in [dsEdit, dsInsert] then sqlObroki.Post;

    sql := 'UPDATE PREMESTITEV SET DIETA_ID = NULL WHERE PRIJAVA_ID = ' + IntToStr(TekocaPrijava) + ' AND VRSTA_STORITVE = 3';

    sqlWork.Close;
    sqlWork.SQL.Clear;
    sqlWork.SQL.Text := sql;
    sqlWork.ExecSQL;

    memDatum := sqlObrokiDATUM.AsDateTime;
    OsveziPodatke;
    sqlObroki.Locate('DATUM',Int(memDatum),[]);
  end;
end;

procedure TDlgObrokiPrem.OsveziStoritveObroki;
var
  Stavek : string;
begin
  Stavek := 'select PREMESTITEV.PRIJAVA_ID,PREMESTITEV.STORITEV_ID,STORITEV.NAZIV,PREMESTITEV.DAT_ZAC,PREMESTITEV.KOLICINA,'+#13+
                   'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
                   'decode(PREMESTITEV.NAC_OBR_STORITEV,''0'','''+Hotelski_rac_str+''',''1'','''+Prosti_rac_str+''',''---'') OBRACUN, '+#13+
                   'decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---'') OBLIKA, '+#13+
                   'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO,'+#13+
                   'PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID '+#13+
            //'from PREMESTITEV, VALUTA, STORITEV '+#13+
            'from PREMESTITEV '+#13+
            'LEFT JOIN VALUTA ON PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID ' +#13+
            'LEFT OUTER JOIN STORITEV ON PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'+#13+
            'where '+#13;
//            'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
//             ' and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'+#13+
//             ' and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+)'+#13;
  if rgPodatkiZa.EditValue = 0 then Stavek := Stavek  + ' PREMESTITEV.PRIJAVA_ID IN ('+IntToStr(TekocaPrijava)+ ')'
  else if rgPodatkiZa.EditValue = 1 then Stavek := Stavek  + ' PREMESTITEV.PRIJAVA_ID IN ('+ sqlPrijave_v_sobi.SQL.Text + ')'
  else if rgPodatkiZa.EditValue = 2 then Stavek := Stavek  + ' PREMESTITEV.PRIJAVA_ID IN ('+ sqlPrijave_v_skupini.SQL.Text + ')';
  Stavek := Stavek  + ' and PREMESTITEV.VRSTA_STORITVE = 5 '+
             ' and PREMESTITEV.STORITEV_ID in (';
  Stavek := Stavek + IntToStr(Storitev_KD_prm)+','+IntToStr(Storitev_KS_prm)+','+
                     IntToStr(Storitev_VD_prm)+','+IntToStr(Storitev_VS_prm)+') ';
  Stavek := Stavek + ' order by PREMESTITEV.PRIJAVA_ID,PREMESTITEV.DAT_ZAC,PREMESTITEV.STORITEV_ID';

  sqlStor_obr.SQL.Clear;
  sqlStor_obr.SQL.add(KonvertSQL.Prevedi_SQL(Stavek));
  case rgPodatkiZa.EditValue of
    1:begin
        sqlStor_obr.paramByName('Obrat').AsInteger:=TekociObrat;
        sqlStor_obr.paramByName('Soba').AsInteger:=ProstorId;
      end;
    2:begin
        sqlStor_obr.paramByName('Obrat').AsInteger:=TekociObrat;
        sqlStor_obr.paramByName('Skup').AsInteger:=SkupinaID;
        sqlStor_obr.paramByName('Rez').AsInteger:=RezervacID;
      end;
  end;
  sqlStor_obr.open;
end;

procedure TDlgObrokiPrem.NaloziPrijave(pDatum: TDateTime);
var sql: string;
begin

  sqlObrokiPrijave.Close;
  sqlObrokiPrijave.SQL.Clear;
  if sqlObroki.RecordCount > 0 then
  begin
    sqlObrokiPrijave.SQL.Text := ' SELECT DATUM AS DAT_ZAC, PRIJAVA_ID, PREMESTITEV_ID, GOSTNAZIV AS NAZIV, Z, K, V, V_ODHODU, DIETA_ID, ' +
                                ' CASE WHEN V_ODHODU = 1 THEN TIP_OBROK_O ELSE NULL END AS TIP_OBROK_O, V_ODHODU, '+
                                ' CASE WHEN V_ODHODU = 1 THEN ''DA'' ELSE ''NE'' END AS  V_ODHODU_OPIS FROM memObrokiPrijave ' +
                                ' WHERE DATUM = :Datum ' +
                                ' ORDER BY PRIJAVA_ID ';
    sqlObrokiPrijave.paramByName('Datum').AsDateTime := pDatum;
    sqlObrokiPrijave.Open;

    vsePrijave := '';
    sqlObrokiPrijave.First;
    while not sqlObrokiPrijave.Eof do
    begin
      if vsePrijave <> '' then vsePrijave := vsePrijave + ',';
      vsePrijave := vsePrijave + sqlObrokiPrijave.FieldByName('PRIJAVA_ID').AsString;
      sqlObrokiPrijave.Next;
    end;
    sqlObrokiPrijave.First;
  end;

end;

procedure TDlgObrokiPrem.NaloziIzBaze_v_CDS;
var
  sql: string;
  Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol,Dokum: string;
  i, gostId, drzava, valutaId, sobaId, bivanjeId: Integer;
begin

  sqlObrokiPrijaveMemLoad.Close;
  sqlObrokiPrijaveMemLoad.SQL.Text := sqlObrokiPrijavePrefix.SQL.Text;

  if MsSQL
    then  sql := sqlObrokiPrijaveMSSQL.SQL.Text
    else  sql := sqlObrokiPrijaveORACLE.SQL.Text;

  // Najdemo min in max datum iz prijave
  sqlWork.Close;
  sqlWork.SQL.Clear;
  sqlWork.SQL.Text := 'SELECT MIN(DAT_PRI) AS DAT_PRI, MAX(DAT_ODH) AS DAT_ODH FROM PRIJAVA ';

  if rgPodatkiZa.EditValue = 0 then   // Izbrani gost
  begin


    sqlWork.SQL.Text := sqlWork.SQL.Text +  ' WHERE PRIJAVA_ID in ( ' +sqlPrijave_v_sobi.SQL.Text+') ';
    sqlWork.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlWork.paramByName('Soba').AsInteger:=ProstorId;
    sqlWork.Open;
    minDatum := sqlWork.FieldByName('DAT_PRI').AsDateTime - 1;
    maxDatum := sqlWork.FieldByName('DAT_ODH').AsDateTime + 1;
    sqlWork.Close;

    if MsSql then
      sql := StringReplace(sql, '--ENA_PRIJAVA_FILTER', ' WHERE PR.PRIJAVA_ID IN (' + sqlPrijave_v_sobi.SQL.Text + ')',[rfReplaceAll, rfIgnoreCase])
    else
      sql := StringReplace(sql, '--ENA_PRIJAVA_FILTER', ' AND PRIJAVA.PRIJAVA_ID IN (' + sqlPrijave_v_sobi.SQL.Text + ')',[rfReplaceAll, rfIgnoreCase]);


    sqlObrokiPrijaveMemLoad.SQL.Text := sqlObrokiPrijaveMemLoad.SQL.Text + sql; // + ') P ';

    // Parameter ObrokiPrikazZaNazaj_prm ali bomo prikazovali obroke za dneve, ki so že potekli ali samo za aktualnene
    if ObrokiPrikazZaNazaj_prm = False then
    begin
      sqlObrokiPrijaveMemLoad.SQL.Text := sqlObrokiPrijaveMemLoad.SQL.Text + '	WHERE DATUM >= :Datum ';
      sqlObrokiPrijaveMemLoad.paramByName('Datum').AsDateTime := Int(DatumObracuna);
    end;
    sqlObrokiPrijaveMemLoad.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlObrokiPrijaveMemLoad.paramByName('Soba').AsInteger:=ProstorId;
    sqlObrokiPrijaveMemLoad.paramByName('MinDatum').AsDateTime := minDatum;
    sqlObrokiPrijaveMemLoad.paramByName('MaxDatum').AsDateTime := maxDatum;
    sqlObrokiPrijaveMemLoad.Open;

  end else
//  if (rgPodatkiZa.EditValue = 0) or (rgPodatkiZa.EditValue = 1) then   // Cela soba
  if (rgPodatkiZa.EditValue = 1) then   // Cela soba
  begin
    sqlWork.SQL.Text := sqlWork.SQL.Text +  ' WHERE PRIJAVA_ID in ( ' +sqlPrijave_v_sobi.SQL.Text+') ';
    sqlWork.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlWork.paramByName('Soba').AsInteger:=ProstorId;
    sqlWork.Open;
    minDatum := sqlWork.FieldByName('DAT_PRI').AsDateTime - 1;
    maxDatum := sqlWork.FieldByName('DAT_ODH').AsDateTime + 1;
    sqlWork.Close;

    sql := StringReplace(sql, '--PRIJAVE_V_SOBI_FILTER', ' WHERE PR.PRIJAVA_ID in ( ' +sqlPrijave_v_sobi.SQL.Text+') ',[rfReplaceAll, rfIgnoreCase]);

    sqlObrokiPrijaveMemLoad.SQL.Text := sqlObrokiPrijaveMemLoad.SQL.Text + sql;

    // Parameter ObrokiPrikazZaNazaj_prm ali bomo prikazovali obroke za dneve, ki so že potekli ali samo za aktualne
    if ObrokiPrikazZaNazaj_prm = False then
    begin
      sqlObrokiPrijaveMemLoad.SQL.Text := sqlObrokiPrijaveMemLoad.SQL.Text + '	WHERE DATUM >= :Datum ';
      sqlObrokiPrijaveMemLoad.paramByName('Datum').AsDateTime := Int(DatumObracuna);
    end;
    sqlObrokiPrijaveMemLoad.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlObrokiPrijaveMemLoad.paramByName('Soba').AsInteger:=ProstorId;
    sqlObrokiPrijaveMemLoad.paramByName('MinDatum').AsDateTime := minDatum;
    sqlObrokiPrijaveMemLoad.paramByName('MaxDatum').AsDateTime := maxDatum;
    sqlObrokiPrijaveMemLoad.Open;

  end else
  if rgPodatkiZa.EditValue = 2 then   // Cela skupina
  begin
    SkupinaID := 0;
    RezervacID := 0;
    dmsql.query('select SKUPINA_ID,REZERVACIJA_ID from PRIJAVA where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
    if (not dmsql.Prazno) then begin
      SkupinaID := dmsql.sql.fieldbyname('SKUPINA_ID').AsInteger;
      RezervacID := dmsql.sql.fieldbyname('REZERVACIJA_ID').AsInteger;
    end;

    sqlObrokiPrijaveMemLoad.Close;
    if (SkupinaID > 0) and (RezervacID > 0) then
    begin
      sqlWork.SQL.Text := sqlWork.SQL.Text +  ' WHERE PRIJAVA.OBRAT_ID = :OBRAT AND PRIJAVA.SKUPINA_ID = :SKUP AND PRIJAVA.REZERVACIJA_ID = :REZ AND PRIJAVA.PRIJAVLJEN = ''D'' ';
      sqlWork.paramByName('Obrat').AsInteger:=TekociObrat;
      sqlWork.paramByName('Skup').AsInteger:=SkupinaID;
      sqlWork.paramByName('Rez').AsInteger:=RezervacID;
      sqlWork.Open;
      minDatum := sqlWork.FieldByName('DAT_PRI').AsDateTime - 1;
      maxDatum := sqlWork.FieldByName('DAT_ODH').AsDateTime + 1;
      sqlWork.Close;

      sql := StringReplace(sql, '--PRIJAVE_V_SKUPINI_FILTER', ' AND PRIJAVA.OBRAT_ID = :OBRAT AND PRIJAVA.SKUPINA_ID = :SKUP AND PRIJAVA.REZERVACIJA_ID = :REZ AND PRIJAVA.PRIJAVLJEN = ''D'' ',[rfReplaceAll, rfIgnoreCase]);

      sqlObrokiPrijaveMemLoad.SQL.Text := sqlObrokiPrijaveMemLoad.SQL.Text + sql;


      // Parameter ObrokiPrikazZaNazaj_prm ali bomo prikazovali obroke za dneve, ki so že potekli ali samo za aktualne
      if ObrokiPrikazZaNazaj_prm = False then
      begin
        sqlObrokiPrijaveMemLoad.SQL.Text := sqlObrokiPrijaveMemLoad.SQL.Text + '	WHERE DATUM >= :Datum ';
        sqlObrokiPrijaveMemLoad.paramByName('Datum').AsDateTime := Int(DatumObracuna);
      end;
      sqlObrokiPrijaveMemLoad.paramByName('Obrat').AsInteger:=TekociObrat;
      sqlObrokiPrijaveMemLoad.paramByName('Skup').AsInteger:=SkupinaID;
      sqlObrokiPrijaveMemLoad.paramByName('Rez').AsInteger:=RezervacID;
      sqlObrokiPrijaveMemLoad.paramByName('MinDatum').AsDateTime := minDatum;
      sqlObrokiPrijaveMemLoad.paramByName('MaxDatum').AsDateTime := maxDatum;
      sqlObrokiPrijaveMemLoad.Open;

    end;
  end;

  memObrokiPrijave.Active := False;
  memObrokiPrijave.Active := True;
  memObrokiPrijave.BeginBatch;
  for i := memObrokiPrijave.RecordCount - 1 downto 0 do
  begin
    memObrokiPrijave.Delete;
  end;
  memObrokiPrijave.EndBatch;
  memObrokiPrijave.Refresh;
//  if memObrokiPrijave.State in [dsInsert, dsEdit] then memObrokiPrijave.Post;
  while not sqlObrokiPrijaveMemLoad.Eof do
  begin
    memObrokiPrijave.Append;
    memObrokiPrijave.FieldByName('PRIJAVA_ID').AsInteger := sqlObrokiPrijaveMemLoad.FieldByName('PRIJAVA_ID').AsInteger;
    memObrokiPrijave.FieldByName('PREMESTITEV_ID').AsInteger := sqlObrokiPrijaveMemLoad.FieldByName('PREMESTITEV_ID').AsInteger;
    memObrokiPrijave.FieldByName('PROSTOR_ID').AsInteger := sqlObrokiPrijaveMemLoad.FieldByName('PROSTOR_ID').AsInteger;
    memObrokiPrijave.FieldByName('GOSTNAZIV').AsString := sqlObrokiPrijaveMemLoad.FieldByName('GOSTNAZIV').AsString;
    memObrokiPrijave.FieldByName('DATUM').AsDateTime := sqlObrokiPrijaveMemLoad.FieldByName('DATUM').AsDateTime;
    memObrokiPrijave.FieldByName('Z').AsInteger := sqlObrokiPrijaveMemLoad.FieldByName('Z').AsInteger;
    memObrokiPrijave.FieldByName('K').AsInteger := sqlObrokiPrijaveMemLoad.FieldByName('K').AsInteger;
    memObrokiPrijave.FieldByName('V').AsInteger := sqlObrokiPrijaveMemLoad.FieldByName('V').AsInteger;
    memObrokiPrijave.FieldByName('DIETA_ID').AsInteger := sqlObrokiPrijaveMemLoad.FieldByName('DIETA_ID').AsInteger;
    memObrokiPrijave.FieldByName('TIP_OBROK_P').AsString := sqlObrokiPrijaveMemLoad.FieldByName('TIP_OBROK_P').AsString;
    memObrokiPrijave.FieldByName('TIP_OBROK_O').AsString := sqlObrokiPrijaveMemLoad.FieldByName('TIP_OBROK_O').AsString;
    memObrokiPrijave.FieldByName('V_ODHODU').AsInteger := sqlObrokiPrijaveMemLoad.FieldByName('V_ODHODU').AsInteger;
    memObrokiPrijave.Post;
    sqlObrokiPrijaveMemLoad.Next;
  end;

//  memObrokiPrijave.SaveToFile('c:\Temp\Obroki.xml', sfXML) ;

    // Vidnost podatkov gled ena izbrano
  if rgPodatkiZa.EditValue = 0 then
  begin

    if sqlPrijaveVSobi.RecordCount > 0 then
    begin
      edStSobe.text := IntToStr(ProstorId);
//      ProstorId := sobaId;
      edBivaOd.Text := sqlPrijaveVSobi.FieldByName('DAT_PRI').AsString; // dmPrijave.tblPrijaveDAT_PRI.AsString;
      edBivaDo.Text := sqlPrijaveVSobi.FieldByName('DAT_ODH').AsString; // dmPrijave.tblPrijaveDAT_ODH.AsString;
      edGostInfo.text := sqlPrijaveVSobi.FieldByName('NAZIV').AsString;
    end;

    lblStSobe.Visible := True;
    edStSobe.Visible := True;
    lblBivaOd.Visible := True;
    edBivaOd.Visible := True;
    lblBivaDo.Visible := True;
    edBivaDo.Visible := True;

    lblGostInfo.Caption := 'Gost:';
    edGostInfo.Width := 316;

  end else
  if rgPodatkiZa.EditValue = 1 then
  begin
    sqlPrijave_v_sobi.Close;
    sqlPrijave_v_sobi.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPrijave_v_sobi.paramByName('Soba').AsInteger:=ProstorId;
    sqlPrijave_v_sobi.Open;

    if PodatkiPrijave(TekocaPrijava,jezikId,valutaId,sobaId,bivanjeId) then
    begin
      edStSobe.text:=IntToStr(sobaId);
//      ProstorId := sobaId;
    end else begin
      edStSobe.text:='';
//      prostorId := 0;
    end;

    lblStSobe.Visible := True;
    edStSobe.Visible := True;
    lblBivaOd.Visible := False;
    edBivaOd.Visible := False;
    lblBivaDo.Visible := False;
    edBivaDo.Visible := False;

    lblGostInfo.Caption := 'Št.gostov:';
    edGostInfo.text := IntToStr(sqlPrijave_v_sobi.RecordCount);
    edGostInfo.Width := 74;
  end else
  if rgPodatkiZa.EditValue = 2 then
  begin

    lblGostInfo.Caption := 'Št.gostov:';
    if (SkupinaID > 0) and (RezervacID > 0) then
    begin
      sqlPrijave_v_skupini.Close;
      sqlPrijave_v_skupini.paramByName('Obrat').AsInteger:=TekociObrat;
      sqlPrijave_v_skupini.paramByName('Skup').AsInteger:=SkupinaID;
      sqlPrijave_v_skupini.paramByName('Rez').AsInteger:=RezervacID;
      sqlPrijave_v_skupini.Open;
      edGostInfo.text := IntToStr(sqlPrijave_v_skupini.RecordCount);
    end else edGostInfo.text := '0';
    edGostInfo.Width := 74;

    lblStSobe.Visible := False;
    edStSobe.Visible := False;
    lblBivaOd.Visible := False;
    edBivaOd.Visible := False;
    lblBivaDo.Visible := False;
    edBivaDo.Visible := False;

  end;

  grdObroki_tvV_ODHODU_OPIS.Visible := (rgPodatkiZa.EditValue = 0);
  grdObroki_tvTIP_OBROK_O.Visible := (rgPodatkiZa.EditValue = 0);

  grdObroki_tvCNT_Z.Visible := True; // (rgPodatkiZa.EditValue > 0);
  grdObroki_tvCNT_K.Visible := True; // (rgPodatkiZa.EditValue > 0);
  grdObroki_tvCNT_V.Visible := True; // (rgPodatkiZa.EditValue > 0);
  grdObroki_tvCNT_V_ODHODU.Visible := (rgPodatkiZa.EditValue > 0);
  grdObroki_tvV_ODHODU_OPIS.Visible := (rgPodatkiZa.EditValue = 0);

  if (Recepcija_prm='KRKA_ZDR') then
    OsveziStoritveObroki;

  // Vidnost panela dodatno in njegova vsebina
  if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='OLIMJE')
    then pnlDodatneStoritve.Visible := True
    else pnlDodatneStoritve.Visible := false;
  pnlObrokiPrijave.Visible := rgPodatkiZa.EditValue > 0;
//  grdObrokiPrijaveSoba_tv.DataController.DataSource := dsGostiVSobi;
//  grdObrokiPrijaveSoba_tv.DataController.
//  grdObrokiPrijaveSoba_tvPRIJAVA_ID.DataBinding.Field.Name := 'PRIJAVA_ID';
//  grdObrokiPrijaveSoba_tvNAZIV.DataBinding.Field.Name := 'GOSTNAZIV';
  pnlObrokiPrijaveSoba.Visible := rgPodatkiZa.EditValue = 0;

  if grdObroki_tvDIETA_ID.Visible then
  begin
    cbDietaAllDates.Left := grdObroki_tv.ViewInfo.HeaderViewInfo.Items[grdObroki_tvDIETA_ID.VisibleIndex].Bounds.TopLeft.X;
    cbDietaAllDates.Width := grdObroki_tv.ViewInfo.HeaderViewInfo.Items[grdObroki_tvDIETA_ID.VisibleIndex].Bounds.Width;
    btObrokiNastaviAllDates.Left := cbDietaAllDates.Left + cbDietaAllDates.Width + 3;
  end;

end;

procedure TDlgObrokiPrem.NaloziObrokeIzCDS;
//var Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol,Dokum:string;
//    gostId, drzava, valutaId, sobaId, bivanjeId:Integer;
begin

  sqlObroki.Close;
  sqlObrokiPrijave.Close;
  if memObrokiPrijave.RecordCount > 0 then
  begin
    sqlObroki.SQL.Text := 'SELECT memObrokiPrijave.DATUM, ' +
                          'CASE WHEN SUM(Z) = COUNT(PRIJAVA_ID) THEN ''1'' WHEN SUM(Z) = 0.0 AND COUNT(PRIJAVA_ID) > 0 THEN ''0'' ELSE NULL END AS Z, ' +
                          'CASE WHEN SUM(K) = COUNT(PRIJAVA_ID) THEN ''1'' WHEN SUM(K) = 0.0 AND COUNT(PRIJAVA_ID) > 0 THEN ''0'' ELSE NULL END AS K, ' +
                          'CASE WHEN SUM(V) = COUNT(PRIJAVA_ID) THEN ''1'' WHEN SUM(V) = 0.0 AND COUNT(PRIJAVA_ID) > 0 THEN ''0'' ELSE NULL END AS V, ' +
                          'SUM(Z) AS CNT_Z, SUM(K) AS CNT_K, SUM(V) AS CNT_V, COUNT(PRIJAVA_ID) AS CNT_PRIJAVA, SUM(V_ODHODU) AS CNT_V_ODHODU, ';

  //  sqlObroki.SQL.Text := 'SELECT DATUM , 0.0 AS Z, 0.0 AS K, 0.0 AS V, 0.0 AS CNT_Z, 0.0 AS CNT_K, 0.0 AS CNT_V, 0 AS CNT_PRIJAVA, 0.0 AS CNT_V_ODHODU, ''DA'' AS V_ODHODU_OPIS,  ';
    if rgPodatkiZa.EditValue = 0
      then sqlObroki.SQL.Text :=  sqlObroki.SQL.Text + ' DIETA_ID, TIP_OBROK_O, CASE WHEN SUM(V_ODHODU) > 0 THEN ''DA'' ELSE ''NE'' END AS V_ODHODU_OPIS FROM memObrokiPrijave WHERE PRIJAVA_ID = ' + IntToStr(TekocaPrijava)
      else
    begin
      sqlObroki.SQL.Text :=  sqlObroki.SQL.Text + ' D.DIETA_ID, '' '' AS TIP_OBROK_O, '' '' AS V_ODHODU_OPIS FROM  memObrokiPrijave ';
      sqlObroki.SQL.Text :=  sqlObroki.SQL.Text + ' LEFT JOIN (SELECT DISTINCT M.DATUM, (A.DIETA_ID * 1.0) AS DIETA_ID ' +
                                                              'FROM memObrokiPrijave M ' +
                                                              'LEFT JOIN ( ' +
                                                              '  SELECT M1.DATUM, ' +
                                                                   //Èe je veè kot en zapis je multiselect
                                                              '    CASE WHEN (SELECT COUNT(*) FROM ( ' +
                                                              '                 SELECT DIETA_ID ' +
                                                              '                 FROM memObrokiPrijave ' +
                                                              '                 WHERE DATUM = M1.DATUM AND V_ODHODU = 0 ' +
                                                              '                 GROUP BY DIETA_ID ' +
                                                              '              ))  > 1 THEN -2 ' +
                                                              '    ELSE ' +
                                                              '      CASE WHEN (SELECT DIETA_ID ' +
                                                              '                 FROM memObrokiPrijave ' +
                                                              '                 WHERE DATUM = M1.DATUM AND V_ODHODU = 0 ' +
                                                              '                 GROUP BY DIETA_ID ' +
                                                              '                ) > 0 ' +
                                                              '        THEN (SELECT DIETA_ID ' +
                                                              '              FROM memObrokiPrijave ' +
                                                              '              WHERE DATUM = M1.DATUM AND V_ODHODU = 0' +
                                                              '              GROUP BY DIETA_ID ' +
                                                              '              ) ' +
                                                              '        ELSE 0 ' +
                                                              '      END ' +
                                                              '   END AS DIETA_ID ' +
                                                              '   FROM memObrokiPrijave M1 ' +
                                                              '  ) A ON A.DATUM = M.DATUM ' +
                                                              ') D on D.DATUM = memObrokiPrijave.DATUM ';
    end;
    sqlObroki.SQL.Text := sqlObroki.SQL.Text + ' GROUP BY memObrokiPrijave.DATUM, memObrokiPrijave.DIETA_ID, memObrokiPrijave.TIP_OBROK_O ORDER BY memObrokiPrijave.DATUM ';  //, DIETA_ID, TIP_OBROK_O
    sqlObroki.Open;

    // POišèemo aktualni datum in ga postavimo na vrh
    sqlObroki.Locate('DATUM', Int(DatumZadnjeIzbire), []);
    if ObrokiPrikazZaNazaj_prm then grdObroki_tv.Controller.TopRecordIndex := grdObroki_tv.DataController.RecNo;

  end;

end;

procedure TDlgObrokiPrem.OsveziPodatke;
var sql: string;
    Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol,Dokum:string;
    gostId, drzava, valutaId, sobaId, bivanjeId:Integer;
begin

  NaloziObrokeIzCDS;

end;


procedure TDlgObrokiPrem.PrikaziPodatke;
var
  sobaId,bivanjeId, valutaId:integer;
  Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol,Dokum:string;
  drzava:Integer;
begin

  if rgPodatkiZa.EditValue = 0 then
  begin
//    pnlFilterInfo.Visible  := False;
    if sqlPrijaveVSobi.RecordCount > 0 then
    begin
      edStSobe.text := IntToStr(ProstorId);
//      ProstorId := sobaId;
      edBivaOd.Text := sqlPrijaveVSobi.FieldByName('DAT_PRI').AsString; // dmPrijave.tblPrijaveDAT_PRI.AsString;
      edBivaDo.Text := sqlPrijaveVSobi.FieldByName('DAT_ODH').AsString; // dmPrijave.tblPrijaveDAT_ODH.AsString;
      edGostInfo.text := sqlPrijaveVSobi.FieldByName('NAZIV').AsString;
    end;

    lblStSobe.Visible := True;
    edStSobe.Visible := True;
    lblBivaOd.Visible := True;
    edBivaOd.Visible := True;
    lblBivaDo.Visible := True;
    edBivaDo.Visible := True;

    lblGostInfo.Caption := 'Gost:';

  end else
  if rgPodatkiZa.EditValue = 1 then
  begin
//    pnlFilterInfo.Visible  := True;

    sqlPrijave_v_sobi.Close;
    sqlPrijave_v_sobi.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPrijave_v_sobi.paramByName('Soba').AsInteger:=ProstorId;
    sqlPrijave_v_sobi.Open;

    if PodatkiPrijave(TekocaPrijava,jezikId,valutaId,sobaId,bivanjeId) then
    begin
      edStSobe.text:=IntToStr(sobaId);
      ProstorId := sobaId;
    end else begin
      edStSobe.text:='';
      prostorId := 0;
    end;

    lblStSobe.Visible := True;
    edStSobe.Visible := True;
    lblBivaOd.Visible := False;
    edBivaOd.Visible := False;
    lblBivaDo.Visible := False;
    edBivaDo.Visible := False;

    lblGostInfo.Caption := 'Št.gostov:';
    edGostInfo.text := IntToStr(sqlPrijave_v_sobi.RecordCount);
  end else
  if rgPodatkiZa.EditValue = 2 then
  begin
//    pnlFilterInfo.Visible  := True;
    SkupinaID := 0;
    RezervacID := 0;
    dmsql.query('select SKUPINA_ID,REZERVACIJA_ID from PRIJAVA where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
    if (not dmsql.Prazno) then begin
      SkupinaID := dmsql.sql.fieldbyname('SKUPINA_ID').AsInteger;
      RezervacID := dmsql.sql.fieldbyname('REZERVACIJA_ID').AsInteger;
    end;

    sqlPrijave_v_skupini.Close;
    sqlPrijave_v_skupini.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPrijave_v_skupini.paramByName('Skup').AsInteger:=SkupinaID;
    sqlPrijave_v_skupini.paramByName('Rez').AsInteger:=RezervacID;
    sqlPrijave_v_skupini.Open;

    lblStSobe.Visible := False;
    edStSobe.Visible := False;
    lblBivaOd.Visible := False;
    edBivaOd.Visible := False;
    lblBivaDo.Visible := False;
    edBivaDo.Visible := False;

    lblGostInfo.Caption := 'Št.gostov:';
    edGostInfo.text := IntToStr(sqlPrijave_v_skupini.RecordCount);
  end;

//  OsveziPodatke;
  NaloziObrokeIzCDS;
  if (Recepcija_prm='KRKA_ZDR') then OsveziStoritveObroki;
  activecontrol:=grdObroki;
end;

procedure TDlgObrokiPrem.rgPodatkiZaPropertiesEditValueChanged(Sender: TObject);
begin
//  OsveziPodatke;
  if isInit then Exit;

  NaloziIzBaze_v_CDS;

  if rgPodatkiZa.EditValue = 0 then
  begin
    if sqlPrijaveVSobi.Active = False then
    begin
  //    sqlPrijaveVSobi.Close;
      sqlPrijaveVSobi.paramByName('Obrat').AsInteger:=TekociObrat;
      sqlPrijaveVSobi.paramByName('Soba').AsInteger:=ProstorId;
      sqlPrijaveVSobi.Open;
    end;
    sqlPrijaveVSobi.Locate('PRIJAVA_ID', IntToStr(TekocaPrijava), []);
  end
  else NaloziObrokeIzCDS;

end;

procedure TDlgObrokiPrem.FormShow(Sender: TObject);
begin
  try
    isInit := True;

    sqlPrijaveVSobi.Close;

    if (Recepcija_prm='PALACE') OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='DOBRNA') OR (Recepcija_prm='OLIMJE') OR
       ObdelajFlambe_prm OR ObdelajDiete_prm then
    begin
  //    mreza.Width := 540
    end else
    begin
  //    mreza.Width := 403;
    end;

    if ObdelajDiete_prm then
    begin
      sqlDiete.Close;
      sqlDiete.Active := True;
      sqlDiete1.Close;
      sqlDiete1.Active := True;
  //    rgUredi.Properties.Items[0].Caption := 'Obroke in diete';
    end;
  //  else rgUredi.Properties.Items[0].Caption := 'Obroke';

    pnlObrokiAllDates.Visible := ObdelajDiete_prm;  // Za enkrat samo za diete zato je vezano na parameter
    grdObroki_tvDIETA_ID.Visible := ObdelajDiete_prm;
    grdObrokiPrijava_tvDIETA_ID.Visible := ObdelajDiete_prm;

    StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;
    StatusBar.Panels[1].text:='Receptor: '+TekociNazivOsebe;

    TekocaValuta:=VodilnaValuta_prm;
    DatumObracuna := DatumZadnjegaObracuna(TekociObrat);
    DatumZadnjeIzbire := DatumObracuna;

    if (Recepcija_prm='CATEZ')
      then chlKnjDSbrezObvestila.Visible := False
    else
    begin
      chlKnjDSbrezObvestila.Visible := True;
      chlKnjDSbrezObvestila.Checked := False;
    end;

    ImaSpremembeStoritev := False;
    rgPodatkiZa.ItemIndex := Privzeto_Prikaz_za;

    NaloziIzBaze_v_CDS;
    if rgPodatkiZa.EditValue = 0 then
    begin
      sqlPrijaveVSobi.Close;
      sqlPrijaveVSobi.paramByName('Obrat').AsInteger:=TekociObrat;
      sqlPrijaveVSobi.paramByName('Soba').AsInteger:=ProstorId;
      sqlPrijaveVSobi.Open;
      sqlPrijaveVSobi.Locate('PRIJAVA_ID', IntToStr(TekocaPrijava), []);
    end;
    PrikaziPodatke;

    grdObroki_tv.OptionsData.Editing := Glob_UrejanjeObrokov;
    grdObrokiPrijava_tv.OptionsData.Editing := Glob_UrejanjeObrokov;
    btnN_G.Enabled := Glob_UrejanjeObrokov;
    btnN_S.Enabled := Glob_UrejanjeObrokov;
  finally
    isInit := False;
  end;

end;

procedure TDlgObrokiPrem.btnExitClick(Sender: TObject);
begin
  if sqlObroki.Active and (sqlObroki.State <> dsBrowse) then
  begin
    sqlObroki.Post;
    sqlObroki.Close;
  end;
  Close;
end;

procedure TDlgObrokiPrem.btnN_GClick(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  if sqlObroki.Active and (sqlObroki.State <> dsBrowse) then
    sqlObroki.Post;

  if ListaPrijavljenihGostov(TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
    dmPrijave.tblPrijave.Close;
    dmPrijave.tblPrijave.Open;

    PrikaziPodatke;
  end;
end;

procedure TDlgObrokiPrem.btnN_SClick(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
begin
  if sqlObroki.Active and (sqlObroki.State <> dsBrowse) then
    sqlObroki.Post;

  if ListaZasedenihSob(TekociObrat,0,Soba,Tip) then begin
    if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
      dmPrijave.tblPrijave.Close;
      dmPrijave.tblPrijave.Open;

      PrikaziPodatke;
    end;
  end;
end;

procedure TDlgObrokiPrem.btObrokiNastaviAllDatesClick(Sender: TObject);
var
  dieta_id: Integer;
  sql, sqlLoc, prijave_id, txt: string;
  topRec: Integer;
  memDatum: TDateTime;
begin
  if MessageDlg('Ali ste preprièani, da želite spremeniti nastavitev ' + NazivDiete_prm + ' za vse aktivne dneve?', mtConfirmation, [mbYes, mbNo], -1) = mrYes then
  begin

    if sqlObroki.State in [dsEdit, dsInsert] then sqlObroki.Post;

    dieta_id := cbDietaAllDates.EditValue;

    if dieta_id <= 0 then
    begin
      sql := 'UPDATE PREMESTITEV SET DIETA_ID = NULL';
      sqlLoc := 'UPDATE memObrokiPrijave SET DIETA_ID = NULL'
    end else
    begin
      sql := 'UPDATE PREMESTITEV SET DIETA_ID = ' + IntToStr(dieta_id);
      sqlLoc := 'UPDATE memObrokiPrijave SET DIETA_ID = ' + IntToStr(dieta_id);
    end;

    // Pridobimo prijave
    if rgPodatkiZa.EditValue = 0 then
    begin
      prijave_id := IntToStr(TekocaPrijava)
    end else if rgPodatkiZa.EditValue = 1 then   // Cela soba
    begin
      sqlPrijave_v_sobi.First;
      while not sqlPrijave_v_sobi.Eof do
      begin
        if (prijave_id <> '') then prijave_id := prijave_id + ',';
        prijave_id := prijave_id + sqlPrijave_v_sobi.Fields[0].AsString;
        sqlPrijave_v_sobi.Next;
      end;
    end else if rgPodatkiZa.EditValue = 2 then   // Cela skupina
    begin
      sqlPrijave_v_skupini.First;
      while not sqlPrijave_v_skupini.Eof do
      begin
        if (prijave_id <> '') then prijave_id := prijave_id + ',';
        prijave_id := prijave_id + sqlPrijave_v_skupini.Fields[0].AsString;
        sqlPrijave_v_skupini.Next;
      end;
    end;

    if prijave_id = '' then
    begin
      ShowMessage('Nobena prijava ni najdena. Opracija bo prekinjena!');
      Exit;
    end;

    sql := sql + ' WHERE PRIJAVA_ID in (' + prijave_id + ') AND VRSTA_STORITVE = 3 AND DAT_ZAC >= :datum';
    sqlLoc := sqlLoc + ' WHERE PRIJAVA_ID in (' + prijave_id + ') AND DATUM >= :datum';

    sqlWork.Close;
    sqlWork.SQL.Clear;
    sqlWork.SQL.Text := sql;
    sqlWork.ParamByName('datum').AsDateTime := Int(DatumObracuna);
    sqlWork.ExecSQL;

    //Še lokalno, da ni potrebno nalagat celega dataseta
    sqlWordLocal.Close;
    sqlWordLocal.SQL.Text := sqlLoc;
    sqlWordLocal.ParamByName('datum').AsDateTime := Int(DatumObracuna);
    sqlWordLocal.ExecSQL;

    topRec := grdObroki_tv.Controller.TopRecordIndex;
    OsveziPodatke;
    sqlObroki.Locate('DATUM',Int(DatumZadnjeIzbire),[]);
    grdObroki_tv.Controller.TopRecordIndex := topRec;
    cbDietaAllDates.EditValue := 0;

  end;
end;

function TDlgObrokiPrem.SifraObrokaOK(Obrok:string; FF : integer; var Sif : integer) : boolean;
begin
  Result := false;

  dmSQL.Query('select STORITEV_ID from STORITEV '+
              ' where VRSTA_STORITVE=2 '+
                ' and TIP_OBROK='+#39+Obrok+#39+
                ' and STS_AKT='+#39+IntToStr(FF)+#39,'dbRecepc');

  if not dmSQL.Prazno then begin
    Sif := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
    Result := true;
  end;
end;

procedure TDlgObrokiPrem.FormCreate(Sender: TObject);
var sql, sql1: string;
begin
  // Query Diete loèeno, ker:
  // MSSQL ne zna sortirat znatraj subquery-ja
  // Oracle zahteva FROM DUAL
  // Oracle ne dela sort znotraj subquery-ja z GROUP BY ampak SORT BY
  if MsSql then
  begin
    sql := 'SELECT * FROM ( ' +
           '  SELECT * FROM (             ' +
           '    SELECT -2 AS DIETA_ID, ''>>VEÈ OPCIJ<<'' AS NAZIV ' +
           '    UNION ALL SELECT -1 AS DIETA_ID, ''>>POBRIŠI DIETE<<'' AS NAZIV ' +
           '    UNION ALL SELECT 0 AS DIETA_ID, '' '' AS NAZIV ) X1 ' +
           '  GROUP BY DIETA_ID, NAZIV ) X ' +
           '  UNION ALL  ' +
           '  SELECT * FROM (  ' +
           '    SELECT DIETA_ID, NAZIV FROM DIETA GROUP BY DIETA_ID, NAZIV ' +
           '  ) Y';
    sql1 := 'SELECT * FROM ( ' +
           '  SELECT * FROM (             ' +
           '    SELECT -1 AS DIETA_ID, ''>>POBRIŠI DIETE<<'' AS NAZIV ' +
           '    UNION ALL SELECT 0 AS DIETA_ID, '' '' AS NAZIV ) X1 ' +
           '  GROUP BY DIETA_ID, NAZIV ) X ' +
           '  UNION ALL  ' +
           '  SELECT * FROM (  ' +
           '    SELECT DIETA_ID, NAZIV FROM DIETA GROUP BY DIETA_ID, NAZIV ' +
           '  ) Y';
  end else
  begin
    sql := 'SELECT * FROM ( ' +
           '  SELECT * FROM (             ' +
           '    SELECT -2 AS DIETA_ID, ''>>VEÈ OPCIJ<<'' AS NAZIV FROM DUAL ' +
           '    UNION ALL SELECT -1 AS DIETA_ID, ''>>POBRIŠI DIETE<<'' AS NAZIV FROM DUAL ' +
           '    UNION ALL SELECT 0 AS DIETA_ID, '' '' AS NAZIV FROM DUAL) X1 ' +
           '  ORDER BY DIETA_ID, NAZIV ) X ' +
           '  UNION ALL  ' +
           '  SELECT * FROM (  ' +
           '    SELECT DIETA_ID, NAZIV FROM DIETA ORDER BY DIETA_ID, NAZIV ' +
           '  ) Y';
    sql1 := 'SELECT * FROM ( ' +
           '  SELECT * FROM (             ' +
           '    SELECT -1 AS DIETA_ID, ''>>POBRIŠI DIETE<<'' AS NAZIV FROM DUAL ' +
           '    UNION ALL SELECT 0 AS DIETA_ID, '' '' AS NAZIV FROM DUAL) X1 ' +
           '  ORDER BY DIETA_ID, NAZIV ) X ' +
           '  UNION ALL  ' +
           '  SELECT * FROM (  ' +
           '    SELECT DIETA_ID, NAZIV FROM DIETA ORDER BY DIETA_ID, NAZIV ' +
           '  ) Y';
  end;
  sqlDiete.SQL.Text := sql;
  sqlDiete1.SQL.Text := sql1;

  Privzeto_Prikaz_za := 0;

  if MsSql then
  begin
    sql := StringReplace(sqlObrokiPrijavePrefix.SQL.Text, ' LENGTH(OBROKI)', ' LEN(OBROKI)',[rfReplaceAll, rfIgnoreCase]);
    sqlObrokiPrijavePrefix.SQL.Text := sql;
  end;

  grdObroki_tvDIETA_ID.Caption := NazivDiete_prm;
  grdObrokiPrijava_tvDIETA_ID.Caption := NazivDiete_prm;

  btObrokiNastaviAllDates.Hint := 'Potrdi spremebo nastavitve ' + NazivDiete_prm + ' za vse dni';

  TcxLookupComboBoxProperties(cbDietaAllDates).UseMouseWheel := False;
end;

function NazivOsebja(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from OSEBJE where OSEBA_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

procedure TDlgObrokiPrem.sqlStor_obrCalcFields(DataSet: TDataSet);
begin
  sqlStor_obr['Oseba'] := NazivOsebja(sqlStor_obrRECEPTOR_ID.AsInteger);
  sqlStor_obr['Obrat'] := NazivSTR_MEST(sqlStor_obrOSEBA_ID.AsInteger);

  if sqlStor_obrRACUN_ID_PLACILO.AsInteger<>0 then begin
    sqlStor_obr['Placilo'] := IntToStr(sqlStor_obrRACUN_ID_PLACILO.AsInteger) + '/' +
                              IntToStr(sqlStor_obrRACUN_ZAP_PLACILO.AsInteger) + '   ' +
                              DateToStr(sqlStor_obrDAT_PLACILO.AsDateTime);
  end;

  if sqlStor_obrVALUTA_ID.AsInteger = VodilnaValuta_prm then
    sqlStor_obr['Cena'] := sqlStor_obrCENA_SIT.AsFloat
  else
    sqlStor_obr['Cena'] := sqlStor_obrCENA_VLT.AsFloat;

  sqlStor_obrZnesek.AsFloat := sqlStor_obrKolicina.AsFloat * sqlStor_obrCena.AsFloat;
end;

procedure TDlgObrokiPrem.sqlObrokiAfterEdit(DataSet: TDataSet);
begin
//  if (sqlObrokiDAT_ZAC.AsDateTime < Int(DatumObracuna)) AND (Recepcija_prm<>'DELFIN') then
//    sqlObroki.Cancel;
end;

procedure TDlgObrokiPrem.ShraniObroke(pPodatkiZa: Integer; pKlicIz: string; pDatum: TDateTime; pZ, pK, pV: string; pPrijavaSelect: string);
var
  sqlStavek, sqlStavekOld, obroki, sqlStavekLocal: string;
begin

  // Pripravimo query iz katerega zabeležimo kaj je bilo spremenjeno na obrokih, da lahko zabeležimo kot dodatna storitev
  sqlStavekOld := 'SELECT OBROKI, PRIJAVA_ID, DAT_ZAC FROM PREMESTITEV ';
  sqlStavekOld := sqlStavekOld + ' WHERE ' +  pPrijavaSelect + ' AND  VRSTA_STORITVE = 3';

  //Shranimo v lokalno tabelo
  if (pZ <> 'X') or (pK <> 'X') or (pV <> 'X') then
  begin
    sqlStavekLocal := ''; // 'UPDATE memObrokiPrijave SET ';
    if (pZ <> 'X') then sqlStavekLocal := sqlStavekLocal + 'Z = ' + pZ;
    if (pK <> 'X') then
    begin
      if (sqlStavekLocal <> '') then sqlStavekLocal := sqlStavekLocal + ',';
      sqlStavekLocal := sqlStavekLocal + 'K = ' + pK;
    end;
    if (pV <> 'X') then
    begin
      if (sqlStavekLocal <> '') then sqlStavekLocal := sqlStavekLocal + ',';
      sqlStavekLocal := sqlStavekLocal + 'V = ' + pV;
    end;

    sqlStavekLocal := 'UPDATE memObrokiPrijave SET ' + sqlStavekLocal + ' WHERE DATUM = :datum AND PRIJAVA_ID IN (';
    if pKlicIz = 'sqlObrokiPrijave'
    then sqlStavekLocal := sqlStavekLocal + sqlObrokiPrijavePRIJAVA_ID.AsString + ')'
    else sqlStavekLocal := sqlStavekLocal + vsePrijave + ')';

    // Shrani v lokalno tabelo
    sqlWordLocal.Close;
    sqlWordLocal.SQL.Text := sqlStavekLocal;
    sqlWordLocal.ParamByName('datum').AsDateTime := sqlObrokiDATUM.AsDateTime;
    sqlWordLocal.ExecSQL;
  end;

  if MsSQL
    then sqlStavekOld := sqlStavekOld + ' AND CAST(DAT_ZAC AS DATE) = ' + FormatSQLDate(sqlObrokiDATUM.AsDateTime)
    else sqlStavekOld := sqlStavekOld + ' AND TRUNC(DAT_ZAC) = ' + FormatSQLDate(sqlObrokiDATUM.AsDateTime);
  sqlWork.Close;
  sqlWork.SQL.Clear;
  sqlWork.SQL.Text := sqlStavekOld;
  // Parametri za subquery za sobo ali skupino
  case pPodatkiZa of
    1:begin
        sqlWork.paramByName('Obrat').AsInteger:=TekociObrat;
        sqlWork.paramByName('Soba').AsInteger:=ProstorId;
      end;
    2:begin
        sqlWork.paramByName('Obrat').AsInteger:=TekociObrat;
        sqlWork.paramByName('Skup').AsInteger:=SkupinaID;
        sqlWork.paramByName('Rez').AsInteger:=RezervacID;
      end;
  end;
  sqlWork.Active := True;

  if not Assigned(MemObrokiSpremembeList)
    then MemObrokiSpremembeList := TObjectList<TMemObrokiSpremembe>.Create()
    else MemObrokiSpremembeList.Clear;
  sqlWork.First;
  while not sqlWork.Eof do
  begin
    obroki := sqlWork.FieldByName('OBROKI').AsString;
    if (obroki = '') or (length(obroki) < 3) then obroki := '000';
    MemObrokiSpremembeList.Add(
      TMemObrokiSpremembe.Create(
        sqlWork.FieldByName('PRIJAVA_ID').AsInteger,
        sqlWork.FieldByName('DAT_ZAC').AsDateTime,
        Copy(obroki,1,1),
        Copy(obroki,2,1),
        Copy(obroki,3,1),
        pZ,
        pK,
        pV
      )
    );
    sqlWork.Next;
  end;

  // Priporavimo in izvedemo sql, ki apdejta obroke
  sqlStavek := 'UPDATE PREMESTITEV SET OBROKI = ';
  if MsSQL
    then sqlStavek := sqlStavek + ' CASE WHEN ' + QuotedStr(pZ) + ' = ''X'' THEN SUBSTRING((CASE WHEN OBROKI IS NULL OR LEN(COALESCE(OBROKI,''000'')) < 3 THEN ''000'' ELSE OBROKI END),1,1) ELSE ' + QuotedStr(pZ) + ' END + '
                          + ' CASE WHEN ' + QuotedStr(pK) + ' = ''X'' THEN SUBSTRING((CASE WHEN OBROKI IS NULL OR LEN(COALESCE(OBROKI,''000'')) < 3 THEN ''000'' ELSE OBROKI END),2,1) ELSE ' + QuotedStr(pK) + ' END + '
                          + ' CASE WHEN ' + QuotedStr(pV) + ' = ''X'' THEN SUBSTRING((CASE WHEN OBROKI IS NULL OR LEN(COALESCE(OBROKI,''000'')) < 3 THEN ''000'' ELSE OBROKI END),3,1) ELSE ' + QuotedStr(pV) + ' END '
    else sqlStavek := sqlStavek + ' CASE WHEN ' + QuotedStr(pZ) + ' = ''X'' THEN SUBSTR((CASE WHEN OBROKI IS NULL OR LENGTH(COALESCE(OBROKI,''000'')) < 3 THEN ''000'' ELSE OBROKI END),1,1) ELSE ' + QuotedStr(pZ) + ' END || '
                          + ' CASE WHEN ' + QuotedStr(pK) + ' = ''X'' THEN SUBSTR((CASE WHEN OBROKI IS NULL OR LENGTH(COALESCE(OBROKI,''000'')) < 3 THEN ''000'' ELSE OBROKI END),2,1) ELSE ' + QuotedStr(pK) + ' END || '
                          + ' CASE WHEN ' + QuotedStr(pV) + ' = ''X'' THEN SUBSTR((CASE WHEN OBROKI IS NULL OR LENGTH(COALESCE(OBROKI,''000'')) < 3 THEN ''000'' ELSE OBROKI END),3,1) ELSE ' + QuotedStr(pV) + ' END ';

  sqlStavek := sqlStavek + ' WHERE ' +  pPrijavaSelect + ' AND  VRSTA_STORITVE = 3';

  if MsSQL
    then sqlStavek := sqlStavek + ' AND CAST(DAT_ZAC AS DATE) = ' + FormatSQLDate(sqlObrokiDATUM.AsDateTime)
    else sqlStavek := sqlStavek + ' AND TRUNC(DAT_ZAC) = ' + FormatSQLDate(sqlObrokiDATUM.AsDateTime);

  sqlWork.Close;
  sqlWork.SQL.Clear;
  sqlWork.SQL.Text := sqlStavek;
  // Parametri za subquery za sobo ali skupino
  case pPodatkiZa of
    1:begin
        sqlWork.paramByName('Obrat').AsInteger:=TekociObrat;
        sqlWork.paramByName('Soba').AsInteger:=ProstorId;
      end;
    2:begin
        sqlWork.paramByName('Obrat').AsInteger:=TekociObrat;
        sqlWork.paramByName('Skup').AsInteger:=SkupinaID;
        sqlWork.paramByName('Rez').AsInteger:=RezervacID;
      end;
  end;
  sqlWork.ExecSQL;
end;

procedure TDlgObrokiPrem.ShraniDieto(pPodatkiZa: Integer; pKlicIz: string; pDatum: TDateTime; pDietaID: Integer; pPrijavaSelect: string);
var
  sqlStavek, sqlStavekLocal: string;
begin
  sqlStavek := 'UPDATE PREMESTITEV SET DIETA_ID ';
  sqlStavekLocal := 'UPDATE memObrokiPrijave SET DIETA_ID ';

  if pDietaID > 0 then
  begin
    sqlStavek := sqlStavek + ' = ' + IntToStr(pDietaID);
    sqlStavekLocal := sqlStavekLocal + ' = ' + IntToStr(pDietaID);
  end else
  begin
    sqlStavek := sqlStavek + ' = NULL ';
    sqlStavekLocal := sqlStavekLocal + ' =  NULL ';
  end;

  sqlStavek := sqlStavek + ' WHERE ' +  pPrijavaSelect + ' AND  VRSTA_STORITVE = 3';
  if MsSQL
    then sqlStavek := sqlStavek + ' AND CAST(DAT_ZAC AS DATE) = ' + FormatSQLDate(sqlObrokiDATUM.AsDateTime)
    else sqlStavek := sqlStavek + ' AND TRUNC(DAT_ZAC) = ' + FormatSQLDate(sqlObrokiDATUM.AsDateTime);

  if pKlicIz = 'sqlObrokiPrijave'
    then sqlStavekLocal := sqlStavekLocal + ' WHERE PRIJAVA_ID IN (' +  sqlObrokiPrijavePRIJAVA_ID.AsString + ') AND  DATUM = :datum'
    else sqlStavekLocal := sqlStavekLocal + ' WHERE PRIJAVA_ID IN (' +  vsePrijave + ') AND  DATUM = :datum';

  sqlWork.Close;
  sqlWork.SQL.Clear;
  sqlWork.SQL.Text := sqlStavek;
  // Parametri za subquery za sobo ali skupino
  case pPodatkiZa of
    1:begin
        sqlWork.paramByName('Obrat').AsInteger:=TekociObrat;
        sqlWork.paramByName('Soba').AsInteger:=ProstorId;
      end;
    2:begin
        sqlWork.paramByName('Obrat').AsInteger:=TekociObrat;
        sqlWork.paramByName('Skup').AsInteger:=SkupinaID;
        sqlWork.paramByName('Rez').AsInteger:=RezervacID;
      end;
  end;
  sqlWork.ExecSQL;

  // Shrani v lokalno tabelo
  sqlWordLocal.Close;
  sqlWordLocal.SQL.Text := sqlStavekLocal;
  sqlWordLocal.ParamByName('datum').AsDateTime := sqlObrokiDATUM.AsDateTime;
  sqlWordLocal.ExecSQL;

end;

procedure TDlgObrokiPrem.ShraniZadnjoStoritev(pPodatkiZa: Integer; pKlicIz: string; pStoritev: string; pPrijavaSelect: string);
var
  sqlStavek, sqlStavekLocal: string;
begin
  sqlStavek := 'UPDATE PRIJAVA SET TIP_OBROK_O = '+ QuotedStr(pStoritev) + ' WHERE ' +  pPrijavaSelect;

  sqlWork.Close;
  sqlWork.SQL.Clear;
  sqlWork.SQL.Text := sqlStavek;
  sqlWork.ExecSQL;

  // Shrani v lokalno tabelo
  sqlStavekLocal := 'UPDATE memObrokiPrijave SET TIP_OBROK_O = '+ QuotedStr(pStoritev);
  if pKlicIz = 'sqlObrokiPrijave'
    then sqlStavekLocal := sqlStavekLocal + ' WHERE PRIJAVA_ID IN (' +  sqlObrokiPrijavePRIJAVA_ID.AsString + ') AND  DATUM = :datum'
    else sqlStavekLocal := sqlStavekLocal + ' WHERE PRIJAVA_ID IN (' +  vsePrijave + ') AND  DATUM = :datum';

  sqlWordLocal.Close;
  sqlWordLocal.SQL.Text := sqlStavekLocal;
  sqlWordLocal.ParamByName('datum').AsDateTime := sqlObrokiDATUM.AsDateTime;
  sqlWordLocal.ExecSQL;
end;

function TDlgObrokiPrem.CenaObrokaIzBivanjaOK(var Cena : Double; var Valuta : Integer) : boolean;
var
  C_ai,P_id,V_id : LongInt;
  Flambe,FlambeObr : string;
  OK : boolean;
begin
  Result := false;
  Cena := 0;
  Valuta := 0;

  dmsql.query('select CENIK_AI,POGODBA_ID,VALUTA_ID '+
              'from PREMESTITEV '+
              'where VRSTA_STORITVE = 3 '+
               ' and STATUS = '+#39+'A'+#39+
               ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava),'DBRECEPC');

  if (not dmsql.Prazno) then begin
    C_ai := dmsql.sql.fieldbyname('CENIK_AI').AsInteger;
    P_id := dmsql.sql.fieldbyname('POGODBA_ID').AsInteger;
    V_id := dmsql.sql.fieldbyname('VALUTA_ID').AsInteger;


    dmsql.query('select STORITEV.TIP_OBROK,STORITEV.STS_AKT,'+
                       'CENIK_SESTAV_VR.CENA,CENIK_SESTAV_VR.VALUTA_ID '+
                'from CENIK_SEST,STORITEV,CENIK_SESTAV_VR '+
                'where CENIK_SEST.CENIK_AI='+IntToStr(C_ai) +
                 ' and CENIK_SEST.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                 ' and CENIK_SEST.STORITEV_ID=STORITEV.STORITEV_ID '+
                 ' and CENIK_SEST.VRSTA_STORITVE=2 '+
                 ' and CENIK_SEST.SES_CENIK_AI=CENIK_SESTAV_VR.SES_CENIK_AI','DBRECEPC');

    OK := false;

    while (not dmsql.sql.EOF) AND (not OK) do begin

      Flambe := dmsql.sql.FieldByName('STS_AKT').asstring;

      if dmsql.sql.FieldByName('TIP_OBROK').asstring <> 'Z' then begin

        Cena := dmsql.sql.FieldByName('CENA').AsFloat;
        Valuta := dmsql.sql.FieldByName('VALUTA_ID').AsInteger;

        if Valuta = V_id then
          OK := true;
      end;

      dmsql.SQL.next;
    end;

    if Flambe <> FlambeObr then begin
      OK := false;
      Flambe := FlambeObr;
    end;

    if not OK then begin
      dmsql.query('select CENIK_SESTAV_VR.CENA as CENA,CENIK_SESTAV_VR.VALUTA_ID '+
                  'from CENIK_SESTAV_VR,CENIK_SEST '+
                  'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
                   ' and CENIK_SEST.SES_CENIK_AI = (select MAX(CENIK_SEST.SES_CENIK_AI) '+
                                       'from CENIK_SEST,CENIK,STORITEV '+
                                       'where CENIK_SEST.VRSTA_STORITVE=2 '+
                                                    ' and CENIK_SEST.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                  ' and CENIK_SEST.STORITEV_ID=STORITEV.STORITEV_ID '+
                  ' and STORITEV.TIP_OBROK<>'+#39+'Z'+#39+
                ' and STORITEV.STS_AKT='+#39+Flambe+#39+
                                                    ' and CENIK.OBRAT_ID = '+IntToStr(TekociObrat) +
                                                    ' and CENIK.POGODBA_ID = '+IntToStr(P_id) +
                                                    ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                                                    ' and CENIK.CENIK_AI = CENIK_SEST.CENIK_AI)','DBRECEPC');

      OK := false;

      while (not dmsql.sql.EOF) AND (not OK) do begin

        Cena := dmsql.sql.FieldByName('CENA').AsFloat;
        Valuta := dmsql.sql.FieldByName('VALUTA_ID').AsInteger;

        if Valuta = V_id then
          OK := true;

        dmsql.SQL.next;
      end;
    end;

    if not OK then begin
      dmsql.query('select CENIK_SESTAV_VR.CENA as CENA,CENIK_SESTAV_VR.VALUTA_ID '+
                  'from CENIK_SESTAV_VR,CENIK_SEST '+
                  'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
                   ' and CENIK_SEST.SES_CENIK_AI = (select MAX(CENIK_SEST.SES_CENIK_AI) '+
                                       'from CENIK_SEST,CENIK,STORITEV '+
                                       'where CENIK_SEST.VRSTA_STORITVE=2 '+
                                                    ' and CENIK_SEST.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                  ' and CENIK_SEST.STORITEV_ID=STORITEV.STORITEV_ID '+
                  ' and STORITEV.TIP_OBROK<>'+#39+'Z'+#39+
                ' and STORITEV.STS_AKT='+#39+Flambe+#39+
                                                    ' and CENIK.OBRAT_ID = '+IntToStr(TekociObrat) +
                                                    ' and CENIK.POGODBA_ID = '+IntToStr(IND_CENIK) +
                                                    ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                                                    ' and CENIK.CENIK_AI = CENIK_SEST.CENIK_AI)','DBRECEPC');


      OK := false;

      while (not dmsql.sql.EOF) AND (not OK) do begin

        Cena := dmsql.sql.FieldByName('CENA').AsFloat;
        Valuta := dmsql.sql.FieldByName('VALUTA_ID').AsInteger;

        if Valuta = V_id then
          OK := true;

        dmsql.SQL.next;
      end;
    end;

  end;
  Result := OK;
end;

procedure TDlgObrokiPrem.PomocZapisa;
var C : Double;
    V, SM : Integer;
begin
  if JeStorno then
    Koliko := (-1)*ABS(Koliko);

  if VpisStoritve then
  begin
    TekocaPremestitev := SteviloPremestitev(TekocaPrijava);

    CenaZaVnos := CenaStoritveNaDan(IND_CENIK, TekociObrat, 5 , storitevId, TekocaValuta, date, cenikai);

    if CenaZaVnos = 0 then
    begin
      if CenaObrokaIzBivanjaOK(C,V) then
      begin
        CenaZaVnos := C;
        TekocaValuta := V;
      end
      else begin
        CenaZaVnos := 0;
        TekocaValuta := VodilnaValuta_prm;
      end;
    end;

   { if JeStorno then
      Koliko := (-1)*Koliko; }
      {CenaZaVnos:=(-1)*CenaZaVnos;}

    PostaviStrMestoStoritve(TekociObrat, 5, storitevId, SM);
    if SM = 0 then
      SM := TekociObrat;

    ImaSpremembeStoritev := True;
    DmPremestitve.ZapisiVPremestitve(-1,0,0,0,JezikID,IND_CENIK,5,storitevId,CenikAi,CenaZaVnos,
                                     Koliko,0,'N', {Datum,Datum,}
                                     sqlObrokiDATUM.AsDateTime { Now},Now,0,0,0,0,0,0,TekocaValuta,'','D', 0, SM,0,0,0, 0,0,0);

    dmKronologija.VpisiKronologijo(tekociobrat,tekocaoseba,now,
                      tekstkronolog+' -P:'+IntToStr(TekocaPrijava)+
                      ' -'+edGostInfo.Text+' -Kol:'+IntToStr(koliko)+
                      ' -S:'+IntToStr(storitevId));
  end
  else
    dmKronologija.VpisiKronologijo(tekociobrat,tekocaoseba,now,
                      tekstkronolog+' -P:'+IntToStr(TekocaPrijava)+
                      ' -'+edGostInfo.Text+' -Kol:'+IntToStr(koliko));
end;

procedure TDlgObrokiPrem.popMenuPopup(Sender: TObject);
begin
  if sqlObroki.Active and (sqlObroki.RecordCount > 0) then
  begin
    menuNastaviizbranodietozavsedni.Enabled := (sqlObrokiDIETA_ID.AsInteger > 0);
    menuPocistidietezavsedni.Enabled := True;
  end else
  begin
    menuNastaviizbranodietozavsedni.Enabled := False;
    menuPocistidietezavsedni.Enabled := False;
  end;

end;

procedure TDlgObrokiPrem.OdbelajZapisovanje;
  var i, Z_old1, Z_new1, K_old1, K_new1, V_old1, V_new1: Integer;
  begin

    if Assigned(MemObrokiSpremembeList) and (MemObrokiSpremembeList.Count > 0) then
    begin
      for i := 0 to MemObrokiSpremembeList.Count - 1 do
      begin
        TekocaPrijava := MemObrokiSpremembeList[i].FPrijavaID;

        if (MemObrokiSpremembeList[i].FZ_New <> 'X') then
        begin
          Z_old1 := StrToInt(MemObrokiSpremembeList[i].FZ_Old);
          Z_new1 := StrToInt(MemObrokiSpremembeList[i].FZ_New);
          if (Storitev_ZD_prm<>0) AND (Storitev_ZS_prm<>0) AND (Z_old1 < Z_new1) then
          begin
      {       'DOKNJIŽIMO POTREBNE ZAJTRKE'         }
            JeStorno := false;
            storitevId := Storitev_ZD_prm;
            koliko := Z_new1 - Z_old1;
            tekstkronolog:='VPIS DODATNIH ZAJTRKOV ';
            PomocZapisa;
          end;
        end;
        if (MemObrokiSpremembeList[i].FZ_New <> 'X') then
        begin
          Z_old1 := StrToInt(MemObrokiSpremembeList[i].FZ_Old);
          Z_new1 := StrToInt(MemObrokiSpremembeList[i].FZ_New);
          if (Storitev_ZD_prm<>0) AND (Storitev_ZS_prm<>0) AND (Z_old1 > Z_new1) then begin
      {       'STORNIRAMO POTREBNE ZAJTRKE'         }
            JeStorno := true;
            storitevId := Storitev_ZS_prm;
            koliko := Z_old1 - Z_new1;
            tekstkronolog:='VPIS STORNO ZAJTRKOV ';
            PomocZapisa;
          end;
        end;
        if (MemObrokiSpremembeList[i].FK_New <> 'X') then
        begin
          K_old1 := StrToInt(MemObrokiSpremembeList[i].FK_Old);
          K_new1 := StrToInt(MemObrokiSpremembeList[i].FK_New);
          if K_old1 < K_new1 then begin
      {       'DOKNJIŽIMO POTREBNA KOSILA'         }
            JeStorno := false;
            storitevId := Storitev_KD_prm;
            koliko := K_new1 - K_old1;
            tekstkronolog:='VPIS DODATNIH KOSIL ';
            PomocZapisa;
          end;
        end;
        if (MemObrokiSpremembeList[i].FK_New <> 'X') then
        begin
          K_old1 := StrToInt(MemObrokiSpremembeList[i].FK_Old);
          K_new1 := StrToInt(MemObrokiSpremembeList[i].FK_New);
          if K_old1 > K_new1 then begin
      {       'STORNIRAMO POTREBNA KOSILA'         }
            JeStorno := true;
            storitevId := Storitev_KS_prm;
            koliko := K_old1 - K_new1;
            tekstkronolog:='VPIS STORNO KOSIL ';
            PomocZapisa;
          end;
        end;
        if (MemObrokiSpremembeList[i].FV_New <> 'X') then
        begin
          V_old1 := StrToInt(MemObrokiSpremembeList[i].FV_Old);
          V_new1 := StrToInt(MemObrokiSpremembeList[i].FV_New);
          if V_old1 < V_new1 then begin
      {       'DOKNJIŽIMO POTREBNE VEÈERJE'         }
            JeStorno := false;
            storitevId := Storitev_VD_prm;
            koliko := V_new1 - V_old1;
            tekstkronolog:='VPIS DODATNIH VEÈERIJ ';
            PomocZapisa;
          end;
        end;
        if (MemObrokiSpremembeList[i].FV_New <> 'X') then
        begin
          V_old1 := StrToInt(MemObrokiSpremembeList[i].FV_Old);
          V_new1 := StrToInt(MemObrokiSpremembeList[i].FV_New);
          if V_old1 > V_new1 then begin
      {       'STORNIRAMO POTREBNE VEÈERJE'         }
            JeStorno := true;
            storitevId := Storitev_VS_prm;
            koliko := V_old1 - V_new1;
            tekstkronolog:='VPIS STORNO VEÈERIJ ';
            PomocZapisa;
          end;
        end;
        TekocaPrijava := PrijavaOsn;
      end;
    end;
  end;

procedure TDlgObrokiPrem.sqlObrokiAfterPost(DataSet: TDataSet);
var
  Z_new,K_new,V_new : Variant;
  FF_new, D_new, Did_new: integer;

  procedure SpremeniObroke;
  begin
    if rgPodatkiZa.EditValue = 0 then   // Izbrani gost
    begin
      ShraniObroke(Integer(rgPodatkiZa.EditValue), sqlObroki.Name, sqlObrokiDATUM.AsDateTime, Z_new, K_new, V_new, 'PRIJAVA_ID = '+IntToStr(TekocaPrijava));
    end else
    if rgPodatkiZa.EditValue = 1 then   // Cela soba
    begin
      ShraniObroke(Integer(rgPodatkiZa.EditValue), sqlObroki.Name, sqlObrokiDATUM.AsDateTime, Z_new, K_new, V_new, 'PRIJAVA_ID IN ('+ sqlPrijave_v_sobi.SQL.Text + ')');
    end else
    if rgPodatkiZa.EditValue = 2 then   // Cela skupina
    begin
      ShraniObroke(Integer(rgPodatkiZa.EditValue), sqlObroki.Name, sqlObrokiDATUM.AsDateTime, Z_new, K_new, V_new, 'PRIJAVA_ID IN ('+ sqlPrijave_v_skupini.SQL.Text + ')')
    end;
  end;

  procedure SpremeniZadnjoStoritev;
  var
    storitev, prijave: string;
  begin
    storitev := '';
    if sqlObrokiTIP_OBROK_O.AsVariant <> Null then storitev := sqlObrokiTIP_OBROK_O.AsString;

    if storitev <> '' then
    begin
      if rgPodatkiZa.EditValue = 0 then   // Izbrani gost
      begin
        ShraniZadnjoStoritev(Integer(rgPodatkiZa.EditValue), sqlObroki.Name, storitev, 'PRIJAVA_ID = '+IntToStr(TekocaPrijava));
      end else
      if rgPodatkiZa.EditValue = 1 then   // Cela soba
      begin
        //Poišèemo vse prijave iz query-ja sqlObrokiPrijave
        sqlObrokiPrijave.DisableControls;
        prijave := '';
        sqlObrokiPrijave.First;
        while not sqlObrokiPrijave.Eof do
        begin
          if prijave <> '' then prijave := prijave + ',';
          prijave := prijave + sqlObrokiPrijave.FieldByName('PRIJAVA_ID').AsString;
          sqlObrokiPrijave.Next;
        end;
        sqlObrokiPrijave.EnableControls;

        ShraniZadnjoStoritev(Integer(rgPodatkiZa.EditValue), sqlObroki.Name, storitev, 'PRIJAVA_ID IN (' + prijave + ')');
        if sqlObrokiPrijave.State in [dsInsert, dsEdit] then sqlObrokiPrijave.Post;
        sqlObrokiPrijave.Refresh;
      end else
      if rgPodatkiZa.EditValue = 2 then   // Cela skupina
      begin
        sqlObrokiPrijave.DisableControls;
        prijave := '';
        sqlObrokiPrijave.First;
        while not sqlObrokiPrijave.Eof do
        begin
          if prijave <> '' then prijave := prijave + ',';
          prijave := prijave + sqlObrokiPrijave.FieldByName('PRIJAVA_ID').AsString;
          sqlObrokiPrijave.Next;
        end;
        sqlObrokiPrijave.EnableControls;
        ShraniZadnjoStoritev(Integer(rgPodatkiZa.EditValue), sqlObroki.Name, storitev, 'PRIJAVA_ID IN ('+ prijave + ')');
        if sqlObrokiPrijave.State in [dsInsert, dsEdit] then sqlObrokiPrijave.Post;
        sqlObrokiPrijave.Refresh;
      end;
    end;
  end;

  procedure SpremeniDieto;
  var
    dietaID: Integer;
  begin
    dietaID := 0;
    dietaID := sqlObrokiDIETA_ID.AsInteger;

    if rgPodatkiZa.EditValue = 0 then   // Izbrani gost
    begin
      ShraniDieto(Integer(rgPodatkiZa.EditValue), sqlObroki.Name, sqlObrokiDATUM.AsDateTime, dietaID, 'PRIJAVA_ID = '+IntToStr(TekocaPrijava));
    end else
    if rgPodatkiZa.EditValue = 1 then   // Cela soba
    begin
      ShraniDieto(Integer(rgPodatkiZa.EditValue), sqlObroki.Name, sqlObrokiDATUM.AsDateTime, dietaID, 'PRIJAVA_ID IN ('+ sqlPrijave_v_sobi.SQL.Text + ')');
    end else
    if rgPodatkiZa.EditValue = 2 then   // Cela skupina
    begin
      ShraniDieto(Integer(rgPodatkiZa.EditValue), sqlObroki.Name, sqlObrokiDATUM.AsDateTime, dietaID, 'PRIJAVA_ID IN ('+ sqlPrijave_v_skupini.SQL.Text + ')');
    end;
  end;

var
  Tekst : string;
begin

  if sqlObrokiZ.AsVariant = Null
    then Z_new := 'X'
    else Z_new := sqlObrokiZ.AsString;
  if sqlObrokiK.AsVariant = Null
    then K_new := 'X'
    else K_new := sqlObrokiK.AsString;
  if sqlObrokiV.AsVariant = Null
    then V_new := 'X'
    else V_new := sqlObrokiV.AsString;
  Did_new := sqlObrokiDIETA_ID.AsInteger;

  Datum := sqlObrokiDATUM.AsDateTime + Time;
  JeStorno := false;

  if ObdelajDiete_prm and (Did_new <> 0) and (Did_new <> Did_old) then SpremeniDieto;

  if (rgPodatkiZa.EditValue = 0) then SpremeniZadnjoStoritev;

  if (K_new=K_old) AND (V_new=V_old) AND (Storitev_ZD_prm=0) AND (Storitev_ZS_prm=0) then
  begin
    if (Z_new<>Z_old) OR (FF_old<>FF_new) OR (D_old<>D_new) OR (Did_old<>Did_new) then
    begin
      PrijavaOsn := TekocaPrijava;
      SpremeniObroke;
    end;
  end;

  // Knjiženje dodatne storitve pri spremembi obrokov
  if ( (Storitev_ZD_prm <> 0) AND (Storitev_ZS_prm <> 0) AND (Z_new <> Z_old) ) OR
     (K_new <> K_old) OR
     (V_new <> V_old) then
  begin

    if ((Recepcija_prm='CATEZ') or (Recepcija_prm='DOBRNA')) AND
       ( (K_new + V_new = K_old + V_old) OR
         (K_new < K_old) OR (V_new < V_old) ) then begin
      VpisStoritve :=false;
    end
    else begin
      if chlKnjDSbrezObvestila.Checked = False then
      begin
        if Prevedi_prm then
          Tekst := 'Dodam promjenu obroka dodatnim uslugama?'
        else
          Tekst := 'Beležim spremembo kolièine obrokov k dodatnim storitvam?';

        if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrNo then begin
          VpisStoritve := false;
        end
        else
          VpisStoritve := true;
      end
      else VpisStoritve := true;
    end;

    PrijavaOsn := TekocaPrijava;
    SpremeniObroke;

    OdbelajZapisovanje;

  end;

  // Shranimo v lokalno tabelo
  sqlObroki.DisableControls;


  sqlObroki.EnableControls;

//  OsveziPodatke;
  NaloziObrokeIzCDS;
  NaloziPrijave(sqlObrokiDATUM.AsDateTime);

  if (Recepcija_prm='KRKA_ZDR') then
    OsveziStoritveObroki;

end;

procedure TDlgObrokiPrem.sqlObrokiBeforeEdit(DataSet: TDataSet);
begin
  if sqlObrokiZ.AsVariant = Null
    then Z_old := 'X'
    else Z_old := sqlObrokiZ.AsString;
  if sqlObrokiK.AsVariant = Null
    then K_old := 'X'
    else K_old := sqlObrokiK.AsString;
  if sqlObrokiV.AsVariant = Null
    then V_old := 'X'
    else V_old := sqlObrokiV.AsString;
  Did_old := sqlObrokiDIETA_ID.AsInteger;
end;

// Ta storitev shrani za posamezno prijavo
procedure TDlgObrokiPrem.sqlObrokiPrijaveAfterPost(DataSet: TDataSet);
var
  Z_newOne, K_newOne, V_newOne, Did_newOne, memPrijava: Integer;
  Tekst: string;
  memDatum: TDateTime;
begin

  Z_newOne := sqlObrokiPrijaveZ.AsInteger;
  K_newOne := sqlObrokiPrijaveK.AsInteger;
  V_newOne := sqlObrokiPrijaveV.AsInteger;
  Did_newOne := sqlObrokiPrijaveDIETA_ID.AsInteger;

  // Sprememba diete
  if ObdelajDiete_prm and (Did_newOne <> Did_oldOne) and (Did_newOne <> 0)
    then ShraniDieto(0, sqlObrokiPrijave.Name,  sqlObrokiDATUM.AsDateTime, Did_newOne, 'PRIJAVA_ID = ' + sqlObrokiPrijavePRIJAVA_ID.AsString);

  // Shranimo zadnjo storitev samo èe smo na zapisu gosta, ki je v odhodu
  if sqlObrokiPrijaveV_ODHODU.AsInteger = 1
    then ShraniZadnjoStoritev(0, sqlObrokiPrijave.Name, sqlObrokiPrijaveTIP_OBROK_O.AsString, 'PRIJAVA_ID = '+ sqlObrokiPrijavePRIJAVA_ID.AsString);

  // Sprememba obrokov in Knjiženje dodatne storitve pri spremembi obrokov
  ShraniObroke(0, sqlObrokiPrijave.Name, sqlObrokiPrijaveDAT_ZAC.AsDateTime, sqlObrokiPrijaveZ.AsString, sqlObrokiPrijaveK.AsString, sqlObrokiPrijaveV.AsString, 'PRIJAVA_ID = ' + sqlObrokiPrijavePRIJAVA_ID.AsString);
  VpisStoritve := False;
  if ( (Storitev_ZD_prm <> 0) AND (Storitev_ZS_prm <> 0) AND (Z_newOne <> Z_oldOne) ) OR
     (K_newOne <> K_oldOne) OR
     (V_newOne <> V_oldOne) then
  begin

    JeStorno := false;

    if (Recepcija_prm='CATEZ') AND
       ( (K_newOne + V_newOne = K_oldOne + V_oldOne) OR
         (K_newOne < K_oldOne) OR (V_newOne < V_oldOne) ) then begin
      VpisStoritve :=false;
    end
    else begin
      if chlKnjDSbrezObvestila.Checked = False then
      begin
        if Prevedi_prm then
          Tekst := 'Dodam promjenu obroka dodatnim uslugama?'
        else
          Tekst := 'Beležim spremembo kolièine obrokov k dodatnim storitvam?';

        if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrNo then begin
          VpisStoritve :=false;
        end
        else
          VpisStoritve :=true;
      end
      else VpisStoritve :=true;
    end;

    PrijavaOsn := TekocaPrijava;
    OdbelajZapisovanje;

  end;

  // Shranimo v lokalno tabelo
  memDatum := sqlObrokiDATUM.AsDateTime;
  memPrijava := sqlObrokiPrijavePRIJAVA_ID.AsInteger;
  NaloziObrokeIzCDS;
  NaloziPrijave(memDatum);
  sqlObroki.Locate('DATUM',Int(memDatum),[]);
  sqlObrokiPrijave.Locate('PRIJAVA_ID',memPrijava,[]);

  if (Recepcija_prm='KRKA_ZDR') and VpisStoritve then
    OsveziStoritveObroki;

end;

procedure TDlgObrokiPrem.sqlObrokiPrijaveBeforeEdit(DataSet: TDataSet);
begin
  Z_oldOne := sqlObrokiPrijaveZ.AsInteger;
  K_oldOne := sqlObrokiPrijaveK.AsInteger;
  V_oldOne := sqlObrokiPrijaveV.AsInteger;
  Did_oldOne := sqlObrokiPrijaveDIETA_ID.AsInteger;
end;

end.
