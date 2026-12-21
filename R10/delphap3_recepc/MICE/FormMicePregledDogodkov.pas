unit FormMicePregledDogodkov;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.Generics.Collections, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.ComCtrls, dxCore,
  cxDateUtils, Vcl.Menus, Vcl.StdCtrls, cxButtons, cxCalendar, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, DateUtils, cxGridExportLink, ShellApi, cxCurrencyEdit;

type
  TIzvozFormat = (ifExcel, ifCSV, ifHTML);

  TfrmMicePregledDog = class(TForm)
    pnlIskalnik: TPanel;
    pnlData: TPanel;
    pnlBottom: TPanel;
    cbDestinacija: TcxLookupComboBox;
    Label5: TLabel;
    dtDatumOd: TcxDateEdit;
    Label6: TLabel;
    dtDatumDo: TcxDateEdit;
    sqlPregledDogodkov: TFDQuery;
    dsPregledDogodkov: TDataSource;
    btnCancel: TcxButton;
    grdnew: TcxGrid;
    grdw: TcxGridDBTableView;
    grdnl: TcxGridLevel;
    sqlRezervacije: TFDQuery;
    sqlPregledDogodkovNAZIV: TStringField;
    sqlPregledDogodkovPOGODBA_ID: TFloatField;
    sqlPregledDogodkovDATUM: TStringField;
    sqlPregledDogodkovST_OSEB: TFloatField;
    sqlPregledDogodkovNOCITVE: TFloatField;
    sqlPregledDogodkovSTATUS: TStringField;
    sqlPregledDogodkovVRED_PP: TFloatField;
    sqlPregledDogodkovVREDNOST_IP_GASTRO: TFloatField;
    sqlPregledDogodkovVRED_IP_KONGS: TFloatField;
    sqlPregledDogodkovVRED_IP_OSTALO: TFloatField;
    sqlPregledDogodkovVRED_SKUPAJ_PPIP: TFloatField;
    sqlPregledDogodkovDVORANE: TStringField;
    sqlPregledDogodkovSTORITVE: TStringField;
    sqlPregledDogodkovNOSILEC: TStringField;
    grdwNAZIV: TcxGridDBColumn;
    grdwPOGODBA_ID: TcxGridDBColumn;
    grdwDATUM: TcxGridDBColumn;
    grdwST_OSEB: TcxGridDBColumn;
    grdwNOCITVE: TcxGridDBColumn;
    grdwSTATUS: TcxGridDBColumn;
    grdwVRED_PP: TcxGridDBColumn;
    grdwVREDNOST_IP_GASTRO: TcxGridDBColumn;
    grdwVRED_IP_KONGS: TcxGridDBColumn;
    grdwVRED_IP_OSTALO: TcxGridDBColumn;
    grdwVRED_SKUPAJ_PPIP: TcxGridDBColumn;
    grdwDVORANE: TcxGridDBColumn;
    grdwSTORITVE: TcxGridDBColumn;
    grdwNOSILEC: TcxGridDBColumn;
    sqlPregledDogodkovMICEGL_AI: TFloatField;
    sqlPregledDogodkovPLACNIK_ID: TFloatField;
    btnMiceVrIzvoz: TcxButton;
    izvoz: TPopupMenu;
    Excel1: TMenuItem;
    CSV1: TMenuItem;
    HTML1: TMenuItem;
    Label1: TLabel;
    grdwPLACNIK_ID: TcxGridDBColumn;
    grdwMICEGL_AI: TcxGridDBColumn;
    sqlPregledDogodkovSTRM_ID: TFloatField;
    grdwSTRM_ID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure sqlPregledDogodkovCalcFields(DataSet: TDataSet);
    procedure grdnewEnter(Sender: TObject);
    procedure Excel1Click(Sender: TObject);
    procedure CSV1Click(Sender: TObject);
    procedure HTML1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
  private
    { Private declarations }
    filterDest: Integer;
    filterDatum_od, filterDatum_do: TDateTime;
    memSqlPregledDogodkov: string;
    FInitializing: Boolean;
    FVredPPCache: TDictionary<string, Double>;
    procedure PripraviPregled;
    procedure FilterEditValueChanged(Sender: TObject);
    procedure IzvoziMrezo(AFormat: TIzvozFormat);
    function GetSelectedDestinacijaId: Integer;
  public
    { Public declarations }
    destructor Destroy; override;
    procedure Prikaz;
  end;

var
  frmMicePregledDog: TfrmMicePregledDog;

implementation

{$R *.dfm}

uses Main, Global_params, Globals1, DataDolocila, DataMICE;

destructor TfrmMicePregledDog.Destroy;
begin
  FVredPPCache.Free;
  if frmMicePregledDog = Self then
    frmMicePregledDog := nil;
  inherited;
