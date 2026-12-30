unit DialogRONabor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DialogROSifrant, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinOffice2010Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, Menus, StdCtrls, cxButtons, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, ExtCtrls, cxNavigator,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxSkinOffice2010Silver, Generics.Collections, cxContainer, cxTextEdit,
  dxTokenEdit, DataROpomba, dxDateRanges, dxScrollbarAnnotations;

type
  TdlgRONabor = class(TdlgROSifrant)
    Panel4: TPanel;
    Label1: TLabel;
    edIskalniText: TEdit;
    btIsci: TcxButton;
    btCleanIsci: TcxButton;
    grdwNAZIV: TcxGridDBColumn;
    grdwEMAIL: TcxGridDBColumn;
    grdwSIFRA: TcxGridDBColumn;
    Panel5: TPanel;
    Panel6: TPanel;
    Label2: TLabel;
    edtPrejemnikiAlarma: TdxTokenEdit;
    procedure btnIzberiClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btIsciClick(Sender: TObject);
    procedure btCleanIsciClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdwDblClick(Sender: TObject);
    procedure grdwCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    var dataOpombe: TdmROpombe;
  public
    { Public declarations }
    var dovoljenje_FunkcijaPrejemnikaAlarma : string;
    var kontrola_firma: Boolean;
    var firma_obrat: Integer;
    procedure SetDataOpomba (pDataOpombe: TdmROpombe);
  end;

var
  dlgRONabor: TdlgRONabor;


implementation

{$R *.dfm}

uses FormROpombe;

procedure TdlgRONabor.SetDataOpomba (pDataOpombe: TdmROpombe);
begin
  dataOpombe := pDataOpombe;
end;

procedure TdlgRONabor.btCleanIsciClick(Sender: TObject);
begin
  inherited;
  edIskalniText.Text := '';
  edIskalniText.SetFocus;
end;

procedure TdlgRONabor.btIsciClick(Sender: TObject);
var
  sql, iskano: string;
begin
  inherited;
  iskano := AnsiUpperCase(Trim(edIskalniText.Text));

  sql :=
    'SELECT NAZIV, EMAIL, OSEBA_ID AS SIFRA ' +
    'FROM ( ' +
    '  SELECT NAZIV, EMAIL, OSEBA_ID ' +
    '  FROM OSEBJE ' +
    '  WHERE COALESCE(V_UPORABI, 0) <> 2 ' +
    '    AND EMAIL IS NOT NULL ' +
    '    AND FUNKCIJA IN (' + dovoljenje_FunkcijaPrejemnikaAlarma + ') ' +
    '  UNION ' +
    '  SELECT NAZIV, EMAIL, OSEBA_ID ' +
    '  FROM IMENIK ' +
    '  WHERE COALESCE(V_UPORABI, 0) <> 2 ' +
    '    AND NULLIF(EMAIL, '''') IS NOT NULL ';

  if kontrola_firma then
    sql := sql + ' AND COALESCE(FIRMA, :FIRMA) = :FIRMA ';

  sql := sql + ') ';

  if iskano <> '' then
    sql := sql + 'WHERE UPPER(NAZIV) LIKE :ISKANO OR UPPER(EMAIL) LIKE :ISKANO '
  else
    sql := sql + 'WHERE 1 = 0 ';

  dataOpombe.sqlOsebje.Close;
  dataOpombe.sqlOsebje.SQL.Text := sql;

  if kontrola_firma then
    dataOpombe.sqlOsebje.ParamByName('FIRMA').AsString := IntToStr(firma_obrat);

  if iskano <> '' then
    dataOpombe.sqlOsebje.ParamByName('ISKANO').AsString := '%' + iskano + '%';

  dataOpombe.sqlOsebje.Open;
end;

procedure TdlgRONabor.btnIzberiClick(Sender: TObject);
begin
  inherited;

  if edtPrejemnikiAlarma.EditValue = Null then
  begin
    ShowMessage('Noben naslov ni izbran! Naredite dvoklik na naslov da ga dodate med izbrane.');
    Exit;
  end;

  modalResult := mrOK;
end;


procedure TdlgRONabor.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if edIskalniText.Focused then btIsci.Click
    else Perform(CM_DIALOGKEY, VK_TAB, 0);
    //PeekMessage(Mgs, 0, WM_CHAR, WM_CHAR, PM_REMOVE);
  end;

  if(KEY = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    //PeekMessage(Mgs, 0, WM_CHAR, WM_CHAR, PM_REMOVE);
  end;
end;

procedure TdlgRONabor.FormShow(Sender: TObject);
begin
  inherited;

  // Vse komponente na formi priklopimo na lokalni dataset
  grdw.DataController.DataSource := dataOpombe.dsOsebje;

  edIskalniText.Text := '';
  btIsci.Click;

  edIskalniText.SetFocus;
end;

procedure TdlgRONabor.grdwCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
  inherited;
//  if AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('KATEGORIJA_ID').Index] = 2 then
//  begin
//    ACanvas.Brush.Color := frmStyles.styleBackgoundRed.Color; // $008080FF; //Rdeèa;
//    if AViewInfo.GridRecord.Selected then ACanvas.Font.Color := frmStyles.styleFontWhite.TextColor;
//  end
//  else if AViewInfo.GridRecord.Selected then ACanvas.Brush.Color := frmStyles.styleCelicaIzbrana.Color;
end;

procedure TdlgRONabor.grdwDblClick(Sender: TObject);
var
  editorTxt, newTxt: string;
  i: Integer;
  sl: TStringList;
  tokenExists: Boolean;
begin
  inherited;

  // 1. Varovalo, èe ni izbrane nobene vrstice
  if grdw.Controller.SelectedRecordCount = 0 then
    Exit;

  // 2. Branje po stolpcu grdwEMAIL.Index ter varna pretvorba iz Variant
  newTxt := Trim(VarToStr(grdw.Controller.SelectedRecords[0].Values[grdwEMAIL.Index]));
  if newTxt = '' then
    Exit;

  // 3. Preverimo dejansko trenutno izbrane naslove v edtPrejemnikiAlarma.Text
  sl := TStringList.Create;
  try
    sl.Delimiter := ';';
    sl.StrictDelimiter := True;
    sl.DelimitedText := Trim(edtPrejemnikiAlarma.Text);
    for i := 0 to sl.Count - 1 do
    begin
      if SameText(Trim(sl[i]), newTxt) then
        Exit;
    end;
  finally
    sl.Free;
  end;

  // 4. V Properties.Tokens dodamo definicijo le, èe še ne obstaja
  tokenExists := False;
  for i := 0 to edtPrejemnikiAlarma.Properties.Tokens.Count - 1 do
  begin
    if SameText(Trim(edtPrejemnikiAlarma.Properties.Tokens[i].Text), newTxt) then
    begin
      tokenExists := True;
      Break;
    end;
  end;
  if not tokenExists then
    edtPrejemnikiAlarma.Properties.Tokens.Add(newTxt, newTxt, '', nil, -1);

  editorTxt := Trim(edtPrejemnikiAlarma.Text);
  if editorTxt <> '' then
    editorTxt := editorTxt + ';' + newTxt
  else
    editorTxt := newTxt;

  edtPrejemnikiAlarma.Text := editorTxt;
end;

end.
