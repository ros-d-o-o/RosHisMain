unit FormRacunWS;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxPDFCore,
  dxPDFText, dxPDFDocument, dxBarBuiltInMenu, dxCustomPreview, dxPDFDocumentViewer, dxPDFViewer, HTMLUn2, HtmlView, cxPC, cxContainer,
  cxEdit, cxTextEdit, dxTokenEdit, FormHTMLEditor, Service1,uServiceProvider, System.RegularExpressions, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.TypInfo, System.Rtti, cxSpinEdit, cxSplitter, Printers, WinSpool, vwPrint,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSFillPatterns, dxPSEdgePatterns,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer, dxPSdxPDFViewerLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  cxClasses, dxPSCore, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxPScxSchedulerLnk, dxPScxGridLnk, dxPScxGridLayoutViewLnk, System.Generics.Collections,
  Vcl.Imaging.pngimage, SynPDF, StrFunc, dxPDFBase, dxPDFRecognizedObject, FireDAC.Phys.Intf, FireDAC.DApt.Intf, dxPSCompsProvider, dxPSPDFExportCore,
  dxPSPDFExport, ShellApi, System.Math, QuickRpt, QrPrntr, dxX509Certificate,
  dxPDFForm, dxPDFFormData, dxPrintUtils;

type
  TRacun = class
    RacunID: Integer;
    Oblika: string;
    FileName: string;
    FileStram: TMemoryStream;
    FileLang: string;
    FileStram2: TMemoryStream;
    FileLang2: string;
    eSlog: string;
    eSlogStream: TMemoryStream;
  end;

type
  TPrevod = class
    RacunID: Integer;
    RacunZap: Integer;
    js: integer;
    Prevod_Zadeva: string;
    Prevod_TeloMaila: string;
  end;

function StreamContainsPattern(Stream: TStream; const Pattern: AnsiString; SearchFromStart: Boolean; MaxSearchBytes: Int64 = 4096): Boolean;
function IsLikelyPDF(Stream: TStream): Boolean;
function StripLeadingGarbageToPDF(const Src: TStream; Dest: TStream): Boolean;
procedure SafeLoadPDFFromStream(AViewer: TdxPDFViewer; const Stream: TStream);

type
  TfrmRacunWS = class(TForm)
    pnlTop: TPanel;
    pnlBottom: TPanel;
    pnlPredogled: TPanel;
    btTiskaj: TButton;
    btPoslji: TButton;
    btPreklici: TButton;
    pnlNastavitve: TPanel;
    pnlEmailSet: TPanel;
    pnlEmailSetSender: TPanel;
    Label1: TLabel;
    edPosiljatelj: TEdit;
    pnlEmailSetReciver: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    edtEmlSetRecList: TdxTokenEdit;
    edZadeva: TEdit;
    pnlEmailSetBody: TPanel;
    rgGroupBy: TRadioGroup;
    cbJezikovnaSkupina: TcxLookupComboBox;
    sqlJS: TFDQuery;
    sqlJSJEZIKOVNA_SKUPINA: TFloatField;
    sqlJSNAZIV: TStringField;
    sqlJSISO_OZNAKA: TStringField;
    dsJS: TDataSource;
    pnlRight: TPanel;
    pnlPrintSet: TPanel;
    pnlEmailSetButtons: TPanel;
    pnlPrintSetButtons: TPanel;
    pnlPrintSetHeader: TPanel;
    Label4: TLabel;
    pnlEmailSetHeader: TPanel;
    Label5: TLabel;
    pnlNastavitveHeader: TPanel;
    Label7: TLabel;
    pnlNastavitveJezik: TPanel;
    pnlNastavitveZdr: TPanel;
    cxSplitter1: TcxSplitter;
    Label8: TLabel;
    spStKopij: TcxSpinEdit;
    cbPrintDirect: TCheckBox;
    PrintDialog1: TPrintDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxPDFViewerReportLink;
    chkEslog: TCheckBox;
    Panel1: TPanel;
    Label9: TLabel;
    cbJSemail: TcxLookupComboBox;
    rgRacunJezik: TRadioGroup;
    Panel2: TPanel;
    btJezik1: TButton;
    btJezik2: TButton;
    dxComponentPrinter1Link2: TdxPDFViewerReportLink;
    sqlJSvsi: TFDQuery;
    dsJSvsi: TDataSource;
    sqlJSvsiJEZIKOVNA_SKUPINA: TFloatField;
    sqlJSvsiNAZIV: TStringField;
    sqlJSvsiISO_OZNAKA: TStringField;
    pnlSaveSet: TPanel;
    pnlSaveSetHeader: TPanel;
    Label6: TLabel;
    btShraniDomac: TButton;
    btShraniTuj: TButton;
    SaveDialogPDF: TSaveDialog;
    Button1: TButton;
    Button2: TButton;
    lblPaperInfo: TLabel;
    Button3: TButton;
    Button4: TButton;
    procedure btPrekliciClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure rgGroupByClick(Sender: TObject);
    procedure edtEmlSetRecListPropertiesTokenAdd(Sender: TObject; const ATokenText: string; AToken: TdxTokenEditToken; var AAllow: Boolean);
    procedure edtEmlSetRecListPropertiesTokenDelete(Sender: TObject; const ATokenText: string; AToken: TdxTokenEditToken; var AAllow: Boolean);
    procedure edtEmlSetRecListExit(Sender: TObject);
    procedure edtEmlSetRecListKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btTiskajClick(Sender: TObject);
    procedure btPosljiClick(Sender: TObject);
    procedure cbJezikovnaSkupinaPropertiesChange(Sender: TObject);
    procedure edZadevaExit(Sender: TObject);
    procedure pnlEmailSetBodyExit(Sender: TObject);
    procedure cbJSemailPropertiesChange(Sender: TObject);
    procedure rgRacunJezikClick(Sender: TObject);
    procedure btJezik1Click(Sender: TObject);
    procedure btJezik2Click(Sender: TObject);
    procedure btShraniDomacClick(Sender: TObject);
    procedure btShraniTujClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure FormHide(Sender: TObject);

//type
//  TOblikaReporta = (orHTML, orPDF);

  private
    { Private declarations }
    var htmlEmailEditorLocal: TfrmHtmlEditor;
        PrejemnikiList: Tstringlist;
        ExcludedDomains: TStringList;
        lastRacunID:Integer; //Zspomni se zadnji raèun, da ne nalaga skos novih nastavitev
        ws: Service1Soap;
        // Podatki za kronologijo
        OsebaId: Integer;
        ObratId: Integer;

        FUpdating: Boolean;

        StCopies: Integer;
        NazivGosta: string;

        nosilec_js: Integer;
        nosilec_js_desc: Integer;
        domac_rac_js: Integer;
        domac_rac_js_desc: string;
        domac_rac_js_jezik: string;

    vwPDFViewer: TdxPDFViewer;
    vwPDFViewerTujRacun: TdxPDFViewer;

    procedure EnsurePDFViewers;
    procedure DestroyPDFViewers;

    procedure PrikaziRacun (pRacunId, pRacunZap, pJS: Integer);
    function DodajPrejemnika(email: String): boolean;
    function PocistiPrejemnike(): boolean;
    function IsValidEmailRegEx(const EmailAddress: string): boolean;
    function SplitEmails(const s: string): TArray<string>;

    function Normalize(const S: string): string;
    procedure SyncListToTokens;        // iz PrejemnikiList -> edtEmlSetRecList.Properties.Tokens
    procedure SyncTokensToList;        // iz edtEmlSetRecList.Properties.Tokens -> PrejemnikiList
    procedure AddEmailProgrammatic(const AEmail: string);
    procedure AddMultipleFromText(const AText: string);

    function PodajST_kopijOK(var St : integer) : boolean;
    function StKopijRacunov : integer;
    function StKopijDobavnic : integer;
    procedure Pripravi_StCopies;

    procedure PosodobiStKopijRacuna;

    procedure PosodobiPrevod (pRacunId, pRacunZap, js: Integer; pZadeva, pTeloMail: WideString);
    procedure VrnRocniVnos (pRacunId, pRacunZap, pJezikSk: Integer; var pZadeva: string; var pTeloMail: WideString);

    procedure PripraviEmailPosiljanje(pRacunId, pRacunZap: Integer; js: Integer);
    procedure VrniOznakoJS(js: Integer; var jsDesc: string; var JezikNaziv: string);

    function IsPdfPrinter(const APrinterName: string): Boolean;

    procedure ZamenjajPoljaRacuna(pJS: Integer; var pHTML: WideString);
    function JeEmailDovoljen(pEmail: string): Boolean;
    procedure ForceA4Paper;
    procedure ForceA5Paper;
    function GetCurrentPaperSize: Integer;
    function PrikaziVelikostPapirjaInOrientacijo: string;

//    procedure GetPrinterDPI(out DpiX, DpiY: Integer);
    procedure InitPrinterA4WithQuickReport;
    procedure InitPrinterA4WithQuickReportPrint;
    procedure RefreshAndSelectPrinterCitrixSafe(out SelectedPrinterName: string);
    procedure ResetPrinterToA4;
    procedure ResetPrinterToLetter;

  public
    { Public declarations }
    var
      RacunID, RacunZap, PrijavaID: Integer;
  end;

var
  frmRacunWS: TfrmRacunWS;
  TRacuniList: TObjectList<TRacun>;
  TPrevodList: TObjectList<TPrevod>;

const
  // margins v mm
  marginLeft = 10000;
  marginRight = 10000;
  marginTop = 10000;
  marginBottom = 10000;

implementation

{$R *.dfm}

uses AppGlob, FormStylesRcp, SMTP, Globals, Global_params, DataKronologija, DataSQL, DataRezervDokumenti, DataOdjava, UnitListeREC;

// Funkcije za handlanje PDF-a

function StreamContainsPattern(Stream: TStream; const Pattern: AnsiString; SearchFromStart: Boolean; MaxSearchBytes: Int64 = 4096): Boolean;
var
  Buf: TBytes;
  ReadBytes, ToRead, StartPos: Int64;
  S: AnsiString;
begin
  Result := False;
  if Stream = nil then Exit;
  if Pattern = '' then Exit;

  if SearchFromStart then
    StartPos := 0
  else
  begin
    if Stream.Size < MaxSearchBytes then
      StartPos := 0
    else
      StartPos := Stream.Size - MaxSearchBytes;
  end;

  ToRead := Min(MaxSearchBytes, Stream.Size - StartPos);
  if ToRead <= 0 then Exit;

  SetLength(Buf, ToRead);
  Stream.Position := StartPos;
  ReadBytes := Stream.Read(Buf[0], ToRead);
  if ReadBytes <= 0 then Exit;

  SetLength(Buf, ReadBytes);
  SetString(S, PAnsiChar(@Buf[0]), Length(Buf));
  Result := Pos(Pattern, S) > 0;
  Stream.Position := 0; // restore
end;

function IsLikelyPDF(Stream: TStream): Boolean;
begin
  Result := False;
  if (Stream = nil) or (Stream.Size = 0) then Exit;

  // poišèemo '%PDF-' v prvih 4 KB in '%%EOF' v zadnjih 4 KB
  Result := StreamContainsPattern(Stream, '%PDF-', True, 4096) and
            StreamContainsPattern(Stream, '%%EOF', False, 4096);

  Stream.Position := 0;
end;

function StripLeadingGarbageToPDF(const Src: TStream; Dest: TStream): Boolean;
const
  MaxScan = 65536; // preišèemo do 64 KB od zaèetka
var
  ScanBytes, ReadBytes: Integer;
  Buf: TBytes;
  S: AnsiString;
  PosInBuf: Integer;
  StartPos: Int64;
begin
  Result := False;
  if (Src = nil) or (Dest = nil) then Exit;
  if Src.Size = 0 then Exit;

  ScanBytes := Min(Integer(Src.Size), MaxScan);
  SetLength(Buf, ScanBytes);
  Src.Position := 0;
  ReadBytes := Src.Read(Buf[0], ScanBytes);
  if ReadBytes <= 0 then Exit;

  SetLength(Buf, ReadBytes);
  SetString(S, PAnsiChar(@Buf[0]), ReadBytes);

  PosInBuf := Pos('%PDF-', S);
  if PosInBuf = 0 then Exit;

  // absolutna 0-bazirana pozicija v Src
  StartPos := PosInBuf - 1;
  Src.Position := StartPos;
  Dest.Size := 0;
  Dest.CopyFrom(Src, Src.Size - StartPos);
  Dest.Position := 0;
  Result := True;
