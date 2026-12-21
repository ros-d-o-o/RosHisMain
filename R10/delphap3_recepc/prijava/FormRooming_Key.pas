unit FormRooming_Key;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FormEmpty, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCheckBox,
  Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls, Vcl.ComCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxTextEdit, cxDBEdit, Vcl.Buttons,
  cxImage, dxScrollbarAnnotations, Vcl.Menus, Generics.Collections, Generics.Defaults, cxButtons;

type
  TRoomingData = class
    RezervacijaId: Integer;
    DolociloId: Integer;
    OpisId: Integer;
    ProstorId: Integer;
    RezervProstorAi: Integer;
  end;

//type
//  TProstor = class
//    ProstorId: Integer;
//    RezervProstorAi: Integer;
//  end;

type
  TfrmRooming_Key = class(TfrmEmpty)
    Panel1: TPanel;
    Panel4: TPanel;
    Label2: TLabel;
    cbObrat: TComboBox;
    cbVsiVezaniObrati: TCheckBox;
    lblVezaniObrati: TLabel;
    Label3: TLabel;
    EditDatumOd: TMaskEdit;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    Label1: TLabel;
    Panel2: TPanel;
    Label5: TLabel;
    cxCheckBox1: TcxCheckBox;
    Edit1: TEdit;
    dsRooming: TDataSource;
    sqlRooming: TFDQuery;
    sqlRoomingREZERVACIJA_ID: TFloatField;
    sqlRoomingDOLOCILO_ID: TFloatField;
    sqlRoomingOPIS: TStringField;
    sqlRoomingPROSTOR_ID: TFloatField;
    sqlRoomingTIP_PROSTOR_ID: TFloatField;
    sqlRoomingTIP_PROSTORA: TStringField;
    sqlRoomingDATUM_ZAC: TDateTimeField;
    sqlRoomingDATUM_KON: TDateTimeField;
    sqlRoomingNAZIV_OSEBA: TStringField;
    sqlRoomingGOST_ID: TFloatField;
    sqlRoomingPRIIMEK: TStringField;
    sqlRoomingIME: TStringField;
    sqlRoomingSPOL: TStringField;
    sqlRoomingDAT_ROJSTVA: TDateTimeField;
    sqlRoomingDRZAVA_ID: TFloatField;
    sqlRoomingOZNAKA: TStringField;
    sqlRoomingTIP_OS_DOK: TStringField;
    sqlRoomingDOKUMENT: TStringField;
    sqlRoomingID_OS_DOK: TStringField;
    sqlRoomingOBRAT_ID: TFloatField;
    sqlRoomingOBRAT: TStringField;
    sqlRoomingPARTNER_ID: TFloatField;
    sqlRoomingSKUPINA: TStringField;
    sqlRoomingKOLIKO_SOB: TFloatField;
    sqlRoomingSOB: TFloatField;
    sqlRoomingKOLIKO_OSEB: TFloatField;
    sqlRoomingOSEB: TFloatField;
    sqlRoomingST_OSEB_SOBE: TFloatField;
    sqlRoomingST_GOSTOV_SOBE: TFloatField;
    sqlRoomingFIKSIRANA: TFloatField;
    sqlRoomingREZERV_PROSTORI_AI: TFloatField;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1REZERVACIJA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1DOLOCILO_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OPIS: TcxGridDBColumn;
    cxGrid1DBTableView1PROSTOR_ID: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_PROSTOR_ID: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_PROSTORA: TcxGridDBColumn;
    cxGrid1DBTableView1DATUM_ZAC: TcxGridDBColumn;
    cxGrid1DBTableView1DATUM_KON: TcxGridDBColumn;
    cxGrid1DBTableView1NAZIV_OSEBA: TcxGridDBColumn;
    cxGrid1DBTableView1GOST_ID: TcxGridDBColumn;
    cxGrid1DBTableView1PRIIMEK: TcxGridDBColumn;
    cxGrid1DBTableView1IME: TcxGridDBColumn;
    cxGrid1DBTableView1SPOL: TcxGridDBColumn;
    cxGrid1DBTableView1DAT_ROJSTVA: TcxGridDBColumn;
    cxGrid1DBTableView1DRZAVA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OZNAKA: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_OS_DOK: TcxGridDBColumn;
    cxGrid1DBTableView1DOKUMENT: TcxGridDBColumn;
    cxGrid1DBTableView1ID_OS_DOK: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT: TcxGridDBColumn;
    cxGrid1DBTableView1PARTNER_ID: TcxGridDBColumn;
    cxGrid1DBTableView1SKUPINA: TcxGridDBColumn;
    cxGrid1DBTableView1KOLIKO_SOB: TcxGridDBColumn;
    cxGrid1DBTableView1SOB: TcxGridDBColumn;
    cxGrid1DBTableView1KOLIKO_OSEB: TcxGridDBColumn;
    cxGrid1DBTableView1OSEB: TcxGridDBColumn;
    cxGrid1DBTableView1ST_OSEB_SOBE: TcxGridDBColumn;
    cxGrid1DBTableView1ST_GOSTOV_SOBE: TcxGridDBColumn;
    cxGrid1DBTableView1FIKSIRANA: TcxGridDBColumn;
    cxGrid1DBTableView1REZERV_PROSTORI_AI: TcxGridDBColumn;
    cxDBTextEdit1: TcxDBTextEdit;
    sqlRooming_osn: TFDQuery;
    sqlRoomingKART_AI: TFloatField;
    sqlRoomingTIP_KART: TStringField;
    sqlRoomingPRIJAVA_ID: TFloatField;
    cxGrid1DBTableView1KART_AI: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_KART: TcxGridDBColumn;
    cxGrid1DBTableView1PRIJAVA_ID: TcxGridDBColumn;
    sqlRoomingKljuc: TIntegerField;
    cxGrid1DBTableView1Kljuc: TcxGridDBColumn;
    sqlRoomingStSob: TIntegerField;
    sqlRoomingStOseb: TIntegerField;
    cxGrid1DBTableView1StSob: TcxGridDBColumn;
    cxGrid1DBTableView1StOseb: TcxGridDBColumn;
    sqlRoomingST_KLUCEV_SOBE: TFloatField;
    Panel3: TPanel;
    sqlRoomingREZERV_GOSTI_AI: TFloatField;
    cxGrid1DBTableView1ST_KLUCEV_SOBE: TcxGridDBColumn;
    cxGrid1DBTableView1REZERV_GOSTI_AI: TcxGridDBColumn;
    pmZapisMenu: TPopupMenu;
    pmZapisMenuPovezi: TMenuItem;
    pmZapisMenuRazvezi: TMenuItem;
    pmZapisMenuPrikaziIzbranoRez: TMenuItem;
    pmZapisMenuPrikaziVseRez: TMenuItem;
    pmZapisMenuPrikaziDolocilo: TMenuItem;
    pmZapisMenuPripraviKljuc: TMenuItem;
    pmZapisMenuBrisiKljuc: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    pmZapisMenuPoveziMore: TMenuItem;
    sqlRoomingOPIS_ID: TFloatField;
    cxGrid1DBTableView1OPIS_ID: TcxGridDBColumn;
    sqlWork: TFDQuery;
    pmZapisMenuPrikaziRezervacijo: TMenuItem;
    N4: TMenuItem;
    pmZapisPrijaviGosta: TMenuItem;
    btnSpreminjanjeR: TButton;
    btnSpreminjanjeDolocila: TButton;
    btnKljuc: TButton;
    btnKljucBrisi: TButton;
    btPoveziSobo: TButton;
    btRazveziSobo: TButton;
    btPrijaviGosta: TButton;
    btPoveziSoboMore: TcxButton;
    pmPoveziNaSobo: TPopupMenu;
    procedure cbVsiVezaniObratiClick(Sender: TObject);
    procedure cxCheckBox1Click(Sender: TObject);
    procedure btnSpreminjanjeRClick(Sender: TObject);
    procedure btnSpreminjanjeDolocilaClick(Sender: TObject);
    procedure btnKljucClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure cxGrid1Enter(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure sqlRoomingCalcFields(DataSet: TDataSet);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure btnKljucBrisiClick(Sender: TObject);
    procedure pmZapisMenuPripraviKljucClick(Sender: TObject);
    procedure pmZapisMenuBrisiKljucClick(Sender: TObject);
    procedure pmZapisMenuPrikaziIzbranoRezClick(Sender: TObject);
    procedure pmZapisMenuPrikaziVseRezClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure pmZapisMenuPopup(Sender: TObject);
    procedure pmZapisMenuPrikaziRezervacijoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure pmZapisPrijaviGostaClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure cxGrid1DBTableView1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure pmZapisMenuRazveziClick(Sender: TObject);
    procedure btPoveziSoboClick(Sender: TObject);
    procedure pmZapisMenuPoveziClick(Sender: TObject);
    procedure cxGrid1DBTableView1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
    ObracunskiDanes,DatumOd,DatumDo : TDateTime;
    IzbraniObrat, CurrRez_id : Integer;
    TRoomingDataList:  TObjectList<TRoomingData>;
    //TProstorList:  TObjectList<TProstor>;

    procedure PostaviPregled;
    procedure PripraviKartPrij(Id:integer);
    procedure PripraviPopupMeniZaTrenutniZapis();
    function VrniSeznamProstorov(pRezervacijaId: Integer; var pRezervProstorAiList: TStringList):TStringList;
    procedure pmPoveziNaSoboNASLOVClick(Sender: TObject);
    procedure PoveziNaSobo(Sender: TObject);
  public
    { Public declarations }

    procedure ObdelajRooming_key;
  end;

var
  frmRooming_Key: TfrmRooming_Key;

implementation

{$R *.dfm}

uses RecpGlob, Global_params, UnitListeREC, Rezervacije, FormPripravaKartPrij,
  FormDodajPripravaKartPrij, Globals, StrFunc, DataKartPrij, DataSQL, FormStylesRcp, DialogPrijave;

procedure TfrmRooming_Key.cxCheckBox1Click(Sender: TObject);
var
  AColumn: TcxGridDBColumn;
begin
  AColumn := cxGrid1DBTableView1.DataController.GetItemByFieldName('REZERVACIJA_ID') as TcxGridDBColumn;

  if cxCheckBox1.Checked then begin
    CurrRez_id := sqlRoomingREZERVACIJA_ID.AsInteger;

    cxGrid1DBTableView1.DataController.Filter.Root.AddItem(AColumn, foEqual, CurrRez_id, IntToStr(CurrRez_id));
    cxGrid1DBTableView1.DataController.Filter.Active := True;
  end
  else begin
    cxGrid1DBTableView1.DataController.Filter.Root.Clear;
    cxGrid1DBTableView1.DataController.Filter.Active := false;
  end;

end;

procedure TfrmRooming_Key.cxGrid1DBTableView1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
  inherited;

  if ((AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('OPIS_ID').Index] = Null) or
     (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('OPIS_ID').Index] = 10)) and
     (AViewInfo.GridRecord.Selected = False)
    then ACanvas.Font.Color := clGray;

