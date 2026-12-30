unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Math, IniFiles,
  Vcl.ComCtrls, VCL.Controls, VCL.Forms, VCL.Dialogs, Vcl.StdCtrls, Data.DB,
  Vcl.ExtCtrls, VirtualTrees, JvExControls, JvEditorCommon,
  JvUnicodeEditor, JvUnicodeHLEditor,
  htmlcomp, htmlvtree, htxml, htmlpars, htfontawesome,
  DMOracle, DMPostgres, DMFireDAC, DMSchema, DMMySQL, DMSQLServer, DMFirebird;

type
  TMainForm = class(TForm)
    Splitter1: TSplitter;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    CreateScriptEditor: TJvWideHLEditor;
    Panel1: TPanel;
    Tree: THtVirtualXMLTree;
    Panel2: TPanel;
    DBPath: TLabeledEdit;
    UserEdit: TLabeledEdit;
    PassEdit: TLabeledEdit;
    Label1: TLabel;
    DBCombo: TComboBox;
    ConnectBtn: TButton;
    Panel3: TPanel;
    RTree: THtVirtualXMLTree;
    Panel4: TPanel;
    Label2: TLabel;
    RDBPath: TLabeledEdit;
    RUserEdit: TLabeledEdit;
    RPassEdit: TLabeledEdit;
    RDBCombo: TComboBox;
    RConnectBtn: TButton;
    Splitter2: TSplitter;
    CompareBtn: TButton;
    SchemaEdit: TLabeledEdit;
    RSchemaEdit: TLabeledEdit;
    CompareTableBtn: TButton;
    procedure ConnectBtnClick(Sender: TObject);
    procedure TreeExpanding(Sender: TBaseVirtualTree;
      Node: PVirtualNode; var Allowed: Boolean);
    procedure TreeFocusChanged(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex);
    procedure RConnectBtnClick(Sender: TObject);
    procedure CompareBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure CompareTableBtnClick(Sender: TObject);
  private
    procedure LoadIni;
    { Private declarations }
  public
    Schema, RSchema: TDMSchema;
    procedure SaveIni;
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

procedure TMainForm.CompareBtnClick(Sender: TObject);
begin
  if (Schema = nil) or (RSchema = nil) then
    raise Exception.Create('Please load both schemas');
  CreateScriptEditor.Lines.Text := Schema.Adapter.CreateUpdateScript(RSchema);
end;

procedure TMainForm.CompareTableBtnClick(Sender: TObject);
var TSource, TDest: TDMTable;
    s: string;
begin
  if (Schema = nil) or (RSchema = nil) then
    raise Exception.Create('Please load both schemas');
  if Tree.FocusedNode = nil then
    raise Exception.Create('No table selected');
  s := Tree.FocusedXML['TABLE'];
  if s = '' then
    exit;
  TSource := Schema.TablebyName(s);
  TDest := RSchema.TablebyName(s);
  CreateScriptEditor.Lines.Text := Schema.Adapter.TableDataDiffSQL(TSource, TDest);
end;

procedure TMainForm.ConnectBtnClick(Sender: TObject);
var AA: TDMAdapter;
    PR: TDMProvider;
    A: boolean;
    s: string;
begin
  SaveIni;
  AA := nil;
  PR := nil;
  s := DBPath.Text + '@' + UserEdit.Text + ';' + PassEdit.Text;
  case DBCombo.ItemIndex of
    0: begin
        PR := TDMFDProvider.Create(s, Oracle);
        AA := TDMOracleAdapter.Create;
    end;
    1: begin
        PR := TDMFDProvider.Create(s, MySQL);
        AA := TDMMySQLAdapter.Create;
    end;
    2: begin
        PR := TDMFDProvider.Create(s, Postgres);
        AA := TDMPostgresAdapter.Create;
       end;
    3: begin
        PR := TDMFDProvider.Create(s, MSSQL);
        AA := TDMMSSQLAdapter.Create;
       end;
    4: begin
        PR := TDMFDProvider.Create(s, Firebird);
        AA := TDMFirebirdAdapter.Create;
       end;
  end;
  Schema := TDMSchema.Create(SchemaEdit.Text, PR, AA);
  TreeExpanding(Tree, nil, A);
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  LoadIni;
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  FreeAndNil(Schema);
  FreeAndNil(RSchema);
