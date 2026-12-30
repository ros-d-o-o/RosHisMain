unit UnitMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, UITypes,
  System.SyncObjs, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Tabs, Vcl.DockTabSet,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ImgList, Vcl.StdCtrls, Vcl.Imaging.GIFImg,
  Vcl.ExtCtrls, Data.DB, VirtualTrees,
  FireDAC.UI.Intf, FireDAC.VCLUI.Wait, FireDAC.Stan.Intf, FireDAC.Comp.UI,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.DApt, FireDAC.Comp.ScriptCommands,
  FireDAC.Comp.Client, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Phys.Oracle, FireDAC.Phys.OracleDef,
  htutils, htmlpars, htrtf, htsyntax, htmldraw, htxml, htMailIndy, htmail, HtMailFireDac,
  hthints, htmlvtree, htmledit, htmlcomp, htfontawesome, htsql, htreports, htfiredac,
  HtPreviewFrame, htforms, UnitAccount, htdefscriptadapter, htres_rus;


const
  WM_UPDATE_LOG = WM_USER + 1;
  WM_MESSAGE_RECEIVED = WM_USER + 2;
  WM_LOADING_STARTED = WM_USER + 3;
  WM_LOADING_COMPLETED = WM_USER + 4;
  WM_UPDATE_ACCOUNTS = WM_USER + 5;
  WM_SEARCH = WM_USER + 6;