end;

procedure SafeLoadPDFFromStream(AViewer: TdxPDFViewer; const Stream: TStream);
var
  TmpStream: TMemoryStream;
  CanLoad: Boolean;
begin
  if (AViewer = nil) or (Stream = nil) then Exit;

  // vedno resetiraj pozicijo
  Stream.Position := 0;

  // najprej hiter check
  CanLoad := IsLikelyPDF(Stream);

  if not CanLoad then
  begin
    // poskusi odstraniti morebitno garbage pred %PDF-
    TmpStream := TMemoryStream.Create;
    try
      if StripLeadingGarbageToPDF(Stream, TmpStream) then
      begin
        // preveri tmp stream
        CanLoad := IsLikelyPDF(TmpStream);
        if CanLoad then
        begin
          // posodobi glavni stream za nalaganje
          Stream.Size := 0;
          TmpStream.Position := 0;
          Stream.CopyFrom(TmpStream, TmpStream.Size);
          Stream.Position := 0;
        end;
      end;
    finally
      TmpStream.Free;
    end;
  end;

  if not CanLoad then
  begin
    // nic od zgoraj ni dalo zagotovila, varno pokažemo sporoèilo
    //ShowMessage('Datoteka ne izgleda kot veljaven PDF ali je poškodovana.');
    Exit;
  end;

  // sedaj varno poklièemo LoadFromStream z try..except
  try
    Stream.Position := 0;
    AViewer.LoadFromStream(Stream); // ali AViewer.LoadDocumentFromStream odvisno od verzije
  except
    on E: Exception do
    begin
      //ShowMessage('Napaka pri odpiranju PDF: ' + E.Message);
      // ne povrzi napake naprej - viewer ne bo prikazal sporoèila 'format not recognized'
    end;
  end;
end;

////*****************************

procedure TfrmRacunWS.btJezik1Click(Sender: TObject);
begin
  vwPDFViewer.Visible := True;
  vwPDFViewer.Align := alClient;
  vwPDFViewerTujRacun.Visible := False;

  btJezik1.Top := 0;
  btJezik1.Height := 37;
  btJezik2.Top := 2;
  btJezik2.Height := 35;

  btJezik1.Font.Style := [fsBold];
  btJezik2.Font.Style := [];
end;

procedure TfrmRacunWS.btJezik2Click(Sender: TObject);
begin
  vwPDFViewer.Visible := False;
  vwPDFViewerTujRacun.Visible := True;
  vwPDFViewerTujRacun.Align := alClient;

  btJezik1.Top := 2;
  btJezik1.Height := 35;
  btJezik2.Top := 0;
  btJezik2.Height := 37;

  btJezik1.Font.Style := [];
  btJezik2.Font.Style := [fsBold];
end;

procedure TfrmRacunWS.btPosljiClick(Sender: TObject);
var
  i: integer;
  prejemniki, kronologijaOpis, rez: string;
begin
  // Pošiljanje po mailu

  if not Assigned(TRacuniList) or (TRacuniList.Count = 0) then
  begin
    ShowMessage('Noben raèun ni nastavljen!');
    Exit;
  end;

  if (edPosiljatelj.Text = '') then
  begin
    ShowMessage('Pošiljatelj ni nastavljen! Preverite nastavitve predloge raèuna.');
    Exit;
  end;
  if (PrejemnikiList = nil) or (PrejemnikiList.Count = 0) then
  begin
    ShowMessage('Noben Email naslov ni vnešen!');
    edtEmlSetRecList.SetFocus;
    Exit;
  end;
  if (edZadeva.Text = '') then
  begin
    ShowMessage('Zadeva emaila ni nastavljena!');
    edZadeva.SetFocus;
    Exit;
  end;

  // Dodamo priponke
  SMTP.PocistiPriponke;
  for i := 0 to TRacuniList.Count - 1 do
  begin
    // Domaè raèun v PDF
    if TRacuniList[i].FileStram.Size > 0
    then SMTP.DodajPriponkoStream(TRacuniList[i].FileName + '_' + TRacuniList[i].FileLang + '.pdf', TRacuniList[i].FileStram);
    // Tuj raèun v PDF
    if (TRacuniList[i].FileLang2 <> '') and (TRacuniList[i].FileStram2 <> nil) and (TRacuniList[i].FileStram2.Size > 0)
      then SMTP.DodajPriponkoStream(TRacuniList[i].FileName + '_' + TRacuniList[i].FileLang2 + '.pdf', TRacuniList[i].FileStram2);

    // Raèun kot eSlog
    if chkEslog.Checked and (TRacuniList[i].FileStram.Size > 0) then SMTP.DodajPriponkoStream(TRacuniList[i].FileName + '.xml', TRacuniList[i].eSlogStream);
  end;

  if SMTP.PriponkeStreamList.Count = 0 then
  begin
    if MessageDlg('Email nima priložene nobene priloge! Ali želite poslati email brez priloge?', mtInformation, [mbYes, mbNo], 0) = mrNo then Exit;
  end;

  // Prejemniki
  prejemniki := '';
  SMTP.PocistiPrejemnike;
  for i := 0 to PrejemnikiList.Count - 1 do
  begin
    if prejemniki <> ''
      then prejemniki := prejemniki + ',' + Trim(PrejemnikiList[0])
      else prejemniki := Trim(PrejemnikiList[0]);
    SMTP.DodajPrejemnika(PrejemnikiList[i], True);
  end;

  // Prejemniki ReplyTo
  SMTP.DodajReplyToPrejemnika(edPosiljatelj.Text, True);

  KronologijaOpis := 'POŠILJANJE RAÈUNA PO MAILU R:' + IntToStr(RacunID) + '/' + IntToStr(RacunZap) + ' - P:'+ IntToStr(PrijavaID) +' - '  +NazivGosta + ', PREJEMNIK:' + prejemniki + ' ' + ', POŠILJATELJ:' + edPosiljatelj.Text;

  // Pošlje report na email
  try
    Screen.Cursor := crHourGlass;
    try
      try
        SMTP.posljimail(SMTP_host_prm,
                        SMTP_port_prm,
                        SMTP_user_prm,
                        SMTP_pass_prm,
                        SMTP_UseSSL_prm,
                        SMTP_SSL_VER_prm,
                        AUTHm_prm,
                        edPosiljatelj.Text,
                        '',
                        edZadeva.Text,
                        htmlEmailEditorLocal.editorHTML.Doc.InnerHTML , // Telo maila
                        EmailEncoding_prm,
                        False,
                        '',
                        rez);
      except
        on e:Exception do
          raise; // Exception.Create(E.Message);
      end;

      // Vpišemo v kronologijo
      dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, KronologijaOpis.substring(0, 200));

      // Posodobi številènost fiskalnega raèuna
      PosodobiStKopijRacuna;

      frmRacunWS.Close;

    except
      // Vpišemo v kronologijo
      on E : Exception do
        begin
          if (kronologijaOpis <> '') then
          begin
            KronologijaOpis := KronologijaOpis + 'NAPAKA:' + E.Message;
            dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, KronologijaOpis.substring(0,200));
            ShowMessage(KronologijaOpis);
          end else
          begin
            dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'NAPAKA PRI POŠILJANJU RAÈUNA PO MAILU:' + E.Message);
            ShowMessage('NAPAKA PRI POŠILJANJU RAÈUNA PO MAILU:' + E.Message);
          end;
        end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;

end;

procedure TfrmRacunWS.btPrekliciClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmRacunWS.btShraniDomacClick(Sender: TObject);
var
  fn: TFileName;
  s: string;
begin
  if not Assigned(vwPDFViewer) then Exit;
  if not vwPDFViewer.IsDocumentLoaded then
  begin
    ShowMessage('Ni naloženega PDF dokumenta v domaèem jeziku.');
    Exit;
  end;

  if TRacuniList.Count > 0 then
  begin
    SaveDialogPDF.Options := [ofOverwritePrompt, ofPathMustExist];
    SaveDialogPDF.DefaultExt := 'pdf';
    SaveDialogPDF.FileName := IntToStr(RacunID) + '_' + IntToStr(RacunZap) + '_' + TRacuniList[0].FileLang;
    if SaveDialogPDF.Execute then
    begin
      fn := SaveDialogPDF.FileName;
      vwPDFViewer.Document.SaveToFile(fn);
      if MessageDlg('Ali želite odpreti shranjen raèun?', mtInformation, [mbYes, mbNo], 0) = mrYes
        then ShellExecute(Handle, 'open', pointer(fn), nil, nil, SW_SHOWNORMAL)
    end;
  end;
end;


procedure TfrmRacunWS.btShraniTujClick(Sender: TObject);
var
  fn: TFileName;
  s: string;
begin
  // Gumbi za shranjevanje raèuna
  case rgRacunJezik.ItemIndex of
    0,1:
    begin
      if not Assigned(vwPDFViewerTujRacun) then Exit;
      if not vwPDFViewerTujRacun.IsDocumentLoaded then
      begin
        ShowMessage('Ni naloženega PDF dokumenta v tujem jeziku.');
        Exit;
      end;

      if TRacuniList.Count > 0 then
      begin
        SaveDialogPDF.Options := [ofOverwritePrompt, ofPathMustExist];
        SaveDialogPDF.DefaultExt := 'pdf';
        SaveDialogPDF.FileName := IntToStr(RacunID) + '_' + IntToStr(RacunZap) + '_' + TRacuniList[0].FileLang2;
        if SaveDialogPDF.Execute then
        begin
          fn := SaveDialogPDF.FileName;
          vwPDFViewerTujRacun.Document.SaveToFile(fn);
          if MessageDlg('Ali želite odpreti shranjen raèun?', mtInformation, [mbYes, mbNo], 0) = mrYes
            then ShellExecute(Handle, 'open', pointer(fn), nil, nil, SW_SHOWNORMAL)
        end;
      end;
    end;
    2:
    begin
      if not Assigned(vwPDFViewer) then Exit;
      if not vwPDFViewer.IsDocumentLoaded then
      begin
        ShowMessage('Ni naloženega PDF dokumenta v tujem jeziku.');
        Exit;
      end;

      if TRacuniList.Count > 0 then
      begin
        SaveDialogPDF.Options := [ofOverwritePrompt, ofPathMustExist];
        SaveDialogPDF.DefaultExt := 'pdf';
        SaveDialogPDF.FileName := IntToStr(RacunID) + '_' + IntToStr(RacunZap) + '_' + TRacuniList[0].FileLang;
        if SaveDialogPDF.Execute then
        begin
          fn := SaveDialogPDF.FileName;
          vwPDFViewer.Document.SaveToFile(fn);
          if MessageDlg('Ali želite odpreti shranjen raèun?', mtInformation, [mbYes, mbNo], 0) = mrYes
            then ShellExecute(Handle, 'open', pointer(fn), nil, nil, SW_SHOWNORMAL)
        end;
      end;
    end;
  end;

end;

procedure TfrmRacunWS.btTiskajClick(Sender: TObject);
var
  i: Integer;
  AReportLink, AReportLinkTujRacun: TdxPDFViewerReportLink;
  LPrintDevice: TdxPrintDevice;
  kronologijaOpis: string;

  Pd: TPrintDialog;
  Copies, papersize: Integer;
//  ActivePrinter: string;

begin

  Self.Caption := 'Tiskanje in pošiljanje raèuna ' +  IntToStr(RacunId) + '/' + IntToStr(RacunZap);


