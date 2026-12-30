unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Typinfo, Vcl.ComCtrls,
  Vcl.Samples.Spin, Vcl.ExtCtrls,
  DMSchema, DMFirebird, DMFireDAC, DMSQLServer,
  htmlvtree, htreports, htmlcomp, htxml, htdefscriptadapter, htfontawesome, sqlparse,
  htscriptparse, htutils, sqlhleditor, Vcl.Menus;

type

  TSQLDemoForm = class(TForm)
    Panel2: TPanel;
    HtPanel1: THtPanel;
    Splitter1: TSplitter;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    Label1: TLabel;
    BlockIndent: TSpinEdit;
    SpacesAfterComma: TCheckBox;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    CaseReserved: TComboBox;
    CaseTables: TComboBox;
    CaseTableAliases: TComboBox;
    CaseFields: TComboBox;
    CaseFieldAliases: TComboBox;
    CaseParams: TComboBox;
    CaseFunctions: TComboBox;
    GroupBox2: TGroupBox;
    QuoteSchema: TCheckBox;
    QuoteTables: TCheckBox;
    QuoteFields: TCheckBox;
    GroupBox3: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    LFSelect: TComboBox;
    LFFrom: TComboBox;
    LFJoin: TComboBox;
    LFWhere: TComboBox;
    LFGroup: TComboBox;
    LFHaving: TComboBox;
    LFOrder: TComboBox;
    LFUnion: TComboBox;
    LFField: TComboBox;
    LFTable: TComboBox;
    FormatBtn: TButton;
    AsBeforeFieldAlias: TCheckBox;
    TabSheet2: TTabSheet;
    SchemaPanel: THtReportPanel;
    TabSheet3: TTabSheet;
    CountBtn: TButton;
    RowLimitClick: TButton;
    ExpandAsterisk: TButton;
    ReplaceFieldBtn: TButton;
    ReplaceSourceField: TEdit;
    ReplaceDestField: TEdit;
    Timer1: TTimer;
    SourceDialect: TComboBox;
    DestDialect: TComboBox;
    ConvertDialect: TButton;
    PopupMenu1: TPopupMenu;
    Createqueryfortable1: TMenuItem;
    Createqueryfortable2: TMenuItem;
    procedure FormatBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure EditorChange(Sender: TObject);
    procedure ExpandAsteriskClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure ReplaceFieldBtnClick(Sender: TObject);
    procedure ConvertDialectClick(Sender: TObject);
    procedure RowLimitClickClick(Sender: TObject);
    procedure CountBtnClick(Sender: TObject);
    procedure Createqueryfortable1Click(Sender: TObject);
  private
    procedure UpdateSchema;
  public
    DefaultSQLDialect: TSQLDialectClass;
    Editor: TSQLHLEditor;
    procedure AddField(const AName: string);
    procedure RemoveField(const AName: string);
    procedure OrderByField(const AName: string);
    procedure ApplyFormat(SF: TSQLFormatter);
    procedure SetEditor(SQ: TSQLSelectQuery; SF: TSQLFormatter);
  end;


var
  SQLDemoForm: TSQLDemoForm;

implementation

{$R *.dfm}

procedure TSQLDemoForm.AddField(const AName: string);
var SQ: TSQLSelectQuery;
    SF: TSQLFormatter;
begin
  SQ := TSQLSelectQuery.Create(nil);
  try
    SQ.ParseSQL(Editor.Lines.Text, DefaultSQLDialect);
    SQ.AddColumn(copy(AName, 1, pos('.', AName) - 1), copy(AName, pos('.', AName) + 1, MaxInt));
    SF := TSQLFormatter.Create(nil);
    try
      ApplyFormat(SF);
      SetEditor(SQ, SF);
    finally
      SF.Free
    end;
  finally
    SQ.Free
  end;
end;