end;

procedure TfrmRooming_Key.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
//  btnKljucClick(Self);
end;

procedure TfrmRooming_Key.cxGrid1DBTableView1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  PripraviPopupMeniZaTrenutniZapis;
end;

procedure TfrmRooming_Key.cxGrid1Enter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmRooming_Key.EditDatumDoExit(Sender: TObject);
begin
  DatumDo := Int(StrToDate(EditDatumDo.Text));
end;

procedure TfrmRooming_Key.EditDatumOdExit(Sender: TObject);
begin
  DatumOd := Int(StrToDate(EditDatumOd.Text));
end;

procedure TfrmRooming_Key.FormCreate(Sender: TObject);
begin
  inherited;

//  if Assigned(TRoomingDataList)
//      then TRoomingDataList.Clear
//      else
  TRoomingDataList := TObjectList<TRoomingData>.Create(false);
//  TProstorList := TObjectList<TProstor>.Create(false);
end;

procedure TfrmRooming_Key.FormResize(Sender: TObject);
begin
  inherited;
  btnCancel.Left := Self.Width - btnCancel.Width - 20;
end;

procedure TfrmRooming_Key.FormShow(Sender: TObject);
begin
  inherited;
  btnCancel.Visible := True;
  btnCancel.Left := Self.Width - btnCancel.Width - 20;

  PripraviPopupMeniZaTrenutniZapis;