end;

procedure TfrmMicePregledDog.btnCancelClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmMicePregledDog.IzvoziMrezo(AFormat: TIzvozFormat);
var
  SaveDlg: TSaveDialog;
  FormatName: string;
begin
  PripraviPregled;

  SaveDlg := TSaveDialog.Create(Self);
  try
    case AFormat of
      ifExcel:
        begin
          SaveDlg.Filter := 'XLS|*.xls';
          SaveDlg.DefaultExt := 'xls';
          FormatName := 'Excel';
        end;
      ifCSV:
        begin
          SaveDlg.Filter := 'CSV|*.csv';
          SaveDlg.DefaultExt := 'csv';
          FormatName := 'CSV';
        end;
      ifHTML:
        begin
          SaveDlg.Filter := 'HTML|*.html';
          SaveDlg.DefaultExt := 'html';
          FormatName := 'HTML';
        end;
    end;

    if SaveDlg.Execute then
    begin
      case AFormat of
        ifExcel: ExportGridToExcel(SaveDlg.FileName, grdnew, True, True, True, 'xls');
        ifCSV:   ExportGridToTeXT(SaveDlg.FileName, grdnew, True, True, ';', '', '', 'csv');
        ifHTML:  ExportGridToHTML(SaveDlg.FileName, grdnew, True, True, 'html');
      end;

      if MessageDlg('Izvoz v ' + FormatName + ' datoteko je zakljuèen. Ali jo želite odpreti?',
                    mtInformation, [mbYes, mbNo], 0) = mrYes then
        ShellExecute(Handle, 'open', PChar(SaveDlg.FileName), nil, nil, SW_SHOWNORMAL);
    end;
  finally
    SaveDlg.Free;
  end;
end;

procedure TfrmMicePregledDog.CSV1Click(Sender: TObject);
begin
  IzvoziMrezo(ifCSV);
end;

procedure TfrmMicePregledDog.Excel1Click(Sender: TObject);
begin
  IzvoziMrezo(ifExcel);
end;

procedure TfrmMicePregledDog.HTML1Click(Sender: TObject);
begin
  IzvoziMrezo(ifHTML);
end;

procedure TfrmMicePregledDog.FormCreate(Sender: TObject);
var
  sql: string;
begin
  FVredPPCache := TDictionary<string, Double>.Create;
  filterDest := -1;
  filterDatum_od := 0;
  filterDatum_do := 0;

  if MSSQL then
  begin
    sql := sqlPregledDogodkov.SQL.Text;
    ActivateSQLParamater(sql, 'MSSQL', True);
    ActivateSQLParamater(sql, 'ORACLE', False);
    sqlPregledDogodkov.SQL.Text := sql;
  end;

  memSqlPregledDogodkov := sqlPregledDogodkov.SQL.Text;

  cbDestinacija.Properties.OnEditValueChanged := FilterEditValueChanged;
  dtDatumOd.Properties.OnEditValueChanged := FilterEditValueChanged;
  dtDatumDo.Properties.OnEditValueChanged := FilterEditValueChanged;
end;

procedure TfrmMicePregledDog.FormShow(Sender: TObject);
var
  Y, M, D: Word;
begin
  FInitializing := True;
  try
    if VarIsNull(cbDestinacija.EditValue) or VarIsEmpty(cbDestinacija.EditValue) then
      cbDestinacija.EditValue := 0;
    DecodeDate(Date, Y, M, D);
    dtDatumOd.Date := EncodeDate(Y, M, 1);
    dtDatumDo.Date := EncodeDate(Y, M, DaysInAMonth(Y, M));
  finally
    FInitializing := False;
  end;
  PripraviPregled;
end;

procedure TfrmMicePregledDog.FilterEditValueChanged(Sender: TObject);
begin
  if not FInitializing then
    PripraviPregled;
end;

procedure TfrmMicePregledDog.grdnewEnter(Sender: TObject);
begin
  PripraviPregled;
end;

procedure TfrmMicePregledDog.Prikaz;
var
  tabindex: Integer;
begin
  Self.DragMode := dmManual;
  Self.DragKind := dkDock;
  Self.BorderStyle := bsNone;
  if not Self.Visible then
    Self.ManualDock(frmmain.fp);

  tabindex := frmmain.gettabindex(Self);
  frmmain.fp.Pages[tabindex].BringToFront;
  if not Self.Visible then
  begin
    frmmain.fp.ActivePage := frmmain.fp.Pages[tabindex];
    Show;
  end
  else if frmmain.fp.PageCount > 0 then
  begin
    frmmain.fp.ActivePage := frmmain.fp.Pages[tabindex];
    frmmain.fp.ActivePage.BringToFront;
  end;