//  Printer.Refresh;
//  Application.ProcessMessages;
//  try
//    ForceA4Paper;
////    papersize := GetCurrentPaperSize;
////    dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'FORCE A4 PAPIR Result:' + GetCurrentPaperSize.ToString + ' (1=Letter,5=Legal,9=A4,11=A5,118=A3');
//  except
//    on E: Exception do
//    begin
////      papersize := GetCurrentPaperSize;
//      //dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'NAPAKA FORCE A4 PAPIR Result:' + GetCurrentPaperSize.ToString + ' (1=Letter,5=Legal,9=A4,11=A5,118=A3 NAPAKA:' + E.Message);
//      dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'NAPAKA FORCE A4 PAPIR NAPAKA:' + E.Message);
//    end;
//  end;
// Self.Caption := 'Tiskanje in pošiljanje raèuna ' +  IntToStr(RacunId) + '/' + IntToStr(RacunZap) + ' ' + PrikaziVelikostPapirjaInOrientacijo;


  // PDF tiskanje
  if vwPDFViewer.Visible or vwPDFViewerTujRacun.Visible then
  begin

    if dxPrintDevice.PrinterCount = 0 then
    begin
      ShowMessage('Noben tiskalnik ni nastavljen!');
      Exit;
    end;

    if not (vwPDFViewer.IsDocumentLoaded and vwPDFViewer.Document.AllowPrinting) then
    begin
      ShowMessage('PDF raèun ni naložen. Tiskanje ni možno!');
      Exit;
    end;

    //LPrintDevice := nil;
    LPrintDevice := dxPrintDevice.Create;
    LPrintDevice.PrinterIndex := Printer.PrinterIndex;
    LPrintDevice.Copies := spStKopij.Value;
    LPrintDevice.AutoRefresh := True;
    dxSetPrintDevice(LPrintDevice);

    ForceA4Paper;     //Reset v Delphi lokalno
    ResetPrinterToA4; //Reset v spoolerju - za Citrix obvezno

    // Init za Citrix. Edino to je pomagalo.
    if Racun_preko_webservisa_init_with_qr_prm then InitPrinterA4WithQuickReportPrint;

//    DPIx := GetDeviceCaps(Printer.Canvas.Handle, LOGPIXELSX);
//    DPIy := GetDeviceCaps(Printer.Canvas.Handle, LOGPIXELSY);
//    GetPrinterDPI(DPIx, DPIy);

    // Skozi virtualni dokument v QuickReportu prisili A4
    //InitPrinterA4WithQuickReport;

    //lblPaperInfo.Caption := 'Papir ' + PrikaziVelikostPapirjaInOrientacijo;

    try

      if((dxComponentPrinter1 = nil) or (dxComponentPrinter1.LinkCount = 0)) then Exit;  // Do not execute the following code if the printing functionality is disabled

      AReportLink := dxComponentPrinter1.ReportLink[0] as TdxPDFViewerReportLink;
      AReportLinkTujRacun := dxComponentPrinter1.ReportLink[1] as TdxPDFViewerReportLink;

      // Raèun je vedno A4 potrarait in prilagojen na list - naredi INIT ker je bon pokvaril pravi list. ŽL 01.12.25
      AReportLink.PrinterPage.DMPaper := DMPAPER_A4;
//      AReportLink.PrinterPage.pag
      AReportLink.PrinterPage.Orientation := poPortrait;
      //AReportLink.PrinterPage.PageSize := TPoint.Create(210000, 297000);
      //AReportLink.ch
      AReportLink.PrinterPage.Margins.Top := marginTop; // Round(marginTop * DPIy / 25.4); ;
      AReportLink.PrinterPage.Margins.Bottom := marginBottom; //Round(marginBottom * DPIy / 25.4);
      AReportLink.PrinterPage.Margins.Left := marginLeft; //Round(marginLeft * DPIx / 25.4);
      AReportLink.PrinterPage.Margins.Right := marginRight; //Round(marginRight * DPIx / 25.4);
      AReportLink.PrinterPage.PrintAsImage := Racun_preko_webservisa_print_pdf_as_image_prm;   // Dodano ker imajo nekateri tiskalniki težavo z tiskanjem RAW PDF-a
      //AReportLink.PrinterPage.ScaleMode := smAdjust; // prilagodi vsebino strani velikosti papirja
      AReportLinkTujRacun.PrinterPage.DMPaper := DMPAPER_A4;
      AReportLinkTujRacun.PrinterPage.Orientation := poPortrait;
      AReportLinkTujRacun.PrinterPage.PrintAsImage := Racun_preko_webservisa_print_pdf_as_image_prm;   // Dodano ker imajo nekateri tiskalniki težavo z tiskanjem RAW PDF-a
      AReportLinkTujRacun.PrinterPage.Margins.Top := marginTop; //Round(marginTop * DPIy / 25.4);
      AReportLinkTujRacun.PrinterPage.Margins.Bottom := marginBottom; //Round(marginBottom * DPIy / 25.4);
      AReportLinkTujRacun.PrinterPage.Margins.Left := marginLeft; //Round(marginLeft * DPIx / 25.4);
      AReportLinkTujRacun.PrinterPage.Margins.Right := marginRight; //Round(marginRight * DPIx / 25.4);
      //AReportLinkTujRacun.PrinterPage.ScaleMode := smAdjust; // prilagodi vsebino strani velikosti papirja


      if IsPdfPrinter(LPrintDevice.Printers[LPrintDevice.PrinterIndex]) then
      begin
        btJezik1.Click;
        if AReportLink.Print(True) = False then Exit;
        if btJezik2.Caption <> '' then
        begin
          btJezik2.Click;
          if (vwPDFViewerTujRacun.IsDocumentLoaded and vwPDFViewerTujRacun.Document.AllowPrinting) then
            if AReportLinkTujRacun.Print(True) = False then Exit;
        end;
      end else
      begin
        if cbPrintDirect.Checked then
        begin
          // Pri direktnem tisku na tiskalnik nekako noèe upoštevat št. kopij zato rešitev z for zanko
          LPrintDevice.Copies := 1;
          dxSetPrintDevice(LPrintDevice);
          AReportLink.RebuildReport;
//          AReportLink.Preview(True);
          for i := 0 to spStKopij.Value - 1 do
             AReportLink.Print(False);  // brez Print dialog
             //AReportLink.Preview(True);  // brez Print dialog
            //dxComponentPrinter1.Print(False, nil, AReportLink);

          if (vwPDFViewerTujRacun.IsDocumentLoaded and vwPDFViewerTujRacun.Document.AllowPrinting) then
          begin
            for i := 0 to spStKopij.Value - 1 do
              AReportLinkTujRacun.Print(False);  // brez Print dialog
              //AReportLinkTujRacun.Preview(True);  // brez Print dialog
          end;
        end else
        begin
          Pd := TPrintDialog.Create(nil);
          Pd.Copies := spStKopij.Value; // privzeto število kopij v dialogu

          if Pd.Execute then
          begin
            // uporabnik je potrdil - Pd.Copies vsebuje izbrano število kopij
            Copies := Pd.Copies;

            LPrintDevice.PrinterIndex := Printer.PrinterIndex; // uporabi izbrani printer iz globalnega Printer
            LPrintDevice.Copies := Copies;
            dxSetPrintDevice(LPrintDevice);

            //ShowMessage(PrikaziVelikostPapirjaInOrientacijo);
            AReportLink.RebuildReport;

            // pošljemo tisk (brez dodatnega dialoga, ker smo ga že prikazali) z število spremenjenim številom kopij in printerom
            for i := 0 to Copies - 1 do
              AReportLink.Print(False);

            if (vwPDFViewerTujRacun.IsDocumentLoaded and vwPDFViewerTujRacun.Document.AllowPrinting) then
            begin
              AReportLinkTujRacun.RebuildReport;
              for i := 0 to Copies - 1 do
                AReportLinkTujRacun.Print(False);
            end
          end else Exit;   // Cancel v print dialogu - ne zapre okna
        end;
      end;
    finally
//      dxSetPrintDevice(nil);
//      LPrintDevice.Free;
    end;

    KronologijaOpis := 'TISKANJE RAÈUNA NA TISKALNIK R:' + IntToStr(RacunID) + '/' + IntToStr(RacunZap) + ' - P:'+ IntToStr(PrijavaID) +' - '  + NazivGosta + ' PAPIR:' + lblPaperInfo.Caption;
    // Vpišemo v kronologijo
    dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, KronologijaOpis.substring(0, 200));

    // Posodobi številènost fiskalnega raèuna
    PosodobiStKopijRacuna;

    frmRacunWS.Close;

  end;
end;

procedure TfrmRacunWS.Button1Click(Sender: TObject);
begin
  Printer.Refresh;
  Application.ProcessMessages;
  try
//    ForceA4Paper;
    ResetPrinterToA4;
//    papersize := GetCurrentPaperSize;
//    dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'FORCE A4 PAPIR Result:' + GetCurrentPaperSize.ToString + ' (1=Letter,5=Legal,9=A4,11=A5,118=A3');
  except
    on E: Exception do
    begin
//      papersize := GetCurrentPaperSize;
      //dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'NAPAKA FORCE A4 PAPIR Result:' + GetCurrentPaperSize.ToString + ' (1=Letter,5=Legal,9=A4,11=A5,118=A3 NAPAKA:' + E.Message);
      dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'NAPAKA FORCE A4 PAPIR NAPAKA:' + E.Message);
    end;
  end;
  lblPaperInfo.Caption := 'Papir ' + PrikaziVelikostPapirjaInOrientacijo;
end;

procedure TfrmRacunWS.Button2Click(Sender: TObject);
begin
  Printer.Refresh;
  Application.ProcessMessages;
  try
//    ForceA5Paper;
    ResetPrinterToLetter;
//    papersize := GetCurrentPaperSize;
//    dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'FORCE A4 PAPIR Result:' + GetCurrentPaperSize.ToString + ' (1=Letter,5=Legal,9=A4,11=A5,118=A3');
  except
    on E: Exception do
    begin
//      papersize := GetCurrentPaperSize;
      //dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'NAPAKA FORCE A4 PAPIR Result:' + GetCurrentPaperSize.ToString + ' (1=Letter,5=Legal,9=A4,11=A5,118=A3 NAPAKA:' + E.Message);
      dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'NAPAKA FORCE LETTER PAPIR NAPAKA:' + E.Message);
    end;
  end;
  lblPaperInfo.Caption := 'Papir ' + PrikaziVelikostPapirjaInOrientacijo;
end;

procedure TfrmRacunWS.Button3Click(Sender: TObject);
begin
  InitPrinterA4WithQuickReport;
end;

procedure TfrmRacunWS.Button4Click(Sender: TObject);
begin
  InitPrinterA4WithQuickReportPrint;
end;

procedure TfrmRacunWS.cbJezikovnaSkupinaPropertiesChange(Sender: TObject);
begin
//  PrikaziRacun(RacunID, RacunZap, cbJezikovnaSkupina.EditValue);
  if (csDestroying in ComponentState) or not Visible then Exit;
  PrikaziRacun(RacunID, RacunZap, domac_rac_js);
end;

procedure TfrmRacunWS.cbJSemailPropertiesChange(Sender: TObject);
begin
  if (csDestroying in ComponentState) or not Visible then Exit;
  PripraviEmailPosiljanje(RacunID, RacunZap, Integer(cbJSemail.EditValue));
end;

procedure TfrmRacunWS.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  ExcludedDomains := TStringList.Create;
  if Trim(Racun_preko_webservisa_email_exclude_domains_prm) <> '' then
  begin
    ExcludedDomains := StrToList(Racun_preko_webservisa_email_exclude_domains_prm,',');
    for i := 0 to ExcludedDomains.Count - 1 do
    begin
      ExcludedDomains[i] := Trim(ExcludedDomains[i]);
    end;
  end;

  if not Assigned(htmlEmailEditorLocal) then
  begin
    htmlEmailEditorLocal := TfrmHtmlEditor.Create(pnlEmailSetBody);
    htmlEmailEditorLocal.BorderStyle := bsNone;
    htmlEmailEditorLocal.Parent := pnlEmailSetBody;
    htmlEmailEditorLocal.Align := alClient;
    htmlEmailEditorLocal.tabPDFPreview.TabVisible := False;
    htmlEmailEditorLocal.tabHTMLPreview.TabVisible := False;
    htmlEmailEditorLocal.tabHTMLEdit.TabVisible := True;
    //htmlEmailEditorLocal.pcEditor.TabHeight := 1; // 25;
    htmlEmailEditorLocal.tabHTMLEdit.Caption := '';
    //htmlEditorLocal.tabHTMLPreview.PageIndex := 0;
    //htmlEditorLocal.pcEditor.TabIndex := 0;
    // Poskrijemo gumbe, ki jih ne potrebujemo
    htmlEmailEditorLocal.btSave.Visible := False;
    htmlEmailEditorLocal.btSaveAs.Visible := False;
    htmlEmailEditorLocal.btSaveAsPDFstream.Visible := False;
    htmlEmailEditorLocal.btPrintPDF.Visible := False;
    htmlEmailEditorLocal.btPreviewPrint.Visible := False;
    htmlEmailEditorLocal.brPrintPreview.Visible := False;
    htmlEmailEditorLocal.btPDFPrint.Visible := False;
    htmlEmailEditorLocal.btPasteImage.Visible := False;
    htmlEmailEditorLocal.btLink.Visible := False;

    htmlEmailEditorLocal.btAddImage.Visible := False;
    htmlEmailEditorLocal.edSearch.Visible := False;
    htmlEmailEditorLocal.btAddTableCombo.Visible := False;
    htmlEmailEditorLocal.btTableAddRow.Visible := False;
    htmlEmailEditorLocal.btTableDeleteRow.Visible := False;
    htmlEmailEditorLocal.btTableInsertCol.Visible := False;
    htmlEmailEditorLocal.btTableDeleteCol.Visible := False;

    htmlEmailEditorLocal.btTableIncColspan.Visible := False;
    htmlEmailEditorLocal.btTableDecColspan.Visible := False;
    htmlEmailEditorLocal.btTableBorderCombo.Visible := False;
    htmlEmailEditorLocal.btNewTag.Visible := False;

    htmlEmailEditorLocal.btHTMLedit.Visible := False;
    htmlEmailEditorLocal.btKonverzija.Visible := False;
    htmlEmailEditorLocal.pnlNavigator.Visible := False;
    // Skrije vse zavihke
    htmlEmailEditorLocal.HideAllTabs;

    htmlEmailEditorLocal.Show;
    htmlEmailEditorLocal.editorHTML.SetCaret(0,0);
  end;