end;

procedure TfrmRooming_Key.ObdelajRooming_key;
begin
  with cbObrat do begin
    Items.Assign(RecpGlob.SeznamObratov);
    cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    IzbraniObrat := TekociObrat;
  end;


  cbObrat.Enabled := VecObratov_prm;
  if not cbObrat.Enabled then
    cbObrat.Style := csSimple;


  cbVsiVezaniObrati.Visible := VezaniObrati_prm;
  lblVezaniObrati.Visible := VezaniObrati_prm;
  cbVsiVezaniObratiClick(Self);


  DatumOd := Date;
  DatumDo := Date;
  EditDatumOd.Text := DateToStr(DatumOd);
  EditDatumDo.Text := DateToStr(DatumDo);
  //ActiveControl := EditDatumOd;

  CurrRez_id := 0;

  cxCheckBox1.Checked := false;

  PostaviPregled;

  ShowModal;
end;

procedure TfrmRooming_Key.pmZapisMenuBrisiKljucClick(Sender: TObject);
begin
  inherited;
  btnKljucBrisi.Click;
end;

procedure TfrmRooming_Key.pmZapisMenuPopup(Sender: TObject);
begin
  inherited;
  PripraviPopupMeniZaTrenutniZapis;
  if cxGrid1DBTableView1.Controller.SelectedRecordCount <= 0 then Exit;
end;

procedure TfrmRooming_Key.pmZapisMenuPoveziClick(Sender: TObject);
begin
  if cxGrid1DBTableView1.Controller.SelectedRecordCount <= 0 then Exit;
  PoveziNaSobo(Sender);
  sqlRooming.Refresh;
end;

procedure TfrmRooming_Key.pmZapisMenuPrikaziIzbranoRezClick(Sender: TObject);
begin
  inherited;
  cxCheckBox1.Checked := True;
end;

procedure TfrmRooming_Key.pmZapisMenuPrikaziRezervacijoClick(Sender: TObject);
begin
  inherited;
  btnSpreminjanjeR.Click;
end;

procedure TfrmRooming_Key.pmZapisMenuPrikaziVseRezClick(Sender: TObject);
begin
  inherited;
  cxCheckBox1.Checked := False;
end;

procedure TfrmRooming_Key.pmZapisMenuPripraviKljucClick(Sender: TObject);
begin
  inherited;
  btnKljuc.Click;
end;

procedure TfrmRooming_Key.pmZapisMenuRazveziClick(Sender: TObject);
var
  recId, rezerv_gosti_ai  : Integer;
  kart_ai: Variant;
  odg: Boolean;
begin
  if cxGrid1DBTableView1.Controller.SelectedRecordCount <= 0 then Exit;

  recid := cxGrid1DBTableView1.Controller.SelectedRecords[0].RecordIndex;
  rezerv_gosti_ai := StrToInt(cxGrid1DBTableView1.DataController.Values[recid, cxGrid1DBTableView1REZERV_GOSTI_AI.Index]);
  kart_ai := cxGrid1DBTableView1.DataController.Values[recid, cxGrid1DBTableView1KART_AI.Index];

  odg := False;
  if (kart_ai <> Null) and (StrToInt(kart_ai) > 0) then
  begin
    odg := (MessageDlg('Gost ima že pripravljen kljuè za to sobo! Èe ga boste razvezali s to sobo se bo pobrisal tudi kljuè.' + sLineBreak +
                          'Ali ste preprièani, da želite nadaljevati?',mtConfirmation, mbYesNo, 0) = mrYes);
    if not odg then Exit;
  end;
  dmSQL.Exec('update REZERV_GOSTI set REZERV_PROSTORI_AI = NULL' +
                     ' where REZERV_GOSTI_AI = '+IntToStr(rezerv_gosti_ai), 'dbRecepc');

  if odg then btnKljucBrisi.Click;

  sqlRooming.Refresh;
end;

procedure TfrmRooming_Key.pmZapisPrijaviGostaClick(Sender: TObject);
var
  spol: string;
begin
  inherited;

  // Prijavo tukaj dovolimo samo èe je gost razporejen v sobo na rezervaciji
  if sqlRoomingPROSTOR_ID.AsInteger = 0
    then IzbranaSoba := -10000
    else IzbranaSoba := sqlRoomingPROSTOR_ID.AsInteger;
  IzbraniNazivGosta := '';

  IzbranaRez     := sqlRoomingREZERVACIJA_ID.AsInteger; // sqlRezerv_doloc['REZERVACIJA_ID'];
  IzbranaRez_dol := sqlRoomingDOLOCILO_ID.AsInteger; // sqlRezerv_doloc['DOLOCILO_ID'];
  IzbranKart_ai := sqlRoomingREZERV_PROSTORI_AI.AsInteger;
  IzbranGost_id := sqlRoomingGOST_ID.AsInteger;
//  if (sqlRezerv_dolocPARTNER_ID.asinteger=0) OR
//     ((sqlRezerv_dolocPARTNER_ID.asinteger<>0) AND
//      (sqlRezerv_dolocNAZIV_OSEBA.AsString<>sqlRezerv_dolocIMESKUPINE.AsString)) then
//    IzbraniNazivGosta := sqlRezerv_dolocNAZIV_OSEBA.AsString;

  dlgPrijave.NovaPrijava:=True;

  if DanasnjiObracunOK(TekociObrat) then
  begin
    if sqlRoomingSPOL.AsString = 'F' // Miran vrne F kot Female
        then spol := 'Z'
        else spol := sqlRoomingSPOL.AsString;

    DlgPrijave.PosredujWebCheckInPodatke(sqlRoomingREZERV_GOSTI_AI.AsInteger,
                                         sqlRoomingKART_AI.AsInteger,
                                         sqlRoomingIME.AsString,
                                         sqlRoomingPRIIMEK.AsString,
                                         spol,
                                         sqlRoomingTIP_OS_DOK.AsString,
                                         sqlRoomingID_OS_DOK.AsString,
                                         sqlRoomingDRZAVA_ID.AsInteger,
                                         sqlRoomingDAT_ROJSTVA.AsDateTime);

    if DlgPrijave.dodajanje then sqlRooming.Refresh;
  end;