procedure TSQLDemoForm.ApplyFormat(SF: TSQLFormatter);
begin
  SF.BlockIndent := BlockIndent.Value;
  SF.SpaceAfterComma := SpacesAfterComma.Checked;
  SF.AsBeforeFieldAlias := AsBeforeFieldAlias.Checked;
  SF.CaseReserved := TSQLFormatterCase(CaseReserved.ItemIndex);
  SF.CaseTables := TSQLFormatterCase(CaseTables.ItemIndex);
  SF.CaseTableAliases := TSQLFormatterCase(CaseTableAliases.ItemIndex);
  SF.CaseFields := TSQLFormatterCase(CaseFields.ItemIndex);
  SF.CaseFieldAliases := TSQLFormatterCase(CaseFieldAliases.ItemIndex);
  SF.CaseParams := TSQLFormatterCase(CaseParams.ItemIndex);
  SF.CaseFunctions := TSQLFormatterCase(CaseFunctions.ItemIndex);
  if QuoteSchema.Checked then
     SF.QuoteSchema := fqDouble
  else
     SF.QuoteSchema := fqNone;
  if QuoteFields.Checked then
     SF.QuoteFields := fqDouble
   else
     SF.QuoteFields := fqNone;
  if QuoteTables.Checked then
     SF.QuoteTables := fqDouble
   else
     SF.QuoteTables := fqNone;
  SF.LineFeedSelect := TSQLFormatterLineFeeds(byte(LFSelect.ItemIndex));
  SF.LineFeedField := TSQLFormatterLineFeeds(byte(LFField.ItemIndex));
  SF.LineFeedFrom := TSQLFormatterLineFeeds(byte(LFFrom.ItemIndex));
  SF.LineFeedJoin := TSQLFormatterLineFeeds(byte(LFJoin.ItemIndex));
  SF.LineFeedTable := TSQLFormatterLineFeeds(byte(LFTable.ItemIndex));
  SF.LineFeedWhere := TSQLFormatterLineFeeds(byte(LFWhere.ItemIndex));
  SF.LineFeedGroup := TSQLFormatterLineFeeds(byte(LFGroup.ItemIndex));
  SF.LineFeedHaving := TSQLFormatterLineFeeds(byte(LFHaving.ItemIndex));
  SF.LineFeedOrder := TSQLFormatterLineFeeds(byte(LFOrder.ItemIndex));
  SF.LineFeedUnion := TSQLFormatterLineFeeds(byte(LFUnion.ItemIndex));
end;

procedure TSQLDemoForm.FormatBtnClick(Sender: TObject);
var SQ: TSQLSelectQuery;
    SF: TSQLFormatter;
    CaretPos, X, Y: integer;
begin
  SF := TSQLFormatter.Create(nil);
  try
    ApplyFormat(SF);
    SQ := TSQLSelectQuery.Create(nil);
    try
      SQ.ParseSQL(Editor.Lines.Text, DefaultSQLDialect);
      CaretPos := Editor.PosFromCaret(Editor.CaretX, Editor.CaretY) + 1;
      SQ.CaretPosition := CaretPos;
      SetEditor(SQ, SF);
      Editor.CaretFromPos(SQ.CaretPosition - 1, X, Y);
      Editor.SetCaret(X, Y);
      Editor.SetFocus;
    finally
      SQ.Free;
    end;
  finally
    SF.Free;
  end;
end;

procedure TSQLDemoForm.CountBtnClick(Sender: TObject);
var SQ: TSQLSelectQuery;
    SF: TSQLFormatter;
begin
  SQ := TSQLSelectQuery.Create(nil);
  try
    SQ.ParseSQL(Editor.Lines.Text, DefaultSQLDialect);
    if SQ.Statements.Count > 0 then
    begin
      SQ.Statements[0].Columns.Clear;
      SQ.Statements[0].AddExpressionColumn('count(*)');
      SF := TSQLFormatter.Create(nil);
      try
        ApplyFormat(SF);
        SetEditor(SQ, SF);
      finally
        SF.Free
      end;
    end;
  finally
    SQ.Free
  end;
end;

procedure TSQLDemoForm.Createqueryfortable1Click(Sender: TObject);
var SQ: TSQLSelectQuery;
    SF: TSQLFormatter;
    s: string;
    T: TDMTable;
begin
  s := Editor.TokenAtCaret.Name;
  if s = '' then
  begin
    HtNotifyInfo('Place caret on table name');
    exit;
  end;
  T := TDMSchema.GlobalSchema.TablebyName(s);
  SQ := TSQLSelectQuery.Create(nil);
  try
    SQ.CreateQueryforTable(T.Name, TMenuItem(Sender).Tag);
    SF := TSQLFormatter.Create(nil);
    try
      SQ.AsString(SF);
      Editor.Lines.Text := SF.AsString;
    finally
      SF.Free
    end;
  finally
    SQ.Free
  end;