end;

procedure TfrmRacunWS.FormHide(Sender: TObject);
begin
  if csDestroying in ComponentState then Exit;
  // Sprošèsnje PDF viewerja zaradi timerja ki pri kreiranih objektih baše CPU
  DestroyPDFViewers;
  htmlEmailEditorLocal.ClearPDFViewer;
end;

procedure TfrmRacunWS.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
  begin
      Key:=0;
      btPreklici.Click;
  end else
  if (Key = VK_F6) and (btTiskaj.Enabled) then
  begin
      Key:=0;
      btTiskaj.Click;
  end else
  if (Key = VK_F8) and (btPoslji.Enabled) then
  begin
      Key:=0;
      btPoslji.Click;
  end else
  if (Key = VK_F9) and (btShraniDomac.Enabled) then
  begin
      Key:=0;
      btShraniDomac.Click;
  end else
  if (Key = VK_F10) and (btShraniTuj.Enabled) then
  begin
      Key:=0;
      btShraniTuj.Click;
  end
end;

procedure TfrmRacunWS.FormShow(Sender: TObject);
var
  ActivePrinter: string;
begin
  // Kreira PDF viewerje
  EnsurePDFViewers;
  vwPDFViewer.Visible := (Racun_preko_webservisa_oblika_prm = 'pdf');

  Self.Caption := 'Tiskanje in pošiljanje raèuna ' +  IntToStr(RacunId) + '/' + IntToStr(RacunZap);

  // èe je kak print job odprt ga zapri
//  try
//    Printer.EndDoc;
//  except
//  end;

  try
//    Printer.Refresh;
//
//
//    ForceA4Paper;

//    RefreshAndSelectPrinterCitrixSafe (ActivePrinter);
    ForceA4Paper;
    ResetPrinterToA4;

//    papersize := GetCurrentPaperSize;
//    dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'FORCE A4 PAPIR Result:' + GetCurrentPaperSize.ToString + ' (1=Letter,5=Legal,9=A4,11=A5,118=A3');
  except
    on E: Exception do
    begin
//      papersize := GetCurrentPaperSize;
      //dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'NAPAKA FORCE A4 PAPIR Result:' + GetCurrentPaperSize.ToString + ' (1=Letter,5=Legal,9=A4,11=A5,118=A3 NAPAKA:' + E.Message);
      dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, 'NAPAKA FORCE A4 PAPIR NAPAKA:' + E.Message);
    end;
  end;

  //lblPaperInfo.Caption := 'Tiskalnik: ' + ActivePrinter + ', Papir ' + PrikaziVelikostPapirjaInOrientacijo;
//  lblPaperInfo.Caption := 'Papir ' + PrikaziVelikostPapirjaInOrientacijo;
  lblPaperInfo.Caption := '';

  domac_rac_js := 2;
  if domac_rac_js_desc = '' then VrniOznakoJS(domac_rac_js, domac_rac_js_desc, domac_rac_js_jezik);

  if sqlJS.Active = False then
  begin
    sqlJS.ParamByName('DOMACI_JEZIK').AsInteger := domac_rac_js;
    sqlJS.Active := True;
  end;
  if sqlJSvsi.Active = False then sqlJSvsi.Active := True;

  // Nastavimo privzeto JS na raèunu
  nosilec_js := domac_rac_js;
  dmSQL.Query('SELECT JEZIK_SK FROM RACUNI WHERE RACUN_ID =' + IntToStr(RacunId) + ' AND RACUN_ZAP = ' + IntToStr(RacunZap), 'dbRecepc');
  if not (dmSQL.Prazno) then
  begin
    if (sqlJS.RecordCount > 0) then
    begin
      // Izklopljen onChange, ker bo naložil raèun v PrikaziRacun spodaj
      cbJezikovnaSkupina.Properties.OnChange := nil;
      cbJezikovnaSkupina.EditValue := dmSQL.SQL.Fields[0].AsInteger;
      // Ni našel jezika v combu - nastavi prvega
      if (sqlJS.RecordCount > 0) and (cbJezikovnaSkupina.EditText = '') then
      begin
        cbJezikovnaSkupina.ItemIndex := 0;
      end;
      cbJezikovnaSkupina.Properties.OnChange := cbJezikovnaSkupinaPropertiesChange;

      cbJSemail.Properties.OnChange := nil;
      cbJSemail.EditValue := dmSQL.SQL.Fields[0].AsInteger;
      cbJSemail.Properties.OnChange := cbJSemailPropertiesChange;
    end;

    nosilec_js := dmSQL.SQL.Fields[0].AsInteger;
  end else
  begin
    ShowMessage('Napaka! Ne najdem raèuna');
    Exit;
  end;

  // Privzeto pogled brez zrduževanja
  rgGroupBy.OnClick := nil;
  rgGroupBy.ItemIndex := 0;
  rgGroupBy.OnClick := rgGroupByClick;

  if not Assigned(TPrevodList)
    then TPrevodList := TObjectList<TPrevod>.Create()
    else TPrevodList.Clear;

  rgRacunJezik.OnClick := nil;
  if (nosilec_js <> domac_rac_js) and Racun_preko_webservisa_tuj_gost_pribzeto_tuj_racun_prm
    then rgRacunJezik.ItemIndex := 1 // Domaèu + tuji raèun
    else rgRacunJezik.ItemIndex := 0;  //Domaèi raèun
  rgRacunJezik.OnClick := rgRacunJezikClick;

  // Èe nimajo nastavljenih jezikov ne dovoli veèjeziènost
  TRadioButton(rgRacunJezik.Controls[1]).Enabled := (sqlJS.RecordCount > 0);
  TRadioButton(rgRacunJezik.Controls[2]).Enabled := (sqlJS.RecordCount > 0) and (Racun_preko_webservisa_ne_dovoli_samo_tuj_racun_prm = False);

  // Na zaèetju je nastavljen slovenski jezik
  PrikaziRacun(RacunID, RacunZap, nosilec_js);

  if cbJSemail.EditValue = Null
    then PripraviEmailPosiljanje(RacunID, RacunZap, domac_rac_js)
    else PripraviEmailPosiljanje(RacunID, RacunZap, Integer(cbJSemail.EditValue));

  cbJezikovnaSkupina.Enabled := (sqlJS.RecordCount > 0) and (rgRacunJezik.ItemIndex in [1,2]);
  cbJSemail.Enabled := (sqlJS.RecordCount > 0) ;
  
  // Nastavimo število kopij tiska raèuna glede na nastavitve
  Pripravi_StCopies;
  spStKopij.Value := StCopies;
end;


function TfrmRacunWS.PodajST_kopijOK(var St : integer) : boolean;
begin
  Result := false;

  if StKopijIzPlacil_prm then
  begin
    try
      dmSQL.Query('select MAX (PLACILO.ST_KOPIJ) ST '+
                   ' from RACUNI_PLACILA, PLACILO '+
                  ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                    ' and RACUNI_PLACILA.RACUN_ID ='+IntToStr(RacunID)+
                    ' and RACUNI_PLACILA.RACUN_ZAP='+IntToStr(RacunZap), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ST').Value <> Null) then
      begin
        Result := true;
        St := dmSQL.SQL.FieldByName('ST').AsInteger;
      end;
    except

    end;
  end;
end;

function TfrmRacunWS.StKopijRacunov : integer;
var
  StKopij : integer;
begin
  Result := StKopijRac_prm;

  if PodajST_kopijOK(StKopij) then
    Result := StKopij;
end;

function TfrmRacunWS.StKopijDobavnic : integer;
var
  StKopij : integer;
begin
  Result := StKopijDob_prm;

  if PodajST_kopijOK(StKopij) then
    Result := StKopij;
end;

procedure TfrmRacunWS.Pripravi_StCopies;
begin
  StCopies := 1;

  if dmOdjava.tblRacuni['STATUS'] = 3 then
    StCopies := StKopijStornoRac_prm
  else begin
    if ReadOnly OR dmOdjava.AutoOdjava OR PrazenRacun then
      StCopies := 1
    else
      StCopies := StKopijRacunov;
  end;

  if (dmOdjava.tblRacuni['STATUS'] = 0) OR
     ((dmOdjava.tblRacuni['STATUS'] = 4) AND (Recepcija_prm<>'GOLF') {mirovanje}) then begin
    StCopies := 1
  end
  else if (dmOdjava.tblRacuni['STATUS'] = 2) AND (IzpisMirovanje_prm OR DnevniStornoIzpis_prm) AND
          (dmOdjava.tblRacuniOPOMBA.AsString<>'') AND (copy(dmOdjava.tblRacuniOPOMBA.AsString,1,12)='Storno raèun') then begin
    StCopies := StKopijStornoRac_prm;
  end;

  if dmOdjava.tblRacuni['TIP_PLACILO_ID']=1 {PlaciloZavezanec} then begin
    if (not ReadOnly) AND (not PrazenRacun) AND (not dmOdjava.InfoRacun) then
      StCopies := StKopijDobavnic;
  end;

end;

procedure TfrmRacunWS.PosodobiStKopijRacuna;
begin
  if FiskalDLL_prm AND FiskalSI_prm AND (dmOdjava.tblRacuni['STATUS'] <> 3)  then
  begin
    try
      dmSQL.Exec('update RACUNI set STKOPIJ = coalesce(STKOPIJ,-1)+1 '+
                   ' where RACUN_ID='+IntToStr(RacunID)+
                     ' and RACUN_ZAP='+IntToStr(RacunZap), 'dbRecepc');

      dmSQL.Query('select STKOPIJ from RACUNI '+
                   ' where RACUN_ID='+IntToStr(RacunID)+
                     ' and RACUN_ZAP='+IntToStr(RacunZap), 'dbRecepc');
      if not dmSQL.SQL.Eof AND (dmSQL.SQL.FieldByName('STKOPIJ').AsInteger > 0) then
      begin
        dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, Now,
                         'IZPIS/POŠILJANJE KOPIJE '+IntToStr(dmSQL.SQL.FieldByName('STKOPIJ').AsInteger) +
                                       ' RAÈUNA   - R:'+
                         IntToStr(RacunZap)+'/'+
                         IntToStr(RacunZap)+
                         ' - P:'+IntToStr(PrijavaID)+
                         ' - '  +NazivGosta);
      end;

    except

    end;
  end;
end;

function TfrmRacunWS.DodajPrejemnika(email: String): boolean;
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


