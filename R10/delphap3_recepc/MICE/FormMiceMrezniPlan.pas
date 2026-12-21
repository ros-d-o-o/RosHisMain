unit FormMiceMrezniPlan;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.ComCtrls, dxCore,
  cxDateUtils, Vcl.Menus, Vcl.StdCtrls, cxButtons, cxCalendar, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, DateUtils, cxGridExportLink, ShellApi, cxGridCustomLayoutView, cxGridCardView, cxGridDBCardView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxMemo, Generics.Collections, Generics.Defaults, cxCheckBox, System.Math;

type
  TDataLine = class
    Vrstica: string;
    VrstaVpisa: string;
    Dog_ID: Integer;
    DatumOd: TDateTime;
    DatumDo: TDateTime;
  end;

  TRecordData = class
    Tip: Integer;  // 10=prostor, 20=lokacija
    Vir_ID: Integer;
    Datum: TDateTime;
    Vrstice: TObjectList<TDataLine>;
    constructor Create;
    destructor Destroy; override;
  end;

  TfrmMiceMrezniPlan = class(TForm)
    pnlIskalnik: TPanel;
    pnlData: TPanel;
    pnlBottom: TPanel;
    cbDestinacija: TcxLookupComboBox;
    Label5: TLabel;
    dtDatumOd: TcxDateEdit;
    Label6: TLabel;
    dtDatumDo: TcxDateEdit;
    sqlMrezniPlanCore: TFDQuery;
    dsMrezniPlanCore: TDataSource;
    btnCancel: TcxButton;
    grdnew: TcxGrid;
    grdw: TcxGridDBTableView;
    sqlMrezniPlanStoritve: TFDQuery;
    btnMiceVrIzvoz: TcxButton;
    izvoz: TPopupMenu;
    Excel1: TMenuItem;
    CSV1: TMenuItem;
    HTML1: TMenuItem;
    Label1: TLabel;
    sqlMrezniPlanCoreTIP: TFloatField;
    sqlMrezniPlanCoreID: TFloatField;
    sqlMrezniPlanCoreNAZIV: TStringField;
    grdnewDBCardView1: TcxGridDBCardView;
    grdwTIP: TcxGridDBColumn;
    grdwID: TcxGridDBColumn;
    grdwNAZIV: TcxGridDBColumn;
    grdwDAN1: TcxGridDBColumn;
    grdwDAN2: TcxGridDBColumn;
    grdwDAN3: TcxGridDBColumn;
    grdwDAN4: TcxGridDBColumn;
    grdwDAN5: TcxGridDBColumn;
    grdwDAN6: TcxGridDBColumn;
    grdwDAN7: TcxGridDBColumn;
    grdwbnd_tv: TcxGridDBBandedTableView;
    grdwbnd_tvTIP: TcxGridDBBandedColumn;
    grdwbnd_tvID: TcxGridDBBandedColumn;
    grdwbnd_tvNAZIV: TcxGridDBBandedColumn;
    grdnewLevel2: TcxGridLevel;
    grdwbnd_tvDAN1: TcxGridDBBandedColumn;
    grdwbnd_tvDAN2: TcxGridDBBandedColumn;
    grdwbnd_tvDAN3: TcxGridDBBandedColumn;
    grdwbnd_tvDAN4: TcxGridDBBandedColumn;
    grdwbnd_tvDAN5: TcxGridDBBandedColumn;
    grdwbnd_tvDAN6: TcxGridDBBandedColumn;
    grdwbnd_tvDAN7: TcxGridDBBandedColumn;
    sqlMrezniPlanCoreDAN1: TStringField;
    sqlMrezniPlanCoreDAN2: TStringField;
    sqlMrezniPlanCoreDAN3: TStringField;
    sqlMrezniPlanCoreDAN4: TStringField;
    sqlMrezniPlanCoreDAN5: TStringField;
    sqlMrezniPlanCoreDAN6: TStringField;
    sqlMrezniPlanCoreDAN7: TStringField;
    sqlMrezniPlanCoreVIDNO: TFloatField;
    btPrev: TcxButton;
    btNext: TcxButton;
    cbSkrijPrazne: TcxCheckBox;
    grdwbnd_tvVIDNO: TcxGridDBBandedColumn;
    sqlMrezniPlanCoreTIP_OPIS: TStringField;
    grdwbnd_tvTIP_OPIS: TcxGridDBBandedColumn;
    procedure FormShow(Sender: TObject);
    procedure sqlMrezniPlanCoreCalcFields(DataSet: TDataSet);
    procedure grdnewEnter(Sender: TObject);
    procedure Excel1Click(Sender: TObject);
    procedure CSV1Click(Sender: TObject);
    procedure HTML1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure dtDatumOdPropertiesEditValueChanged(Sender: TObject);
    procedure cbDestinacijaPropertiesEditValueChanged(Sender: TObject);
    procedure btNextClick(Sender: TObject);
    procedure btPrevClick(Sender: TObject);
    procedure cbSkrijPraznePropertiesEditValueChanged(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
  private
    { Private declarations }
    filterDest: Integer;
    filterDatum_od, filterDatum_do: TDateTime;
    filterSkrijPrazne: Boolean;
    memSqlMrezniPlanCore, memSqlMrezniPlanStoritve: string;
    TedenArr: array[0..6] of TDate;
    FInitializing: Boolean;
    FRecordDataList: TObjectList<TRecordData>;
    FRecordDataDict: TDictionary<string, TRecordData>;
    procedure PripraviPregled;
    procedure GetWeekBounds(const ADate: TDate; out FirstDay, LastDay: TDate);
    function MakeCellKey(pTip, pVir: Integer; pDatum: TDateTime): string;
    function VrniPodatekeZaCelico(pTip, pVir: Integer; pDatum: TDateTime): TObjectList<TDataLine>;
  public
    { Public declarations }
    destructor Destroy; override;
    procedure Prikaz;
  end;

var
  frmMiceMrezniPlan: TfrmMiceMrezniPlan;

implementation

{$R *.dfm}

uses Main, Global_params, Globals1, DataDolocila, DataMICE;

{ TRecordData }

constructor TRecordData.Create;
begin
  inherited Create;
  Vrstice := TObjectList<TDataLine>.Create(True);
end;

destructor TRecordData.Destroy;
begin
  FreeAndNil(Vrstice);
  inherited Destroy;
end;

{ TfrmMiceMrezniPlan }

destructor TfrmMiceMrezniPlan.Destroy;
begin
  if frmMiceMrezniPlan = Self then
    frmMiceMrezniPlan := nil;
  inherited Destroy;
end;

procedure TfrmMiceMrezniPlan.btnCancelClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmMiceMrezniPlan.btNextClick(Sender: TObject);
begin
  dtDatumOd.Date := IncDay(dtDatumOd.Date, 7);
  PripraviPregled;
end;

procedure TfrmMiceMrezniPlan.btPrevClick(Sender: TObject);
begin
  dtDatumOd.Date := IncDay(dtDatumOd.Date, -7);
  PripraviPregled;
end;

procedure TfrmMiceMrezniPlan.cbDestinacijaPropertiesEditValueChanged(Sender: TObject);
begin
  PripraviPregled;
end;

procedure TfrmMiceMrezniPlan.cbSkrijPraznePropertiesEditValueChanged(Sender: TObject);
begin
  PripraviPregled;
end;

procedure TfrmMiceMrezniPlan.CSV1Click(Sender: TObject);
begin
  with TSaveDialog.Create(Self) do
  try
    Filter := 'CSV|*.CSV';
    if Execute then
    begin
      // Izvoz
      ExportGridToText(FileName, grdnew, True, True, ';', '', '', 'csv');
      if MessageDlg('Izvoz v CSV datoteko je zakljuèen. Ali jo želite odpreti?', mtInformation, [mbYes, mbNo], 0) = mrYes then
        ShellExecute(Handle, 'open', PChar(FileName), nil, nil, SW_SHOWNORMAL);
    end;
  finally
    Free;
  end;
end;

procedure TfrmMiceMrezniPlan.dtDatumOdPropertiesEditValueChanged(Sender: TObject);
var
  dan_od, dan_do: TDate;
  i: Integer;
begin
  if dtDatumOd.Date <> TedenArr[0] then
  begin
    try
      dtDatumOd.Properties.OnChange := nil;

      GetWeekBounds(dtDatumOd.Date, dan_od, dan_do);
      dtDatumOd.Date := dan_od;
      dtDatumDo.Date := dan_do;

      for i := 0 to 6 do
        TedenArr[i] := IncDay(dtDatumOd.Date, i);
    finally
      dtDatumOd.Properties.OnChange := dtDatumOdPropertiesEditValueChanged;
    end;
    PripraviPregled;
  end;
end;

procedure TfrmMiceMrezniPlan.Excel1Click(Sender: TObject);
begin
  with TSaveDialog.Create(Self) do
  try
    Filter := 'XLS|*.XLS';
    if Execute then
    begin
      // Izvoz
      ExportGridToExcel(FileName, grdnew, True, True, True, 'xls');
      if MessageDlg('Izvoz v Excel datoteko je zakljuèen. Ali jo želite odpreti?', mtInformation, [mbYes, mbNo], 0) = mrYes then
        ShellExecute(Handle, 'open', PChar(FileName), nil, nil, SW_SHOWNORMAL);
    end;
  finally
    Free;
  end;
end;

procedure TfrmMiceMrezniPlan.FormCreate(Sender: TObject);
begin
  filterDest := -1;
  FRecordDataList := TObjectList<TRecordData>.Create(True);
  FRecordDataDict := TDictionary<string, TRecordData>.Create;
  memSqlMrezniPlanCore := sqlMrezniPlanCore.SQL.Text;
  memSqlMrezniPlanStoritve := sqlMrezniPlanStoritve.SQL.Text;
end;

procedure TfrmMiceMrezniPlan.FormDestroy(Sender: TObject);
begin
  FreeAndNil(FRecordDataDict);
  FreeAndNil(FRecordDataList);
end;

procedure TfrmMiceMrezniPlan.GetWeekBounds(const ADate: TDate; out FirstDay, LastDay: TDate);
var
  DayOfWeekNum: Integer;
begin
  // V Delphiju je DayOfTheWeek: 1 = ponedeljek, 7 = nedelja
  DayOfWeekNum := DayOfTheWeek(ADate);

  FirstDay := ADate - (DayOfWeekNum - 1);  // ponedeljek
  LastDay  := ADate + (7 - DayOfWeekNum);  // nedelja
end;

procedure TfrmMiceMrezniPlan.FormShow(Sender: TObject);
var
  dan_od, dan_do: TDate;
  i: Integer;
begin
  FInitializing := True;
  try
    if VarIsNull(cbDestinacija.EditValue) then
      cbDestinacija.EditValue := 0;
    if VarIsNull(dtDatumOd.EditValue) then
    begin
      GetWeekBounds(Date, dan_od, dan_do);
      dtDatumOd.Date := dan_od;
      dtDatumDo.Date := dan_do;

      for i := 0 to 6 do
        TedenArr[i] := IncDay(dtDatumOd.Date, i);
    end;
  finally
    FInitializing := False;
  end;
  PripraviPregled;
end;

procedure TfrmMiceMrezniPlan.grdnewEnter(Sender: TObject);
begin
  PripraviPregled;
end;

procedure TfrmMiceMrezniPlan.HTML1Click(Sender: TObject);
begin
  with TSaveDialog.Create(Self) do
  try
    Filter := 'HTML|*.HTML';
    if Execute then
    begin
      // Izvoz
      ExportGridToHTML(FileName, grdnew, True, True, 'html');
      if MessageDlg('Izvoz v HTML datoteko je zakljuèen. Ali jo želite odpreti?', mtInformation, [mbYes, mbNo], 0) = mrYes then
        ShellExecute(Handle, 'open', PChar(FileName), nil, nil, SW_SHOWNORMAL);
    end;
  finally
    Free;
  end;
end;

function TfrmMiceMrezniPlan.MakeCellKey(pTip, pVir: Integer; pDatum: TDateTime): string;
begin
  Result := IntToStr(pTip) + '_' + IntToStr(pVir) + '_' + IntToStr(Trunc(pDatum));
end;

procedure TfrmMiceMrezniPlan.Prikaz;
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
  end else
  if frmmain.fp.PageCount > 0 then
  begin
    frmmain.fp.ActivePage := frmmain.fp.Pages[tabindex];
    frmmain.fp.ActivePage.BringToFront;
  end;
end;

procedure TfrmMiceMrezniPlan.sqlMrezniPlanCoreCalcFields(DataSet: TDataSet);
var
  dataLines: TObjectList<TDataLine>;
  i, j: Integer;
  d1, d2, t1, t2: TDateTime;
  s: string;
  hasData: Boolean;
begin
  hasData := False;
  if Assigned(FRecordDataDict) and (not VarIsNull(dtDatumOd.EditValue)) and (dtDatumOd.Date <> NullDate) then
  begin
    for i := 0 to 6 do
    begin
      s := '';
      dataLines := VrniPodatekeZaCelico(sqlMrezniPlanCore['TIP'],
                                        sqlMrezniPlanCore['ID'],
                                        IncDay(dtDatumOd.Date, i));
      if Assigned(dataLines) and (dataLines.Count > 0) then
      begin
        for j := 0 to dataLines.Count - 1 do
        begin
          if dataLines[j].Vrstica <> '' then
          begin
            if s <> '' then
              s := s + sLineBreak;
            if dataLines[j].VrstaVpisa = 'GLAVA' then
            begin
              // Glava Dogodka
              s := s + 'DOG(' + IntToStr(dataLines[j].Dog_ID) + '):';
              s := s + UpperCase(dataLines[j].Vrstica);
            end else
            begin
              // Storitev
              s := s + dataLines[j].Vrstica;
              // èas
              d1 := DateOf(dataLines[j].DatumOd);
              t1 := TimeOf(dataLines[j].DatumOd);
              d2 := DateOf(dataLines[j].DatumDo);
              t2 := TimeOf(dataLines[j].DatumDo);

              if d1 = d2 then
                s := s + ' ' + FormatDateTime('hh:nn', t1) + '-' + FormatDateTime('hh:nn', t2)
              else
                s := s + ' ' + FormatDateTime('hh:nn', t1) + ' ... ' + FormatDateTime('hh:nn', t2);
            end;
          end;
        end;
      end;
      sqlMrezniPlanCore['DAN' + IntToStr(i + 1)] := s;
      if s <> '' then
        hasData := True;
    end;
  end;

  if hasData then
    sqlMrezniPlanCore['VIDNO'] := 1
  else
    sqlMrezniPlanCore['VIDNO'] := 0;
end;

procedure TfrmMiceMrezniPlan.PripraviPregled;
var
  sql, sqls: string;
  i, destId, storTip, lookupTip, virId, dogId: Integer;
  dStart, dEnd, curDay: TDateTime;
  rec: TRecordData;
  dln: TDataLine;
begin
  if FInitializing or VarIsNull(dtDatumOd.EditValue) or (dtDatumOd.Date = NullDate) then
    Exit;

  if VarIsNull(cbDestinacija.EditValue) then
    destId := 0
  else
    destId := cbDestinacija.EditValue;

  if (filterDest <> destId) or
     (filterDatum_od <> dtDatumOd.Date) or
     (filterDatum_do <> dtDatumDo.Date) or
     (filterSkrijPrazne <> cbSkrijPrazne.Checked) then
  begin
    if sqlMrezniPlanCore.Filtered then
      sqlMrezniPlanCore.Filtered := False;

    sql := memSqlMrezniPlanCore;
    sqls := memSqlMrezniPlanStoritve;

    if (dmMICE.sqlIzbraniObrati_predloga <> '') and (destId = 0) then // Èe imajo izbrane vse destinacije vseeno omejimo katere lahko vidijo
    begin
      sql := StringReplace(sql, '/*DOVOLJENE_DESTINACIJE_REPLACE*/',
        ' AND MV.STRM_ID IN (' + dmMICE.sqlIzbraniObrati_predloga + ') ', [rfReplaceAll, rfIgnoreCase]);
      sql := StringReplace(sql, '/*DOVOLJENE_LOKACIJE_REPLACE*/',
        ' AND ML.DESTINACIJA_ID IN (SELECT D.DESTINACIJA_ID FROM DESTINACIJE D INNER JOIN STR_MESTO SM ON SM.FIRMA = D.FIRMA WHERE SM.STR_MESTO_ID IN (' + dmMICE.sqlIzbraniObrati_predloga + ')) ', [rfReplaceAll, rfIgnoreCase]);
      sqls := StringReplace(sqls, '/*DOVOLJENE_DESTINACIJE_REPLACE*/',
        ' AND MV.STRM_ID IN (' + dmMICE.sqlIzbraniObrati_predloga + ') ', [rfReplaceAll, rfIgnoreCase]);
      sqls := StringReplace(sqls, '/*DOVOLJENE_LOKACIJE_REPLACE*/',
        ' AND ML.DESTINACIJA_ID IN (SELECT D.DESTINACIJA_ID FROM DESTINACIJE D INNER JOIN STR_MESTO SM ON SM.FIRMA = D.FIRMA WHERE SM.STR_MESTO_ID IN (' + dmMICE.sqlIzbraniObrati_predloga + ')) ', [rfReplaceAll, rfIgnoreCase]);
    end;

    sqlMrezniPlanCore.Close;
    sqlMrezniPlanCore.SQL.Text := sql;
    sqlMrezniPlanCore.ParamByName('DESTINACIJA_ID').AsInteger := destId;
    sqlMrezniPlanCore.Active := True;

    grdwbnd_tvDAN1.Caption := FormatDateTime('dd.mm.yyyy', dtDatumOd.Date);
    grdwbnd_tvDAN2.Caption := FormatDateTime('dd.mm.yyyy', IncDay(dtDatumOd.Date, 1));
    grdwbnd_tvDAN3.Caption := FormatDateTime('dd.mm.yyyy', IncDay(dtDatumOd.Date, 2));
    grdwbnd_tvDAN4.Caption := FormatDateTime('dd.mm.yyyy', IncDay(dtDatumOd.Date, 3));
    grdwbnd_tvDAN5.Caption := FormatDateTime('dd.mm.yyyy', IncDay(dtDatumOd.Date, 4));
    grdwbnd_tvDAN6.Caption := FormatDateTime('dd.mm.yyyy', IncDay(dtDatumOd.Date, 5));
    grdwbnd_tvDAN7.Caption := FormatDateTime('dd.mm.yyyy', IncDay(dtDatumOd.Date, 6));

    sqlMrezniPlanStoritve.Close;
    sqlMrezniPlanStoritve.SQL.Text := sqls;
    sqlMrezniPlanStoritve.ParamByName('DATUM_OD').AsDateTime := dtDatumOd.Date;
    sqlMrezniPlanStoritve.ParamByName('DATUM_DO').AsDateTime := IncDay(dtDatumDo.Date, 1);
    sqlMrezniPlanStoritve.ParamByName('DESTINACIJA_ID').AsInteger := destId;
    sqlMrezniPlanStoritve.Active := True;

    // Pripravimo podatke v lokalni objekt in indeks za O(1) dostop
    FRecordDataDict.Clear;
    FRecordDataList.Clear;

    // Najprej napolnimo za vse prostore in vse dneve
    sqlMrezniPlanCore.First;
    while not sqlMrezniPlanCore.Eof do
    begin
      for i := 0 to 6 do
      begin
        rec := TRecordData.Create;
        rec.Tip := sqlMrezniPlanCore.FieldByName('TIP').AsInteger;
        rec.Vir_ID := sqlMrezniPlanCore.FieldByName('ID').AsInteger;
        rec.Datum := Trunc(IncDay(dtDatumOd.Date, i));
        FRecordDataList.Add(rec);
        FRecordDataDict.AddOrSetValue(MakeCellKey(rec.Tip, rec.Vir_ID, rec.Datum), rec);
      end;
      sqlMrezniPlanCore.Next;
    end;

    // TIP:
    // 10 = PROSTOR
    // 11 = POVEZANI PROSTOR
    // 20 = LOKACIJA
    // Dodajmo še storitve v vrstice za vsak dan v tedenskem intervalu
    sqlMrezniPlanStoritve.First;
    while not sqlMrezniPlanStoritve.Eof do
    begin
      storTip := sqlMrezniPlanStoritve.FieldByName('TIP').AsInteger;
      if (storTip = 10) or (storTip = 11) then
        lookupTip := 10
      else
        lookupTip := storTip;

      virId := sqlMrezniPlanStoritve.FieldByName('ID').AsInteger;
      dogId := sqlMrezniPlanStoritve.FieldByName('MICEGL_AI').AsInteger;

      dStart := Max(Trunc(sqlMrezniPlanStoritve.FieldByName('DATUM_URA_OD').AsDateTime), Trunc(dtDatumOd.Date));
      dEnd := Min(Trunc(sqlMrezniPlanStoritve.FieldByName('DATUM_URA_DO').AsDateTime), Trunc(dtDatumDo.Date));

      curDay := dStart;
      while curDay <= dEnd do
      begin
        if FRecordDataDict.TryGetValue(MakeCellKey(lookupTip, virId, curDay), rec) then
        begin
          // Èe je prazno ali pa se nova glava dogodka razlikuje od zadnje vnešene, zapišimo najprej glavo dogodka
          if (rec.Vrstice.Count = 0) or (rec.Vrstice[rec.Vrstice.Count - 1].Dog_ID <> dogId) then
          begin
            dln := TDataLine.Create;
            dln.Vrstica := sqlMrezniPlanStoritve.FieldByName('NAZIV_DOGODKA').AsString;
            dln.VrstaVpisa := 'GLAVA';
            dln.Dog_ID := dogId;
            rec.Vrstice.Add(dln);
          end;

          // Dodamo storitev
          dln := TDataLine.Create;
          if storTip = 11 then
            dln.Vrstica := sqlMrezniPlanStoritve.FieldByName('NAZIV').AsString + ' (povezana)'
          else
            dln.Vrstica := sqlMrezniPlanStoritve.FieldByName('NAZIV').AsString;
          dln.VrstaVpisa := 'STORITEV';
          dln.DatumOd := sqlMrezniPlanStoritve.FieldByName('DATUM_URA_OD').AsDateTime;
          dln.DatumDo := sqlMrezniPlanStoritve.FieldByName('DATUM_URA_DO').AsDateTime;
          dln.Dog_ID := dogId;
          rec.Vrstice.Add(dln);
        end;
        curDay := IncDay(curDay, 1);
      end;

      sqlMrezniPlanStoritve.Next;
    end;

    sqlMrezniPlanCore.Refresh;

    // Filtriranje vidnosti praznih vrstic
    if cbSkrijPrazne.Checked then
    begin
      sqlMrezniPlanCore.Filter := 'VIDNO = 1';
      sqlMrezniPlanCore.Filtered := True;
    end else
    begin
      sqlMrezniPlanCore.Filter := '';
      sqlMrezniPlanCore.Filtered := False;
    end;

    // Update filtra
    filterDest := destId;
    filterDatum_od := dtDatumOd.Date;
    filterDatum_do := dtDatumDo.Date;
    filterSkrijPrazne := cbSkrijPrazne.Checked;
  end;
end;

function TfrmMiceMrezniPlan.VrniPodatekeZaCelico(pTip, pVir: Integer; pDatum: TDateTime): TObjectList<TDataLine>;
var
  rec: TRecordData;
begin
  Result := nil;
  if Assigned(FRecordDataDict) and FRecordDataDict.TryGetValue(MakeCellKey(pTip, pVir, pDatum), rec) then
    Result := rec.Vrstice;
end;

end.