end;

procedure TSQLDemoForm.RowLimitClickClick(Sender: TObject);
var SQ: TSQLSelectQuery;
    SF: TSQLFormatter;
begin
  SQ := TSQLSelectQuery.Create(nil);
  try
    SQ.ParseSQL(Editor.Lines.Text, DefaultSQLDialect);
    if SQ.Statements[0].TopRowLimit = nil then
      SQ.Statements[0].TopRowLimit := TSQLTopRowLimit.Create(SQ.Statements[0]);
    SQ.Statements[0].TopRowLimit.ParseString('FIRST 100');
    SF := TSQLFormatter.Create(nil);
    try
      ApplyFormat(SF);
      SetEditor(SQ, SF);
    finally
      SF.Free
    end;
  finally
    SQ.Free
  end;
end;


procedure TSQLDemoForm.ReplaceFieldBtnClick(Sender: TObject);
var SQ: TSQLSelectQuery;
    SF: TSQLFormatter;
begin
  SQ := TSQLSelectQuery.Create(nil);
  try
    SQ.ParseSQL(Editor.Lines.Text, DefaultSQLDialect);
    SQ.ReplaceField(copy(ReplaceSourceField.Text, 1, pos('.', ReplaceSourceField.Text) - 1), copy(ReplaceSourceField.Text, pos('.', ReplaceSourceField.Text) + 1, MaxInt),
      copy(ReplaceDestField.Text, 1, pos('.', ReplaceDestField.Text) - 1), copy(ReplaceDestField.Text, pos('.', ReplaceDestField.Text) + 1, MaxInt));
    SF := TSQLFormatter.Create(nil);
    ApplyFormat(SF);
    SetEditor(SQ, SF);
  finally
    SQ.Free
  end;

end;

function CombotoDialect(const Index: integer): TSQLDialectClass;
begin
  case Index  of
    1: Result := TSQLDialectFireBird;
    2: Result := TSQLDialectOracle;
    3: Result := TSQLDialectOracle12;
    4: Result := TSQLDialectMSSQLServer;
    5: Result := TSQLDialectPostgres;
    6: Result := TSQLDialectMySQL;
    else Result := TSQLDialect;
  end;
end;

procedure TSQLDemoForm.ConvertDialectClick(Sender: TObject);
var SQ: TSQLSelectQuery;
    SF: TSQLFormatter;
begin
  SQ := TSQLSelectQuery.Create(nil);
  try
    DefaultSQLDialect := CombotoDialect(DestDialect.ItemIndex);
    SQ.ParseSQL(Editor.Lines.Text, CombotoDialect(SourceDialect.ItemIndex));
    SQ.DialectClass := CombotoDialect(DestDialect.ItemIndex);
    SF := TSQLFormatter.Create(nil);
    try
      ApplyFormat(SF);
      SetEditor(SQ, SF);
    finally
      SF.Free
    end;
    SourceDialect.ItemIndex := DestDialect.ItemIndex;
    DefaultSQLDialect := CombotoDialect(SourceDialect.ItemIndex);
  finally
    SQ.Free
  end;
end;


procedure TSQLDemoForm.EditorChange(Sender: TObject);
begin
  Timer1.Enabled := false;
  Timer1.Enabled := true;
end;

procedure TSQLDemoForm.ExpandAsteriskClick(Sender: TObject);
var SQ: TSQLSelectQuery;
    SF: TSQLFormatter;
begin
  SQ := TSQLSelectQuery.Create(nil);
  try
    SQ.ParseSQL(Editor.Lines.Text, DefaultSQLDialect);
    SQ.ExpandAsterisk;
    SF := TSQLFormatter.Create(nil);
    try
      ApplyFormat(SF);
      SetEditor(SQ, SF);
    finally
      SF.Free
    end;
  finally
    SQ.Free
  end;
end;


procedure TSQLDemoForm.FormCreate(Sender: TObject);
begin
  Editor := TSQLHLEditor.Create(Self);
  Editor.Parent := Panel2;
  Editor.Align := alClient;
  Editor.OnChange := EditorChange;
  Editor.PopupMenu := PopupMenu1;

  DefaultSQLDialect := TSQLDialectFireBird;
  TDMSchema.GlobalSchema := TDMSchema.Create('', TDMFDProvider.Create(ExtractFilePath(Paramstr(0)) + 'test.fb@sysdba;masterkey', Firebird),
   TDMFirebirdAdapter.Create);

  TDMSchema.GlobalSchema.Reload;
  SchemaPanel.PreservePositionOnHTMLChange := true;