end;

procedure TfrmRooming_Key.PripraviKartPrij(Id:integer);
var
  Stavek : string;
begin
  with dmKartPrij do begin
    Stavek := 'select * from KARTPRIJ '+
              ' where KART_AI = '+IntToStr(Id);
    sqlPripravaKP.Close;
    sqlPripravaKP.SQL.Text := Stavek;
    sqlPripravaKP.Open;
  end;
end;


procedure TfrmRooming_Key.PostaviPregled;
var
  Stavek : string;
  rd: TRoomingData;
begin
  cxGrid1DBTableView1.OnFocusedRecordChanged := nil;

  sqlRooming.Close;
  Stavek := sqlRooming_osn.SQL.Text;
  Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);
  sqlRooming.SQL.Text := Stavek;

  sqlRooming.paramByName('Obrat').AsInteger := IzbraniObrat;
  sqlRooming.paramByName('DatumOd').AsDateTime := DatumOd;
  sqlRooming.paramByName('DatumDo').AsDateTime := DatumDo;
  sqlRooming.Open;

  // Napolnimo lokalno potrebne podatke
  TRoomingDataList.Clear;
  sqlRooming.DisableControls;
  sqlRooming.First;
  while not sqlRooming.Eof do
  begin
    rd := TRoomingData.Create;
    rd.RezervacijaId := sqlRooming.FieldByName('REZERVACIJA_ID').AsInteger;
    rd.Dolociloid := sqlRooming.FieldByName('DOLOCILO_ID').AsInteger;
    rd.OpisId :=  sqlRooming.FieldByName('OPIS_ID').AsInteger;
    rd.ProstorId :=  sqlRooming.FieldByName('PROSTOR_ID').AsInteger;
    rd.RezervProstorAi :=  sqlRooming.FieldByName('REZERV_PROSTORI_AI').AsInteger;
    TRoomingDataList.Add(rd);
    sqlRooming.Next;
  end;
  sqlRooming.EnableControls;
  cxGrid1DBTableView1.OnFocusedRecordChanged := cxGrid1DBTableView1FocusedRecordChanged;
  sqlRooming.First;

  PripraviKartPrij(-1);

//  with dmKartPrij do begin
//    Stavek := 'select * from KARTPRIJ '+
//              ' where KART_AI = -1';
//    sqlPripravaKP.Close;
//    sqlPripravaKP.SQL.Text := Stavek;
//    sqlPripravaKP.Open;
//  end;

end;

procedure TfrmRooming_Key.sqlRoomingCalcFields(DataSet: TDataSet);
begin
  if sqlRoomingTIP_KART.AsString<>'' then
    sqlRoomingKLJUC.AsInteger := 1
  else
    sqlRoomingKLJUC.AsInteger := 0;

  if sqlRoomingKOLIKO_SOB.AsInteger <> sqlRoomingSOB.AsInteger then
    sqlRoomingStSob.AsInteger := sqlRoomingKOLIKO_SOB.AsInteger;

  if (sqlRoomingST_OSEB_SOBE.AsInteger > 1) AND
     (sqlRoomingST_OSEB_SOBE.AsInteger <> sqlRoomingST_GOSTOV_SOBE.AsInteger) AND
     (sqlRoomingST_OSEB_SOBE.AsInteger <> sqlRoomingST_KLUCEV_SOBE.AsInteger) then
    sqlRoomingStOseb.AsInteger := sqlRoomingST_OSEB_SOBE.AsInteger;

//    sqlRoomingST_OSEB_SOBE.AsInteger
//    sqlRoomingST_GOSTOV_SOBE.AsInteger


end;

procedure TfrmRooming_Key.btnKljucBrisiClick(Sender: TObject);
var
  ai: Integer;
begin
  ai := sqlRoomingKART_AI.AsInteger;

  if (ai <> 0) then
  begin
//    PripraviKartPrij(sqlRoomingKART_AI.AsInteger);
//    dmKartPrij.sqlPripravaKP.Delete;
    //dmKartPrij.sqlPripravaKP.Post;
    dmSQL.Exec('DELETE KARTPRIJ WHERE KART_AI = ' + IntToStr(ai), 'dbRecepc');

    if sqlRoomingREZERV_GOSTI_AI.AsInteger <> 0 then begin
      dmSQL.Exec('update REZERV_GOSTI set KART_AI = NULL' + //IntToStr(K_ai)+
                 ' where REZERV_GOSTI_AI = '+IntToStr(sqlRoomingREZERV_GOSTI_AI.AsInteger), 'dbRecepc');
    end;

    sqlRooming.Refresh;

  end;
end;

procedure TfrmRooming_Key.btnKljucClick(Sender: TObject);

  procedure ObdelajZapis;
  var
    R_id,D_id,P_ai,G_ai,K_ai : LongInt;
  begin
    with dmKartPrij do begin
      R_id := sqlRoomingREZERVACIJA_ID.AsInteger;
      D_id := sqlRoomingDOLOCILO_ID.AsInteger;
      P_ai := sqlRoomingREZERV_PROSTORI_AI.AsInteger;
      G_ai := sqlRoomingREZERV_GOSTI_AI.AsInteger;
      K_ai := sqlPripravaKPKART_AI.AsInteger;

      if frmDodajPripravo.ShowModal = mrOK then begin


        {if (dmKartPrij.sqlPripravaKP.State = dsInsert) AND
           (frmDodajPripravo.StevSobe_old <> dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger) then
          SpremeniFizicnoSoboRezervacije;}

        sqlPripravaKP.Post;

        if sqlRoomingREZERV_GOSTI_AI.AsInteger <> 0 then begin
          dmSQL.Exec('update REZERV_GOSTI set KART_AI='+IntToStr(K_ai)+
                     ' where REZERV_GOSTI_AI = '+IntToStr(sqlRoomingREZERV_GOSTI_AI.AsInteger), 'dbRecepc');
        end;


