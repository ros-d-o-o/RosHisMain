unit Unit1;

{.$DEFINE SYNOPSE}

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls, Data.DB, Shellapi, Vcl.ToolWin, Vcl.Buttons,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys,
  FireDAC.VCLUI.Login, FireDAC.Comp.UI, FireDAC.Phys.FB, FireDAC.VCLUI.Wait,
  FireDAC.Phys.Oracle, FireDAC.Phys.IB, FireDAC.Phys.IBBase, FireDAC.Phys.MySQL,
  FireDAC.Phys.ODBCBase, FireDAC.Phys.MSSQL, httpapp,
  udbselect, htcanvas,
  htmldraw, htmlcomp, htmlgraph, htreports, htmlcss, htsvg, htutils, htxml, httemplates, //htmlvtree  parser
  htfiredac, htmlpars, httables, htsql,
  {$IFDEF SYNOPSE}SynCrtSock, synpdf, {$ENDIF}
  gdipapi, gdipobj, HtPreviewFrame, FireDAC.Phys.MySQLDef,
  FireDAC.Phys.OracleDef, FireDAC.Phys.MSSQLDef, FireDAC.Phys.FBDef,
  FireDAC.Phys.IBDef, htcanvasgdi, htdefscriptadapter, PNGImage, htfontawesome;