function TfrmRacunWS.SplitEmails(const s: string): TArray<string>;
begin
  Result := s.Split([',',';',#9,#13,#10,' '], TStringSplitOptions.ExcludeEmpty);
end;


procedure TfrmRacunWS.edtEmlSetRecListExit(Sender: TObject);
begin
  // èe uporabnik v Text-u prilepi naslove ali pusti kaj, jih ob izhodu obdelamo
  if FUpdating then Exit;
  if Trim(edtEmlSetRecList.Text) <> '' then
  begin
    FUpdating := True;
    try
      AddMultipleFromText(edtEmlSetRecList.Text);
    finally
      FUpdating := False;
    end;
  end;
end;



procedure TfrmRacunWS.edtEmlSetRecListKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // ob Enter/Tab/; ali , obdelamo Text kot nove tokene
  if (Key = VK_RETURN) or (Key = VK_TAB) or (Key = Ord(';')) or (Key = Ord(',')) then
  begin
    if Trim(edtEmlSetRecList.EditingValue) <> '' then
    begin
      FUpdating := True;
      try
        AddMultipleFromText(edtEmlSetRecList.EditingValue);
      finally
        FUpdating := False;
      end;
    end;
    Key := 0;
  end;
end;

procedure TfrmRacunWS.edtEmlSetRecListPropertiesTokenAdd(Sender: TObject; const ATokenText: string; AToken: TdxTokenEditToken; var AAllow: Boolean);
var
  tokenText, norm: string;
  i: Integer;
  exists: Boolean;
begin
  if FUpdating then Exit;
  FUpdating := True;
  try
    tokenText := ATokenText;
    if tokenText = '' then Exit;

    norm := Normalize(tokenText);
    if not IsValidEmailRegEx(norm) then
    begin
      // èe neveljaven - ne dovoli dodajanje maila
      for i := edtEmlSetRecList.Properties.Tokens.Count - 1 downto 0 do
      begin
        if Trim(edtEmlSetRecList.Properties.Tokens[i].Text) = tokenText then
        begin
          edtEmlSetRecList.Properties.Tokens.Delete(i);
          Break;
        end;
      end;
      ShowMessage('Neveljaven e-mail: ' + tokenText);
      AAllow := False;
      Exit;
    end;

    // prepreèi duplicate (case-insensitive)
    exists := False;
    for i := 0 to PrejemnikiList.Count - 1 do
      if Normalize(PrejemnikiList[i]) = norm then
      begin
        exists := True;
        Break;
      end;

    if exists then
    begin
      // odstranimo pravkar dodan token, ker že obstaja v PrejemnikiList
      for i := edtEmlSetRecList.Properties.Tokens.Count - 1 downto 0 do
      begin
        if Trim(edtEmlSetRecList.Properties.Tokens[i].Text) = tokenText then
        begin
          edtEmlSetRecList.Properties.Tokens.Delete(i);
          Break;
        end;
      end;
      Exit;
    end else
    begin
      edtEmlSetRecList.Properties.Tokens.Add(tokenText, tokenText);
    end;

    // èe smo tu, token je veljaven in ni duplikat — dodamo v PrejemnikiList
    PrejemnikiList.Add(tokenText);

  finally
    FUpdating := False;
  end;
end;

procedure TfrmRacunWS.edtEmlSetRecListPropertiesTokenDelete(Sender: TObject; const ATokenText: string; AToken: TdxTokenEditToken; var AAllow: Boolean);
var i:Integer;
begin
  if FUpdating then Exit;
  FUpdating := True;
  try
    // odstranimo token
    for i := edtEmlSetRecList.Properties.Tokens.Count - 1 downto 0 do
    begin
      if Trim(edtEmlSetRecList.Properties.Tokens[i].Text) = ATokenText then
      begin
        edtEmlSetRecList.Properties.Tokens.Delete(i);
        Break;
      end;
    end;
    // Po brisanju tokena sinhroniziramo PrejemnikiList iz trenutnih tokenov
    SyncTokensToList;
  finally
    FUpdating := False;
  end;
end;

procedure TfrmRacunWS.edZadevaExit(Sender: TObject);
begin
  PosodobiPrevod (RacunId, RacunZap, Integer(cbJSemail.EditValue), edZadeva.Text, htmlEmailEditorLocal.editorHTML.Doc.InnerHTML);
end;

function TfrmRacunWS.PocistiPrejemnike(): boolean;
begin
  try
    if PrejemnikiList <> nil then PrejemnikiList.Clear;
    result := True;
  except
    result := False;
  end;
end;

function TfrmRacunWS.IsValidEmailRegEx(const EmailAddress: string): boolean;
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

procedure TfrmRacunWS.PrikaziRacun (pRacunId, pRacunZap, pJS: Integer);
var
  js: Integer;
  jsDesc:string;
  jsJezik: string;
  js1: Integer;
  jsDesc1:string;
  jsJezik1: string;

  param1, param1_1, param2, param3: string;
  grpby: string;

  wsResult: GetFileRsTp;
  Stream, Stream1: TMemoryStream;
  EslogStream: TStringStream;

  Racun: TRacun;
  kopija, kopijaSwitch: string;

  rpt: Integer;
  isOk: Boolean;
  KronologijaOpis: string;
begin

  try
    vwPDFViewer.Document.Clear;
    vwPDFViewerTujRacun.Document.Clear;
  finally

  end;

  if not Assigned(TRacuniList)
    then TRacuniList := TObjectList<TRacun>.Create()
    else TRacuniList.Clear;

  dmSQL.Query('SELECT GOST_ID, RACUN_ID, RACUN_ZAP, JEZIK_SK, OBRAT_ID, STATUS, TIP_PLACILO_ID, OPOMBA, STKOPIJ, PRIJAVA_ID FROM RACUNI WHERE RACUN_ID =' + IntToStr(pRacunId) + ' AND RACUN_ZAP = ' + IntToStr(pRacunZap), 'dbRecepc');
  if not dmSQL.Prazno then
  begin
    kopija := dmSQL.SQL.FieldByName('STKOPIJ').AsString;
    ObratID := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
    PrijavaID := dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
    OsebaId := TekocaOseba;
  end else
  begin
    ShowMessage('Napaka! Ne najdem raèuna');
    Exit;
  end;

//  VrniOznakoJS(pJS, jsDesc, jsJezik);

  //param1 := 'ROS_H_1=' + IntToStr(racNr) + '*I*RACUN_ID|' + IntToStr(racZap) + '*I*RACUN_ZAP|0R1001033*S*OPT|' + jsDesc + '*S*JS';
  // 11. parameter v OPT: OPT_group_by:
  // 0 - brez
  // S - Soba
  // G - Gost
  // R - Rezervacija
  case rgGroupBy.ItemIndex of
    1: grpby := 'S';
    2: grpby := 'G';
    3: grpby := 'R';
  else grpby := '0';
  end;

  // Števec kopij - parameter, ki dvigne KOPIJA samo na reportu. Èe je kopija prazen gre za nulti raèun
  if kopija = ''
    then kopijaSwitch := '0'
    else kopijaSwitch := '1';

  // Prvi in drugi dokument
  case rgRacunJezik.ItemIndex of
    0:
    begin
      js := domac_rac_js;
      jsDesc := domac_rac_js_desc;
      jsJezik := domac_rac_js_jezik;

      js1 := -1;
      jsDesc1 := '';
      jsJezik1 := '';
    end;
    1:
    begin
      js := domac_rac_js;
      jsDesc := domac_rac_js_desc;
      jsJezik := domac_rac_js_jezik;

      jsJezik1 := '';
      if (sqlJS.RecordCount > 0) then
      begin
        js1 := cbJezikovnaSkupina.EditValue;
        jsJezik1 := cbJezikovnaSkupina.EditText;
        jsDesc1 :=  LowerCase(cbJezikovnaSkupina.Properties.DataController.Values[cbJezikovnaSkupina.Properties.DataController.FocusedRecordIndex,
                                                                                  cbJezikovnaSkupina.Properties.ListColumns[1].Index]);
      end;

      if (js = js1) or (jsJezik1 = '') then
      begin
        js1 := -1;
        jsJezik1 := '';
        jsDesc1  := '';
      end;

    end;
    2:
    begin
      jsJezik := '';
      if (sqlJS.RecordCount > 0) then
      begin
        js := cbJezikovnaSkupina.EditValue;
        jsJezik := cbJezikovnaSkupina.EditText;
        jsDesc := LowerCase(cbJezikovnaSkupina.Properties.DataController.Values[cbJezikovnaSkupina.Properties.DataController.FocusedRecordIndex,
                                                                                cbJezikovnaSkupina.Properties.ListColumns[1].Index]);
      end;
      // Èe jezika ni na seznamu nastavimo domaèega
      if jsJezik = '' then
      begin
        js := domac_rac_js;
        jsDesc := domac_rac_js_desc;
        jsJezik := domac_rac_js_jezik;
      end;
      js1 := -1;
      jsDesc1 := '';
      jsJezik1 := '';
    end;
  end;

  param1 := 'ROS_H_1=' + IntToStr(pRacunId) + '*I*RACUN_ID|' + IntToStr(pRacunZap) + '*I*RACUN_ZAP|0R10010311' + grpby + kopijaSwitch + '*S*OPT|' + jsDesc + '*S*JS';

  param2 := Racun_preko_webservisa_oblika_prm; // Vedno pdf

  // Vedno pridobimo še XML od esloga. Pri pošiljnju po mailu bomo se odloèili ali ga pošljemo ali ne
  param3 := '+xml';

//  if ws = nil then
//    ws := GetService1Soap;

  Stream := TMemoryStream.Create;
  try
    // Zanka, ki v primeru napake poskuša veè krat poklicati servis da dobi raèun
    isOK := False;
    rpt := 0;
    repeat
      Inc(rpt);
      wsResult := uServiceProvider.ClientSvc.Service.DsGetLive(Param1, Param2 + param3);
      if Length(wsResult.File_) > 0 then
      begin
        Stream.WriteBuffer(wsResult.File_[0], Length(wsResult.File_));
        Stream.Position := 0;
        isOK := True;

        KronologijaOpis := 'WS RAÈUN JEZIK1 R:' + IntToStr(pRacunId) + ' PARAM:' + Param1;
        dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, KronologijaOpis.substring(0, 200));
      end else
      begin
        KronologijaOpis := 'WS PRAZEN RAÈUN JEZIK1 R:' + IntToStr(pRacunId) + ' PARAM:' + Param1;
        // Sevis je vrnil prazen File_ Vpišemo v kronologijo in probamo še dva krat
        dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, KronologijaOpis.substring(0, 200));
      end;
    until (isOK or (rpt = 3));

    vwPDFViewer.Visible := True;
    SafeLoadPDFFromStream(vwPDFViewer, Stream);  // Vsebuje kontrole PDF-a z try/catch

    EslogStream := TStringStream.Create(wsResult.data1, TEncoding.UTF8); // ali TEncoding.Default

    Racun := TRacun.Create;
    Racun.RacunID := pRacunId;
    Racun.Oblika := Param2;
    Racun.FileName := IntToStr(pRacunId) + '_' + IntToStr(pRacunZap); //naziv_dokumenta;
    Racun.FileStram:= Stream;
    Racun.FileLang := jsDesc;
    Racun.eSlog := wsResult.data1;
    Racun.eSlogStream := EslogStream;

    if (js1 > -1) and (jsDesc1 <> '') then
    begin
      // Pdf od drugega jezika
      param1_1 := 'ROS_H_1=' + IntToStr(pRacunId) + '*I*RACUN_ID|' + IntToStr(pRacunZap) + '*I*RACUN_ZAP|0R10010311' + grpby + kopijaSwitch + '*S*OPT|' + jsDesc1 + '*S*JS';
      Stream1 := TMemoryStream.Create;

      // Zanka, ki v primeru napake poskuša veè krat poklicati servis da dobi raèun
      isOK := False;
      rpt := 0;
      repeat
        Inc(rpt);
        wsResult := uServiceProvider.ClientSvc.Service.DsGetLive(Param1_1, Param2); // Tukaj brez XML-a
        if Length(wsResult.File_) > 0 then
        begin
          Stream1.WriteBuffer(wsResult.File_[0], Length(wsResult.File_));
          Stream1.Position := 0;
          isOK := True;

          KronologijaOpis := 'WS RAÈUN JEZIK2 R:' + IntToStr(pRacunId) + ' PARAM:' + Param1_1;
          dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, KronologijaOpis.substring(0, 200));
        end else
        begin
          KronologijaOpis := 'WS PRAZEN RAÈUN JEZIK2 R:' + IntToStr(pRacunId) + ' PARAM:' + Param1_1;
          // Sevis je vrnil prazen File_ Vpišemo v kronologijo in probamo še dva krat
          dmKronologija.VpisiKronologijo(ObratId, OsebaId, Now, KronologijaOpis.substring(0, 200));
        end;
      until (isOK or (rpt = 3));

      SafeLoadPDFFromStream(vwPDFViewerTujRacun, Stream1);    // Vsebuje kontrole PDF-a z try/catch

      Racun.FileStram2 := Stream1;
      Racun.FileLang2 := jsDesc1;
    end;

    TRacuniList.Add(Racun);

  finally