end;

procedure TMainForm.RConnectBtnClick(Sender: TObject);
var AA: TDMAdapter;
    PR: TDMProvider;
    A: boolean;
    s: string;
begin
  SaveIni;
  PR := nil;
  AA := nil;
  s := RDBPath.Text + '@' + RUserEdit.Text + ';' + RPassEdit.Text;
  case RDBCombo.ItemIndex of
    0: begin
        PR := TDMFDProvider.Create(s, Oracle);
        AA := TDMOracleAdapter.Create;
    end;
    1: begin
        PR := TDMFDProvider.Create(s, MySQL);
        AA := TDMMySQLAdapter.Create;
    end;
    2: begin
        PR := TDMFDProvider.Create(s, Postgres);
        AA := TDMPostgresAdapter.Create;
       end;
    3: begin
        PR := TDMFDProvider.Create(s, MSSQL);
        AA := TDMMSSQLAdapter.Create;
       end;
    4: begin
        PR := TDMFDProvider.Create(s, MSSQL);
        AA := TDMFirebirdAdapter.Create;
       end;
  end;
  RSchema := TDMSchema.Create(RSchemaEdit.Text,  PR, AA);
  TreeExpanding(RTree, nil, A);
end;

procedure TMainForm.SaveIni;
var II: TIniFile;
begin
  II := TIniFile.Create(ExtractFilePath(ParamStr(0)) + 'schemas.ini');
  try
    II.WriteString('Source', 'Database', DBPath.Text);
    II.WriteString('Source', 'User', UserEdit.Text);
    II.WriteString('Source', 'Pass', PassEdit.Text);
    II.WriteInteger('Source', 'Type', DBCombo.ItemIndex);
    II.WriteString('Dest', 'Database', RDBPath.Text);
    II.WriteString('Dest', 'User', RUserEdit.Text);
    II.WriteString('Dest', 'Pass', RPassEdit.Text);
    II.WriteInteger('Dest', 'Type', RDBCombo.ItemIndex);
  finally
    II.Free;
  end;
end;

procedure TMainForm.LoadIni;
var II: TIniFile;
begin
  II := TIniFile.Create(ExtractFilePath(ParamStr(0)) + 'schemas.ini');
  try
    DBPath.Text := II.ReadString('Source', 'Database', '');
    UserEdit.Text := II.ReadString('Source', 'User', '');
    PassEdit.Text := II.ReadString('Source', 'Pass', '');
    DBCombo.ItemIndex := II.ReadInteger('Source', 'Type', 2);
    RDBPath.Text := II.ReadString('Dest', 'Database', '');
    RUserEdit.Text := II.ReadString('Dest', 'User', '');
    RPassEdit.Text := II.ReadString('Dest', 'Pass', '');
    RDBCombo.ItemIndex := II.ReadInteger('Dest', 'Type', 2);
  finally
    II.Free;
  end;
end;


procedure TMainForm.TreeExpanding(Sender: TBaseVirtualTree;
  Node: PVirtualNode; var Allowed: Boolean);
var Res, R, Selected: THtXMLNode;
    T: TDMTable;
    F: TDMField;
    s: string;
    FK: TDMForeignKey;
    ID: TDMIndex;
    TreeSchema: TDMSchema;
