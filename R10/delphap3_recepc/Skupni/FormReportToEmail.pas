unit FormReportToEmail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxCheckBox, cxButtonEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.StorageBin,
  FireDAC.DApt, FireDAC.Comp.Client, FireDAC.Phys.SQLiteVDataSet, FireDAC.Comp.DataSet, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, QuickRpt,
  dxScrollbarAnnotations, FireDAC.Phys.SQLiteWrapper.Stat, dxSkinOffice2010Blue, dxSkinOffice2010Silver, Service1,uServiceProvider, Soap.EncdDecd, System.RegularExpressions,
  cxContainer, cxTextEdit, dxTokenEdit, dxDBTokenEdit, Vcl.ExtCtrls;

type
  TfrmReportToEmail = class(TForm)
    btPreklici: TButton;
    btPoslji: TButton;
    btPosljiInNatisni: TButton;
    Label1: TLabel;
    edPosiljatelj: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    edZadeva: TEdit;
    btAdd: TButton;
    btTiskaj: TButton;
    edPrejemnik: TEdit;
    edtEmlSetRecList: TdxTokenEdit;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    procedure btPosljiClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btPrekliciClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btAddClick(Sender: TObject);
    procedure btTiskajClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sqlEmlSenderCustomBeforePost(DataSet: TDataSet);
    procedure edtEmlSetRecListPropertiesTokenAdd(Sender: TObject; const ATokenText: string; AToken: TdxTokenEditToken; var AAllow: Boolean);
    procedure edtEmlSetRecListPropertiesTokenDelete(Sender: TObject; const ATokenText: string; AToken: TdxTokenEditToken; var AAllow: Boolean);
    procedure edPrejemnikKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure PosodobiPrejemnike;
    procedure SyncTextWithTokens;
    procedure SyncTokensWithText;
    var
      PrejemnikiList: Tstringlist;
      ws: Service1Soap;
  public
    { Public declarations }
    var ReportToSend: TQuickRep;
        NazivDokumenta: string;
        PosiljateljEmail: String;
        PosiljateljNaziv: String;
        Zadeva: String;
        TeloMaila: WideString;
        TipPrikaza: Byte;
        // Podatki za kronologijo
        OsebaId: Integer;
        ObratId: Integer;
        KronologijaOpis: String;
        // Dodatni parametri
        Param1: string;
        Param2: string;
    procedure PosljiNaEmail (pPrejemniki: TStringlist);
    function DodajPrejemnika(email: String): boolean;
    function PocistiPrejemnike(): boolean;
    function IsValidEmailRegEx(const EmailAddress: string): boolean;
  end;

var
  frmReportToEmail: TfrmReportToEmail;

implementation

{$R *.dfm}

uses QRPDFFilt, SMTP, FormStylesRcp, Global_params, DataKronologija;

procedure TfrmReportToEmail.btPrekliciClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmReportToEmail.btTiskajClick(Sender: TObject);
begin
  ReportToSend.Print;
  Self.Close;
end;

function TfrmReportToEmail.DodajPrejemnika(email: String): boolean;
var
  i: Integer;
  fnd: Boolean;
begin
  email := Trim(email);
  if email <> '' then
  begin
    try
      if PrejemnikiList = nil then PrejemnikiList := Tstringlist.Create;
      fnd := False;
      for i := 0 to PrejemnikiList.Count -1 do
      begin
        if PrejemnikiList[i] = email then
        begin
          fnd := True;
          Break;
        end;
      end;
      if not fnd then PrejemnikiList.Add(email);
      result := True;
    except
      result := False;
    end;
  end else result := False;
end;

procedure TfrmReportToEmail.edPrejemnikKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key=VK_RETURN then
  begin
      Key:=0;
      btAdd.Click;
  end;
end;

procedure TfrmReportToEmail.edtEmlSetRecListPropertiesTokenAdd(Sender: TObject; const ATokenText: string; AToken: TdxTokenEditToken; var AAllow: Boolean);
begin
//  SyncTextWithTokens;
end;