//      Stream.Free;
  end;

  // Gumbi za prikaz jezika
  btJezik1.Caption :=  jsJezik;
  btJezik2.Caption :=  jsJezik1;
  btJezik1.Visible := (jsJezik <> '');
  btJezik2.Visible := (jsJezik1 <> '');

  // Gumbi za shranjevanje raèuna
  case rgRacunJezik.ItemIndex of
    0,1:
    begin
      btShraniDomac.Enabled := (jsJezik <> '');
      btShraniTuj.Enabled := (jsJezik1 <> '');
    end;
    2:
    begin
      btShraniDomac.Enabled := False;
      btShraniTuj.Enabled := (jsJezik <> '');
    end;
  end;

  btJezik1.Click;
end;


procedure TfrmRacunWS.rgGroupByClick(Sender: TObject);
begin
  PrikaziRacun(RacunID, RacunZap, domac_rac_js);
end;


procedure TfrmRacunWS.rgRacunJezikClick(Sender: TObject);
begin
  cbJezikovnaSkupina.Enabled := (sqlJS.RecordCount > 0) and (rgRacunJezik.ItemIndex in [1,2]);
  PrikaziRacun(RacunID, RacunZap, domac_rac_js);
end;

function TfrmRacunWS.Normalize(const S: string): string;
begin
  Result := Trim(LowerCase(S));
end;

procedure TfrmRacunWS.pnlEmailSetBodyExit(Sender: TObject);
begin
  if cbJSemail.EditValue = Null
    then PosodobiPrevod (RacunId, RacunZap, domac_rac_js, edZadeva.Text, htmlEmailEditorLocal.editorHTML.Doc.InnerHTML)
    else PosodobiPrevod (RacunId, RacunZap, Integer(cbJSemail.EditValue), edZadeva.Text, htmlEmailEditorLocal.editorHTML.Doc.InnerHTML);
end;

procedure TfrmRacunWS.AddEmailProgrammatic(const AEmail: string);
var
  sNorm: string;
  i: Integer;
  found: Boolean;
begin
  if Trim(AEmail) = '' then Exit;
  sNorm := Normalize(AEmail);
  if not IsValidEmailRegEx(sNorm) then
  begin
    ShowMessage('Neveljaven e-mail: ' + AEmail);
    Exit;
  end;

  // prepreèimo duplicate v PrejemnikiList (case-insensitive)
  found := False;
  for i := 0 to PrejemnikiList.Count - 1 do
    if Normalize(PrejemnikiList[i]) = sNorm then
    begin
      found := True;
      Break;
    end;

  if found then
    Exit;

  PrejemnikiList.Add(AEmail);
  FUpdating := True;
  try
    edtEmlSetRecList.Properties.Tokens.Add(AEmail);
    //edtEmlSetRecList.Text := ''; // poèistimo text field
  finally
    FUpdating := False;
  end;
end;

procedure TfrmRacunWS.AddMultipleFromText(const AText: string);
var
  parts: TArray<string>;
  p: string;