//        PostaviPregled;
//        sqlPripravaKP.Locate('KART_AI',K_ai,[]);
      end
      else
        sqlPripravaKP.Cancel;
    end;
  end;

  procedure DirektniKljuc;
  var
    StSob,AliSoba : integer;
    ok : boolean;
  begin
    ok := false;
    if (sqlRoomingKART_AI.AsInteger<>0) and ((sqlRoomingTIP_KART.AsString = 'P') or
                                             (sqlRoomingTIP_KART.AsString = 'R')) then begin
      PripraviKartPrij(sqlRoomingKART_AI.AsInteger);
      dmKartPrij.sqlPripravaKP.Edit;
      ok := dmKartPrij.sqlPripravaKP.State = dsEdit;
    end;

    if ok then begin
      frmDodajPripravo.Operacija := 1;
      ObdelajZapis;
    end
    else begin

      dmKartPrij.sqlPripravaKP.Insert;
      if sqlRoomingREZERVACIJA_ID.AsInteger <> 0 then begin
        dmKartPrij.sqlPripravaKPREZERVACIJA_ID.AsInteger := sqlRoomingREZERVACIJA_ID.AsInteger;
        dmKartPrij.sqlPripravaKPDOLOCILO_ID.AsInteger := sqlRoomingDOLOCILO_ID.AsInteger;
      end;

      if sqlRoomingPARTNER_ID.AsInteger <> 0 then
        dmKartPrij.sqlPripravaKPPLACNIK_ID.AsInteger := sqlRoomingPARTNER_ID.AsInteger;

      if sqlRoomingREZERV_GOSTI_AI.AsInteger <> 0 then
        dmKartPrij.sqlPripravaKPIMEGOSTA.AsString := sqlRoomingPRIIMEK.AsString + ' ' + sqlRoomingIME.AsString
      else if sqlRoomingNAZIV_OSEBA.AsString <> '' then
        dmKartPrij.sqlPripravaKPIMEGOSTA.AsString := sqlRoomingNAZIV_OSEBA.AsString;


      if sqlRoomingPROSTOR_ID.AsInteger <> 0 then begin
        dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger := sqlRoomingPROSTOR_ID.AsInteger;
        frmDodajPripravo.StevSobe_old := dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger;
      end
      else if  sqlRoomingREZERVACIJA_ID.AsInteger <> 0 then begin
        StSob := SteviloRezerviranihSob( sqlRoomingREZERVACIJA_ID.AsInteger,sqlRoomingDOLOCILO_ID.AsInteger);

        if StSob = 1 then begin
          dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger := KateraSobaRezervirana(sqlRoomingREZERVACIJA_ID.AsInteger,
                                                                                sqlRoomingDOLOCILO_ID.AsInteger,
                                                                                AliSoba,IzbraniNazivGosta);
          frmDodajPripravo.StevSobe_old := dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger;
          dmKartPrij.sqlPripravaKPIMEGOSTA.AsString := IzbraniNazivGosta;
        end
        else if StSob > 1 then begin
          repeat
            dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger := IzbiraRezerviraneSobe(sqlRoomingREZERVACIJA_ID.AsInteger,
                                                                                  sqlRoomingDOLOCILO_ID.AsInteger,
                                                                                  AliSoba,IzbraniNazivGosta);
          until dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger>-999999;
          frmDodajPripravo.StevSobe_old := dmKartPrij.sqlPripravaKPPROSTOR_ID.AsInteger;
          dmKartPrij.sqlPripravaKPIMEGOSTA.AsString := IzbraniNazivGosta;
        end;
      end;

      if sqlRoomingDATUM_ZAC.AsDateTime <> 0 then begin
        dmKartPrij.sqlPripravaKPDAT_PRI.AsDateTime := sqlRoomingDATUM_ZAC.AsDateTime;
        dmKartPrij.sqlPripravaKPDAT_ODH.AsDateTime := sqlRoomingDATUM_KON.AsDateTime;
      end;

      frmDodajPripravo.Operacija := 0;
      ObdelajZapis;
    end;
  end;

begin


  try
    if frmPripravaKartPrij = nil then begin
       frmPripravaKartPrij:=TfrmPripravaKartPrij.create(self);
       Prevedi_formo(11, frmPripravaKartPrij);
    end;
    if frmDodajPripravo = nil then begin
       frmDodajPripravo:=TfrmDodajPripravo.create(self);
       Prevedi_formo(11, frmDodajPripravo);
    end;


    if True then
      DirektniKljuc;

//       RG.REZERV_GOSTI_AI,
//       coalesce(RG.KART_AI, KP.KART_AI) KART_AI




//    frmPripravaKartPrij.ObdelajPredpripravoPrijave(sqlRoomingNAZIV_OSEBA.AsString,
//                                                   sqlRoomingREZERVACIJA_ID.AsInteger,
//                                                   sqlRoomingDOLOCILO_ID.AsInteger,
//                                                   sqlRoomingPARTNER_ID.AsInteger,
//                                                   sqlRoomingTIP_PROSTOR_ID.AsInteger,
//                                                   sqlRoomingPROSTOR_ID.AsInteger,
//                                                   sqlRoomingDATUM_ZAC.AsDateTime,
//                                                   sqlRoomingDATUM_KON.AsDateTime);

    IzbranaRez     := sqlRoomingREZERVACIJA_ID.AsInteger;
    IzbranaRez_dol := sqlRoomingDOLOCILO_ID.AsInteger;

    sqlRooming.Refresh;

//    sqlRezerv_doloc.Close;
//    sqlRezerv_doloc.Open;
//    sqlRezerv_doloc.Locate('REZERVACIJA_ID;DOLOCILO_ID',vararrayof([IzbranaRez,IzbranaRez_dol]),[]);
  finally
    frmPripravaKartPrij.Free;
    frmPripravaKartPrij:=Nil;
    frmDodajPripravo.Free;
    frmDodajPripravo:=Nil;
  end;
end;