procedure TfrmReportToEmail.edtEmlSetRecListPropertiesTokenDelete(Sender: TObject; const ATokenText: string; AToken: TdxTokenEditToken; var AAllow: Boolean);
begin
//  SyncTextWithTokens;
end;

procedure TfrmReportToEmail.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Param1 := '';
  Param2 := '';
end;

procedure TfrmReportToEmail.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key=VK_ESCAPE then
  begin
      Key:=0;
      btPreklici.Click;
  end;
end;

procedure TfrmReportToEmail.FormShow(Sender: TObject);
var
  i, j: Integer;
  editorTxt: string;
//  nastPartList: TStringList;
begin
// INIT email naslovov

  editorTxt := '';
  edtEmlSetRecList.Text := '';
  edtEmlSetRecList.Properties.Tokens.Clear;

  if (PrejemnikiList <> nil) and (PrejemnikiList.Count > 0) then
  begin
    for i := 0 to PrejemnikiList.Count - 1 do
    begin
      editorTxt := edtEmlSetRecList.Text;
      edtEmlSetRecList.Properties.Tokens.Add(PrejemnikiList[i], PrejemnikiList[i], '', nil, -1);
      if (editorTxt <> '') then
        editorTxt := editorTxt + ';' + PrejemnikiList[i]
      else
        editorTxt := PrejemnikiList[i];
      edtEmlSetRecList.Text := editorTxt;
    end;
  end;

  edPosiljatelj.Text := PosiljateljEmail;
  edZadeva.Text := Zadeva;

  case TipPrikaza of
    0: begin
      btTiskaj.Visible := False;
      btPoslji.Visible := True;
    end;
    1: begin
      btTiskaj.Visible := True;
      btPoslji.Visible := False;
    end;
    2: begin
      btTiskaj.Visible := True;
      btPoslji.Visible := True;
    end;
  end;
end;

procedure TfrmReportToEmail.PosodobiPrejemnike;
var
  i: Integer;
begin
  if PrejemnikiList = nil
    then PrejemnikiList := Tstringlist.Create
    else PrejemnikiList.Clear;

  SyncTokensWithText;

  for i := 0 to edtEmlSetRecList.Properties.Tokens.Count - 1 do
  begin
    PrejemnikiList.Add(edtEmlSetRecList.Properties.Tokens[i].Text);
  end;
end;

procedure TfrmReportToEmail.SyncTextWithTokens;
var
  i: Integer;
  S: string;
begin
  S := '';
  for i := 0 to edtEmlSetRecList.Properties.Tokens.Count - 1 do
  begin
    if i > 0 then
      S := S + ', ';
    S := S + edtEmlSetRecList.Properties.Tokens[i].Text;
  end;
  edtEmlSetRecList.Text := S;
end;

procedure TfrmReportToEmail.SyncTokensWithText;
var
  TokenList: TStringList;
  i: Integer;
begin
  edtEmlSetRecList.Properties.Tokens.Clear;
  TokenList := TStringList.Create;
  try
    TokenList.Delimiter := ';';
    TokenList.StrictDelimiter := True;
    TokenList.DelimitedText := edtEmlSetRecList.Text;

    for i := 0 to TokenList.Count - 1 do
      edtEmlSetRecList.Properties.Tokens.Add.Text := Trim(TokenList[i]);

  finally
    TokenList.Free;
  end;
end;


function TfrmReportToEmail.PocistiPrejemnike(): boolean;
begin
  try
    if PrejemnikiList <> nil then PrejemnikiList.Clear;
    result := True;
  except
    result := False;
  end;
end;

procedure TfrmReportToEmail.PosljiNaEmail(pPrejemniki: TStringlist);
var
  aPDF : TQRPDFDocumentFilter;
//  tmplist : TStringlist;
  rez: string;
  i: Integer;

  pdfCode: GetFileRsTp;
  Bytes: TBytes;
  Stream: TMemoryStream;
  HtmlContent: string;
  HtmlStream: TStringStream;