type
  TMainForm = class(TForm)
    ImageList2: TImageList;
    Panel4: TPanel;
    AccountTree: THtVirtualXMLTree;
    Splitter2: TSplitter;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    Panel1: TPanel;
    Splitter1: TSplitter;
    MailTree: THtVirtualXMLTree;
    pnl1: TPanel;
    spl2: TSplitter;
    AttachPanel: THtPanel;
    pnl2: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    MsgToolbar: TToolBar;
    SearchBtn: TToolButton;
    PrintBtn: TToolButton;
    TrashBtn: TToolButton;
    FromToPanel: THtReportPanel;
    ToolBar1: TToolBar;
    AddAccountBtn: TToolButton;
    LoadMailBtn: TToolButton;
    ToolButton1: TToolButton;
    SearchEdit: TButtonedEdit;
    ToolButton6: TToolButton;
    FDConnection1: TFDConnection;
    FDTransaction1: TFDTransaction;
    il1: TImageList;
    Tabs: TTabControl;
    MailView: THtmlEditor;
    SearchTimer: TTimer;
    FDQuery1: TFDQuery;
    FDQuery2: TFDQuery;
    HtStatusBar1: THtStatusBar;
    ReadTimer: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure SearchEditChange(Sender: TObject);
    procedure SearchTimerTimer(Sender: TObject);
    procedure MailTreeFocusChanged(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex);
    procedure TabsChange(Sender: TObject);
    function MailViewGetImage(Sender: THtDocument; const Url: string;
      Element: TElement): TArray<System.Byte>;
    procedure UpdateLog(var Message: TMessage); message WM_UPDATE_LOG;
    procedure MessageReceived(var Message: TMessage); message WM_MESSAGE_RECEIVED;
    procedure LoadingStarted(var Message: TMessage); message WM_LOADING_STARTED;
    procedure LoadingCompleted(var Message: TMessage); message WM_LOADING_COMPLETED;
    procedure UpdateAccounts(var Message: TMessage); message WM_UPDATE_ACCOUNTS;
    procedure SearchMessages(var Message: TMessage); message WM_SEARCH;
    procedure FormDestroy(Sender: TObject);
    procedure LoadMailBtnClick(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure ReadTimerTimer(Sender: TObject);
    procedure AccountTreeUrlClick(Sender: TElement);
    procedure PrintBtnClick(Sender: TObject);
    procedure SearchBtnClick(Sender: TObject);
    procedure AddAccountBtnClick(Sender: TObject);
    procedure MailViewURLEnter(Sender: TElement);
    procedure MailViewURLExit(Sender: TElement);
    procedure AccountTreeFocusChanged(Sender: TBaseVirtualTree;
      Node: PVirtualNode; Column: TColumnIndex);
    procedure MailTreeUrlClick(Sender: TElement);
    procedure TrashBtnClick(Sender: TObject);
  private
    TabContent: array[0..100] of string;
    Loader: THtMailLoader;
    Factory: THtMailFactory;
    Log: TStringList;
    LogSection: TCriticalSection;
    ImageDB: TFDConnection;
    ImageTR: TFDTransaction;
    AdditionalQuery, LastFocusedID: string;
    function ReplaceUrl(const URL: string): string;
    procedure EditAccount(const AccountID: string);
  public
    procedure AddLog(const s: string);
  end;

  TTestFactory = class(THtMailFactory)
  public
    function CreateMailReceiveAdapter(const Account: THtMailAccount): IHtMailReceiveAdapter; override;
    function CreateMailDBAdapter: IHtMailDBAdapter; override;
    procedure Log(const s: string; const Params: array of const; EventType: THtLogEventType); override;
    procedure MessageReceived(const Account: THtMailAccount; const Msg: THtMailMessage); override;
    procedure LoadingStarted(const Account: THtMailAccount); override;
    procedure LoadingCompleted(const Account: THtMailAccount); override;
  end;


var
  MainForm: TMainForm;

implementation

{$R *.dfm}

function TTestFactory.CreateMailReceiveAdapter(const Account: THtMailAccount): IHtMailReceiveAdapter;
begin
  {if Account.Protocol = mpPOP3 then
    Result := TICSMailBoxAdapter.Create
  else}
    Result := TIndyMailboxAdapter.Create
end;

function TTestFactory.CreateMailDBAdapter: IHtMailDBAdapter;
begin
  Result := TFDMailAdapter.Create(MainForm.FDConnection1, 'MAILSCRIPT_FB', true);;
end;

procedure TTestFactory.LoadingCompleted(const Account: THtMailAccount);
begin
  PostMessage(MainForm.Handle, WM_LOADING_COMPLETED, StrToInt(Account.ID), Account.Added)
end;

procedure TTestFactory.LoadingStarted(const Account: THtMailAccount);
begin
  PostMessage(MainForm.Handle, WM_LOADING_STARTED, StrToInt(Account.ID), 0)
end;

procedure TTestFactory.Log(const s: string; const Params: array of const; EventType: THtLogEventType);
var s1: string;
begin
  s1 := Format(s, Params);
  if EventType = leWarning then
    s1 := '<c:orange>' + s1
  else
  if EventType = leError then
    s1 := '<c:red>' + s1;
  MainForm.AddLog(s1);
end;

procedure TTestFactory.MessageReceived(const Account: THtMailAccount;
  const Msg: THtMailMessage);
begin
  PostMessage(MainForm.Handle, WM_MESSAGE_RECEIVED, 0, 0)
end;

procedure TMainForm.ReadTimerTimer(Sender: TObject);
begin
  if (MailTree.FocusedNode <> nil) and (MailTree.FocusedXML['STATE'] = '0') then
  begin
    FDQuery1.SQL.Text := 'update email_messages set state=1 where msg_id=:1';
    FDQuery1.Params[0].AsString := MailTree.FocusedXML['MSG_ID'];
    FDQuery1.ExecSQL;
    FDConnection1.Commit;
    MailTree.FocusedXML['STATE'] := '1';
    MailTree.FocusedXML['UNREAD'] := 'false';
    MailTree.RefreshNode(MailTree.FocusedNode);
    MailTree.Refresh;
    AccountTree.Reload;
  end;
end;

function TMainForm.ReplaceUrl(const URL: string): string;
begin
  Result := '<a href="' + HtmlEncodeAttr(Url) + '">' + HtmlEncode(Url) + '</a>';
end;

function IsSupportedFormat(const FileName : string): boolean;
begin
  Result := StrIn(LowerCase(ExtractFileExt(FileName)), ['.docx', '.rtf', '.pas']);
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  LogSection.Free;
  Log.Free;
  Loader.Free;
  Factory.Free;
end;

procedure TMainForm.LoadingCompleted(var Message: TMessage);
var XN : THtXMLNode; P: PVirtualNode;
begin
  XN := AccountTree.Rows.NodebyAttr('EMAIL_ACCOUNT_ID', inttostr(Message.WParam));
  if Assigned(XN) then
  begin
    if Message.LParam > 0 then
      HtNotifyInfo(Format('%s: <b>%d</b> new messages added.', [XN['NAME'], Message.LParam]));
    P := AccountTree.FindNodebyXML(XN);
    if Assigned(P) then
      Exclude(AccountTree.HtNode(P).State, htsLoadingIcon);
    AccountTree.Refresh;
  end;
  if not Loader.Checking then
    LoadMailBtn.ImageIndex := 7;
end;

procedure TMainForm.LoadingStarted(var Message: TMessage);
var XN : THtXMLNode; P: PVirtualNode;
begin
  LoadMailBtn.ImageIndex := 24;
  XN := AccountTree.Rows.NodebyAttr('EMAIL_ACCOUNT_ID', inttostr(Message.WParam));
  if Assigned(XN) then
  begin
    P := AccountTree.FindNodebyXML(XN);
    if Assigned(P) then
      Include(AccountTree.HtNode(P).State, htsLoadingIcon);
    AccountTree.Refresh;
  end;
end;

procedure TMainForm.LoadMailBtnClick(Sender: TObject);
begin
  if LoadMailBtn.ImageIndex = 7 then
    Loader.CheckMail
  else
    Loader.Terminate;
end;

procedure TMainForm.MailTreeFocusChanged(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex);
var body, mime: string; n: integer; s, attach: string;
begin
  if (MailTree.FocusedXML <> nil) and (LastFocusedID = MailTree.FocusedXML['MSG_ID']) then
    exit;
  ReadTimer.Enabled := false;
  MsgToolbar.Enabled := Assigned(Node);
  FromToPanel.Reload;
  if MailTree.FocusedXML <> nil then
  begin
    FDQuery1.SQL.Text :='select mail_body from email_messages where msg_id=:id';
    LastFocusedID := MailTree.FocusedXML['MSG_ID'];
    FDQuery1.Params[0].AsString := MailTree.FocusedXML['MSG_ID'];
    FDQuery1.Open;
    body := trim(FDQuery1.Fields[0].AsString);

    FDQuery1.SQL.Text :='select name, file_name, mime_type, file_content, attachment_id from email_attachments where msg_id=:id';
    FDQuery1.Params[0].AsString := MailTree.FocusedXML['MSG_ID'];
    FDQuery1.Open;
    Tabs.OnChange := nil;
    Tabs.tabs.BeginUpdate;
    try
      Tabs.Tabs.Text := 'Main';
      if MailTree.FocusedXML['BODY_FORMAT'] = '0' then
        TabContent[0] := '<div style="white-space:pre">' + ReplaceTextURLs(HtmlEncode(body), ReplaceUrl)+'<div>'
      else
        TabContent[0] := body;
      n := 1;
      while not FDQuery1.Eof do
      begin
        mime := FDQuery1.Fields[2].AsString;
        if (StrIn(mime, ['text/html', 'image/png', 'text/plain', 'image/jpeg']) or IsSupportedFormat(FDQuery1.Fields[1].AsString)) and
         ((FDQuery1.Fields[0].AsString <> '') or (FDQuery1.Fields[1].AsString <> ''))  then
        begin
          s := FDQuery1.Fields[1].AsString;
          if s = '' then
            s := FDQuery1.Fields[0].AsString;
          Tabs.Tabs.Add(copy(s, 1, 50));
          if mime = 'text/html' then
            TabContent[n] := UTF8toString(FDQuery1.Fields[3].AsAnsiString)
          else
          if mime = 'text/plain' then
            TabContent[n] := '<div style="white-space:pre">' + HtmlEncode(FDQuery1.Fields[3].AsString) + '<div>'
          else
          if (ExtractFileExt(FDQuery1.Fields[0].AsString)='.rtf') or (ExtractFileExt(FDQuery1.Fields[1].AsString)='.rtf') then
            TabContent[n] := RTFStringtoHTML(FDQuery1.Fields[3].AsString)
          else
          if (ExtractFileExt(FDQuery1.Fields[0].AsString)='.docx') or (ExtractFileExt(FDQuery1.Fields[1].AsString)='.docx') then
            TabContent[n] := DocxtoHTML(FDQuery1.Fields[3].AsBytes)
          else
          if (ExtractFileExt(FDQuery1.Fields[0].AsString)='.pas') or  (ExtractFileExt(FDQuery1.Fields[1].AsString)='.pas') then
          begin
            TabContent[n] := THtPascalHighlight.Convert(UTF8ToString(FDQuery1.Fields[3].AsAnsiString));
          end else
            TabContent[n] := '<img src="cid:'+ FDQuery1.Fields[0].AsString+'"/>';
          inc(n);
        end;
        s := FDQuery1.Fields[1].AsString;
        if s <> '' then
          attach := attach + '<div class="file" file="'+FDQuery1.Fields[4].AsString+'"><div class="desc"><img src="_shelllargeicons/'+ExtractFileExt(s)+'"/>'+s+'</div></div>';
        FDQuery1.Next;
      end;
      Tabs.TabIndex := 0;
    finally
      Tabs.Tabs.EndUpdate;
    end;
    Tabs.OnChange := TabsChange;
    AttachPanel.HTML.Text := attach;
    AttachPanel.Visible := attach <> '';
    MailView.TagObject := MailTree.HtNode(MailTree.FocusedNode);
    MailView.HTML.Text := TabContent[0];
    MailView.Doc.HighlightText := AnsiLowerCase(SearchEdit.Text);
    if MailTree.FocusedXML['STATE'] = '0' then
      ReadTimer.Enabled := true;
  end else begin
    MailView.HTML.Text := '';
    Tabs.Tabs.Text := 'Main';
    LastFocusedID := '';
  end;

end;

procedure TMainForm.MailTreeUrlClick(Sender: TElement);
var s: string;
begin
  s := 'mail_from=' + AnsiQuotedStr(Sender['href'], '''');
  if AdditionalQuery = s then
    AdditionalQuery := ''
  else
    AdditionalQuery := s;
  PostMessage(Handle, WM_SEARCH, 0, 0)
end;

function TMainForm.MailViewGetImage(Sender: THtDocument; const Url: string;
  Element: TElement): TArray<System.Byte>;
var XN: THtXMLNode; s, s2: string; Q: TFDQuery;
begin
 Result := nil;
 if AnsiStartsWith(url, 'cid:') and Assigned(Sender.TagObject) then
 begin
   XN := THtTreeNode(Sender.TagObject).XML;
   s := copy(Url, 5, MaxInt);
   s2 := s;
   Q := TFDQuery.Create(nil);
   try
     Q.Connection := ImageDB;
     Q.SQL.text := 'select file_content from email_attachments where msg_id=:id and (name=:name or cid=:name2)';
     Q.Params[0].AsString := XN['MSG_ID'];
     Q.Params[1].AsString := s;
     Q.Params[2].AsString := s2;
     Q.Open;
     if not Q.IsEmpty then
     Result := Q.Fields[0].AsBytes;
   finally
     Q.Free;
   end;
 end else
   Result := MailView.DefaultGetImage(Sender, Url, Element)
end;

procedure TMainForm.MailViewURLEnter(Sender: TElement);
begin
  HtStatusBar1.Panels[0].Text := Sender['href'];
end;

procedure TMainForm.MailViewURLExit(Sender: TElement);
begin
  HtStatusBar1.Panels[0].Text := '';
end;

procedure TMainForm.MessageReceived(var Message: TMessage);
begin
  MailTree.OnFocusChanged := nil;
  try
    MailTree.Load;
  finally
    MailTree.OnFocusChanged := MailTreeFocusChanged;
  end;
  AccountTree.Reload;
end;

procedure TMainForm.PrintBtnClick(Sender: TObject);
begin
  HtPreviewFrame.ShowHtPrintPreview(MailView.Doc);
end;

procedure TMainForm.SearchBtnClick(Sender: TObject);
begin
  MailView.FindDialog;
end;

procedure TMainForm.SearchEditChange(Sender: TObject);
begin
  AdditionalQuery := '';
  SearchTimer.Enabled := false;
  SearchTimer.Enabled := true;
end;

procedure TMainForm.SearchMessages(var Message: TMessage);
var s, sf: string; L: TStringList; i: integer; XN: THtXMLNode;
begin
  s := SearchEdit.Text;
  L := TStringList.Create;
  try
    THtMailReceiveService.StringtoWords(s, L);
    s := 'select {iif (Oracle, , FIREBIRD, first 1000)} m.msg_id, m.mail_uid, mail_from, mail_to, mail_subject, received, m.annotation, m.body_format,'+
  ' mail_from_name, sent, message_size, state, folder, attachment_count, decode(state, 0, ''true'', ''false'') unread from email_messages m ';
    for i := 0 to L.Count - 1 do
      if length(L[i]) > 2 then
      begin
        s := s + ' join (select wi.msg_id from email_words w left join email_word_index wi on w.word_id = wi.word_id where w.word starting with '''+
          AnsiUpperCase(L[i])+''' ) t'+inttostr(i)+' on t'+inttostr(i)+'.msg_id = m.msg_id ';
      end;
    if AccountTree.FocusedNode = nil then
     sf := 'folder=1'
    else begin
      XN := AccountTree.FocusedXML;
      if XN['FOLDER_ID'] = '' then
      begin
        if XN['EMAIL_ACCOUNT_ID'] <> '0' then
          sf := 'email_account_id=' + XN['EMAIL_ACCOUNT_ID'] + ' and folder=1'
        else
          sf := '(1=1)';
      end else
        sf := 'email_account_id=' + XN['EMAIL_ACCOUNT_ID'] + ' and folder=' + XN['FOLDER_ID'];
    end;
    if AdditionalQuery <> '' then
      sf := sf + 'and '  + AdditionalQuery;
    s := s+ ' where ' + sf + ' order by sent desc ';
    if MailTree.SQL.Text <> s then
    begin
      MailTree.SQL.Text := s;
      MailTree.Load;
    end;
  finally
    L.Free;
  end;
end;

procedure TMainForm.AccountTreeFocusChanged(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex);
begin
  AdditionalQuery := '';
  SearchTimerTimer(nil);
end;

procedure TMainForm.AccountTreeUrlClick(Sender: TElement);
var Node: PVirtualNode;
begin
  Node := AccountTree.GetNodebyDocument(Sender.Document);
  if Sender.Id = 'check' then
  begin
    Loader.CheckAccount(Loader.AccountById(AccountTree.HtNode(Node).XML['EMAIL_ACCOUNT_ID']));
  end else
  if Sender.Id = 'edit' then
    EditAccount(AccountTree.HtNode(Node).XML['EMAIL_ACCOUNT_ID']);
end;

const
 AddForm = '<form>'+
  '<field name="NAME" caption="Name" maxLength="40" required="true"/>'+
  '<field name="." caption="POP3/IMAP" />'+
  '<field name="HOST" caption="Host" maxLength="30" required="true" hint="imap.gmail.com:993"/>'+
  '<field name="USERNAME" caption="User name" maxLength="25" required="true" hint="me@gmail.com"/>'+
  '<field name="PASSWORD" caption="Password" maxLength="25" required="true" type="password"/>'+
  '<field name="SSL_TYPE" caption="SSL" default="2" sql="select 0 id, ''None'' name from {iif (Oracle, dual, FIREBIRD, rdb$database)} union select 2 id, ''STARTLS'' name from {iif (Oracle, dual, FIREBIRD, rdb$database)}"/>'+
  '<field name="PROTOCOL" caption="Protocol" default="0" sql="select 0 id, ''POP3'' name from {iif (Oracle, dual, FIREBIRD, rdb$database)} union select 1 id, ''IMAP'' name from {iif (Oracle, dual, FIREBIRD, rdb$database)}"/>'+
  '<field name="." caption="SMTP" />'+
  '<field name="FROM_NAME" caption="From (name)" maxLength="40" />'+
  '<field name="FROM_EMAIL" caption="From (e-mail)" maxLength="40" />'+
  '<field name="SMTP_HOST" caption="Host" maxLength="30" hint="smtp.gmail.com:465"/>'+
  '<field name="SMTP_USERNAME" caption="User name" maxLength="25" hint="me@gmail.com"/>'+
  '<field name="SMTP_PASSWORD" caption="Password" maxLength="25" type="password"/>'+
  '</form>';

procedure TMainForm.AddAccountBtnClick(Sender: TObject);
var F: TAccountForm;
    FR: THtFormRenderer;
    A: THtMailAccount;
    FV: TStringList;
begin
  F := TAccountForm.Create(nil);
  try
    FR := THtmlRenderer.Create(AddForm);
    try
      F.HtPanel1.HTML.Text := FR.Render + '<div style="position: fixed; left: 150px; top: 0px; color: #e0e0e0; "><i class="fa fa-envelope-o"></i></div>';
      F.Caption := 'New Account';
      F.Height := round(F.HtPanel1.Doc.CalcHeight) + 65;
      F.ShowModal;
      if F.ModalResult = mrOk then
      begin
        A := THtMailAccount.Create;
        FV := F.HtPanel1.Doc.FormValues;
        A.Name :=  FV.Values['NAME'];
        A.Host := FV.Values['HOST'];
        A.User := FV.Values['USERNAME'];
        A.Password := FV.Values['PASSWORD'];
        A.FromName :=  FV.Values['FROM_NAME'];
        A.FromEmail :=  FV.Values['FROM_EMAIL'];
        A.SMTPHost := FV.Values['SMTP_HOST'];
        A.SMTPUser := FV.Values['SMTP_USERNAME'];
        A.SMTPPassword := FV.Values['SMTP_PASSWORD'];
        A.SSLType := THtSSLType(StrtoInt(FV.Values['SSL_TYPE']));
        A.Protocol := THtMailProtocol(StrtoInt(FV.Values['PROTOCOL']));
        Factory.CreateMailDBAdapter.AddAccount(A);
        AccountTree.Load;
        while Loader.Checking do
          Application.ProcessMessages;
        Loader.LoadAccounts;
      end;
    finally
      FR.Free
    end;
  finally
    F.Free
  end;
end;

procedure TMainForm.EditAccount(const AccountID: string);
var F: TAccountForm; FR: THtFormRenderer; A:  THtMailAccount; FV: TStringList;
begin
  A := Loader.AccountById(AccountID);
  if A = nil then
    raise Exception.CreateFmt('Account %s not found', [AccountID]);
  F := TAccountForm.Create(nil);
  try
    FR := THtmlRenderer.Create(AddForm);
    try
      F.HtPanel1.HTML.Text := FR.Render + '<div style="position: fixed; left: 150px; top: 0px; color: #e0e0e0; "><i class="fa fa-envelope-o"></i></div>';
      F.Caption := 'Edit Account';
      FV := F.HtPanel1.Doc.FormValues;
      FV.Values['NAME'] := A.Name;
      FV.Values['HOST'] := A.Host;
      FV.Values['USERNAME'] := A.User;
      FV.Values['PASSWORD'] := A.Password;
      FV.Values['FROM_NAME'] := A.FromName;
      FV.Values['FROM_EMAIL'] := A.FromEmail;
      FV.Values['SMTP_HOST'] := A.SMTPHost;
      FV.Values['SMTP_USERNAME'] := A.SMTPUser;
      FV.Values['SMTP_PASSWORD'] := A.SMTPPassword;
      FV.Values['SSL_TYPE'] := inttostr(ord(A.SSLType));
      FV.Values['PROTOCOL'] := inttostr(ord(A.Protocol));
      F.Height := round(F.HtPanel1.Doc.CalcHeight) + 65;
      F.ShowModal;
      if F.ModalResult = mrOk then
      begin
        FV := F.HtPanel1.Doc.FormValues;
        A.Name :=  FV.Values['NAME'];
        A.Host := FV.Values['HOST'];
        A.User := FV.Values['USERNAME'];
        A.Password := FV.Values['PASSWORD'];
        A.FromName := FV.Values['FROM_NAME'];
        A.FromEmail := FV.Values['FROM_EMAIL'];
        A.SMTPHost := FV.Values['SMTP_HOST'];
        A.SMTPUser := FV.Values['SMTP_USERNAME'];
        A.SMTPPassword := FV.Values['SMTP_PASSWORD'];
        A.SSLType := THtSSLType(StrtoInt(FV.Values['SSL_TYPE']));
        A.Protocol := THtMailProtocol(StrtoInt(FV.Values['PROTOCOL']));
        Factory.CreateMailDBAdapter.UpdateAccount(A);
        PostMessage(Handle, WM_UPDATE_ACCOUNTS, 0, 0);
      end;
    finally
      FR.Free
    end;
  finally
    F.Free
  end;
end;

procedure TMainForm.UpdateAccounts;
begin
  AccountTree.Reload;
  while Loader.Checking do
    Application.ProcessMessages;
  Loader.LoadAccounts;
end;

procedure TMainForm.AddLog(const s: string);
begin
  LogSection.Enter;
  try
    Log.Add(s);
    if Log.Count > 1000 then
      Log.Delete(0);
    PostMessage(MainForm.Handle, WM_UPDATE_LOG, 0, 0);
  finally
    LogSection.Leave;
  end;
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  try
    FDConnection1.Params.Database := ExtractFilePath(ParamStr(0)) + 'EMAILS.FDB';
    FDConnection1.Connected := true;
    { log and log critical section }
    LogSection := TCriticalSection.Create;
    Log := TStringList.Create;
    { Connection for load images from ImageLoader thread }
    ImageDB := TFDConnection.Create(Self);
    ImageDB.Assign(FDConnection1);
    ImageTR := TFDTransaction.Create(Self);
    ImageTR.Connection := ImageDB;
    { Factory  and Loader }
    Factory := TTestFactory.Create;
    Factory.CreateMailDBAdapter.CheckMailTables;
    Loader := THtMailLoader.Create(Factory);
    Loader.IndexedParts := [mpFromName, mpSubject, mpBody, mpAttachment];
    { SQL adapter for mail tree and panels }
    HtSQLAdapter := THtFireDacAdapter.Create(FDConnection1);
    MailTree.WebLoading := true;
    MailTree.Load;
    AccountTree.Load;
  except on E: Exception do
  begin
    ShowMessage(E.Message);
    Halt;
  end end;
end;

procedure TMainForm.SearchTimerTimer(Sender: TObject);
var M: TMessage;
begin
  SearchTimer.Enabled := false;
  SearchMessages(M);
end;

procedure TMainForm.TabsChange(Sender: TObject);
begin
  MailView.HTML.Text := TabContent[Tabs.TabIndex];
end;

procedure TMainForm.ToolButton1Click(Sender: TObject);
begin
  if not Loader.Checking then
    Close;
end;

procedure TMainForm.TrashBtnClick(Sender: TObject);
begin
  if MessageDlg(Format('Delete message from %s (%s)?', [MailTree.FocusedXML['MAIL_FROM'], MailTree.FocusedXML['MAIL_SUBJECT']]) ,
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    FDQuery1.SQL.Text := 'delete from email_messages where msg_id=:1';
    FDQuery1.Params[0].AsString := MailTree.FocusedXML['MSG_ID'];
    FDQuery1.ExecSQL;
    FDConnection1.Commit;
    MailTree.DeleteNode(MailTree.FocusedNode);
    AccountTree.Reload;
  end;
end;

procedure TMainForm.UpdateLog(var Message: TMessage);
begin
  LogSection.Enter;
  try
    if Log.Count > 0 then
      HtStatusBar1.Panels[0].Text := Log[Log.Count-1]
    else
      HtStatusBar1.Panels[0].Text := '';
  finally
    LogSection.Leave
  end;
end;

end.