begin
  // loèila: vejica, podpièje, CR/LF in presledek
  parts := AText.Split([',',';',#13,#10,' '], TStringSplitOptions.ExcludeEmpty);
  for p in parts do
    AddEmailProgrammatic(Trim(p));
end;

procedure TfrmRacunWS.SyncListToTokens;
var
  i: Integer;
begin
  if FUpdating then Exit;
  FUpdating := True;
  try
    // poèistimo obstojeèe token-e in jih napolnimo iz PrejemnikiList
    try
      edtEmlSetRecList.Properties.Tokens.BeginUpdate;
    except
    end;
    try
      edtEmlSetRecList.Properties.Tokens.Clear;
      for i := 0 to PrejemnikiList.Count - 1 do
        edtEmlSetRecList.Properties.Tokens.Add(PrejemnikiList[i]);
//      edtEmlSetRecList.Text := ''; // pustimo prazno Text, tokens so prikazani
      edtEmlSetRecList.Text := edtEmlSetRecList.Properties.TokensToEditValue(PrejemnikiList);
    finally
      try
        edtEmlSetRecList.Properties.Tokens.EndUpdate;
      except
      end;
    end;
  finally
    FUpdating := False;
  end;
end;

procedure TfrmRacunWS.SyncTokensToList;
var
  i: Integer;
  tokenText: string;
//  found: Boolean;
begin
//  if FUpdating then Exit;
//  FUpdating := True;
  try
    // Osnovna ideja: PrejemnikiList bo odraz trenutnih tokenov.
    PrejemnikiList.BeginUpdate;
    try
      PrejemnikiList.Clear;
      for i := 0 to edtEmlSetRecList.Properties.Tokens.Count - 1 do
      begin
        // Predpostavimo, da Properties.Tokens[i].Text obstaja (standardna lastnost tokena)
        // Èe ima drugaèno ime (npr. DisplayText) prilagodi tukaj.
        tokenText := edtEmlSetRecList.Properties.Tokens[i].Text;
        if Trim(tokenText) = '' then Continue;
        // validacija in izogib duplicate v listi (èe obstajajo)
        if IsValidEmailRegEx(Normalize(tokenText)) then
        begin
//          found := False;
          // dvakrat preverimo, èe je že v PrejemnikiList (ne bi smelo biti, saj smo clearali)
          // ampak pustimo varno logiko
          // (v veèini primerov dovolj: PrejemnikiList.Add(tokenText))
          PrejemnikiList.Add(tokenText);
        end;
      end;
    finally
      PrejemnikiList.EndUpdate;
    end;
  finally
    FUpdating := False;
  end;
end;

procedure TfrmRacunWS.PosodobiPrevod (pRacunId, pRacunZap, js: Integer; pZadeva, pTeloMail: WideString);
var
  i: Integer;
  fnd: Boolean;
  p: TPrevod;
begin
  fnd := False;
  for i := 0 to TPrevodList.Count -  1 do
  begin
    if (TPrevodList[i].RacunID = pRacunID) and (TPrevodList[i].RacunZap = pRacunZap) and (TPrevodList[i].js = js ) then
    begin
      if (pZadeva <> '') and (TPrevodList[i].Prevod_Zadeva <> pZadeva) then TPrevodList[i].Prevod_Zadeva := pZadeva;
      if (pTeloMail <> '') and (TPrevodList[i].Prevod_TeloMaila <> pTeloMail) then TPrevodList[i].Prevod_TeloMaila := pTeloMail;
      fnd := True;
    end;
  end;
  if fnd = False then
  begin
    p := TPrevod.Create;
    p.RacunID := pRacunId;
    p.RacunZap := pRacunZap;
    p.js := js;
    p.Prevod_Zadeva := pZadeva;
    p.Prevod_TeloMaila := pTeloMail;
    TPrevodList.Add(p);
  end;
end;

procedure TfrmRacunWS.VrnRocniVnos (pRacunId, pRacunZap, pJezikSk: Integer; var pZadeva: string; var pTeloMail: WideString);
var
  i: Integer;
  fnd: Boolean;
  p: TPrevod;
begin
  fnd := False;
  for i := 0 to TPrevodList.Count -  1 do
  begin
//    if (TPrevodList[i].RacunID = pRacunID) and (TPrevodList[i].RacunZap = pRacunZap) and (TPrevodList[i].js = pJezikSk ) then
//    begin
    if (TPrevodList[i].RacunID = pRacunID) then
    begin
      if (TPrevodList[i].RacunZap = pRacunZap) then
      begin
        if (TPrevodList[i].js = pJezikSk ) then
        begin

          if (TPrevodList[i].Prevod_Zadeva <> '') then pZadeva := TPrevodList[i].Prevod_Zadeva;
          if (TPrevodList[i].Prevod_TeloMaila <> '') then pTeloMail := TPrevodList[i].Prevod_TeloMaila;
          fnd := True;
          break;
        end;
      end;
    end;
  end;
  if fnd = False then
  begin
    p := TPrevod.Create;
    p.RacunID := pRacunId;
    p.RacunZap := pRacunZap;
    p.js := pJezikSk;
    p.Prevod_Zadeva := pZadeva;
    p.Prevod_TeloMaila := pTeloMail;
    TPrevodList.Add(p);
  end;
end;


procedure TfrmRacunWS.PripraviEmailPosiljanje(pRacunId, pRacunZap: Integer; js: Integer);
var
  i, gost_id, emailPredlogaID, obrat_id: Integer;
  teloMaila: WideString;
  zadeva, jsDesc, posiljateljEmail, posiljateljNaziv: string;
begin

  if PrejemnikiList = nil then PrejemnikiList := Tstringlist.Create;

  dmSQL.Query('SELECT GOST_ID, RACUN_ID, RACUN_ZAP, JEZIK_SK, OBRAT_ID, STATUS, TIP_PLACILO_ID, OPOMBA, STKOPIJ, NAZIV_GOST FROM RACUNI WHERE RACUN_ID =' + IntToStr(pRacunId) + ' AND RACUN_ZAP = ' + IntToStr(pRacunZap), 'dbRecepc');
  if not dmSQL.Prazno then
  begin
    teloMaila := '';
    zadeva := '';
    gost_id := dmSQL.SQL.FieldByName('GOST_ID').AsInteger;
    obrat_id := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;

    NazivGosta := Trim(dmSQL.SQL.FieldByName('NAZIV_GOST').AsString);

    // Èe že nismo dobili naziva gosta iz raèuna, ki ima prednost ga vzamemo iz gosta
    if NazivGosta = '' then
    begin
      dmSQL.Query('SELECT EMAIL, NAZIV FROM GOST WHERE GOST_ID =' + IntToStr(gost_id), 'dbRecepc');
      if (not dmSQL.SQL.Eof) then NazivGosta := dmSQL.SQL.FieldByName('NAZIV').AsString;
    end;

    // Dodamo prejemnike na seznam èe je sprememba raèuna. Na tak naèin ohranim prejemnike od zadnjega raèuna, èe jih je uporabnik spremenil
    if (lastRacunID = 0) or (lastRacunID <> pRacunId) then
    begin
      PocistiPrejemnike;

      dmSQL.Query('SELECT EMAIL, NAZIV FROM GOST WHERE GOST_ID =' + IntToStr(gost_id), 'dbRecepc');
      // Email naslov iz gosta
      if (not dmSQL.SQL.Eof) and (dmSQL.SQL.FieldByName('EMAIL').AsString <> '') then
      begin
        if JeEmailDovoljen(dmSQL.SQL.FieldByName('EMAIL').AsString) // Ali email ne vsebuje prepovedano domeno
          then DodajPrejemnika(dmSQL.SQL.FieldByName('EMAIL').AsString);
      end;

      //Email naslov iz rezervacije
      dmSQL.Query('SELECT DISTINCT EMAIL FROM REZERVACIJA R  ' +
                  'INNER JOIN PRIJAVA P ON P.REZERVACIJA_ID = R.REZERVACIJA_ID ' +
                  'INNER JOIN RACUNI A ON A.PRIJAVA_ID = P.PRIJAVA_ID ' +
                  'WHERE A.RACUN_ID =  ' + IntToStr(pRacunId), 'dbRecepc');
      if (not dmSQL.SQL.Eof) and (dmSQL.SQL.FieldByName('EMAIL').AsString <> '') then
      begin
        if JeEmailDovoljen(dmSQL.SQL.FieldByName('EMAIL').AsString) // Ali email ne vsebuje prepovedano domeno
          then DodajPrejemnika(dmSQL.SQL.FieldByName('EMAIL').AsString);
      end;

    end;

    //Poišèemo vsebino maila in zadevo
    emailPredlogaID := 0;
    dmSQL.Query('SELECT P.REZERV_DOK_PREDLOGA_AI, P.VSEBINA, P.SUBJECT ' +
                'FROM REZERV_DOK_PREDLOGA P ' +
                'INNER JOIN REZERV_DOK_PREDLOGA_OBR O ON P.REZERV_DOK_PREDLOGA_AI = O.REZERV_DOK_PREDLOGA_AI '+
                'WHERE P.VRSTA_PREDLOGE = 2 AND TIP = 6 AND COALESCE(P.V_UPORABI, 0) <> 2 AND JEZIKOVNA_SKUPINA = ' + IntToStr(js) + ' AND O.OBRAT_ID = ' + IntToStr(obrat_id) +
                ' ORDER BY SORT', 'dbRecepc');
    if (not dmSQL.SQL.Eof) then
    begin
      teloMaila := dmSQL.SQL.FieldByName('VSEBINA').AsWideString;
      zadeva := dmSQL.SQL.FieldByName('SUBJECT').AsString;
      emailPredlogaID := dmSQL.SQL.FieldByName('REZERV_DOK_PREDLOGA_AI').AsInteger;
    end else
    begin
        dmSQL.Query('SELECT P.REZERV_DOK_PREDLOGA_AI, P.VSEBINA, P.SUBJECT ' +
                    'FROM REZERV_DOK_PREDLOGA P ' +
                    'INNER JOIN REZERV_DOK_PREDLOGA_OBR O ON P.REZERV_DOK_PREDLOGA_AI = O.REZERV_DOK_PREDLOGA_AI '+
                    'WHERE P.VRSTA_PREDLOGE = 2 AND TIP = 6 AND COALESCE(P.V_UPORABI, 0) <> 2 AND JEZIKOVNA_SKUPINA = 0 AND O.OBRAT_ID = ' + IntToStr(obrat_id) +
                    ' ORDER BY SORT', 'dbRecepc');
      if (not dmSQL.SQL.Eof) then
      begin
        teloMaila := dmSQL.SQL.FieldByName('VSEBINA').AsWideString;
        zadeva := dmSQL.SQL.FieldByName('SUBJECT').AsString;
        emailPredlogaID := dmSQL.SQL.FieldByName('REZERV_DOK_PREDLOGA_AI').AsInteger;
      end;
    end;
    if zadeva = '' then zadeva := 'Raèun';
    zadeva := zadeva + ' ' + IntToStr(pRacunId) + '/' + IntToStr(pRacunZap);

    // Poišèemo pošiljatelja
    dmRezervDokumenti.PripraviEmailNaslove(emailPredlogaID);
    posiljateljEmail := '';
    posiljateljNaziv := '';
    dmRezervDokumenti.VrniPosiljateljEmailObrat(obrat_id, posiljateljEmail, posiljateljNaziv);
    // Èe pošiljatelja ne najde (ne obstaja predloga ga vzemi iz uporabnika)
    if posiljateljEmail = '' then
    begin
      dmSQL.Query('SELECT EMAIL FROM OSEBJE WHERE OSEBA_ID = ' + IntToStr(TekocaOseba), 'dbRecepc');
      if (not dmSQL.SQL.Eof) then
        posiljateljEmail := dmSQL.SQL.FieldByName('EMAIL').AsString;
    end;

    dmSQL.Query('SELECT ISO_639_1 FROM JEZIKOVNA_SKUPINA WHERE JEZIKOVNA_SKUPINA = ' + IntToStr(js), 'dbRecepc');
    if (not dmSQL.SQL.Eof)
      then jsDesc := dmSQL.SQL.FieldByName('ISO_639_1').AsString
    else
    begin
      jsDesc := 'sl';
      js := 2;
    end;

    edPosiljatelj.Text := posiljateljEmail;

    edtEmlSetRecList.Text := '';
    edtEmlSetRecList.Properties.Tokens.Clear;

    if PrejemnikiList.Count > 0 then
    begin
      for i := 0 to PrejemnikiList.Count - 1 do
      begin
        edtEmlSetRecList.Properties.Tokens.Add(PrejemnikiList[i], PrejemnikiList[i]);
      end;
    end;
    edtEmlSetRecList.Text := edtEmlSetRecList.Properties.TokensToEditValue(PrejemnikiList);

    // Naredi zamenjavo ## in $$ kod za raèun
    ZamenjajPoljaRacuna(js, teloMaila);

    // Èe smo popravljali text zadeve in maila in vmes spremenili jezik vrne text, ki si ga nazadnje vnesel
    VrnRocniVnos (pRacunId, pRacunZap, js, zadeva, teloMaila);

    edZadeva.Text := zadeva;
    htmlEmailEditorLocal.editorHTML.LoadFromString(teloMaila);
    htmlEmailEditorLocal.editorHTML.Doc.InnerHTML := teloMaila;

    lastRacunID := pRacunId;
  end;
end;

procedure TfrmRacunWS.VrniOznakoJS(js: Integer; var jsDesc: string; var JezikNaziv: string);
begin
  dmSQL.Query('SELECT ISO_639_1, NAZIV FROM JEZIKOVNA_SKUPINA WHERE JEZIKOVNA_SKUPINA = ' + IntToStr(js), 'dbRecepc');
  if (not dmSQL.SQL.Eof) then
  begin
    jsDesc := dmSQL.SQL.FieldByName('ISO_639_1').AsString;
    JezikNaziv := dmSQL.SQL.FieldByName('NAZIV').AsString
  end else
  begin
    jsDesc := 'sl';
    js := 2;
    JezikNaziv := 'SLOVENŠÈINA';
  end;
end;

function TfrmRacunWS.IsPdfPrinter(const APrinterName: string): Boolean;
var
  hPrinter: THandle;
  bytesNeeded: DWORD;
  pPrinterInfo: PPrinterInfo2;
  portName: string;
begin
  Result := False;
  if not OpenPrinter(PChar(APrinterName), hPrinter, nil) then
    Exit;
  try
    GetPrinter(hPrinter, 2, nil, 0, @bytesNeeded);
    GetMem(pPrinterInfo, bytesNeeded);
    try
      if GetPrinter(hPrinter, 2, pPrinterInfo, bytesNeeded, @bytesNeeded) then
      begin
        portName := LowerCase(pPrinterInfo^.pPortName);
        // tipièni PDF "porti"
        if (Pos('pdf', portName) > 0)
        or (Pos('portprompt:', portName) > 0)
        or (Pos('file:', portName) > 0)
        or (Pos('nul:', portName) > 0) then
          Result := True;
      end;
    finally
      FreeMem(pPrinterInfo);
    end;
  finally
    ClosePrinter(hPrinter);
  end;
end;

procedure TfrmRacunWS.ZamenjajPoljaRacuna(pJS: Integer; var pHTML: WideString);
var
  i: Integer;
  titula, nagovor, obrat_naziv, gost_id: string;
  sqlData:TdmSQL;
begin

  titula := '';
  nagovor := '';
  obrat_naziv := '';
  sqlData := TdmSQL.Create(Self);
  sqlData.Query('SELECT RC.GOST_ID, RC.JEZIK_SK, RC.OBRAT_ID, GS.NAZIV AS GOST_NAZIV, RC.NAZIV_GOST AS RACUN_GOST_NAZIV, SM.NAZIV AS OBRAT_NAZIV, GS.SPOL FROM RACUNI RC ' +
              'LEFT JOIN GOST GS ON GS.GOST_ID = RC.GOST_ID ' +
              'INNER JOIN STR_MESTO SM ON SM.STR_MESTO_ID = RC.OBRAT_ID WHERE RACUN_ID =' + IntToStr(RacunID) + ' AND RACUN_ZAP = ' + IntToStr(RacunZap), 'dbRecepc');
  if not sqlData.Prazno then
  begin
    PodajPodatkeIzDrzave(sqlData.SQL.FieldByName('SPOL').AsString,
                                pJS,
                                -9999,  // Noèem da išèe po državi ampak po podani js
                                titula,
                                nagovor);
    obrat_naziv := sqlData.SQL.FieldByName('OBRAT_NAZIV').AsString;
    gost_id := sqlData.SQL.FieldByName('GOST_ID').AsString;
  end;

  for i := 1 to 167 do
  begin
      if i = 1 then StrFunc.ReplaceWide(pHTML,'##' + IntToZeroStr(i, 2), NazivGosta, False)
      else if i = 4 then StrFunc.ReplaceWide(pHTML,'##' + IntToZeroStr(i, 2), nagovor, False)
      else if i = 6 then StrFunc.ReplaceWide(pHTML,'##' + IntToZeroStr(i, 2), IntToStr(RacunID) + '/' + IntToStr(RacunZap), False)
      else if i = 8 then StrFunc.ReplaceWide(pHTML,'##' + IntToZeroStr(i, 2), obrat_naziv, False)
      else if i = 34 then StrFunc.ReplaceWide(pHTML,'##' + IntToZeroStr(i, 2), IntToStr(OsebaID), False)
      else if i = 50 then StrFunc.ReplaceWide(pHTML,'##' + IntToZeroStr(i, 2), edPosiljatelj.Text, False)
      else if i = 167 then StrFunc.ReplaceWide(pHTML,'$$' + IntToZeroStr(i, 3), gost_id, False);
  end;

end;

function TfrmRacunWS.JeEmailDovoljen(pEmail: string): Boolean;
var
  i: Integer;
begin
  if not Assigned(ExcludedDomains) then ExcludedDomains := TStringList.Create;
  if pEmail = '' then Result := False
  else begin
    Result := True;
    for i := 0 to ExcludedDomains.Count - 1 do
    begin
      if pEmail.EndsWith(ExcludedDomains[i], True) then
      begin
        Result := False;
        Break;
      end;
    end;
  end;
end;

procedure TfrmRacunWS.ForceA4Paper;
var
  Device, Driver, Port: array[0..255] of Char;
  hDeviceMode: THandle;
  pDeviceMode: PDevMode;
begin
  // Get current printer handles
  Printer.GetPrinter(Device, Driver, Port, hDeviceMode);

  // If hDeviceMode is 0, the printer hasn't been initialized yet.
  // Calling Printer.PrinterIndex := Printer.PrinterIndex usually forces a load.
  if hDeviceMode = 0 then
  begin
    Printer.PrinterIndex := Printer.PrinterIndex;
    Printer.GetPrinter(Device, Driver, Port, hDeviceMode);
  end;

  if hDeviceMode <> 0 then
  begin
    pDeviceMode := GlobalLock(hDeviceMode);
    try
      // Set the flag indicating we are changing the Paper Size
      pDeviceMode^.dmFields := pDeviceMode^.dmFields or DM_PAPERSIZE;

      // Set the Paper Size to A4 standard constant
      pDeviceMode^.dmPaperSize := DMPAPER_A4;

      pDeviceMode^.dmFields := pDeviceMode^.dmFields or DM_ORIENTATION;
      pDeviceMode^.dmOrientation := DMORIENT_PORTRAIT;

     // This ensures the driver uses the standard A4 dimensions
      pDeviceMode^.dmPaperWidth := 0;
      pDeviceMode^.dmPaperLength := 0;
//      pDeviceMode^.
      pDeviceMode^.dmFields := pDeviceMode^.dmFields and not (DM_PAPERWIDTH or DM_PAPERLENGTH);
    finally
      GlobalUnlock(hDeviceMode);
    end;

    // Apply the modified settings back to the printer
    Printer.SetPrinter(Device, Driver, Port, hDeviceMode);
  end;
end;

procedure TfrmRacunWS.ForceA5Paper;
var
  Device, Driver, Port: array[0..255] of Char;
  hDeviceMode: THandle;
  pDeviceMode: PDevMode;
begin
  // Get current printer handles
  Printer.GetPrinter(Device, Driver, Port, hDeviceMode);

  // If hDeviceMode is 0, the printer hasn't been initialized yet.
  // Calling Printer.PrinterIndex := Printer.PrinterIndex usually forces a load.
  if hDeviceMode = 0 then
  begin
    Printer.PrinterIndex := Printer.PrinterIndex;
    Printer.GetPrinter(Device, Driver, Port, hDeviceMode);
  end;

  if hDeviceMode <> 0 then
  begin
    pDeviceMode := GlobalLock(hDeviceMode);
    try
      // Set the flag indicating we are changing the Paper Size

      pDeviceMode^.dmFields := pDeviceMode^.dmFields or DM_ORIENTATION;
      pDeviceMode^.dmOrientation := DMORIENT_PORTRAIT;

      pDeviceMode^.dmFields := pDeviceMode^.dmFields or DM_PAPERSIZE;

      // Set the Paper Size to A5 standard constant
      pDeviceMode^.dmPaperSize := DMPAPER_A5;

     // This ensures the driver uses the standard A4 dimensions
      pDeviceMode^.dmPaperWidth := 0;
      pDeviceMode^.dmPaperLength := 0;
      pDeviceMode^.dmFields := pDeviceMode^.dmFields and not (DM_PAPERWIDTH or DM_PAPERLENGTH);
    finally
      GlobalUnlock(hDeviceMode);
    end;

    // Apply the modified settings back to the printer
    Printer.SetPrinter(Device, Driver, Port, hDeviceMode);
  end;
end;

procedure TfrmRacunWS.ResetPrinterToA4;
var
  hPrinter: THandle;
  pDevMode: PDeviceMode;
  DevModeSize: Integer;
  PrinterName: PChar;
begin
  // Da shraniš nastavitve je tukaj uporabljen DocumentProperties, ki shranjuje v sam spooler, ki ga
  // uporablja tudi Citrix. Printer.SetPrinter je samo delphi lokalna zadeva

  PrinterName := PChar(Printer.Printers[Printer.PrinterIndex]);

  if not OpenPrinter(PrinterName, hPrinter, nil) then
    Exit;

  try
    DevModeSize := DocumentProperties(
      0,
      hPrinter,
      PrinterName,
      nil,
      nil,
      0
    );

    if DevModeSize <= 0 then
      Exit;

    GetMem(pDevMode, DevModeSize);
    try
      if DocumentProperties(
        0,
        hPrinter,
        PrinterName,
        pDevMode^,
        pDevMode^,
        DM_OUT_BUFFER) <> IDOK then Exit;

      // FORCE A4
      pDevMode^.dmFields := pDevMode^.dmFields or DM_PAPERSIZE;
      pDevMode^.dmPaperSize := DMPAPER_A4;

      //FORCE PORTRAIT
      pDevMode^.dmFields := pDevMode^.dmFields or DM_ORIENTATION;
      pDevMode^.dmOrientation := DMORIENT_PORTRAIT;

      DocumentProperties(
        0,
        hPrinter,
        PrinterName,
        pDevMode^,
        pDevMode^,
        DM_IN_BUFFER or DM_OUT_BUFFER
      );
    finally
      FreeMem(pDevMode);
    end;
  finally
    ClosePrinter(hPrinter);
  end;
end;

procedure TfrmRacunWS.ResetPrinterToLetter;
var
  hPrinter: THandle;
  pDevMode: PDeviceMode;
  DevModeSize: Integer;
  PrinterName: PChar;
begin
  // Da shraniš nastavitve je tukaj uporabljen DocumentProperties, ki shranjuje v sam spooler, ki ga
  // uporablja tudi Citrix. Printer.SetPrinter je samo delphi lokalna zadeva

  PrinterName := PChar(Printer.Printers[Printer.PrinterIndex]);

  if not OpenPrinter(PrinterName, hPrinter, nil) then
    Exit;

  try
    DevModeSize := DocumentProperties(
      0,
      hPrinter,
      PrinterName,
      nil,
      nil,
      0
    );

    if DevModeSize <= 0 then
      Exit;

    GetMem(pDevMode, DevModeSize);
    try
      if DocumentProperties(
        0,
        hPrinter,
        PrinterName,
        pDevMode^,
        pDevMode^,
        DM_OUT_BUFFER) <> IDOK then Exit;

      // FORCE A4
      pDevMode^.dmFields := pDevMode^.dmFields or DM_PAPERSIZE;
      pDevMode^.dmPaperSize := DMPAPER_LETTER; // DMPAPER_A4;

      //FORCE PORTRAIT
      pDevMode^.dmFields := pDevMode^.dmFields or DM_ORIENTATION;
      pDevMode^.dmOrientation := DMORIENT_PORTRAIT;

      DocumentProperties(
        0,
        hPrinter,
        PrinterName,
        pDevMode^,
        pDevMode^,
        DM_IN_BUFFER or DM_OUT_BUFFER
      );
    finally
      FreeMem(pDevMode);
    end;
  finally
    ClosePrinter(hPrinter);
  end;
end;


function TfrmRacunWS.GetCurrentPaperSize: Integer;
var
  Device, Driver, Port: array[0..255] of Char;
  PaperSize: Word;
  hDeviceMode: THandle;
begin
  Printer.GetPrinter(Device, Driver, Port, hDeviceMode);

  // Vrne ID trenutnega papirja (npr. DMPAPER_A4 = 9)
  if DeviceCapabilities(Device, Port, DC_PAPERS, @PaperSize, nil) > 0 then
    Result := PaperSize
  else
    Result := 0;
end;

//function TfrmRacunWS.PrikaziVelikostPapirjaInOrientacijo: string;
//var
//  Device, Driver, Port: array[0..255] of Char;
//  hDeviceMode: THandle;
//  DevMode: PDeviceMode;
//begin
//  Result := '';
//  Printer.GetPrinter(Device, Driver, Port, hDeviceMode);
//
//  if hDeviceMode = 0 then
//  begin
//    ShowMessage('DevMode ni na voljo');
//    Exit;
//  end;
//
//  DevMode := GlobalLock(hDeviceMode);
//  try
//    if not Assigned(DevMode) then
//    begin
//      ShowMessage('GlobalLock ni uspel');
//      Exit;
//    end;
//
////    ShowMessage(Format(
////      'Paper=%d  Orientation=%d',
////      [DevMode^.dmPaperSize, DevMode^.dmOrientation]
////    ));
//
//    Result := Format('Paper=%d  Orientation=%d',[DevMode^.dmPaperSize, DevMode^.dmOrientation]);
//  finally
//    GlobalUnlock(hDeviceMode);
//  end;
//end;

function TfrmRacunWS.PrikaziVelikostPapirjaInOrientacijo: string;
var
  Device, Driver, Port: array[0..255] of Char;
  hDeviceMode: THandle;
  DevMode: PDeviceMode;
  PaperStr, OrientStr: string;
begin
  Result := '';
  Printer.GetPrinter(Device, Driver, Port, hDeviceMode);

  if hDeviceMode = 0 then
  begin
    ShowMessage('DevMode ni na voljo');
    Exit;
  end;

  DevMode := GlobalLock(hDeviceMode);
  try
    if not Assigned(DevMode) then
    begin
      ShowMessage('Napaka pri GlobalLock');
      Exit;
    end;

    // --- Velikost papirja (opisno) ---
    case DevMode^.dmPaperSize of
      DMPAPER_A4:        PaperStr := 'A4';
      DMPAPER_A3:        PaperStr := 'A3';
      DMPAPER_A5:        PaperStr := 'A5';
      DMPAPER_LETTER:    PaperStr := 'Letter';
      DMPAPER_LEGAL:     PaperStr := 'Legal';
      DMPAPER_B5:        PaperStr := 'B5';
      DMPAPER_EXECUTIVE: PaperStr := 'Executive';
    else
      PaperStr := Format('Neznano (ID=%d)', [DevMode^.dmPaperSize]);
    end;

    // --- Orientacija (opisno) ---
    case DevMode^.dmOrientation of
      DMORIENT_PORTRAIT:  OrientStr := 'Pokonèno';
      DMORIENT_LANDSCAPE: OrientStr := 'Ležeèe';
    else
      OrientStr := Format('Neznano (ID=%d)', [DevMode^.dmOrientation]);
    end;

    Result := PaperStr + ' ' + OrientStr;

  finally
    GlobalUnlock(hDeviceMode);
  end;
end;

//procedure TfrmRacunWS.GetPrinterDPI(out DpiX, DpiY: Integer);
//var
//  Device, Driver, Port: array[0..255] of Char;
//  hDevMode: THandle;
//  hDC: THandle; // HDC;
//begin
//  Printer.GetPrinter(Device, Driver, Port, hDevMode);
//
//  hDC := CreateDC(Driver, Device, Port, GlobalLock(hDevMode));
//  try
//    DpiX := GetDeviceCaps(hDC, LOGPIXELSX);
//    DpiY := GetDeviceCaps(hDC, LOGPIXELSY);
//  finally
//    DeleteDC(hDC);
//    GlobalUnlock(hDevMode);
//  end;
//end;

procedure TfrmRacunWS.InitPrinterA4WithQuickReport;
var
  QR: TQuickRep;
begin
  QR := TQuickRep.Create(nil);
  try
//    QR.Page.PaperSize   := A4;
//    QR.Page.Orientation := poPortrait;

    QR.Page.PaperSize   := TQRPaperSize.A4;
    QR.Page.Orientation := TPrinterOrientation.poPortrait;
    QR.Page.TopMargin := 0; // marginTop; //  Round(marginTop * DPIy / 25.4);
    QR.Page.BottomMargin := 0; // marginBottom; //Round(marginBottom * DPIy / 25.4);
    QR.Page.LeftMargin := 0; // marginLeft; //Round(marginLeft * DPIx / 25.4);
    QR.Page.RightMargin := 0; //marginRight; //Round(marginRight * DPIx / 25.4);

    // KLJUÈNI KLIC
    QR.Prepare;

    // niè Print
    // niè Preview
  finally
    QR.Free;
  end;
end;

procedure TfrmRacunWS.InitPrinterA4WithQuickReportPrint;
var
  QR: TQuickRep;
begin
  QR := TQuickRep.Create(nil);
  try

    QR.Page.PaperSize   := TQRPaperSize.A4;
    QR.Page.Orientation := TPrinterOrientation.poPortrait;
    QR.Page.TopMargin := 0;
    QR.Page.BottomMargin := 0;
    QR.Page.LeftMargin := 0;
    QR.Page.RightMargin := 0;

    // V bistvu ne odtisne, ker je prazen
    QR.Print;

  finally
    QR.Free;
  end;
end;

procedure TfrmRacunWS.RefreshAndSelectPrinterCitrixSafe(out SelectedPrinterName: string);
var
  Needed, Returned: DWORD;
  Buf: PByte;
  PI4: PPrinterInfo4;
  i, idx: Integer;
  DefaultPrinter: string;
begin
  SelectedPrinterName := '';

  // 1. Windows pove resnico
  DefaultPrinter := '';
  Needed := 0;
  GetDefaultPrinter(nil, @Needed);
  if Needed > 0 then
  begin
    SetLength(DefaultPrinter, Needed - 1);
    if not GetDefaultPrinter(PChar(DefaultPrinter), @Needed) then
      DefaultPrinter := '';
  end;

  // 2. Osveži VCL cache (Citrix delay)
  Printer.Refresh;
  Sleep(500);
  Application.ProcessMessages;
  Printer.Refresh;

  // 3. Èe je default printer že v VCL seznamu -> konec
  if DefaultPrinter <> '' then
  begin
    idx := Printer.Printers.IndexOf(DefaultPrinter);
    if idx >= 0 then
    begin
      Printer.PrinterIndex := idx;
      SelectedPrinterName := DefaultPrinter;
      Exit;
    end;
  end;

  // 4. Fallback: EnumPrinters (èe VCL še ne vidi defaulta)
  Needed := 0;
  Returned := 0;

  EnumPrinters(
    PRINTER_ENUM_LOCAL or PRINTER_ENUM_CONNECTIONS,
    nil,
    4,
    nil,
    0,
    Needed,
    Returned
  );

  if Needed = 0 then
    Exit;

  GetMem(Buf, Needed);
  try
    if EnumPrinters(
      PRINTER_ENUM_LOCAL or PRINTER_ENUM_CONNECTIONS,
      nil,
      4,
      Buf,
      Needed,
      Needed,
      Returned
    ) then
    begin
      PI4 := PPrinterInfo4(Buf);
      for i := 0 to Returned - 1 do
      begin
        if SameText(PI4^.pPrinterName, DefaultPrinter) then
        begin
          idx := Printer.Printers.IndexOf(PI4^.pPrinterName);
          if idx >= 0 then
          begin
            Printer.PrinterIndex := idx;
            SelectedPrinterName := PI4^.pPrinterName;
            Exit;
          end;
        end;
        Inc(PI4);
      end;
    end;
  finally
    FreeMem(Buf);
  end;

  // 5. Zadnja rezerva – pusti PrinterIndex kakršen je
  if Printer.PrinterIndex >= 0 then
    SelectedPrinterName := Printer.Printers[Printer.PrinterIndex];
end;

procedure TfrmRacunWS.EnsurePDFViewers;
begin
  if vwPDFViewer = nil then
  begin
    vwPDFViewer := TdxPDFViewer.Create(Self);
    vwPDFViewer.Parent := pnlPredogled;
    vwPDFViewer.Align := alClient;
    dxComponentPrinter1Link1.Component := vwPDFViewer;
  end;

  if vwPDFViewerTujRacun = nil then
  begin
    vwPDFViewerTujRacun := TdxPDFViewer.Create(Self);
    vwPDFViewerTujRacun.Parent := pnlPredogled;
    vwPDFViewerTujRacun.Align := alClient;
    vwPDFViewerTujRacun.Visible := False;
    dxComponentPrinter1Link2.Component := vwPDFViewerTujRacun;
  end;
end;

procedure TfrmRacunWS.DestroyPDFViewers;
begin
  if Assigned(dxComponentPrinter1Link1) then
    dxComponentPrinter1Link1.Component := nil;
  if Assigned(dxComponentPrinter1Link2) then
    dxComponentPrinter1Link2.Component := nil;

  FreeAndNil(vwPDFViewer);
  FreeAndNil(vwPDFViewerTujRacun);
end;

end.