begin

  if Racun_preko_webservisa_prm and (Param1 <> '') and (Param2 <> '') then
  begin
//    if ws = nil then
//      ws := GetService1Soap;

    pdfCode := uServiceProvider.ClientSvc.Service.DsGetLive(Param1, Param2);

    if Param2 = 'pdf' then
    begin
      Stream := TMemoryStream.Create;
      try
        Stream.WriteBuffer(pdfCode.File_[0], Length(pdfCode.File_));
        Stream.Position := 0;

        SMTP.PocistiPriponke;
        SMTP.DodajPriponkoStream(NazivDokumenta, Stream);

      finally
  //      Stream.Free;
      end;
    end else
    if Param2 = 'html' then
    begin

      HtmlStream := TStringStream.Create;
      try
        HtmlContent := pdfCode.data1;
        HtmlStream := TStringStream.Create(HtmlContent, TEncoding.UTF8);
        HtmlStream.Position := 0;

        SMTP.PocistiPriponke;
        SMTP.DodajPriponkoStream(NazivDokumenta, HtmlStream);

      finally
  //      Stream.Free;
      end;
    end;

  end else
  begin
    // Izvoz reporta v stream
  //  tmplist := TStringlist.Create;
    // Èe izpustiš naziv datoteke pomeni da se zapiše v stream
    aPDF := TQRPDFDocumentFilter.Create('');
  //  aPDF.FontHandling := fhAutoEmbed;   // <- To povzroèi AV
  //  aPDF.Codepage := 'UTF8';  //'1250'; //
    ReportToSend.ExportToFilter(aPDF);
    // dodajanje PDF streama v list
    apdf.Stream.Position := 0;
  //  tmplist.LoadFromStream(aPDF.Stream);
  //  tmplist.SaveToFile('C:\Temp\report_from_stream.pdf');

    SMTP.PocistiPriponke;
    SMTP.DodajPriponkoStream(NazivDokumenta, aPDF.Stream);

  end;

  if SMTP.PriponkeStreamList.Count = 0 then
  begin
    // Nobena priponka...
  end;

  SMTP.PocistiPrejemnike;
  for i := 0 to pPrejemniki.Count - 1 do
    SMTP.DodajPrejemnika(pPrejemniki[i], True);
  //SMTP.DodajReplyToPrejemnika(sqlWork.FieldByName('NASLOV_REPLYTO').AsString, True);

//  try
    try
    SMTP.posljimail(SMTP_host_prm,
                    SMTP_port_prm,
                    SMTP_user_prm,
                    SMTP_pass_prm,
                    SMTP_UseSSL_prm,
                    SMTP_SSL_VER_prm,
                    AUTHm_prm,
                    PosiljateljEmail,
                    PosiljateljNaziv,
                    Zadeva,
                    TeloMaila, // Telo maila
                    EmailEncoding_prm,
                    False,
                    '',
                    rez);
    except
      on e:Exception do
        raise; // Exception.Create(E.Message);
    end;
//  finally
//    aPDF.Free; // to povzroži AV ????
//  end;
//  tmplist.free;
end;

procedure TfrmReportToEmail.sqlEmlSenderCustomBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Email').AsString = '' then
  begin
    ShowMessage('Email naslov ne sme biti prazen!');
    Abort;
  end;
  if IsValidEmailRegEx(DataSet.FieldByName('Email').AsString) = False then
  begin
    ShowMessage('Email naslov ' + DataSet.FieldByName('Email').AsString + ' je napaèen!');
    Abort;
  end;
end;