end;

procedure TSQLDemoForm.OrderByField(const AName: string);
var SQ: TSQLSelectQuery;
    SF: TSQLFormatter;
begin
  SQ := TSQLSelectQuery.Create(nil);
  try
    SQ.ParseSQL(Editor.Lines.Text, DefaultSQLDialect);
    SQ.OrderByColumn(copy(AName, 1, pos('.', AName) - 1), copy(AName, pos('.', AName) + 1, MaxInt));
    SF := TSQLFormatter.Create(nil);
    try
      ApplyFormat(SF);
      SetEditor(SQ, SF);
    finally
      SF.Free
    end;
  finally
    SQ.Free
  end;
end;

procedure TSQLDemoForm.UpdateSchema;
var XN, T: THtXMLNode;
    SQ: TSQLSelectQuery;
    SF: TSQLFormatter;
    L: TStringList;
    i: integer;
    s: string;
begin
  if TDMSchema.GlobalSchema = nil then
    exit;
  XN := THtXMLNode.Create('<ALL>' + TDMSchema.GlobalSchema.Tables.AsXML('TABLES_IN_QUERY') + '</ALL>');
  try
    SQ := TSQLSelectQuery.Create(nil);
    try
      SQ.ParseSQL(Editor.Lines.Text, DefaultSQLDialect);
      L := TStringList.Create;
      L.Sorted := true;
      L.Duplicates := dupIgnore;
      SQ.GetAllUsedTables(L);
      for i := 0 to L.Count - 1 do
      begin
        T := THtXMLNode(XN.FindNodebyAttr('TABLE', 'NAME', AnsiUpperCase(L[i])));
        if Assigned(T) then
          T['USED'] := 'true';
      end;
      L.Clear;
      SQ.GetAllUsedFields(L);
      for i := 0 to L.Count - 1 do
      begin
        T := THtXMLNode(XN.FindNodebyAttr('FIELD', 'FULLNAME', AnsiUpperCase(L[i])));
        if Assigned(T) then
          T['USED'] := 'true';
      end;
      SF := TSQLFormatter.Create(nil);
      try
        //SQ.AsString(SF);
        for i := 0 to SQ.Warnings.Count - 1 do
          s := s + '<div class="warning"><span style="color:maroon">Warning: </span>' + SQ.Warnings[i].Message + '</div>';
      finally
        SF.Free;
      end;
      HtPanel1.HTML.text := s;
      L.Free;
    finally
      SQ.Free;
    end;
    SchemaPanel.Reload(XN);
    SchemaPanel.Repaint;
  finally
    XN.Free;
  end;
end;

procedure TSQLDemoForm.PageControl1Change(Sender: TObject);
begin
  UpdateSchema;
end;

procedure TSQLDemoForm.RemoveField(const AName: string);
var SQ: TSQLSelectQuery;
    SF: TSQLFormatter;
    X, Y: integer;
begin
  SQ := TSQLSelectQuery.Create(nil);
  try
    SQ.ParseSQL(Editor.Lines.Text, DefaultSQLDialect);
    SQ.CaretPosition := Editor.PosFromCaret(Editor.CaretX, Editor.CaretY) + 1;
    SQ.RemoveColumn(copy(AName, 1, pos('.', AName) - 1), copy(AName, pos('.', AName) + 1, MaxInt));
    SF := TSQLFormatter.Create(nil);
    try
      ApplyFormat(SF);
      SetEditor(SQ, SF);
    finally
      SF.Free
    end;
    Editor.CaretFromPos(SQ.CaretPosition - 1, X, Y);
    Editor.SetCaret(X, Y);
  finally
    SQ.Free
  end;
end;

procedure TSQLDemoForm.SetEditor(SQ: TSQLSelectQuery; SF: TSQLFormatter);
begin
  SQ.AsString(SF);
  Editor.Lines.Text := SF.AsString;
  Editor.SetFocus;
end;

procedure TSQLDemoForm.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled := false;
  try
    UpdateSchema;
  except on E: Exception do
    HtPanel1.HTML.Text := '<c:red>' + E.Message + '</c>'
  end;
end;


end.