procedure TfrmRooming_Key.btnSpreminjanjeDolocilaClick(Sender: TObject);
begin
  JeIzPlahte := false;
  Rezervacije.VsebinaRez_Dolocila(sqlRoomingREZERVACIJA_ID.AsInteger,sqlRoomingDOLOCILO_ID.AsInteger);
  sqlRooming.Refresh;
end;

procedure TfrmRooming_Key.btnSpreminjanjeRClick(Sender: TObject);
begin
  JeIzPlahte := false;
  Rezervacije.VsebinaRezervacije(sqlRoomingREZERVACIJA_ID.AsInteger);
  sqlRooming.Refresh;
end;

procedure TfrmRooming_Key.btPoveziSoboClick(Sender: TObject);
begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRecordCount <= 0 then Exit;

////  prostorMeni := (Sender as TMenuItem).Name;
////  if not prostorMeni.StartsWith('PROSTOR') then Exit;
////  prostor_id := StrToInt(prostorMeni.Substring(7));
//
//  recid := cxGrid1DBTableView1.Controller.SelectedRecords[0].RecordIndex;
//
//  rezerv_prostor_ai := (Sender as TMenuItem).Tag;
//  rezerv_gosti_ai := StrToInt(cxGrid1DBTableView1.DataController.Values[recid, cxGrid1DBTableView1REZERV_GOSTI_AI.Index]);
//
//  dmSQL.Exec('update REZERV_GOSTI set REZERV_PROSTORI_AI='+IntToStr(rezerv_prostor_ai)+
//                     ' where REZERV_GOSTI_AI = '+IntToStr(rezerv_gosti_ai), 'dbRecepc');
  PoveziNaSobo(Sender);

  sqlRooming.Refresh;
end;

procedure TfrmRooming_Key.cbObratChange(Sender: TObject);
begin
  try
    IzbraniObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    cbVsiVezaniObratiClick(Self);
  except
  end;
end;

procedure TfrmRooming_Key.cbVsiVezaniObratiClick(Sender: TObject);
begin
  if cbVsiVezaniObrati.Checked then
    lblVezaniObrati.Caption := SeznamVezanihObratov(IzbraniObrat)
  else
    lblVezaniObrati.Caption := '';
  PostaviPregled;
end;

procedure TfrmRooming_Key.PripraviPopupMeniZaTrenutniZapis();
var
  prostoriList, rezervProstorAiList: TStringList;
  mi: TMenuItem;
  i: Integer;
begin

  pmZapisMenuPrikaziIzbranoRez.Visible := (cxGrid1DBTableView1.Controller.SelectedRecordCount > 0);
  pmZapisMenuPrikaziIzbranoRez.Enabled := not cxCheckBox1.Checked and (cxGrid1DBTableView1.Controller.SelectedRecordCount > 0);
  pmZapisMenuPrikaziVseRez.Visible := (cxGrid1DBTableView1.Controller.SelectedRecordCount > 0);
  pmZapisMenuPrikaziVseRez.Enabled := cxCheckBox1.Checked and (cxGrid1DBTableView1.Controller.SelectedRecordCount > 0);
  N1.Visible := (cxGrid1DBTableView1.Controller.SelectedRecordCount > 0);

  pmZapisMenuPrikaziRezervacijo.Visible  := sqlRoomingREZERVACIJA_ID.AsInteger > 0;
  pmZapisMenuPrikaziDolocilo.Visible := sqlRoomingREZERVACIJA_ID.AsInteger > 0;
  N2.Visible := sqlRoomingREZERVACIJA_ID.AsInteger > 0;

  if sqlRoomingOPIS_ID.AsInteger in [1, 2] then  // Doloèilo brez sob ali pa soba ni vpisana (ima vpisano število sob niso pa dodane)
  begin
//    pmZapisMenuPrikaziRezervacijo.Visible  := True;
//    pmZapisMenuPrikaziDolocilo.Visible := True;
//    N2.Visible := True;
    pmZapisMenuPovezi.Visible := False;
    pmZapisMenuPoveziMore.Visible := False;
    pmZapisMenuRazvezi.Visible := False;
    N3.Visible := False;
    pmZapisMenuPripraviKljuc.Visible := False;
    pmZapisMenuBrisiKljuc.Visible := False;
    N4.Visible := False;
    pmZapisPrijaviGosta.Visible := False;

  end else if sqlRoomingOPIS_ID.AsInteger in [3] then // Gost ni povezan s sobo
  begin
    rezervProstorAiList := TStringList.Create;
    prostoriList := VrniSeznamProstorov(sqlRoomingREZERVACIJA_ID.AsInteger, rezervProstorAiList);

//    pmZapisMenuPrikaziRezervacijo.Visible  := True;
//    pmZapisMenuPrikaziDolocilo.Visible := True;
//    N2.Visible := True;
    if prostoriList.Count = 0 then
    begin
      pmZapisMenuPovezi.Visible := False;
      pmZapisMenuPoveziMore.Visible := False;
      pmZapisMenuPoveziMore.Clear;
      pmZapisMenuRazvezi.Visible := False;
    end
    else if prostoriList.Count = 1 then
    begin
      pmZapisMenuPovezi.Visible := True;
      pmZapisMenuPovezi.Caption := 'Poveži s sobo ' + prostoriList[0];
      pmZapisMenuPovezi.Tag := StrToInt(rezervProstorAiList[0]);
      pmZapisMenuPovezi.OnClick := PoveziNaSobo;
      pmZapisMenuPoveziMore.Visible := False;
      pmZapisMenuPoveziMore.Clear;
      pmZapisMenuRazvezi.Visible := False;
    end
    else if prostoriList.Count > 1 then
    begin
      pmZapisMenuPovezi.Visible := False;
      pmZapisMenuPovezi.Caption := 'Poveži s sobo';
      pmZapisMenuPoveziMore.Visible := True;
      pmZapisMenuPoveziMore.Clear;
      for i := 0 to prostoriList.Count - 1 do
      begin
        mi := TMenuItem.Create(pmZapisMenuPoveziMore);
        mi.Caption := prostoriList[i];
        mi.Name := 'PROSTOR' + prostoriList[i];
        mi.GroupIndex := 1;
        //mi.Tag := Integer(prostoriList[i]);
        mi.Tag := StrToInt(rezervProstorAiList[i]);
        mi.OnClick := PoveziNaSobo; // pmPoveziNaSoboNASLOVClick;
        pmZapisMenuPoveziMore.Add(mi)

      end;
      pmZapisMenuRazvezi.Visible := False;
      btPoveziSobo.Caption := 'Poveži s sobo';
      btPoveziSobo.Tag := 0;
    end;
    N3.Visible := True;