procedure TfrmReportToEmail.btAddClick(Sender: TObject);
var editorTxt, newTxt: string;
begin
  if edPrejemnik.Text <> '' then
  begin
    if IsValidEmailRegEx(edPrejemnik.Text) then
    begin
      editorTxt := edtEmlSetRecList.Text;

      newTxt := edPrejemnik.Text;
      edtEmlSetRecList.Properties.Tokens.Add(newTxt, newTxt, '', nil, -1);
      if (editorTxt <> '') then
        editorTxt := editorTxt + ';' + newTxt
      else
        editorTxt := newTxt;
      edtEmlSetRecList.Text := editorTxt;
      edPrejemnik.Text := '';
      edPrejemnik.SetFocus;

    end else
    begin
      ShowMessage('vnešen email naslov je napaèen!' + sLineBreak + 'Popravite in poskusite ponovno.');
      edPrejemnik.SetFocus;
      edPrejemnik.SelectAll;
    end;
  end;

end;

procedure TfrmReportToEmail.btPosljiClick(Sender: TObject);
var
  i: Integer;
  prejemniki: string;
begin

  // Pripravimo prejemnike
  PosodobiPrejemnike;

  if (PrejemnikiList = nil) or (PrejemnikiList.Count = 0) then
  begin
    ShowMessage('Noben Email naslov ni vnešen!');
    Exit;
  end;

  prejemniki := '';
  for i := 0 to PrejemnikiList.Count - 1 do
  begin
    if prejemniki <> ''
      then prejemniki := prejemniki + ',' + Trim(PrejemnikiList[0])
      else prejemniki := Trim(PrejemnikiList[0]);
  end;

  // Pošlje report na email
  try
    Screen.Cursor := crHourGlass;
    try
      PosljiNaEmail(PrejemnikiList);

      // Vpišemo v kronologijo
      if (kronologijaOpis <> '') then
      begin
        // Naredimo zamrnjavo prejemnikov v tekstu - prejmenike šele poznam ko stisne pošlji v oknu
        KronologijaOpis := StringReplace(KronologijaOpis, '{PREJEMNIK}', prejemniki, [rfReplaceAll, rfIgnoreCase]);
        dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, KronologijaOpis.substring(0,200));
      end;

      frmReportToEmail.Close;
    except
      // Vpišemo v kronologijo
      on E : Exception do
        begin
          if (kronologijaOpis <> '') then
          begin
            // Naredimo zamrnjavo prejemnikov v tekstu - prejmenike šele poznam ko stisne pošlji v oknu
            KronologijaOpis := StringReplace(KronologijaOpis, '{PREJEMNIK}', prejemniki, [rfReplaceAll, rfIgnoreCase]);
            KronologijaOpis := KronologijaOpis + 'NAPAKA:' + E.Message;
            dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, KronologijaOpis.substring(0,200));
            ShowMessage(KronologijaOpis);
          end else
          begin
            dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'NAPAKA PRI POŠILJANJU POROÈILA PO MAILU:' + E.Message);
            ShowMessage('NAPAKA PRI POŠILJANJU POROÈILA PO MAILU:' + E.Message);
          end;
        end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TfrmReportToEmail.IsValidEmailRegEx(const EmailAddress: string): boolean;
const
  EMAIL_REGEX = '^((?>[a-zA-Z\d!#$%&''*+\-/=?^_`{|}~]+\x20*|"((?=[\x01-\x7f])'
               +'[^"\\]|\\[\x01-\x7f])*"\x20*)*(?<angle><))?((?!\.)'
               +'(?>\.?[a-zA-Z\d!#$%&''*+\-/=?^_`{|}~]+)+|"((?=[\x01-\x7f])'
               +'[^"\\]|\\[\x01-\x7f])*")@(((?!-)[a-zA-Z\d\-]+(?<!-)\.)+[a-zA-Z]'
               +'{2,}|\[(((?(?<!\[)\.)(25[0-5]|2[0-4]\d|[01]?\d?\d))'
               +'{4}|[a-zA-Z\d\-]*[a-zA-Z\d]:((?=[\x01-\x7f])[^\\\[\]]|\\'
               +'[\x01-\x7f])+)\])(?(angle)>)$';
begin
  Result := TRegEx.IsMatch(EmailAddress, EMAIL_REGEX);
end;

end.