end;

procedure TfrmMicePregledDog.sqlPregledDogodkovCalcFields(DataSet: TDataSet);
var
  Vred: Double;
  V: Integer;
  PogodbaId, PlacnikId: Integer;
  CacheKey: string;
begin
  Vred := 0;
  PogodbaId := sqlPregledDogodkovPOGODBA_ID.AsInteger;
  PlacnikId := sqlPregledDogodkovPLACNIK_ID.AsInteger;

  if (PlacnikId <> 0) and (PogodbaId <> 0) then
  begin
    CacheKey := IntToStr(PogodbaId) + ':' + IntToStr(PlacnikId);
    if not FVredPPCache.TryGetValue(CacheKey, Vred) then
    begin
      Vred := 0;
      V := 0;
      sqlRezervacije.Close;
      sqlRezervacije.ParamByName('POGODBA_ID').AsInteger := PogodbaId;
      sqlRezervacije.ParamByName('PLACNIK_ID').AsInteger := PlacnikId;
      sqlRezervacije.Active := True;
      try
        while not sqlRezervacije.EOF do
        begin
          if DnevneCene_prm then
            Vred := Vred + dmDolocila.VrednostRezervacije(sqlRezervacije.FieldByName('REZERVACIJA_ID').AsInteger, 0, 0, '*', V)
          else
            Vred := Vred + dmDolocila.PodajVrednostRezervacije(sqlRezervacije.FieldByName('REZERVACIJA_ID').AsInteger, 0, 0, 0, 0, V, -1);

          sqlRezervacije.Next;
        end;
      finally
        sqlRezervacije.Close;
      end;
      FVredPPCache.AddOrSetValue(CacheKey, Vred);
    end;
  end;

  sqlPregledDogodkovVRED_PP.AsFloat := Vred;
  sqlPregledDogodkovVRED_SKUPAJ_PPIP.AsFloat :=
    Vred +
    sqlPregledDogodkovVREDNOST_IP_GASTRO.AsFloat +
    sqlPregledDogodkovVRED_IP_KONGS.AsFloat +
    sqlPregledDogodkovVRED_IP_OSTALO.AsFloat;
end;

function TfrmMicePregledDog.GetSelectedDestinacijaId: Integer;
begin
  if VarIsNull(cbDestinacija.EditValue) or VarIsEmpty(cbDestinacija.EditValue) then
    Result := 0
  else
    Result := Integer(cbDestinacija.EditValue);
end;

procedure TfrmMicePregledDog.PripraviPregled;
var
  sql: string;
  DestId: Integer;
begin
  DestId := GetSelectedDestinacijaId;
  if (filterDest <> DestId) or
     (filterDatum_od <> dtDatumOd.Date) or
     (filterDatum_do <> dtDatumDo.Date) then
  begin
    sql := memSqlPregledDogodkov;

    if MICE_PREGLED_ip_ks_tipi <> '' then
      sql := StringReplace(sql, '/*IP_KS_TIPI_REPLACE*/', ' WHERE MICE_TIP.MICE_TIP_ID IN (' + MICE_PREGLED_ip_ks_tipi + ') --', [rfReplaceAll, rfIgnoreCase]);
    if MICE_PREGLED_ip_ostalo_tipi <> '' then
      sql := StringReplace(sql, '/*IP_OSTALO_TIPI_REPLACE*/', ' WHERE MICE_TIP.MICE_TIP_ID IN (' + MICE_PREGLED_ip_ostalo_tipi + ') --', [rfReplaceAll, rfIgnoreCase]);
    if (dmMICE.sqlIzbraniObrati_predloga <> '') and (DestId = 0) then // Èe imajo izbrane vse destinacije vseeno omejimo katere lahko vidijo
      sql := StringReplace(sql, '/*DOVOLJENE_DESTINACIJE_REPLACE*/', ' AND MGL.STRM_ID IN (' + dmMICE.sqlIzbraniObrati_predloga + ') ', [rfReplaceAll, rfIgnoreCase]);

    FVredPPCache.Clear;
    sqlPregledDogodkov.Close;
    sqlPregledDogodkov.SQL.Text := sql;
    sqlPregledDogodkov.ParamByName('DATUM_OD').AsDateTime := dtDatumOd.Date;
    sqlPregledDogodkov.ParamByName('DATUM_DO').AsDateTime := IncDay(dtDatumDo.Date, 1);
    sqlPregledDogodkov.ParamByName('DESTINACIJA_ID').AsInteger := DestId;
    sqlPregledDogodkov.Active := True;

    // Update filtra
    filterDest := DestId;
    filterDatum_od := dtDatumOd.Date;
    filterDatum_do := dtDatumDo.Date;
  end;
end;

end.