//    if sqlRoomingKLJUC.AsInteger > 0 then
//    begin
//      pmZapisMenuPripraviKljuc.Visible := True;
//      pmZapisMenuPripraviKljuc.Enabled := False;
//      pmZapisMenuBrisiKljuc.Visible := True;
//      pmZapisMenuBrisiKljuc.Enabled := True;
//    end else
//    begin
//      pmZapisMenuPripraviKljuc.Visible := True;
//      pmZapisMenuPripraviKljuc.Enabled := True;
//      pmZapisMenuBrisiKljuc.Visible := True;
//      pmZapisMenuBrisiKljuc.Enabled := False;
//    end;
    // Èe gost ni povezan v sobo ne dovolim kreirat kljuèa, ker nimam doloèila
    pmZapisMenuPripraviKljuc.Visible := True;
    pmZapisMenuPripraviKljuc.Enabled := False;
    pmZapisMenuBrisiKljuc.Visible := True;
    pmZapisMenuBrisiKljuc.Enabled := False;
    N4.Visible := False;
    pmZapisPrijaviGosta.Visible := False;
  end
  else if sqlRoomingOPIS_ID.AsInteger in [4] then  // Prosti vpis kartice
  begin
//    pmZapisMenuPrikaziRezervacijo.Visible  := True;
//    pmZapisMenuPrikaziDolocilo.Visible := True;
//    N2.Visible := True;
    pmZapisMenuPovezi.Visible := False;
    pmZapisMenuPoveziMore.Visible := False;
    pmZapisMenuRazvezi.Visible := True;
    N3.Visible := False;
    if sqlRoomingKLJUC.AsInteger > 0 then
    begin
      pmZapisMenuPripraviKljuc.Visible := True;
      pmZapisMenuPripraviKljuc.Enabled := False;
      pmZapisMenuBrisiKljuc.Visible := True;
      pmZapisMenuBrisiKljuc.Enabled := True;
    end else
    begin
      pmZapisMenuPripraviKljuc.Visible := True;
      pmZapisMenuPripraviKljuc.Enabled := True;
      pmZapisMenuBrisiKljuc.Visible := True;
      pmZapisMenuBrisiKljuc.Enabled := False;
    end;
    N4.Visible := True;
    pmZapisPrijaviGosta.Visible := True;
  end
  else if sqlRoomingOPIS_ID.AsInteger in [5] then  // Gostje so že povezani s sobo
  begin
//    pmZapisMenuPrikaziRezervacijo.Visible  := True;
//    pmZapisMenuPrikaziDolocilo.Visible := True;
//    N2.Visible := True;
    pmZapisMenuPovezi.Visible := False;
    pmZapisMenuPoveziMore.Visible := False;
    pmZapisMenuRazvezi.Visible := True;
    N3.Visible := False;
    if sqlRoomingKLJUC.AsInteger > 0 then
    begin
      pmZapisMenuPripraviKljuc.Visible := True;
      pmZapisMenuPripraviKljuc.Enabled := False;
      pmZapisMenuBrisiKljuc.Visible := True;
      pmZapisMenuBrisiKljuc.Enabled := True;
    end else
    begin
      pmZapisMenuPripraviKljuc.Visible := True;
      pmZapisMenuPripraviKljuc.Enabled := True;
      pmZapisMenuBrisiKljuc.Visible := True;
      pmZapisMenuBrisiKljuc.Enabled := False;
    end;
    N4.Visible := True;
    pmZapisPrijaviGosta.Visible := True;
  end
  else if sqlRoomingOPIS_ID.AsInteger in [6] then  // Imamo vnešeno sobo a nimamo gostov
  begin
//    pmZapisMenuPrikaziRezervacijo.Visible  := True;
//    pmZapisMenuPrikaziDolocilo.Visible := True;
//    N2.Visible := True;
    pmZapisMenuPovezi.Visible := False;
    pmZapisMenuPoveziMore.Visible := False;
    pmZapisMenuRazvezi.Visible := False;
    N3.Visible := False;
    pmZapisMenuPripraviKljuc.Visible := False;
    pmZapisMenuPripraviKljuc.Enabled := True;
    pmZapisMenuBrisiKljuc.Visible := False;
    pmZapisMenuBrisiKljuc.Enabled := True;
    N4.Visible := False;
    pmZapisPrijaviGosta.Visible := False;
  end
  else if sqlRoomingOPIS_ID.AsInteger in [10] then  // Gost je že prijavljen
  begin
//    pmZapisMenuPrikaziRezervacijo.Visible  := True;
//    pmZapisMenuPrikaziDolocilo.Visible := True;
//    N2.Visible := True;
    pmZapisMenuPovezi.Visible := False;
    pmZapisMenuPoveziMore.Visible := False;
    pmZapisMenuRazvezi.Visible := False;
    N3.Visible := False;
    pmZapisMenuPripraviKljuc.Visible := False;
    pmZapisMenuPripraviKljuc.Enabled := False;
    pmZapisMenuBrisiKljuc.Visible := False;
    pmZapisMenuBrisiKljuc.Enabled := False;
    N4.Visible := False;
    pmZapisPrijaviGosta.Visible := False;
  end else
  begin
    // Verjetno nimamo zapisa zato je vse disabled