begin
  if Sender = Tree then
    TreeSchema := Schema
  else
    TreeSchema := RSchema;
  { Tables }
  if Node = nil then
  begin
    Res := THtXMLNode.Create('<ROWDATA/>');
    for T in TreeSchema.Tables do
    begin
      R := Res.Add('TABLE');
      R['TABLE'] := T.Name;
      R['NAME'] := '<i class="fa fa-table"></i> ' + HtmlEncodeAttr(T.Name) + ' <span style="background: #ffffcc;">' + HtmlEncodeAttr(T.Description) + '</span>';
      R['CHILDCOUNT'] := '1';
    end;
    THtVirtualXMLTree(Sender).LoadfromXML(Res, Node);
    exit;
  end;
  { Already loaded - skip }
  if not (vsHasChildren in  Node.States) then
    exit;
  Selected := THtVirtualXMLTree(Sender).XML(Node);
  { Expand Table }
  if Selected.Tag = 'TABLE' then
  begin
    T := TreeSchema.TablebyName(Selected['TABLE']);
    s :='<ROWDATA TABLE="' + Selected['TABLE']+'"><FIELDS CHILDCOUNT="1" NAME="&lt;i class=&quot;fa fa-newspaper-o&quot; /&gt; Fields"/>';
    if Assigned(T.PrimaryKey) then
      s := s +  '<PK CHILDCOUNT="1" NAME="&lt;i class=&quot;fa fa-diamond&quot; /&gt; Primary Key: &lt;c:navy&gt;' + T.PrimaryKey.Name +'&lt;/c&gt;"/>';
    if T.ForeignKeys.Count > 0 then
      s := s +  '<FKEYS CHILDCOUNT="1" NAME="&lt;i class=&quot;fa fa-external-link&quot; /&gt; Foreign Keys"/>';
    if T.Indexes.Count > 0 then
      s := s +  '<INDEXES CHILDCOUNT="1" NAME="&lt;i class=&quot;fa fa-sort-amount-asc&quot; /&gt; Indexes"/>';
    s := s + '</ROWDATA/>';
    Res := THtXMLNode.Create(s);
    Selected.AddNode(Res);
    THtVirtualXMLTree(Sender).LoadfromXML(Res, Node);
  end else
  { Fields }
  if Selected.Tag = 'FIELDS' then
  begin
    T := TreeSchema.TablebyName(Selected.Parent['TABLE']);
    if T = nil then
      exit;
    Res := THtXMLNode.Create('<ROWDATA/>');
    Res['TABLE'] := T.Name;
    for F in T.Fields do
    begin
      R := Res.Add('FIELD');
      R['FIELD'] := F.Name;
      if F.IsNumeric then
        s := '<i class="fa fa-calculator"></i> '
      else
      if F.IsDateTime then
        s := '<i class="fa fa-calendar-o"></i> '
      else
      if F.IsText then
        s := '<i class="fa fa-file-text-o"></i> '
      else
        s := '<i class="fa fa-newspaper-o"></i> ';
      s := s + HtmlEncodeAttr(F.Name);
      if F.Description <> '' then
        s := s + ' <span style="background: #ffffcc;">' + HtmlEncodeAttr(F.Description) + '</span>';
      if Assigned(F.PrimaryKey) then
        s := '<span style="color: navy">' + s + '</span>';
      s := s + ' <span style="color: silver">';
      if F.NativeSQLType <> '' then
        s := s + HtmlEncodeAttr(F.NativeSQLType)
      else
        s := s + HtmlEncodeAttr(F.SQLType);
      s := s + '</span>';
      if Assigned(F.ForeignKey) then
      begin
        R['CHILDCOUNT'] := '1';
        s := s + ' <span style="color: green">&#8680; ' + F.ForeignKey.FKTable.Name + '</span>';
      end;
      R['NAME'] := s;
    end;
    Selected.AddNode(Res);
    THtVirtualXMLTree(Sender).LoadfromXML(Res, Node);
  end else
  { Field Foreign Key Table }
  if Selected.Tag = 'FIELD' then
  begin
    T := TreeSchema.TablebyName(Selected.Parent['TABLE']);
    if T = nil then
      exit;
    F := T.FieldbyName(Selected['FIELD']);
    if F = nil then
      exit;
    Res := THtXMLNode.Create('<ROWDATA/>');
    R := Res.Add('TABLE');
    R['TABLE'] := F.ForeignKey.FKTable.Name;
    R['NAME'] := '<i class="fa fa-table"></i> ' + HtmlEncodeAttr(F.ForeignKey.FKTable.Name) + ' <span style="color: silver">' + HtmlEncodeAttr(F.ForeignKey.FKFields.AsString) + '</span>';
      if Assigned(F.ForeignKey) then
        R['CHILDCOUNT'] := '1';
    Selected.AddNode(Res);
    THtVirtualXMLTree(Sender).LoadfromXML(Res, Node);
  end else
  { Foreign Keys }
  if Selected.Tag = 'FKEYS' then
  begin
    T := TreeSchema.TablebyName(Selected.Parent['TABLE']);
    if T = nil then
      exit;
    Res := THtXMLNode.Create('<ROWDATA/>');
    for FK in T.ForeignKeys do
    begin
      R := Res.Add('TABLE');
      R['TABLE'] := FK.FKTable.Name;
      R['NAME'] := '<i class="fa fa-external-link"></i> ' + HtmlEncodeAttr(FK.Name) + ' <span style="color: green">' +
        HtmlEncodeAttr(FK.Fields.AsString) + ' &#8680; ' + HtmlEncodeAttr(FK.FKTable.Name + '.' + FK.FKFields.AsString) + '</span>';
      R['CHILDCOUNT'] := '1';
    end;
    Selected.AddNode(Res);
    THtVirtualXMLTree(Sender).LoadfromXML(Res, Node);
  end else
  { Indexes }
  if Selected.Tag = 'INDEXES' then
  begin
    T := TreeSchema.TablebyName(Selected.Parent['TABLE']);
    if T = nil then
      exit;
    Res := THtXMLNode.Create('<ROWDATA/>');
    for ID in T.Indexes do
    begin
      R := Res.Add('INDEX');
      R['INDEX'] := ID.Name;
      R['NAME'] := '<i class="fa fa-external-link"></i> ' + HtmlEncodeAttr(ID.Name) + ' <span style="color: green">' +
        HtmlEncodeAttr(ID.Fields.AsString) + '</span>';
      R['CHILDCOUNT'] := '1';
    end;
    Selected.AddNode(Res);
    THtVirtualXMLTree(Sender).LoadfromXML(Res, Node);
  end else
  { Promary Key }
  if Selected.Tag = 'PK' then
  begin
    T := TreeSchema.TablebyName(Selected.Parent['TABLE']);
    if T = nil then
      exit;
    Res := THtXMLNode.Create('<ROWDATA/>');
    Res['TABLE'] := T.Name;
    for F in T.PrimaryKey.Fields do
    begin
      R := Res.Add('FIELD');
      R['FIELD'] := F.Name;
      s := '<i class="fa fa-newspaper-o"></i> ' + HtmlEncodeAttr(F.Name);
      s := s + ' <span style="color: silver">' + HtmlEncodeAttr(F.SQLType)+'</span>';
      if Assigned(F.ForeignKey) then
      begin
        R['CHILDCOUNT'] := '1';
        s := s + ' <span style="color: green">&#8680;' + F.ForeignKey.FKTable.Name+'</span>';
      end;
      R['NAME'] := s;
    end;
    Selected.AddNode(Res);
    THtVirtualXMLTree(Sender).LoadfromXML(Res, Node);
  end;
end;

procedure TMainForm.TreeFocusChanged(Sender: TBaseVirtualTree; Node: PVirtualNode;
  Column: TColumnIndex);
var TreeSchema: TDMSchema;
begin
  if Sender = Tree then
    TreeSchema := Schema
  else
    TreeSchema := RSchema;
  if Assigned(Node) and (THtVirtualXMLTree(Sender).XML(Node).Tag = 'TABLE') then
  begin
    CreateScriptEditor.Lines.Text := TreeSchema.Adapter.TableSQL(TreeSchema.TablebyName(THtVirtualXMLTree(Sender).XML(Node)['TABLE']));
  end;
end;

end.