type
  TForm1 = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    MenuPanel: THtPanel;
    Panel3: TPanel;
    Splitter2: TSplitter;
    Panel1: TPanel;
    HtPanel1: THtPanel;
    Splitter1: TSplitter;
    ToolBar1: TToolBar;
    RunBtn: TToolButton;
    PrintPreviewBtn: TToolButton;
    SaveBtn: TToolButton;
    Panel4: TPanel;
    PrintDialog1: TPrintDialog;
    SaveDialog1: TSaveDialog;
    Panel5: TPanel;
    Panel6: TPanel;
    Label2: TLabel;
    SearchEdit: TEdit;
    BrowserBtn: TToolButton;
    Button1: TButton;
    NextBtn: TSpeedButton;
    FDGUIxLoginDialog1: TFDGUIxLoginDialog;
    FDConnection1: TFDConnection;
    FDTransaction1: TFDTransaction;
    FDPhysOracleDriverLink1: TFDPhysOracleDriverLink;
    FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    FDPhysFBDriverLink1: TFDPhysFBDriverLink;
    FDPhysIBDriverLink1: TFDPhysIBDriverLink;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    Editor: TMemo;
    procedure RunBtnClick(Sender: TObject);
    procedure PrintPreviewBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure MenuPanelUrlClick(Sender: TElement);
    procedure SaveBtnClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure PDFBtnClick(Sender: TObject);
    procedure SearchEditChange(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BrowserBtnClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    function HtPanel1GetURL(Sender: THtDocument; const Url: string;
      Element: TElement): string;
    function HtPanel1GetImage(Sender: THtDocument; const Url: string;
      Element: TElement): TArray<System.Byte>;
  private
    function HtFindText(Doc: THtDocument; const Text: string;
      var TextPos: integer; E: TElement): TElement;
    { Private declarations }
    {$IFDEF SYNOPSE}
    function ProcessRequest(Ctxt: THttpServerRequest): cardinal;
    {$ENDIF}
    function BuildForm(Report: THtReportDocument; Params: TStringList): string;
    procedure ConvertImages;
  public
    HtPrintPreview1: THtPrintPreview;
    PrintDoc: THtDocument;
    ReportFile, MenuText: string;
    {$IFDEF SYNOPSE}
    HttpSrv: THttpApiServer;
    {$ENDIF}
    Pool: THtSQLAdapterPool;
    function OnCreateAdapter(const Connection: string): THtSQLAdapter;
   end;

var
  Form1: TForm1;

implementation

{$R *.dfm}



const
  webpage = '<style>body {background: white;} form {border: solid #eea 1px; background: #ffe; border-radius: 10px; box-shadow: 10 10 10 #aaa; padding: 20 20; '
    + 'display: inline-block;} .param: {padding: 5 5; border: none;} form td {border: none}</style>'
    + '<div style="background: #555; width:350px; height: 100%; position: fixed; left:0; top:0;  overflow-y: scroll">{{{menu}}}</div>'
    + '<div style="margin-left: 400px; background: white; "><div>{{{form}}}</div>{{{content}}}</div>';

procedure TForm1.MenuPanelUrlClick(Sender: TElement);
var
  E, UL, LI: TElement;
  i, k: integer;
begin
  E := TElement(Sender);
  UL := E.Parent.Parent;
  for i := 0 to UL.Count - 1 do
    if UL.Elements[i].Tag = 'li' then
    begin
      LI := UL.Elements[i];
      for k := 0 to LI.Count - 1 do
        LI.Elements[k].Style.ApplyPseudoClass(pcChecked, false);
    end;
  E.Style.ApplyPseudoClass(pcChecked);
  MenuPanel.Doc.RecalcStyles;
  ReportFile := E.Attr['href'];
  if ReportFile <> '' then
    try
      Editor.Lines.LoadFromFile(ExtractFilePath(Paramstr(0)) + ReportFile
        + '.txt');
    except
    end;
  try
    RunBtnClick(nil);
  except

  end;
end;


procedure TForm1.SaveBtnClick(Sender: TObject);
begin
  if ReportFile <> '' then
    Editor.Lines.SaveToFile(ExtractFilePath(Paramstr(0)) + ReportFile + '.txt');
end;

function TForm1.HtFindText(Doc: THtDocument; const Text: string;
  var TextPos: integer; E: TElement): TElement;
var
  s: string;
begin
  Result:=E;
  if Result=nil then Result := Doc else Result:=E.NextElement;
  s := AnsiUpperCase(Text);
  while Assigned(Result) do
  begin
    if Result.ClassType = TTextElement then
    begin
      TextPos := pos(s, AnsiUpperCase(Result.Content));
      if TextPos > 0 then
        exit;
    end;
    Result := Result.NextElement;
  end;
end;

function TForm1.HtPanel1GetImage(Sender: THtDocument; const Url: string;
  Element: TElement): TArray<System.Byte>;
var s: string; B1: TBitmap; GI, G2: TGPImage; G: TGPGraphics;
begin
 if AnsiStartsWith(Url, '/preview/') then begin
   s:=copy(Url, 10, MaxInt);
   GI:=TGPImage.Create(s);
   G2:=GI.GetThumbnailImage(200, muldiv(200, GI.GetHeight, GI.GetWidth));
   B1:=TBitmap.Create;
   B1.PixelFormat:=pf32bit;
   B1.Width:=G2.GetWidth;
   B1.Height:=G2.GetHeight;
   G:=TGPGraphics.Create(B1.Canvas.Handle);
   G.DrawImage(G2, MakePoint(0, 0));
   G.Free;
   Result:=BitmaptoBytes(B1);
   B1.Free;
   G2.Free;
   GI.Free;
 end else begin
  if pos(':', url)=0 then s:=ExtractFilePath(Paramstr(0))+Url
   else s:=url;
  if FileExists(s) then
    Result:=Sender.ImageFiletoBytes(s)
 end;
end;

function TForm1.HtPanel1GetURL(Sender: THtDocument; const Url: string;
  Element: TElement): string;
var s: string;
begin
 if pos(':', url)=0 then s:=ExtractFilePath(Paramstr(0))+Url
  else s:=url;
 if FileExists(s) then
    Result:=Sender.ImageFiletoString(s)
end;

procedure TForm1.SearchEditChange(Sender: TObject);
var
  p: integer;
  E: TElement;
begin
  HtPanel1.Doc.EnableSelection := true;
  if Sender=NextBtn then E:=HtPanel1.Doc.Selection.StartElement
   else E:=nil;
  if SearchEdit.Text <> '' then
    E := HtFindText(HtPanel1.Doc, SearchEdit.Text, p, E)
  else
    E := nil;
  if Assigned(E) then
  begin
    with HtPanel1.Doc.Selection do
    begin
      StartElement := E;
      EndElement := E;
      StartPos := p;
      EndPos := p + length(SearchEdit.Text);
      HtPanel1.ScrollIntoView(E);
    end;
  end
  else HtPanel1.Doc.Selection.Clear;
  HtPanel1.Repaint;
end;

procedure TForm1.PrintBtnClick(Sender: TObject);
begin
  if PrintDoc = nil then
    exit;
  PrintDoc.Surface.G.Print(PrintDialog1);
end;


function TForm1.BuildForm(Report: THtReportDocument;
  Params: TStringList): string;
var
  PN: THtmlNode;
  i: integer;
  Q: TDataset;

  function BuildParam(p: THtNode): string;
  var
    pvalue: hstring;
  begin
    pvalue := Params.Values[p.Attr['name']];
    Result := '<tr><td class="param">' + p.Attr['caption'] +
      '</td class="param"><td>';
    if p.Attr['type'] = 'string' then
      Result := Result + '<input type="text" name="' + p.Attr['name'] +
        '" value="{{' + p.Attr['name'] + '_value}}"/>'
    else if p.Attr['type'] = 'list' then
    begin
      if p.Attr['sql'] <> '' then
      begin
        Result := Result + '<select name="' + p.Attr['name'] + '">';
        Q := HtSQLAdapter.CreateDataset(p.Attr['sql'], [], nil);
        try
          while not Q.Eof do
          begin
            Result := Result + '<option value="' + Q.Fields[0].AsString + '"';
            if Q.Fields[0].AsString = pvalue then
              Result := Result + ' selected';

            Result := Result + '>' + Q.Fields[1].AsString + '</option>';
            Q.Next;
          end;
        finally
          HtSQLAdapter.DestroyDataset(Q);
        end;
        Result := Result + '</select>';
      end;
    end;
    Result := Result + '</td></tr>';
  end;

begin
  PN := Report.FindNode('report-params');
  if PN = nil then begin
   Result:=' ';
   exit;
  end;
  Result := '<form><table border="0" style="border-collapse: collapse">';
  for i := 0 to PN.Count - 1 do
    if PN.Nodes[i].Tag = 'param' then
      Result := Result + BuildParam(PN.Nodes[i]);
  Result := Result + '</table><br/><input type="submit"/></form>';
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
 ShellExecute(0, 'open', pchar('http://localhost:50080/'+reportfile), nil,  nil, SW_SHOWNORMAL);
end;


procedure TForm1.ConvertImages;
var P: TPicture; Q, Q2: TFDQuery; PI: TPngImage; ST: TBytesStream; B: TBitmap;
begin
  Q :=TFDQuery.Create(nil);
  Q.Connection := FDConnection1;
  Q2 :=TFDQuery.Create(nil);
  Q2.Connection := FDConnection1;
  Q.SQL.Text := 'select species_no, graphic from biolife';
  Q.Open;
  while not Q.Eof do begin
    P := TPicture.Create;
    P.Assign(Q.Fields[1]);
    B := TBitmap.Create;
    B.Width := P.Width;
    B.Height := P.Height;
    B.Canvas.Draw(0, 0, P.Graphic);
    PI := TPNGImage.Create;
    ST := TBytesStream.Create;
    PI.Assign(B);
    PI.SaveToStream(ST);
    Q2.SQL.Text := 'update biolife set graphic=:1 where species_no=:2';
    Q2.Params[0].LoadFromStream(ST, ftBlob);
    Q2.Params[1].AsString := Q.Fields[0].AsString;
    Q2.ExecSQL;
    ST.Free;
    Q.Next;
  end;
  FDConnection1.Commit;

end;

function TForm1.OnCreateAdapter(const Connection: string): THtSQLAdapter;
var C: TFDConnection;
begin
 C:=TFDConnection.Create(nil);
 C.Params.Text:=Connection;
 C.LoginPrompt:=false;
 C.Connected:=true;
 Result:=THtFireDacAdapter.Create(C);
end;

procedure TForm1.PDFBtnClick(Sender: TObject);
begin
  if PrintDoc = nil then
    exit;
  if SaveDialog1.Execute then
    PrintDoc.Surface.G.SavetoPDF(SaveDialog1.FileName);
end;

procedure TForm1.RunBtnClick(Sender: TObject);
var
  T: int64;
  R: THtReportDocument;
  s: string;
begin
  T := GetTickCount;
  R := THtReportDocument.Create;
  try
    R.Parse(Editor.Lines.Text);
    s := R.Render;
  finally
    R.Free
  end;
  Panel5.Caption := 'Generated in ' + inttostr(GetTickCount - T) + ' ms';
  HtPanel1.HTML.Text := s;
end;

procedure TForm1.BrowserBtnClick(Sender: TObject);
begin
  StrToFile(char($FEFF) + '<html>' + HtPanel1.Doc.InnerHTML + '</html>',
    ExtractFilePath(Paramstr(0)) + 'temp.htm');
  ShellExecute(0, 'open', pchar(ExtractFilePath(Paramstr(0)) + 'temp.htm'), nil,
    nil, SW_SHOWNORMAL);
end;

procedure TForm1.PrintPreviewBtnClick(Sender: TObject);
begin
  TabSheet2.TabVisible:=true;
  HtPrintPreview1.Prepare(HtPanel1.Doc.InnerHTML, HtPanel1.Doc);
  PageControl1.ActivePage := TabSheet2;
end;

{$IFDEF SYNOPSE}
function TForm1.ProcessRequest(Ctxt: THttpServerRequest): cardinal;
var
  XN, RN: THtXMLNode;
  s, Report: string;
  R: THtReportDocument;
  HF: TStringList;
  i, n: integer;
  TT: THtTemplate;
  WebTemplate: THtTemplate;
  b: TBytes;
  rr: rawbytestring;
begin
  Report := copy(Ctxt.Url, 2, MaxInt);
  HF := TStringList.Create;
  n := FindChar('?', Report);
  if n > -1 then
  begin
    s := copy(Report, n + 1, MaxInt);
    delete(Report, n, MaxInt);
    ExtractHeaderFields(['&'], [], s, HF, true);
  end;
  if AnsiStartsWith(ctxt.Url, '/preview/') then begin
   b:=HtPanel1GetImage( HtPanel1.Doc, HttpDecode(Ctxt.Url), nil);
   SetLength(rr, length(b));
   move(pointer(b)^, pointer(rr)^, length(b));
   Ctxt.OutContent:=rr;
   Ctxt.OutContentType := 'image/jpeg';
   Result := 200;
   HF.Free;
   exit;
  end;
  WebTemplate := THtTemplate.Create(webpage);
  XN := THtXMLNode.Create('<a/>');
  XN['menu'] := MenuText;
  R := THtReportDocument.Create;
  try
    R.SQLAdapter:=Pool.GetAdapter;
    try
      R.Parse(FileToStrA(ExtractFilePath(Paramstr(0)) + Report + '.txt'));

      if Assigned(HF) then R.ApplyParameters(HF);
      XN['form'] := BuildForm(R, HF);
      XN['content'] := R.Render;
    except
    end;
    Pool.ReleaseAdapter(R.SQLAdapter);
  finally
    R.Free
  end;
  WebTemplate.SetVariable('.', XN);
  s := WebTemplate.Render;
  if FindChar('{', s) > 0 then
  begin
    TT := THtTemplate.Create(s);
    try
      if Assigned(HF) then
        for i := 0 to HF.Count - 1 do
          XN[HF.Names[i] + '_value'] := HF.ValueFromIndex[i];
      TT.SetVariable('.', XN);
      s := TT.Render;
    finally
      TT.Free
    end;
  end;
  XN.Free;
  Ctxt.OutContent := s;
  Ctxt.OutContentType := 'text/html';
  Result := 200;
  HF.Free;
  WebTemplate.Free;
end;
{$ENDIF}

procedure TForm1.FormCreate(Sender: TObject);
var
  DF: TDBSelectForm;
begin
  TabSheet2.TabVisible := false;
  HtPrintPreview1 := THtPrintPreview.Create(Self);
  HtPrintPreview1.Parent := TabSheet2;
  HtPrintPreview1.Align := alClient;
  DF := TDBSelectForm.Create(Application);
  DF.ShowModal;
  if DF.DBtype = 'local' then
  begin
    FDConnection1.Params.Values['DriverID'] := 'FB';
    FDConnection1.Params.Values['User_Name'] := 'sysdba';
    FDConnection1.Params.Values['Password'] := 'masterkey';
    FDConnection1.Params.Values['Database'] := ExtractFilePath(Paramstr(0)) +
      'TEST.FB';
    FDConnection1.LoginPrompt := false;
  end
  else
    FDConnection1.Params.Values['DriverID'] := DF.DBtype;
  HtSQLAdapter := THtFireDacAdapter.Create(FDConnection1);
  try
    RunBtnClick(nil);
  except
  end;
  MenuText:=MenuPanel.HTML.Text;
  Pool:=THtSQLAdapterPool.Create(FDConnection1.Params.Text{+#13+'Password=masterkey')});
  Pool.OnCreateAdapter:=OnCreateAdapter;
  {$IFDEF SYNOPSE}
  HttpSrv := THttpApiServer.Create(false);
  HttpSrv.AddUrl( '', '50080');
  HttpSrv.OnRequest := ProcessRequest;
  HttpSrv.Clone(10);
  {$ENDIF}
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  {$IFDEF SYNOPSE}
  FreeandNil(HttpSrv);
  {$ENDIF}
  FreeandNil(PrintDoc);
  FreeandNil(HtSQLAdapter);
  FreeandNil(Pool);
end;


end.