//    pmZapisMenuPrikaziRezervacijo.Visible  := False;
//    pmZapisMenuPrikaziDolocilo.Visible := False;
//    N2.Visible := False;
    pmZapisMenuPovezi.Visible := False;
    pmZapisMenuPoveziMore.Visible := False;
    pmZapisMenuPoveziMore.Clear;
    pmZapisMenuRazvezi.Visible := False;
    N3.Visible := False;
    pmZapisMenuPripraviKljuc.Visible := False;
    pmZapisMenuBrisiKljuc.Visible := False;
    N4.Visible := False;
    pmZapisPrijaviGosta.Visible := False;
  end;

  btnSpreminjanjeR.Enabled := pmZapisMenuPrikaziRezervacijo.Visible;
  btnSpreminjanjeDolocila.Enabled := pmZapisMenuPrikaziDolocilo.Visible;
  btPoveziSobo.Visible := pmZapisMenuPovezi.Visible;
  btPoveziSoboMore.Visible := pmZapisMenuPoveziMore.Visible;
  if btPoveziSoboMore.Visible then
  begin
    //for i := 0 to pmPoveziNaSobo.Items.Count - 1 do
    while pmPoveziNaSobo.Items.Count > 0 do
    begin
      mi := pmPoveziNaSobo.Items[0];
      mi.Free;
    end;

    if Assigned(prostoriList) and Assigned(rezervProstorAiList) then
    begin
      for i := 0 to prostoriList.Count - 1 do
      begin
        mi := TMenuItem.Create(pmPoveziNaSobo);
        mi.Caption := prostoriList[i];
        mi.Name := 'PROSTOR' + prostoriList[i];
        mi.GroupIndex := 1;
        mi.Tag := StrToInt(rezervProstorAiList[i]);
        mi.OnClick := PoveziNaSobo; // pmPoveziNaSoboNASLOVClick;
        pmPoveziNaSobo.Items.Add(mi);

      end;
    end;
    pmZapisMenuRazvezi.Visible := False;
  end;

  btPoveziSobo.Caption := 'Poveži s sobo';
  btPoveziSobo.Tag := 0;
  if btPoveziSobo.Visible then
  begin
    btPoveziSobo.Caption := 'Poveži s sobo ' + prostoriList[0];
    btPoveziSobo.Tag := StrToInt(rezervProstorAiList[0]);
  end;
  btRazveziSobo.Enabled := pmZapisMenuRazvezi.Visible;
  btPrijaviGosta.Enabled := pmZapisPrijaviGosta.Visible;

  btnKljuc.Enabled := pmZapisMenuPripraviKljuc.Visible and pmZapisMenuPripraviKljuc.Enabled;
  btnKljucBrisi.Enabled := pmZapisMenuBrisiKljuc.Visible and pmZapisMenuBrisiKljuc.Enabled;
end;

function TfrmRooming_Key.VrniSeznamProstorov(pRezervacijaId: Integer; var pRezervProstorAiList: TStringList):TStringList;
var
  i, j:Integer;
  prostoriList, rezervProstorAiList: TStringList;
  fnd: Boolean;
begin
  prostoriList := TStringList.Create;
  rezervProstorAiList := TStringList.Create;

  for i := 0 to TRoomingDataList.Count - 1 do
  begin
    if (TRoomingDataList[i].RezervacijaId = pRezervacijaId) and (TRoomingDataList[i].ProstorId > 0) then
    begin
      fnd := False;
      for j := 0 to prostoriList.Count - 1 do
      begin
        if prostoriList[j] = IntToStr(TRoomingDataList[i].ProstorId) then
        begin
          fnd := True;
          break;
        end;
      end;
      if fnd = False then
      begin
       prostoriList.Add(IntToStr(TRoomingDataList[i].ProstorId));
       rezervProstorAiList.Add(IntToStr(TRoomingDataList[i].RezervProstorAi));
      end;
    end;
  end;
  pRezervProstorAiList := rezervProstorAiList;
  Result := prostoriList;
end;

procedure TfrmRooming_Key.pmPoveziNaSoboNASLOVClick(Sender: TObject);
//var
//  recId, rezerv_gosti_ai, rezerv_prostor_ai: Integer;
//  prostorMeni: string;
begin
  if cxGrid1DBTableView1.Controller.SelectedRecordCount <= 0 then Exit;

////  prostorMeni := (Sender as TMenuItem).Name;
////  if not prostorMeni.StartsWith('PROSTOR') then Exit;
////  prostor_id := StrToInt(prostorMeni.Substring(7));
//
//  recid := cxGrid1DBTableView1.Controller.SelectedRecords[0].RecordIndex;
//
//  rezerv_prostor_ai := (Sender as TMenuItem).Tag;
//  rezerv_gosti_ai := StrToInt(cxGrid1DBTableView1.DataController.Values[recid, cxGrid1DBTableView1REZERV_GOSTI_AI.Index]);
//
//  dmSQL.Exec('update REZERV_GOSTI set REZERV_PROSTORI_AI='+IntToStr(rezerv_prostor_ai)+
//                     ' where REZERV_GOSTI_AI = '+IntToStr(rezerv_gosti_ai), 'dbRecepc');
  PoveziNaSobo(Sender);

  sqlRooming.Refresh;

end;

procedure TfrmRooming_Key.PoveziNaSobo(Sender: TObject);
var
  recId, rezerv_gosti_ai, rezerv_prostor_ai: Integer;
  prostorMeni: string;
begin
  if cxGrid1DBTableView1.Controller.SelectedRecordCount <= 0 then Exit;

//  prostorMeni := (Sender as TMenuItem).Name;
//  if not prostorMeni.StartsWith('PROSTOR') then Exit;
//  prostor_id := StrToInt(prostorMeni.Substring(7));

  recid := cxGrid1DBTableView1.Controller.SelectedRecords[0].RecordIndex;

  if (Sender is TMenuItem)
    then rezerv_prostor_ai := (Sender as TMenuItem).Tag
  else  if (Sender is TButton)
    then rezerv_prostor_ai := (Sender as TButton).Tag
  else Exit;

  rezerv_gosti_ai := StrToInt(cxGrid1DBTableView1.DataController.Values[recid, cxGrid1DBTableView1REZERV_GOSTI_AI.Index]);

  dmSQL.Exec('update REZERV_GOSTI set REZERV_PROSTORI_AI='+IntToStr(rezerv_prostor_ai)+
                     ' where REZERV_GOSTI_AI = '+IntToStr(rezerv_gosti_ai), 'dbRecepc');

  sqlRooming.Refresh;

end;

end.
