unit DialogMiceVr;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinOffice2010Blue,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.StdCtrls, Vcl.Menus, cxButtons, Vcl.ExtCtrls,
  cxSpinEdit, cxDBEdit, cxCalendar, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinOffice2010Silver, cxCurrencyEdit, cxMemo, cxCheckBox, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxDBExtLookupComboBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, System.DateUtils, FormHtmlEditor, StrFunc, dxTokenEdit, dxDBTokenEdit, cxSplitter, System.StrUtils, cxGridLevel,
  Generics.Collections, Vcl.ComCtrls;

//type
//  TObracunskaEnota = class
//    Oznaka: string;
//    Opis: string;
//  end;

type
  TdlgMiceVr = class(TForm)
    pnlButtons: TPanel;
    btnPotrdi: TcxButton;
    btnPreklici: TcxButton;
    pnlData: TPanel;
    Label7: TLabel;
    cbVir: TcxDBLookupComboBox;
    lbTip: TLabel;
    cbTip: TcxDBLookupComboBox;
    edNaziv: TcxDBTextEdit;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    dtEnd: TcxDBDateEdit;
    dtStart: TcxDBDateEdit;
    Label11: TLabel;
    Label12: TLabel;
    cbLokacija: TcxDBLookupComboBox;
    Label16: TLabel;
    edKolicina: TcxDBCurrencyEdit;
    Label13: TLabel;
    edCena: TcxDBCurrencyEdit;
    Label14: TLabel;
    edPopustProc: TcxDBCurrencyEdit;
    edPopustVred: TcxDBCurrencyEdit;
    Label1: TLabel;
    edZnesek: TcxDBCurrencyEdit;
    cbTarifa: TcxDBLookupComboBox;
    lblTarifa: TLabel;
    Label2: TLabel;
    edPartner_ID: TcxTextEdit;
    edPartner_IME: TcxTextEdit;
    btnSelectPARTNER: TcxButton;
    btnClearPARTNER: TcxButton;
    Label3: TLabel;
    edPlacnik_ID: TcxTextEdit;
    edPlacnik_IME: TcxTextEdit;
    btnSelectPLACNIK: TcxButton;
    btnClearPLACNIK: TcxButton;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    pnlKongres: TPanel;
    Label15: TLabel;
    cxGridViewRepository1: TcxGridViewRepository;
    tv_kongresi: TcxGridDBTableView;
    tv_kongresiMICEGL_AI: TcxGridDBColumn;
    tv_kongresiNAZIV: TcxGridDBColumn;
    tv_kongresiDATUM_URA_OD: TcxGridDBColumn;
    tv_kongresiDATUM_URA_DO: TcxGridDBColumn;
    tv_kongresiPOGODBA_ID: TcxGridDBColumn;
    tv_kongresiPARTNER_NAZIV: TcxGridDBColumn;
    tv_kongresiSTATUS_NAZIV: TcxGridDBColumn;
    cbKongresi: TcxDBExtLookupComboBox;
    btDodajKongres: TcxButton;
    pnlOpombeHTML: TPanel;
    Panel1: TPanel;
    chkFaktura: TcxDBCheckBox;
    chkPonudba: TcxDBCheckBox;
    chkVuporabi: TcxDBCheckBox;
    edFakturaID: TcxDBCurrencyEdit;
    Label17: TLabel;
    pnlKongresInfo: TPanel;
    lblKOngresInfo: TLabel;
    cbStrMesto: TcxDBExtLookupComboBox;
    edtPrejemnikiList: TdxDBTokenEdit;
    Label18: TLabel;
    btnAlarmPrejenikiAdd: TButton;
    btnUrediKongres: TcxButton;
    cxSplitter1: TcxSplitter;
    edStevilo: TcxDBCurrencyEdit;
    Label19: TLabel;
    btRazsiriSkrci: TcxButton;
    cbKsPoDnevih: TCheckBox;
    chkVseLokacije: TCheckBox;
    pnlLinkedStor: TPanel;
    btLinkStorDodaj: TButton;
    btLinkStorPocisti: TcxButton;
    grdLinkedStor: TcxGrid;
    grdLinkedStor_tv: TcxGridDBTableView;
    grdLinkedStor_lv: TcxGridLevel;
    grdLinkedStor_tvMICEVR_AI: TcxGridDBColumn;
    grdLinkedStor_tvMICE_VIR_ID: TcxGridDBColumn;
    grdLinkedStor_tvNAZIV_STORITVE: TcxGridDBColumn;
    btLinkStorBrisi: TButton;
    Label20: TLabel;
    cbTipPostavitve: TcxDBLookupComboBox;
    sqlEnota: TFDQuery;
    dsEnota: TDataSource;
    cbEnota: TcxDBLookupComboBox;
    sqlEnotaENOTA: TStringField;
    sqlEnotaOPIS: TStringField;
    pcMiceVrNoga: TPageControl;
    tsOpomba1: TTabSheet;
    tsOpomba2: TTabSheet;
    btMiceVrDodajOp: TcxButton;
    pmOpombePredloga: TPopupMenu;
    pmOpombepredlogaNASLOV: TMenuItem;
    MenuItem11: TMenuItem;
    M1: TMenuItem;
    M2: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure btnPrekliciClick(Sender: TObject);
    procedure btnPotrdiClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSelectPARTNERClick(Sender: TObject);
    procedure btnClearPARTNERClick(Sender: TObject);
    procedure btnSelectPLACNIKClick(Sender: TObject);
    procedure btnClearPLACNIKClick(Sender: TObject);
    procedure edPartner_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edPlacnik_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cbTipPropertiesEditValueChanged(Sender: TObject);
    procedure dtStartExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btDodajKongresClick(Sender: TObject);
    procedure edKolicinaExit(Sender: TObject);
    procedure edPopustVredExit(Sender: TObject);
    procedure edPopustProcExit(Sender: TObject);
    procedure cbKongresiPropertiesChange(Sender: TObject);
    procedure cbStrMestoPropertiesEditValueChanged(Sender: TObject);
    procedure dtEndExit(Sender: TObject);
    procedure btnAlarmPrejenikiAddClick(Sender: TObject);
    procedure edtPrejemnikiListKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnUrediKongresClick(Sender: TObject);
    procedure cbVirPropertiesChange(Sender: TObject);
    procedure cxSplitter1AfterOpen(Sender: TObject);
    procedure btRazsiriSkrciClick(Sender: TObject);
    procedure cxSplitter1AfterClose(Sender: TObject);
    procedure cbVirPropertiesEditValueChanged(Sender: TObject);
    procedure chkVseLokacijeClick(Sender: TObject);
    procedure btLinkStorDodajClick(Sender: TObject);
    procedure btLinkStorPocistiClick(Sender: TObject);
    procedure btLinkStorBrisiClick(Sender: TObject);
    procedure cbEnotaExit(Sender: TObject);
  private
    { Private declarations }
    var memsqlKongresi, memHTML1, memHTML2: string;
    var htmlEditorOpomba1Local, htmlEditorOpomba2Local: TfrmHtmlEditor;
    var tipTipaStoritve: Integer;
    {$IFNDEF PROGRAM_PRODAJA} const g_prio_UrejanjeKongresov = False; {$ENDIF}
    procedure IzracunajZnesek;
    procedure IzracunajProcentPopusta;
//    function PocistiHTML(pHTML: WideString): WideString;
    procedure PrikaziKongresInfo(pGlID: Integer);
    procedure PripraviTipPostavitveCombo;
    procedure PrikazPopustDaNe();
    procedure PripraviStrmCombo(pGlID: Integer);
    procedure RazprsiStoritevPoDnevih(pMiceVrAi: Integer);
//    procedure PripraviLokacijaCombo(pSTRMid, pDestinacijaID: Integer);
    procedure PripraviLokacijaCombo();
    procedure PripraviPovezaneStoritve(pVrID: Integer);
    procedure ShraniPovezaneStoritve(pVrID: Integer);
    procedure PripraviObracunskaEnotaCombo;
    procedure PripraviPredlogeOpomb;
    procedure pmOpombepredlogaNASLOVClick(Sender: TObject);
  public
    { Public declarations }
    TipOperacije : integer; //0 = dodajanje, 1 = edit, 2 = copy
    isEdited: Boolean;
    dodaniStoritveAi: TStringList;
    procedure NastaviKolicinoGledeNaTermin;
  end;

var
  dlgMiceVr: TdlgMiceVr;
  loadState: Boolean;
//  TObracunskaEnotaList:  TObjectList<TObracunskaEnota>;

implementation

{$R *.dfm}

uses {$IFDEF PROGRAM_PRODAJA}
       DataNaborObrati, Globals1, DialogNaborPogodba, DataTarifa, DialogIskanjePrejemnikov,
     {$ELSE}
       Globals, RecpGlob,
     {$ENDIF}
     FormStylesRcp, DataMICE, DialogMiceGl, AppGlob, DataSQL,global_params;

procedure TdlgMiceVr.btLinkStorBrisiClick(Sender: TObject);
begin
  if dmMICE.sqlPovezaneStoritve.RecordCount > 0 then dmMICE.sqlPovezaneStoritve.Delete;
//  dmMICE.sqlPovezaneStoritve.Refresh;
end;

procedure TdlgMiceVr.btLinkStorDodajClick(Sender: TObject);
var
  i, recid, rowidx, dest: Integer;
  naziv, et, s: string;
  fnd: Boolean;
begin
  {$IFDEF PROGRAM_PRODAJA}

  dest := 0;
  dmSQL.Query('SELECT OCE_STRM_ID FROM POGODBA WHERE POGODBA_ID = ' + dmMICE.dsMICE_vr.DataSet.FieldByName('POGODBA_ID').AsString, 'DBRECEPC');
  if not dmSQL.Prazno then dest := dmSQL.SQL.Fields[0].AsInteger;

  //Prikažemo najprej iskalnik
  dlgNaborPogodba.izbor := 7; // MICE storitve (MICE_VIR)

  if dest = 0 then //Izbrane so vse destinacije
  begin
    dlgNaborPogodba.pProgramskiWhere := ' AND MVR.MICE_TIP_ID = ' + dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_TIP_ID').AsString;
    if(Destinacija_prm > 0) then //and (CentralnoUPR_prm = False) then
    begin
      dlgNaborPogodba.pProgramskiWhere := dlgNaborPogodba.pProgramskiWhere + ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID  =  ' + IntToStr(Destinacija_prm) + ') ';
    end else if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
    begin
      dlgNaborPogodba.pProgramskiWhere := dlgNaborPogodba.pProgramskiWhere + ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) ';
    end;
  end else
  begin
    // Izbrana je ena destinacija
    dlgNaborPogodba.pProgramskiWhere := ' AND MVR.MICE_TIP_ID = ' + dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_TIP_ID').AsString + ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + IntToStr(dest) + ')';
  end;

  //Izloèimo trenutno storitev iz izbora
  dlgNaborPogodba.pProgramskiWhere := dlgNaborPogodba.pProgramskiWhere + ' AND MVR.MICE_VIR_ID <> ' + dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_VIR_ID').AsString;


  dlgNaborPogodba.Sett_NazivForme := 'Povezane storitve';
  dlgNaborPogodba.Sett_UniqeID := 0;
  dlgNaborPogodba.Sett_TipSeznama := -1; // tukaj ne potrebujemo zadnje izbrane storitve ker samo dodajamo
//  dlgNaborPogodba.grdw.OptionsSelection.MultiSelect := True;

  dlgNaborPogodba.lblNaslov.Caption := 'Iskanje povezane storitve';
  dlgNaborPogodba.Caption := dlgNaborPogodba.lblNaslov.Caption;

  dlgNaborPogodba.ShowModal;

  if (dlgNaborPogodba.ModalResult = mrOk) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecordCount > 0) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecords[0] <> nil) then
  begin
    if (dlgNaborPogodba.ModalResult = mrOk) and
       (dlgNaborPogodba.grdw.Controller.SelectedRecordCount = 1) then
    begin
      recid := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0];
      naziv := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[1];

      if dmMICE.JeStoritevVUporabi(dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_TIP_ID').AsInteger,
                                    recid,
                                    dmMICE.dsMICE_vr.DataSet.FieldByName('MICEVR_AI').AsInteger, // Izkljuèi sebe
                                    dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime,
                                    dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime,
                                    s) then
      begin
        if MessageDlg(s + sLineBreak + sLineBreak + 'Ali ste preprièani da želite nadaljevati?', mtConfirmation, mbYesNo, 0) = mrNo then
        begin
          dtStart.SetFocus;
          Exit;
        end;
      end;

      if not dmMICE.sqlPovezaneStoritve.Locate('MICE_VIR_ID', recid,[]) then
      begin
        dmMICE.sqlPovezaneStoritve.Append;
        dmMICE.sqlPovezaneStoritveMICEVR_AI.AsInteger := dmMICE.dsMICE_vr.DataSet.FieldByName('MICEVR_AI').AsInteger;
        dmMICE.sqlPovezaneStoritveMICE_VIR_ID.AsInteger := recid;
        dmMICE.sqlPovezaneStoritveNAZIV_STORITVE.AsString := naziv;
        dmMICE.sqlPovezaneStoritve.Post;
      end;

    end;
  end;

  {$ENDIF}
end;

procedure TdlgMiceVr.btLinkStorPocistiClick(Sender: TObject);
begin
  if dmMICE.sqlPovezaneStoritve.RecordCount > 0 then
  begin
    while not dmMICE.sqlPovezaneStoritve.Eof do
      dmMICE.sqlPovezaneStoritve.Delete;
  end;
end;

procedure TdlgMiceVr.btnAlarmPrejenikiAddClick(Sender: TObject);
var
  naborEmailov : string;
begin
  {$IFDEF PROGRAM_PRODAJA}

  if not Assigned(dlgIskanjePrejemnikov) then dlgIskanjePrejemnikov := TdlgIskanjePrejemnikov.Create(Self);

  naborEmailov := edtPrejemnikiList.Text;
  dlgIskanjePrejemnikov.edtPrejemnikiList.Properties.Tokens.Clear;
  dlgIskanjePrejemnikov.edtPrejemnikiList.Properties.Tokens :=  edtPrejemnikiList.Properties.Tokens;
  dlgIskanjePrejemnikov.edtPrejemnikiList.Text := edtPrejemnikiList.Text;
  dlgIskanjePrejemnikov.ShowModal;
  if dlgIskanjePrejemnikov.ModalResult = mrOk then
  begin
    edtPrejemnikiList.Properties.Tokens.Clear;
    edtPrejemnikiList.Properties.Tokens := dlgIskanjePrejemnikov.edtPrejemnikiList.Properties.Tokens;
    edtPrejemnikiList.EditValue := dlgIskanjePrejemnikov.edtPrejemnikiList.EditValue;
    if not (dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_vr.DataSet.Edit;
    dmMICE.dsMICE_vr.DataSet.FieldByName('PREJEMNIKI').AsVariant := dlgIskanjePrejemnikov.edtPrejemnikiList.EditValue;
  end;
  if edtPrejemnikiList.Text = ''
    then btnAlarmPrejenikiAdd.ImageIndex := 0
    else btnAlarmPrejenikiAdd.ImageIndex := 137;

  {$ENDIF}
end;

procedure TdlgMiceVr.btnClearPARTNERClick(Sender: TObject);
begin
  edPartner_ID.Text := '';
  edPartner_IME.Text := '';

  if dmMICE.dsMICE_vr.DataSet.State not in [dsEdit, dsInsert] then dmMICE.dsMICE_vr.DataSet.Edit;
  dmMICE.dsMICE_vr.DataSet.FieldByName('PARTNER_ID').AsVariant := Null;
end;

procedure TdlgMiceVr.btnClearPLACNIKClick(Sender: TObject);
begin
  edPlacnik_ID.Text := '';
  edPlacnik_IME.Text := '';

  if dmMICE.dsMICE_vr.DataSet.State not in [dsEdit, dsInsert] then dmMICE.dsMICE_vr.DataSet.Edit;
  dmMICE.dsMICE_vr.DataSet.FieldByName('PLACNIK_ID').AsVariant := Null;
end;

procedure TdlgMiceVr.btnPotrdiClick(Sender: TObject);
var
  //qryCheck: TFDQuery;
  pogodbaDatumOd, pogodbaDatumDo: TDateTime;
  htmlOpomba1, htmlOpomba2: WideString;
  dmSQL1 : TdmSQL;
  s: string;
  i: integer;
  doCheck: Boolean;
begin
  // Tukaj vse delam skozi DataSet, ker je le ta lahko razlièen. Odvisno od kod se klièe

  // Kontrole pred postom
  if pnlKongres.Visible then
  begin
    // èe gre za dodajanje iz plahte kontroliraj èe obstaja izbran kongres
    if dmMICE.dsMICE_vr.DataSet.FieldByName('MICEGL_AI').AsInteger = 0 then
    begin
      ShowMessage('Izberite dogodek na katerega želite dodati storitev!');
      dmMICE.dsMICE_vr.DataSet.FieldByName('MICEGL_AI').FocusControl;
      Exit;
    end
  end;
  if dmMICE.dsMICE_vr.DataSet.FieldByName('NAZIV').AsString = '' then
  begin
    ShowMessage('Naziv dogodka je obvezen podatek!');
    dmMICE.dsMICE_vr.DataSet.FieldByName('NAZIV').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime = 0 then // StrToDateTime('30.12.1899', GlobalFormatSettings) then
  begin
    ShowMessage('Zaèetni èas ne sme biti prazen!');
    dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime = 0 then // StrToDateTime('30.12.1899', GlobalFormatSettings) then
  begin
    ShowMessage('Konèni èas ne sme biti prazen!');
    dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime < dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime then
  begin
    ShowMessage('Zaèetni èas ne more biti veèji od konènega!');
    dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_vr.DataSet.FieldByName('PARTNER_ID').AsInteger = 0 then
  begin
    ShowMessage('Partner je obvezen podatek!');
    dmMICE.dsMICE_vr.DataSet.FieldByName('PARTNER_ID').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_vr.DataSet.FieldByName('PLACNIK_ID').AsInteger = 0 then
  begin
    ShowMessage('Plaènik je obvezen podatek!');
    dmMICE.dsMICE_vr.DataSet.FieldByName('PLACNIK_ID').FocusControl;
    Exit;
  end;

  // Naredimo kontrolo èe je enaka storitev že v uporabi pri katerem drugem dogodku
  if dmMICE.JeStoritevVUporabi(dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_TIP_ID').AsInteger,
                                dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_VIR_ID').AsInteger,
                                dmMICE.dsMICE_vr.DataSet.FieldByName('MICEVR_AI').AsInteger, // Izkljuèi sebe
                                dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime,
                                dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime,
                                s) then
  begin
    if MessageDlg(s + sLineBreak + sLineBreak + 'Ali ste preprièani da želite nadaljevati?', mtConfirmation, mbYesNo, 0) = mrNo then Exit;
  end;

  // Naredimo kontrolo, èe se povezane storitve prekrivajo z kako od obstojeèih
  doCheck := True;
  if (pnlLinkedStor.Visible) and
     (dmMICE.sqlPovezaneStoritve.Active) and
     (dmMICE.sqlPovezaneStoritve.RecordCount > 0) and doCheck then
  begin
    dmMICE.sqlPovezaneStoritve.First;
    while not dmMICE.sqlPovezaneStoritve.Eof do
    begin
      // Naredimo kontrolo èe je enaka storitev že v uporabi pri katerem drugem dogodku
      if dmMICE.JeStoritevVUporabi(dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_TIP_ID').AsInteger,
                                    dmMICE.sqlPovezaneStoritve.FieldByName('MICE_VIR_ID').AsInteger,
                                    dmMICE.dsMICE_vr.DataSet.FieldByName('MICEVR_AI').AsInteger, // Izkljuèi sebe
                                    dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime,
                                    dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime,
                                    s) then
      begin
        if MessageDlg('Ena ali veè povezanih storitev je že v uporabi!' + sLineBreak + sLineBreak + 'Ali ste preprièani da želite nadaljevati?', mtConfirmation, mbYesNo, 0) = mrNo
          then Exit
          else doCheck := False;
      end;
      dmMICE.sqlPovezaneStoritve.Next;
    end;
    dmMICE.sqlPovezaneStoritve.First;
  end;

  // Shranjevanje
  try
    if dmMICE.dsMICE_vr.DataSet.State in [dsInsert] then
    begin
      dmMICE.dsMICE_vr.DataSet.FieldByName('MICEVR_AI').AsInteger := dmMICE.VrniMICE_VR_AI;
      dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_KREIRANJA').AsDateTime := Now;

      // nastavimo povezanim storitvam èe so bile vnešene hkrati s storitvijo novi MICEVR_AI
      dmMICE.sqlPovezaneStoritve.First;
      while not dmMICE.sqlPovezaneStoritve.Eof do
      begin
        dmMICE.sqlPovezaneStoritve.Edit;
        dmMICE.sqlPovezaneStoritveMICEVR_AI.AsInteger := dmMICE.dsMICE_vr.DataSet.FieldByName('MICEVR_AI').AsInteger;
        dmMICE.sqlPovezaneStoritve.Next;
      end;
    end;
    if dmMICE.dsMICE_vr.DataSet.State in [dsEdit] then
    begin
      dmMICE.dsMICE_vr.DataSet.FieldByName('SPREMENIL_ID').AsInteger := tekocaoseba;
      dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_SPREMEMBE').AsDateTime := Now;

      // V editu naredimo kontrolo, èe se je konèni datum izven okvirjev glave
    end;

    htmlOpomba1 := dmMICE.PocistiHTML(htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML);
    if memHTML1 <> htmlOpomba1 then
    begin
      if (dmMICE.dsMICE_vr.DataSet.State in [dsInsert, dsEdit]) = False then dmMICE.dsMICE_vr.DataSet.Edit;
      if (htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML <> '<p>&nbsp;</p>') and (htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML <> '<body><p>&nbsp;</p></body>')
        then dmMICE.dsMICE_vr.DataSet.FieldByName('OPOMBA').AsWideString := htmlOpomba1
        else dmMICE.dsMICE_vr.DataSet.FieldByName('OPOMBA').AsWideString := '';
    end;

    htmlOpomba2 := dmMICE.PocistiHTML(htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML);
    if memHTML2 <> htmlOpomba2 then
    begin
      if (dmMICE.dsMICE_vr.DataSet.State in [dsInsert, dsEdit]) = False then dmMICE.dsMICE_vr.DataSet.Edit;
      if (htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML <> '<p>&nbsp;</p>') and (htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML <> '<body><p>&nbsp;</p></body>')
        then dmMICE.dsMICE_vr.DataSet.FieldByName('OPOMBA2').AsWideString := htmlOpomba2
        else dmMICE.dsMICE_vr.DataSet.FieldByName('OPOMBA2').AsWideString := '';
    end;

    //Popravi konèni / zaèetni datum  glave glede na storitev
    dmSQL.Query('SELECT DATUM_URA_OD, DATUM_URA_DO FROM MICE_GL WHERE MICEGL_AI = ' + dmMICE.dsMICE_vr.DataSet.FieldByName('MICEGL_AI').AsString, 'DBRECEPC');
    if not dmSQL.Prazno then
    begin
      if (dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime > dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime) or
         (dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime < dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime) then
      begin
        if MessageDlg('Zaèetni/konèni èas storitve je izven okvirjev èasa glave dogodka!' + sLineBreak + sLineBreak +
                    'Ali želite premakniti èase v glavi dogodka, da se ujema z èasom storitve?', mtWarning,[mbYes,mbNo],0) = mrYes then
        begin
          dmSQL1 := TdmSQL.Create(Self);
          try
            if (dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime > dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime)  then
              dmSQL1.Exec('UPDATE MICE_GL SET DATUM_URA_OD = ' + FormatSQLDateTime(dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime) + ' WHERE MICEGL_AI = ' + dmMICE.dsMICE_vr.DataSet.FieldByName('MICEGL_AI').AsString, 'DBRECEPC');

            if (dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime < dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime)  then
              dmSQL1.Exec('UPDATE MICE_GL SET DATUM_URA_DO = ' + FormatSQLDateTime(dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime) + ' WHERE MICEGL_AI = ' + dmMICE.dsMICE_vr.DataSet.FieldByName('MICEGL_AI').AsString, 'DBRECEPC');
            isEdited := True;
          finally
            FreeAndNil(dmSQL1);
          end;
        end;
      end;
    end;

    if dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert] then
    begin
      dmMICE.dsMICE_vr.DataSet.Post;
      isEdited := True;

      dodaniStoritveAi.Clear;
      dodaniStoritveAi.Add(dmMICE.dsMICE_vr.DataSet.FieldByName('MICEVR_AI').AsString);
      if cbKsPoDnevih.Visible and cbKsPoDnevih.Checked then
      begin
        try
          cbVir.Properties.OnEditValueChanged := nil;
          RazprsiStoritevPoDnevih(dmMICE.dsMICE_vr.DataSet.FieldByName('MICEVR_AI').AsInteger);
        finally
          cbVir.Properties.OnEditValueChanged := cbVirPropertiesEditValueChanged;
        end;
      end;
    end;

    // Povezane storitve
    if (pnlLinkedStor.Visible) and
       (dmMICE.sqlPovezaneStoritve.Active) and
       (dmMICE.sqlPovezaneStoritve.ChangeCount > 0) then
    begin
//      // Kontrola èe se trenutna storitev sluèajno ne nahaja med povezanimi (drag/drop na plahti)
//      dmMICE.sqlPovezaneStoritve.First;
//      while not dmMICE.sqlPovezaneStoritve.Eof do
//      begin
//
//      end;
      if dmMICE.sqlPovezaneStoritve.ApplyUpdates(0) = 0
        then isEdited := True;
    end;

    modalResult := mrOK;
  except
    on E:Exception do
    begin
        {Trap other wierd stuff}
      ShowMessage('Napaka: ' + E.Message);
    end;
  end;
end;

procedure TdlgMiceVr.btnPrekliciClick(Sender: TObject);
begin
  dmMICE.dsMICE_vr.DataSet.EnableControls;
  cbVir.Properties.OnEditValueChanged := nil;

  if dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert]
    then dmMICE.dsMICE_vr.DataSet.Cancel;

  if dmMICE.dsPovezaneStoritve.DataSet.State in [dsEdit, dsInsert] then
    dmMICE.dsPovezaneStoritve.DataSet.Cancel;

  if dmMICE.sqlPovezaneStoritve.Active and dmMICE.sqlPovezaneStoritve.UpdatesPending then
    dmMICE.sqlPovezaneStoritve.CancelUpdates;

  cbVir.Properties.OnEditValueChanged := cbVirPropertiesEditValueChanged;
  modalResult := mrCancel;
end;

procedure TdlgMiceVr.btnSelectPARTNERClick(Sender: TObject);
var id: Integer;
begin
  {$IFDEF PROGRAM_PRODAJA}

  dlgNaborPogodba.izbor := 4; // partnerji

  dlgNaborPogodba.Sett_NazivForme := Self.Name; // + edPogodba_ID.Text;
  dlgNaborPogodba.Sett_UniqeID := 0; //StrToInt(edPogodba_ID.Text);
  dlgNaborPogodba.Sett_TipSeznama := 4; // partnerji
  if (edPartner_ID.EditingValue = Null) or (VarToStr(edPartner_ID.EditingValue) = '')
    then dlgNaborPogodba.Sett_TrenutniID := 0
    else dlgNaborPogodba.Sett_TrenutniID := StrToInt(VarToStr(edPartner_ID.EditingValue));

  dlgNaborPogodba.lblNaslov.Caption := 'Iskanje partnerja';
  dlgNaborPogodba.Caption := dlgNaborPogodba.lblNaslov.Caption;
  dlgNaborPogodba.currentPogodbaID := dmMICE.sqlMICE_glPOGODBA_ID.AsInteger; //  StrToInt(edPogodba_ID.Text);
  dlgNaborPogodba.ShowModal;

  if (dlgNaborPogodba.ModalResult = mrOk) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecordCount > 0) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecords[0] <> nil) then
  begin
    id := 0;
    if edPartner_ID.Text <> '' then id := StrToInt(edPartner_ID.Text);
    if (dlgNaborPogodba.ModalResult = mrOk) and (id <> dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0]) then
    begin
      edPartner_ID.Text := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0];
      edPartner_IME.Text := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[1];

      if not (dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_vr.DataSet.Edit;
      dmMICE.dsMICE_vr.DataSet.FieldByName('PARTNER_ID').AsInteger  := StrToInt(edPartner_ID.Text);

    end;
  end;
  {$ENDIF}
end;

procedure TdlgMiceVr.btnSelectPLACNIKClick(Sender: TObject);
var id: Integer;
begin
  {$IFDEF PROGRAM_PRODAJA}

  dlgNaborPogodba.izbor := 4; // partnerji

  dlgNaborPogodba.Sett_NazivForme := Self.Name; // + edPogodba_ID.Text;
  dlgNaborPogodba.Sett_UniqeID := 1; // StrToInt(edPogodba_ID.Text);
  dlgNaborPogodba.Sett_TipSeznama := 4; // partnerji
  if (edPlacnik_ID.EditingValue = Null) or (VarToStr(edPlacnik_ID.EditingValue) = '')
    then dlgNaborPogodba.Sett_TrenutniID := 0
    else dlgNaborPogodba.Sett_TrenutniID := StrToInt(VarToStr(edPlacnik_ID.EditingValue));

  dlgNaborPogodba.lblNaslov.Caption := 'Iskanje partnerja';
  dlgNaborPogodba.Caption := dlgNaborPogodba.lblNaslov.Caption;
  dlgNaborPogodba.currentPogodbaID := dmMICE.sqlMICE_glPOGODBA_ID.AsInteger; // StrToInt(edPogodba_ID.Text);
  dlgNaborPogodba.ShowModal;

  if (dlgNaborPogodba.ModalResult = mrOk) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecordCount > 0) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecords[0] <> nil) then
  begin
    id := 0;
    if edPlacnik_ID.Text <> '' then id := StrToInt(edPlacnik_ID.Text);
    if (dlgNaborPogodba.ModalResult = mrOk) and (id <> dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0]) then
    begin
      edPlacnik_ID.Text := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0];
      edPlacnik_IME.Text := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[1];

      if not (dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_vr.DataSet.Edit;
      dmMICE.dsMICE_vr.DataSet.FieldByName('PLACNIK_ID').AsInteger  := StrToInt(edPlacnik_ID.Text);

    end;
  end;
  {$ENDIF}
end;

procedure TdlgMiceVr.btnUrediKongresClick(Sender: TObject);
begin
  // Preklopi na Dataset za urejanje ene glave dmMICE.sqlMICE_gl_edit
  dmMICE.sqlMICE_gl_edit.Close;
  dmMICE.sqlMICE_gl_edit.ParamByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_vr.DataSet.FieldByName('MICEGL_AI').AsInteger;
  dmMICE.sqlMICE_gl_edit.Active := True;
  dmMice.dsMICE_gl.DataSet := dmMICE.sqlMICE_gl_edit;
  dlgMiceGl.pTipOperacije := 1;
  dlgMiceGl.pVirKlica := 1;
  // Panel za pogodbo skrijemo, ker tu poznamo pogodbo
  dlgMiceGl.pnlPogodba.Visible := False;
  dlgMiceGl.ShowModal;

  if dlgMiceGl.isEdited then
  begin
    isEdited := True;
    PrikaziKongresInfo(dmMICE.dsMICE_vr.DataSet.FieldByName('MICEGL_AI').AsInteger);
  end;

end;

procedure TdlgMiceVr.btRazsiriSkrciClick(Sender: TObject);
begin
  //TcxSplitterState = (ssOpened, ssClosed);
  if cxSplitter1.State = ssOpened then
  begin
    cxSplitter1.CloseSplitter;
  end else
  begin
    cxSplitter1.OpenSplitter;
  end;
end;

procedure TdlgMiceVr.cbEnotaExit(Sender: TObject);
begin
  if dmMICE.dsMICE_vr.DataSet.FieldByName('ENOTA').AsString <> '' then NastaviKolicinoGledeNaTermin;
end;

procedure TdlgMiceVr.cbKongresiPropertiesChange(Sender: TObject);
var
  id: Variant;
begin
  // Èe smo v dodajanju potem naloži podatke iz izbranega kongresa (partner, plaènik)
  if dmMICE.sqlMICE_vr_edit.State in [dsInsert] then
  begin
    id  := cbKongresi.EditValue;

    if (id <> Null) and (IsNumeric(id)) and dmMICE.sqlKongresiAktivni.Active and (dmMICE.sqlKongresiAktivni.Locate('MICEGL_AI', id,[])) then
    begin

        dmMICE.sqlMICE_vr_editPARTNER_ID.AsInteger := dmMICE.sqlKongresiAktivni.FieldByName('PARTNER_ID').AsInteger;
        edPartner_ID.Text  := dmMICE.sqlKongresiAktivni.FieldByName('PARTNER_ID').AsString;
        edPartner_IME.Text := dmMICE.sqlKongresiAktivni.FieldByName('PARTNER_NAZIV').AsString;

        dmMICE.sqlMICE_vr_editPLACNIK_ID.AsInteger := dmMICE.sqlKongresiAktivni.FieldByName('PLACNIK_ID').AsInteger;
        edPlacnik_ID.Text  := dmMICE.sqlKongresiAktivni.FieldByName('PLACNIK_ID').AsString;
        edPLacnik_IME.Text := dmMICE.sqlKongresiAktivni.FieldByName('PLACNIK_NAZIV').AsString;

        dmMICE.sqlMICE_vr_editPOGODBA_ID.AsInteger := dmMICE.sqlKongresiAktivni.FieldByName('POGODBA_ID').AsInteger;
        dmMICE.sqlMICE_vr_editMICEGL_AI.AsInteger := dmMICE.sqlKongresiAktivni.FieldByName('MICEGL_AI').AsInteger;

        PrikaziKongresInfo(dmMICE.sqlKongresiAktivni.FieldByName('MICEGL_AI').AsInteger);
        PripraviStrmCombo(dmMICE.sqlKongresiAktivni.FieldByName('MICEGL_AI').AsInteger);
    end;
  end;
end;

procedure TdlgMiceVr.cbStrMestoPropertiesEditValueChanged(Sender: TObject);
var lok_id: Integer;
begin
  // Naredimo refresh lokacija na str. mestu
  if Self.Visible then
  begin
    lok_id := dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_LOKACIJA_ID').AsInteger;
    PripraviLokacijaCombo;
    if lok_id > 0 then
    begin
      if dmMICE.sqlLokacija.Locate('MICE_LOKACIJA_ID', IntToStr(lok_id), []) = False then
      begin
        chkVseLokacije.Checked := True;
      end;
    end;
  end;

//  dmMICE.sqlLokacija.Active := False;
//  if Assigned(dmMICE.dsMICE_vr.DataSet) and (cbStrMesto.EditValue <> Null) and (Integer(cbStrMesto.EditValue) > 0) then //(dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsInteger > 0) then
//  begin
//
//
////    if (cbOceStrm.EditValue > 0)
////    then dlgNaborPogodba.pProgramskiWhere := ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + IntToStr(cbOceStrm.EditValue) + ') '
////    else
////  begin
////    // Drugaèe omejimo glede na nastavitev v iniju
////    if(Destinacija_prm > 0) then // and (CentralnoUPR_prm = False)  then
////    begin
////      dlgNaborPogodba.pProgramskiWhere :=  ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + IntToStr(Destinacija_prm) + ') ';
////    end else if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
////    begin
////      dlgNaborPogodba.pProgramskiWhere :=  ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) ';
////    end
////    else dlgNaborPogodba.pProgramskiWhere := '';
////  end;
//
//    dmMICE.sqlLokacija.ParamByName('STRM_ID').AsInteger := Integer(cbStrMesto.EditValue); // dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsInteger;
//    dmMICE.sqlLokacija.Active := True;
//
////    dmMICE.NaloziVir(dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_TIP_ID').AsString, dmMICE.VrniDestinacijoIzStrm(dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsInteger));
//  end;
end;

//procedure TdlgMiceVr.PripraviLokacijaCombo(pSTRMid, pDestinacijaID: Integer);
procedure TdlgMiceVr.PripraviLokacijaCombo();
var
  dest: Integer;
  sqlLok: string;
begin
  // Naredimo refresh lokacija na str. mestu
  dmMICE.sqlLokacija.Active := False;
  if Assigned(dmMICE.dsMICE_vr.DataSet) and (cbStrMesto.EditValue <> Null) and (Integer(cbStrMesto.EditValue) > 0) then //(dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsInteger > 0) then
  begin
    sqlLok := 'SELECT * FROM MICE_LOKACIJA WHERE COALESCE(V_UPORABI,0) = 1';
    if chkVseLokacije.Checked then
    begin
      dmSQL.Query('SELECT OCE_STRM_ID ' +
                'FROM POGODBA  ' +
                'LEFT JOIN MICE_GL ON POGODBA.POGODBA_ID = MICE_GL.POGODBA_ID  WHERE ' +
                'MICEGL_AI = '  + dmMICE.dsMICE_vr.DataSet.FieldByName('MICEGL_AI').AsString, 'DBRECEPC');
      if not dmSQL.Prazno then
      begin
        dest :=  dmSQL.SQL.Fields[0].AsInteger;
        if (dest > 0)
          then sqlLok := sqlLok + ' AND (DESTINACIJA_ID = 0 OR DESTINACIJA_ID = ' + IntToStr(dest) + ') '
        else
        begin
          // Drugaèe omejimo glede na nastavitev v iniju
          if(Destinacija_prm > 0) then // and (CentralnoUPR_prm = False)  then
          begin
            sqlLok := sqlLok + ' AND (DESTINACIJA_ID = 0 OR DESTINACIJA_ID = ' + IntToStr(Destinacija_prm) + ') ';
          end else
          {$IFDEF PROGRAM_PRODAJA}
          if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
          begin
            sqlLok := sqlLok + ' AND (DESTINACIJA_ID = 0 OR DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) ';
          end;
          {$ELSE}
          if (NaborDestinacija_prm <> '') and (NaborDestinacija_prm <> '0') then
          begin
            sqlLok := sqlLok + ' AND (DESTINACIJA_ID = 0 OR DESTINACIJA_ID IN (' + NaborDestinacija_prm + ')) ';
          end;
          {$ENDIF}
        end;
        dmMICE.sqlLokacija.SQL.Text := sqlLok;
        dmMICE.sqlLokacija.Active := True;
      end;
    end else
    begin
      sqlLok := sqlLok + ' AND STRM_ID = :STRM_ID';
      dmMICE.sqlLokacija.SQL.Text := sqlLok;
      dmMICE.sqlLokacija.ParamByName('STRM_ID').AsInteger := Integer(cbStrMesto.EditValue); // dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsInteger;
      dmMICE.sqlLokacija.Active := True;
    end;




// if pPrikaziVse then
//  begin
//    sqlLokacija.SQL.Text := 'SELECT * FROM MICE_LOKACIJA WHERE COALESCE(V_UPORABI,0) = 1 AND (DESTINACIJA_ID = 0 OR DESTINACIJA_ID = :DESTINACIJA_ID)';
//    sqlLokacija.ParamByName('DESTINACIJA_ID').AsInteger := StrToInt(pDestinacijaID);
//    sqlLokacija.Active := True;
//  end else
//  begin
//    sqlLokacija.SQL.Text := 'SELECT * FROM MICE_LOKACIJA WHERE COALESCE(V_UPORABI,0) = 1 AND STRM_ID = :STRM_ID';
//    if (pStrmID <> '') and (pStrmID <> '0') then
//    begin
//      sqlLokacija.ParamByName('STRM_ID').AsInteger := StrToInt(pStrmID);
//      sqlLokacija.Active := True;
//    end;
//
//    end;

//    if (cbOceStrm.EditValue > 0)
//    then dlgNaborPogodba.pProgramskiWhere := ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + IntToStr(cbOceStrm.EditValue) + ') '
//    else
//    begin
//      // Drugaèe omejimo glede na nastavitev v iniju
//      if(Destinacija_prm > 0) then // and (CentralnoUPR_prm = False)  then
//      begin
//        dlgNaborPogodba.pProgramskiWhere :=  ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + IntToStr(Destinacija_prm) + ') ';
//      end else if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
//      begin
//        dlgNaborPogodba.pProgramskiWhere :=  ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) ';
//      end
//      else dlgNaborPogodba.pProgramskiWhere := '';
//    end;
//
//    dmMICE.sqlLokacija.ParamByName('STRM_ID').AsInteger := Integer(cbStrMesto.EditValue); // dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsInteger;
//    dmMICE.sqlLokacija.Active := True;

//    dmMICE.NaloziVir(dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_TIP_ID').AsString, dmMICE.VrniDestinacijoIzStrm(dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsInteger));
  end;
end;

procedure TdlgMiceVr.cbTipPropertiesEditValueChanged(Sender: TObject);
begin
  tipTipaStoritve := dmMICE.VrniTipIzTipaStoritve(cbTip.EditValue);
  cbTipPostavitve.Enabled := True; // (tipTipaStoritve = 1 (* Prostor *)) or (tipTipaStoritve = 2 (* Gastro *));
  edStevilo.Enabled := True; //(tipTipaStoritve = 1 (* Prostor *)) or (tipTipaStoritve = 2 (* Gastro *));
end;

procedure TdlgMiceVr.cbVirPropertiesChange(Sender: TObject);
begin
  PrikazPopustDaNe();
end;

procedure TdlgMiceVr.cbVirPropertiesEditValueChanged(Sender: TObject);
var
  sqlTemp: TFDQuery;
begin
  // Posodbi podatke iz izbrane storitve (vira) na trenutni storitvi
  if Self.Visible and (cbVir.EditValue <> Null) then
  begin
    sqlTemp := TFDQuery.Create(nil);
    try
      sqlTemp.ConnectionName := 'DBRECEPC';
      sqlTemp.SQL.Text := 'SELECT * FROM MICE_VIR WHERE MICE_VIR_ID = ' + IntToStr(Integer(cbVir.EditValue));
      sqlTemp.Active := True;
      if sqlTemp.RecordCount > 0 then
      begin
        if (dmMICE.dsMICE_vr.DataSet.FieldByName('TARIFA_ID').AsInteger <> sqlTemp.FieldByName('TARIFA_ID').AsInteger) or
           (dmMICE.dsMICE_vr.DataSet.FieldByName('CENA').AsFloat <> sqlTemp.FieldByName('CENA').AsFloat) then
        begin
          dmMICE.dsMICE_vr.DataSet.Edit;
          dmMICE.dsMICE_vr.DataSet.FieldByName('TARIFA_ID').AsInteger := sqlTemp.FieldByName('TARIFA_ID').AsInteger;
          dmMICE.dsMICE_vr.DataSet.FieldByName('CENA').AsFloat := sqlTemp.FieldByName('CENA').AsFloat;
          IzracunajZnesek;
        end;
      end;
    finally
      FreeAndNil(sqlTemp);
    end;
  end;
end;

procedure TdlgMiceVr.chkVseLokacijeClick(Sender: TObject);
begin
//  if chkVseLokacije.Checked then
//  begin
//
//    dmMICE.NaloziLokacijo('0', '', chkVseLokacije.Checked);
//  end
//    else dmMICE.NaloziLokacijo(dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsString, '', chkVseLokacije.Checked);
  PripraviLokacijaCombo;
end;

procedure TdlgMiceVr.cxSplitter1AfterClose(Sender: TObject);
begin
  btRazsiriSkrci.OptionsImage.ImageIndex := 430;
end;

procedure TdlgMiceVr.cxSplitter1AfterOpen(Sender: TObject);
begin
  pnlData.Height := 504;
  btRazsiriSkrci.OptionsImage.ImageIndex := 429;
end;

procedure TdlgMiceVr.btDodajKongresClick(Sender: TObject);
var id: Integer;
    sqlTemp: TFDQuery;
begin
  {$IFDEF PROGRAM_PRODAJA}
  dlgNaborPogodba.izbor := 6; // pogodbe
  dlgNaborPogodba.Sett_NazivForme := Self.Name; // + edPogodba_ID.Text;

  dlgNaborPogodba.pProgramskiWhere := ' AND P.STATUS IN (''K'',''G'',''P'',''S'') AND DAT_VELJ_DO > ' + FormatSQLDate(Date);

  dlgNaborPogodba.lblNaslov.Caption := 'Iskanje POGODBE';
  dlgNaborPogodba.Caption := dlgNaborPogodba.lblNaslov.Caption;
  dlgNaborPogodba.ShowModal;

  if (dlgNaborPogodba.ModalResult = mrOK) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecordCount  > 0) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecords[0] <> nil) then
  begin

    id := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0];

    sqlTemp := TFDQuery.Create(nil);
    try
      sqlTemp.ConnectionName := 'DBRECEPC';
      sqlTemp.SQL.Text := 'SELECT POG.POGODBA_ID, POG.KON_OSEBA, POG.POG_PARTNER_ID AS PARTNER_ID, PAR.NAZIV AS PARTNER_NAZIV, POG.NAR_PARTNER_ID AS PLACNIK_ID, PLA.NAZIV AS PLACNIK_NAZIV, POG.DAT_VELJ_OD, POG.DAT_VELJ_DO, POG.EMAIL_PARTNER_KONTAKT ' +
                                  'FROM POGODBA POG ' +
                                  'LEFT JOIN PARTNER PAR ON POG.POG_PARTNER_ID = PAR.PARTNER_ID ' +
                                  'LEFT JOIN PARTNER PLA ON POG.NAR_PARTNER_ID = PLA.PARTNER_ID ' +
                                  'WHERE POGODBA_ID = :POGODBA_ID';
      sqlTemp.ParamByName('POGODBA_ID').AsInteger := id;
      sqlTemp.Active := True;
      if sqlTemp.RecordCount >= 1 then
      begin

        if dmMICE.sqlMICE_gl.Active = False then dmMICE.sqlMICE_gl.Active := True;

        dlgMiceGl.pTipOperacije := 0;
        dlgMiceGl.pVirKlica := 1;
        dmMICE.sqlMICE_gl.Append;
        dmMICE.sqlMICE_glOSEBA_ID.AsInteger := tekocaoseba;
        dmMICE.sqlMICE_glSTATUS.AsInteger := 1;   //Ponudba
        dmMICE.sqlMICE_glJEZIKOVNA_SKUPINA.AsInteger := 2; // TODO: kardkodiorana JS

        // Dodano po sestanku 9.8.24
        dmMICE.sqlMICE_glNAZIV.AsString := sqlTemp.FieldByName('KON_OSEBA').AsString;
        dmMICE.sqlMICE_glKON_EMAIL.AsString := sqlTemp.FieldByName('EMAIL_PARTNER_KONTAKT').AsString;
        dmMICE.sqlMICE_glPRIKAZ_NA_PLAHTI_DANE.AsInteger := 1;

        dmMICE.sqlMICE_glPOGODBA_ID.AsInteger := id;
        dlgMiceGl.edPogodba_ID.Text  := sqlTemp.FieldByName('POGODBA_ID').AsString;
        dlgMiceGl.edPogodba_IME.Text := sqlTemp.FieldByName('KON_OSEBA').AsString;

        dmMICE.sqlMICE_glPARTNER_ID.AsInteger := sqlTemp.FieldByName('PARTNER_ID').AsInteger;
        dlgMiceGl.edPartner_ID.Text  := sqlTemp.FieldByName('PARTNER_ID').AsString;
        dlgMiceGl.edPartner_IME.Text := sqlTemp.FieldByName('PARTNER_NAZIV').AsString;

        // Èe ni plaènika na pogodbi je plaènik partner
        if sqlTemp.FieldByName('PLACNIK_ID').AsInteger = 0 then
        begin
          dmMICE.sqlMICE_glPLACNIK_ID.AsInteger := sqlTemp.FieldByName('PARTNER_ID').AsInteger;
          dlgMiceGl.edPlacnik_ID.Text  := sqlTemp.FieldByName('PARTNER_ID').AsString;
          dlgMiceGl.edPLacnik_IME.Text := sqlTemp.FieldByName('PARTNER_NAZIV').AsString;
        end else
        begin
          dmMICE.sqlMICE_glPLACNIK_ID.AsInteger := sqlTemp.FieldByName('PLACNIK_ID').AsInteger;
          dlgMiceGl.edPlacnik_ID.Text  := sqlTemp.FieldByName('PLACNIK_ID').AsString;
          dlgMiceGl.edPLacnik_IME.Text := sqlTemp.FieldByName('PLACNIK_NAZIV').AsString;
        end;

  //      dmMICE.sqlMICE_glDATUM_URA_OD.AsDateTime := IncHour(sqlTemp.FieldByName('DAT_VELJ_OD').AsDateTime, 8);
  //      dmMICE.sqlMICE_glDATUM_URA_DO.AsDateTime := IncHour(sqlTemp.FieldByName('DAT_VELJ_DO').AsDateTime, 20);
        // Nastavimo enak èas kot je na storitvi
        dmMICE.sqlMICE_glDATUM_URA_OD.AsDateTime := dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime;
        dmMICE.sqlMICE_glDATUM_URA_DO.AsDateTime := dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime;

        dmMICE.sqlMICE_glBARVA.AsInteger := dlgMiceGl.NajdiNaslednjoBarvo();

        dlgMiceGl.ShowModal;

        if dlgMiceGl.modalResult = mrOK then
        begin
          // Tukaj se je zgodil post. Naredi refresh comba z kongresi in nastvi na zadnje dodanega
          //dmMICE.sqlMICE_glMICEGL_AI
          dmMICE.sqlKongresiAktivni.Close;
          dmMICE.sqlKongresiAktivni.SQL.Text := memsqlKongresi + ' WHERE DATUM_URA_DO >= :ZDAJ';
          dmMICE.sqlKongresiAktivni.ParamByName('ZDAJ').AsDateTime := Date;
          dmMICE.sqlKongresiAktivni.Active := True;
          cbKongresi.EditValue := dmMICE.sqlMICE_glMICEGL_AI.AsInteger;

          // Smo pri dodajanju, kopiramo partnerja in plaènika iz pogodbe
          if dmMICE.sqlMICE_vr_edit.State in [dsInsert] then
          begin
            dmMICE.sqlMICE_vr_editPOGODBA_ID.AsInteger := id;
            dmMICE.sqlMICE_vr_editPARTNER_ID.AsInteger := sqlTemp.FieldByName('PARTNER_ID').AsInteger;
            edPartner_ID.Text  := sqlTemp.FieldByName('PARTNER_ID').AsString;
            edPartner_IME.Text := sqlTemp.FieldByName('PARTNER_NAZIV').AsString;

            if sqlTemp.FieldByName('PLACNIK_ID').AsInteger = 0 then
            begin
              dmMICE.sqlMICE_vr_editPLACNIK_ID.AsInteger := sqlTemp.FieldByName('PARTNER_ID').AsInteger;
              edPlacnik_ID.Text  := sqlTemp.FieldByName('PARTNER_ID').AsString;
              edPLacnik_IME.Text := sqlTemp.FieldByName('PARTNER_NAZIV').AsString;
            end else
            begin
              dmMICE.sqlMICE_vr_editPLACNIK_ID.AsInteger := sqlTemp.FieldByName('PLACNIK_ID').AsInteger;
              edPlacnik_ID.Text  := sqlTemp.FieldByName('PLACNIK_ID').AsString;
              edPLacnik_IME.Text := sqlTemp.FieldByName('PLACNIK_NAZIV').AsString;
            end;
          end;
        end;
        sqlTemp.Close;

      end
      else ShowMessage('Pogodba št.' + IntToStr(id) + ' ne obstaja!');

    finally
      FreeAndNil(sqlTemp);
    end;

  end;
  {$ENDIF}
end;

procedure TdlgMiceVr.IzracunajZnesek;
var
  znesek, popust, znesekSkupaj: double;
begin

  znesek := dmMICE.dsMICE_vr.DataSet.FieldByName('KOLICINA').AsFloat * dmMICE.dsMICE_vr.DataSet.FieldByName('CENA').AsFloat;

  popust := 0;
  if (dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_PROCENT').Value <> Null) and
     (dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_PROCENT').AsFloat <> 0) then
  begin
    popust := znesek / 100 * dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_PROCENT').AsFloat;
  end;

  znesekSkupaj := znesek - popust;

  if (dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_PROCENT').Value <> Null) and
     (dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_ZNESEK').AsFloat <> popust) then
  begin
    if not (dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_vr.DataSet.Edit;
    dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_ZNESEK').AsFloat := popust;
  end else
  begin
    if (dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_PROCENT').Value = Null) then
    begin
      if not (dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_vr.DataSet.Edit;
      dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_ZNESEK').Value := Null;
    end;
  end;

  if dmMICE.dsMICE_vr.DataSet.FieldByName('ZNESEK').AsFloat <> znesekSkupaj then
  begin
    if not (dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_vr.DataSet.Edit;
    dmMICE.dsMICE_vr.DataSet.FieldByName('ZNESEK').AsFloat := znesekSkupaj;
  end;

  chkFaktura.Enabled := MICE_dovoli_nastavi_za_fakt or (dmMICE.dsMICE_vr.DataSet.FieldByName('ZNESEK').AsFloat = 0);

end;

procedure TdlgMiceVr.IzracunajProcentPopusta;
var
  procPopusta, popust: double;
begin

  if ((dmMICE.dsMICE_vr.DataSet.FieldByName('KOLICINA').AsFloat * dmMICE.dsMICE_vr.DataSet.FieldByName('CENA').AsFloat) <> 0) and
    (dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_ZNESEK').AsFloat <> 0) then
    procPopusta := (dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_ZNESEK').AsFloat * 100 / (dmMICE.dsMICE_vr.DataSet.FieldByName('KOLICINA').AsFloat * dmMICE.dsMICE_vr.DataSet.FieldByName('CENA').AsFloat))
  else
    procPopusta := 0;

  if procPopusta = 0 then
  begin
    if not (dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_vr.DataSet.Edit;
    dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_PROCENT').Value := Null;
  end
  else if dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_PROCENT').AsFloat <> procPopusta then
  begin
    if not (dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_vr.DataSet.Edit;
    dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_PROCENT').AsFloat := procPopusta;
  end;
end;


procedure TdlgMiceVr.dtEndExit(Sender: TObject);
begin
  if dmMICE.dsMICE_vr.DataSet.FieldByName('ENOTA').AsString <> '' then NastaviKolicinoGledeNaTermin;
end;

procedure TdlgMiceVr.dtStartExit(Sender: TObject);
begin
  if (dtStart.EditText <> '') and
     ((dtEnd.EditText = '') or (dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime < dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime)) then
  begin
    dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime := IncHour(dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime, 1);
  end;
  if dmMICE.dsMICE_vr.DataSet.FieldByName('ENOTA').AsString <> '' then NastaviKolicinoGledeNaTermin;
end;

procedure TdlgMiceVr.NastaviKolicinoGledeNaTermin;
var
  difd, difu: Integer;
  enota: string;
begin
  enota := dmMICE.dsMICE_vr.DataSet.FieldByName('ENOTA').AsString;

  if (enota = '') or (enota = 'K')  then Exit;

  if (dtStart.EditText = '') or (dtEnd.EditText = '') or
     (dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime <= dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime)  then
  begin
    difd := 1;
    difu := 1;
  end else
  begin
    difd := DaysBetween(dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime, dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime) + 1;
    difu := HoursBetween(dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime, dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime) + 1;
    if difd <= 0 then difd := 1;
  end;

  if enota = 'D' then
  begin
    if dmMICE.dsMICE_vr.DataSet.FieldByName('KOLICINA').AsInteger <> difd then
    begin
      if not (dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_vr.DataSet.Edit;
      dmMICE.dsMICE_vr.DataSet.FieldByName('KOLICINA').AsInteger := difd;
      IzracunajZnesek;
    end;
  end else
  if enota = 'U' then
  begin
    if dmMICE.dsMICE_vr.DataSet.FieldByName('KOLICINA').AsInteger <> difu then
    begin
      if not (dmMICE.dsMICE_vr.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_vr.DataSet.Edit;
      dmMICE.dsMICE_vr.DataSet.FieldByName('KOLICINA').AsInteger := difu;
      IzracunajZnesek;
    end;
  end;

end;

procedure TdlgMiceVr.edKolicinaExit(Sender: TObject);
begin
  IzracunajZnesek;
end;

procedure TdlgMiceVr.edPartner_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_F2) and (btnSelectPARTNER.Enabled) then btnSelectPARTNER.Click
  else if (Key = VK_DELETE)  and (btnClearPARTNER.Enabled) then btnClearPARTNER.Click;
end;

procedure TdlgMiceVr.edPlacnik_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_F2) and (btnSelectPLACNIK.Enabled) then btnSelectPLACNIK.Click
  else if (Key = VK_DELETE) and (btnClearPLACNIK.Enabled) then btnClearPLACNIK.Click;
end;

procedure TdlgMiceVr.edPopustProcExit(Sender: TObject);
var oldv: Variant;
begin
  if (dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_PROCENT').OldValue = Unassigned)
    then oldv := Null
    else oldv := dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_PROCENT').OldValue;

  //Èe smo spremenili procent pobriši znesek
  if (oldv <> dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_PROCENT').NewValue) then
  begin
    dmMICE.dsMICE_vr.DataSet.FieldByName('POPUST_ZNESEK').NewValue := Null;
  end;
  IzracunajZnesek;
end;

procedure TdlgMiceVr.edPopustVredExit(Sender: TObject);
var oldv: Variant;
begin
  IzracunajProcentPopusta;
  IzracunajZnesek;
end;

procedure TdlgMiceVr.edtPrejemnikiListKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_F2 then btnAlarmPrejenikiAdd.Click
end;

procedure TdlgMiceVr.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // Komentirno, ker je delalo težave - sproži refresh vsega (opazno je bilo pri ceni, ki je ni shranilo Elvira 21.1.2025)
  //dmMICE.dsMICE_vr.DataSet := dmMICE.sqlMICE_vr;
  cbKsPoDnevih.Visible := False;
  cbKsPoDnevih.Checked := False;

  // Sprošèanje PDFviewerja zaradi njegovega timerja èe se sluèajno ustvarjen
  if Assigned(htmlEditorOpomba1Local) then htmlEditorOpomba1Local.ClearPDFViewer;
  if Assigned(htmlEditorOpomba2Local) then htmlEditorOpomba2Local.ClearPDFViewer;
end;

procedure TdlgMiceVr.FormCreate(Sender: TObject);
begin
  memsqlKongresi := dmMICE.sqlKongresiAktivni.SQL.Text;

  if not Assigned(htmlEditorOpomba1Local) then
  begin
    htmlEditorOpomba1Local := TfrmHtmlEditor.Create(tsOpomba1);
    htmlEditorOpomba1Local.BorderStyle := bsNone;
    htmlEditorOpomba1Local.Parent := tsOpomba1;
    htmlEditorOpomba1Local.Align := alClient;
    htmlEditorOpomba1Local.tabPDFPreview.TabVisible := False;
    htmlEditorOpomba1Local.tabHTMLPreview.PageIndex := 0;
    htmlEditorOpomba1Local.pcEditor.TabIndex := 0;
//    htmlEditorOpomba1Local.pcEditor.TabHeight := 1;
    htmlEditorOpomba1Local.tabHTMLEdit.Caption := '';
    htmlEditorOpomba1Local.ToolBar2.Visible := True;
    htmlEditorOpomba1Local.pnlNavigator.Visible := False;
    htmlEditorOpomba1Local.AlignWithMargins := True;
    // Poskrijemo gumbe, ki jih ne potrebujemo
    htmlEditorOpomba1Local.btSave.Visible := False;
    htmlEditorOpomba1Local.btSaveAsPDFstream.Visible := False;
    htmlEditorOpomba1Local.btPDFPrint.Visible := False;
    htmlEditorOpomba1Local.btPrintPDF.Visible := False;
    htmlEditorOpomba1Local.btKonverzija.Visible := False;
    htmlEditorOpomba1Local.btNewTag.Visible := False;
    htmlEditorOpomba1Local.HideAllTabs;
    htmlEditorOpomba1Local.Show;
    htmlEditorOpomba1Local.UseEdgeBrowser_prm := False;  // Deaktivirano zaradi optimizacije, ker se ne uporablja
    htmlEditorOpomba1Local.editorHTML.SetCaret(0,0);
  end;

  if not Assigned(htmlEditorOpomba2Local) then
  begin
    htmlEditorOpomba2Local := TfrmHtmlEditor.Create(tsOpomba2);
    htmlEditorOpomba2Local.BorderStyle := bsNone;
    htmlEditorOpomba2Local.Parent := tsOpomba2;
    htmlEditorOpomba2Local.Align := alClient;
    htmlEditorOpomba2Local.tabPDFPreview.TabVisible := False;
    htmlEditorOpomba2Local.tabHTMLPreview.PageIndex := 0;
    htmlEditorOpomba2Local.pcEditor.TabIndex := 0;
    htmlEditorOpomba2Local.pcEditor.TabHeight := 1;
    htmlEditorOpomba2Local.tabHTMLEdit.Caption := '';
    htmlEditorOpomba2Local.ToolBar2.Visible := True;
    htmlEditorOpomba2Local.pnlNavigator.Visible := False;
    htmlEditorOpomba2Local.AlignWithMargins := True;
    // Poskrijemo gumbe, ki jih ne potrebujemo
    htmlEditorOpomba2Local.btSave.Visible := False;
    htmlEditorOpomba2Local.btSaveAsPDFstream.Visible := False;
    htmlEditorOpomba2Local.btPDFPrint.Visible := False;
    htmlEditorOpomba2Local.btPrintPDF.Visible := False;
    htmlEditorOpomba2Local.btKonverzija.Visible := False;
    htmlEditorOpomba2Local.btNewTag.Visible := False;
    htmlEditorOpomba2Local.HideAllTabs;
    htmlEditorOpomba2Local.Show;
    htmlEditorOpomba2Local.UseEdgeBrowser_prm := False;  // Deaktivirano zaradi optimizacije, ker se ne uporablja
    htmlEditorOpomba2Local.editorHTML.SetCaret(0,0);
  end;
  btRazsiriSkrci.BringToFront;

  dodaniStoritveAi := TStringList.Create;

  if MSSQL then sqlEnota.SQL.Text := StringReplace(sqlEnota.SQL.Text, 'FROM DUAL', ' ', [rfReplaceAll, rfIgnoreCase]);
  sqlEnota.Active := True;


//  PripraviObracunskaEnotaCombo;
end;

procedure TdlgMiceVr.FormShow(Sender: TObject);
var
  lok_id: Integer;
begin
  try
    loadState := True;
    dodaniStoritveAi.Clear;

    if dmMICE.sqlTarifa.Active = False then dmMICE.sqlTarifa.Active := True;

    cxSplitter1.OpenSplitter;

    case TipOperacije of
      0: dlgMiceVr.Caption := 'Dodajanje storitve dogodka';
      1: dlgMiceVr.Caption := 'Urejanje storitve dogodka';
      2: dlgMiceVr.Caption := 'Kopiranje storitve dogodka';
      else dlgMiceVr.Caption := 'Storitev dogodka';
    end;

    dlgMiceVr.cbKsPoDnevih.Visible := (TipOperacije = 0);
    dlgMiceVr.cbKsPoDnevih.Checked := False;

      // Prikaz Partnerja
    if dmMICE.dsMICE_vr.DataSet.FieldByName('PARTNER_ID').AsString <> '' then
    begin
      edPartner_ID.Text := dmMICE.dsMICE_vr.DataSet.FieldByName('PARTNER_ID').AsString;
      edPartner_IME.Text := dmMICE.VrniNazivPartnerja(dmMICE.dsMICE_vr.DataSet.FieldByName('PARTNER_ID').AsString);
    end else
    begin
      edPartner_ID.Text := '';
      edPartner_IME.Text := '';
    end;

    //Prikaz Plaènika
    if dmMICE.dsMICE_vr.DataSet.FieldByName('PLACNIK_ID').AsString <> '' then
    begin
      edPlacnik_ID.Text := dmMICE.dsMICE_vr.DataSet.FieldByName('PLACNIK_ID').AsString;
      edPlacnik_IME.Text := dmMICE.VrniNazivPartnerja(dmMICE.dsMICE_vr.DataSet.FieldByName('PLACNIK_ID').AsString);
    end else
    begin
      edPlacnik_ID.Text := '';
      edPlacnik_IME.Text := '';
    end;

    // Opombe
    if dmMICE.dsMICE_vr.DataSet.FieldByName('OPOMBA').AsString <> '' then
    begin
      htmlEditorOpomba1Local.editorHTML.LoadFromString(dmMICE.dsMICE_vr.DataSet.FieldByName('OPOMBA').AsString);
      htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML := dmMICE.dsMICE_vr.DataSet.FieldByName('OPOMBA').AsString;
      htmlEditorOpomba1Local.tabHTMLPreview.TabVisible := False;
    end else
    begin
      htmlEditorOpomba1Local.editorHTML.LoadFromString('<p>&nbsp;</p>');
      htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML := '<p>&nbsp;</p>';
      htmlEditorOpomba1Local.tabHTMLPreview.TabVisible := False;
    end;

    if dmMICE.dsMICE_vr.DataSet.FieldByName('OPOMBA2').AsString <> '' then
    begin
      htmlEditorOpomba2Local.editorHTML.LoadFromString(dmMICE.dsMICE_vr.DataSet.FieldByName('OPOMBA2').AsString);
      htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML := dmMICE.dsMICE_vr.DataSet.FieldByName('OPOMBA2').AsString;
      htmlEditorOpomba2Local.tabHTMLPreview.TabVisible := False;
    end else
    begin
      htmlEditorOpomba2Local.editorHTML.LoadFromString('<p>&nbsp;</p>');
      htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML := '<p>&nbsp;</p>';
      htmlEditorOpomba2Local.tabHTMLPreview.TabVisible := False;
    end;

    // Zapišem si vsebino opombe za primerjavo na koncu
    memHTML1 := htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML;
    memHTML2 := htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML;

    dmMICE.NaloziVir(dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_TIP_ID').AsString);
  //                   dmMICE.VrniDestinacijoIzStrm(dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsInteger));

    //dmMICE.NaloziLokacijo(dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsString);
//    chkVseLokacije.Checked := False;
//    dmMICE.NaloziLokacijo(dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsString, '', chkVseLokacije.Checked);

    lok_id := dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_LOKACIJA_ID').AsInteger;
    chkVseLokacije.Checked := False;
    PripraviLokacijaCombo;
    if lok_id > 0 then
    begin
      if dmMICE.sqlLokacija.Active and dmMICE.sqlLokacija.Locate('MICE_LOKACIJA_ID', IntToStr(lok_id), []) = False then
      begin
        chkVseLokacije.Checked := True;
      end;
    end;

    PripraviTipPostavitveCombo();
    PripraviStrmCombo(dmMICE.dsMICE_vr.DataSet.FieldByName('MICEGL_AI').AsInteger);

    isEdited := False;

    // Èe gre za dodajanje iz plahte aktivirajmo panel za izbiro/dodajanje kongresa
    if dmMICE.dsMICE_vr.DataSet.Name = 'sqlMICE_vr_edit' then
    begin
      dmMICE.sqlKongresiAktivni.Close;
      if (TipOperacije <> 1 (* Urejanje *) ) then
      begin
        // Pri dodajanju prikažemo samo aktivne kongrese
        dmMICE.sqlKongresiAktivni.SQL.Text := memsqlKongresi + ' WHERE DATUM_URA_DO >= :ZDAJ';
        dmMICE.sqlKongresiAktivni.ParamByName('ZDAJ').AsDateTime := Date;
      end else
      begin
        // Drugaèe pa samo aktualnega ker lahko gledajo za nazaj
        dmMICE.sqlKongresiAktivni.SQL.Text := memsqlKongresi + ' WHERE MICEGL_AI = :MICEGL_AI';
        dmMICE.sqlKongresiAktivni.ParamByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_vr.DataSet.FieldByName('MICEGL_AI').AsInteger;
      end;
      dmMICE.sqlKongresiAktivni.Active := True;

      pnlKongres.Visible := (TipOperacije = 0); // Dodajanje
      if pnlKongres.Visible then pnlKongres.Top := 0;

      pnlKongresInfo.Visible := (TipOperacije <> 0);
      if pnlKongresInfo.Visible then pnlKongresInfo.Top := 0;

      // Pri urejanju iz plahte ne dovolim spremembe kongresa
      cbKongresi.Enabled := (TipOperacije <> 1 (* Urejanje *) );
      btDodajKongres.Visible := (TipOperacije <> 1 (* Urejanje *) );

      btnUrediKongres.Visible := (TipOperacije <> 0);

    end else
    begin
      pnlKongres.Visible := False;
      pnlKongresInfo.Visible := True;
      pnlKongresInfo.Top := 0;
      btnUrediKongres.Visible := False;
    end;

    if btnUrediKongres.Visible
      then lblKOngresInfo.Width := btnUrediKongres.Left - 5
      else lblKOngresInfo.Width := btnUrediKongres.Left + btnUrediKongres.Width - 5;

    PrikaziKongresInfo(dmMICE.dsMICE_vr.DataSet.FieldByName('MICEGL_AI').AsInteger);

    if edtPrejemnikiList.Text = ''
      then btnAlarmPrejenikiAdd.ImageIndex := 0
      else btnAlarmPrejenikiAdd.ImageIndex := 137;

    if dmMICE.dsMICE_vr.DataSet.State in [dsInsert] then
    begin
//      pnlLinkedStor.Visible := False;
//      dmMICE.sqlPovezaneStoritve.Close;
      dmMICE.PripraviPovezaneStoritve(0);
    end else
    begin
//      pnlLinkedStor.Visible := True;
      dmMICE.PripraviPovezaneStoritve(dmMICE.dsMICE_vr.DataSet.FieldByName('MICEVR_AI').AsInteger);
//      PripraviPovezaneStoritve(dmMICE.dsMICE_vr.DataSet.FieldByName('MICEVR_AI').AsInteger);
    end;

    if g_prio_UrejanjeKongresov and (dmMICE.dsMICE_vr.DataSet.FieldByName('FAKTURA_ID').AsInteger = 0) then
    begin
      PripraviPredlogeOpomb;

      dmMICE.dsMICE_vr.DataSet.EnableControls;

      btnUrediKongres.Caption := 'Uredi dogodek';
      btnUrediKongres.OptionsImage.ImageIndex := 431;

      btnAlarmPrejenikiAdd.Enabled := True;
      btnSelectPLACNIK.Enabled := True;
      btnClearPLACNIK.Enabled := True;

      if Assigned(htmlEditorOpomba1Local) then htmlEditorOpomba1Local.editorHTML.ReadOnly := False;
      if Assigned(htmlEditorOpomba2Local) then htmlEditorOpomba2Local.editorHTML.ReadOnly := False;

      chkFaktura.Enabled := MICE_dovoli_nastavi_za_fakt or (edZnesek.Value = 0);

      btLinkStorDodaj.Enabled := True;
      btLinkStorBrisi.Enabled := True;
      btLinkStorPocisti.Enabled := True;
      btMiceVrDodajOp.Enabled := True;

      btnPotrdi.Visible := True;
      btnPreklici.Visible := True;
      btnPreklici.Caption := 'Preklièi';
    end else
    begin
      dmMICE.dsMICE_vr.DataSet.DisableControls;

      btnUrediKongres.Caption := 'Dogodek';
      btnUrediKongres.OptionsImage.ImageIndex := 270;

      btnAlarmPrejenikiAdd.Enabled := False;
      btnSelectPLACNIK.Enabled := False;
      btnClearPLACNIK.Enabled := False;

      if Assigned(htmlEditorOpomba1Local) then htmlEditorOpomba1Local.editorHTML.ReadOnly := True;
      if Assigned(htmlEditorOpomba2Local) then htmlEditorOpomba2Local.editorHTML.ReadOnly := True;

      chkFaktura.Enabled := False;

      btLinkStorDodaj.Enabled := False;
      btLinkStorBrisi.Enabled := False;
      btLinkStorPocisti.Enabled := False;
      btMiceVrDodajOp.Enabled := False;

      btnPotrdi.Visible := False;
      btnPreklici.Visible := True;
      btnPreklici.Caption := 'Zapri';
    end;

    // Potrebno da prikaže v se kontrole v HTML editorju
    Self.Width := 950;
  finally
    LoadState := False;
  end;
end;

procedure TdlgMiceVr.PrikazPopustDaNe();
var
  enab: Boolean;
begin
  // Popust je dovoljen samo, èe je to oznaèeno na storitvi
  if  (dmMICE.dsMICE_vr.DataSet <> Nil) and (Self.Visible) then
  begin
    if dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_VIR_ID').AsString <> '' then
    begin
      dmSQL.Query('SELECT POPUST_DANE FROM MICE_VIR WHERE MICE_VIR_ID = ' + dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_VIR_ID').AsString, 'DBRECEPC');
      enab := (dmSQL.SQL.Fields[0].AsInteger = 1);
      edPopustProc.Enabled := enab;
      edPopustVred.Enabled := enab;
      label14.Enabled := enab;
      label5.Enabled := enab;
      label6.Enabled := enab;
    end;
  end;
end;


procedure TdlgMiceVr.PrikaziKongresInfo(pGlID: Integer);
var
  s: string;
begin
  if pGlID > 0 then
  begin
    dmSQL.Query('SELECT MICE_GL.NAZIV AS KONGRES_NAZIV, MICE_GL.DATUM_URA_OD, MICE_GL.DATUM_URA_DO, PARTNER.NAZIV AS PARTNER_NAZIV, MICE_GL.STATUS ' +
                'FROM MICE_GL ' +
                'LEFT JOIN PARTNER ON PARTNER.PARTNER_ID = MICE_GL.PARTNER_ID ' +
                'WHERE MICEGL_AI = ' + IntToStr(pGlID), 'DBRECEPC');
    if not dmSQL.Prazno then
    begin
      lblKOngresInfo.Caption := 'Dogodek: ' + UpperCase(dmSQL.SQL.FieldByName('KONGRES_NAZIV').AsString) +
                                ' • ' + ' poteka od: ' +  FormatDateTime('dd.mm.yyyy hh:nn', dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime) +
                                ' do ' +  FormatDateTime('dd.mm.yyyy hh:nn', dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime) +
                                ' • ' + ' Partner: ' + dmSQL.SQL.FieldByName('PARTNER_NAZIV').AsString;
      case dmSQL.SQL.FieldByName('STATUS').AsInteger of
        1: s:= 'Ponudba';
        2: s:= 'V teku';
        3: s:= 'Potrjena';
        4: s:= 'Stornirano';
        else s:= ''
      end;
      if s <> '' then lblKOngresInfo.Caption := lblKOngresInfo.Caption + ' • ' + ' Status: ' + UpperCase(s);
    end
    else lblKOngresInfo.Caption := '';
  end
  else lblKOngresInfo.Caption := '';
end;

procedure TdlgMiceVr.PripraviTipPostavitveCombo;
//var
//  listaPostavitev: TStringList;
//  i: Integer;
begin
//  cbTipPostavitve.Properties.Items.Clear;
//  cbTipPostavitve.Properties.Items.Add('');
//  if MICE_tip_postavitve_prostora_prm <> '' then
//  begin
//    listaPostavitev := TStringList.Create;
//    SplitStringToStringList(',', MICE_tip_postavitve_prostora_prm, listaPostavitev);
//    for i := 0 to listaPostavitev.Count -1 do
//    begin
//      cbTipPostavitve.Properties.Items.Add(listaPostavitev[i]);
//    end;
//    cbTipPostavitve.Properties.DropDownRows := listaPostavitev.Count + 1;
//  end;
end;

procedure TdlgMiceVr.PripraviObracunskaEnotaCombo;
begin
  cbEnota.Properties.Items.Clear;
  cbEnota.Properties.Items.AddObject('Dan', TObject('D'));
  cbEnota.Properties.Items.AddObject('Ura', TObject('U'));
  cbEnota.Properties.Items.AddObject('Poljubno', TObject(' '));
end;

procedure TdlgMiceVr.PripraviStrmCombo(pGlID: Integer);
var
  listaPostavitev: TStringList;
  i: Integer;
begin
  dmMICE.sqlStrMestoDest.Close;
  if pGlID > 0 then
  begin
    dmSQL.Query('SELECT OCE_STRM_ID ' +
                'FROM POGODBA  ' +
                'LEFT JOIN MICE_GL ON POGODBA.POGODBA_ID = MICE_GL.POGODBA_ID  WHERE ' +
                'MICEGL_AI = '  + IntToStr(pGlID), 'DBRECEPC');
    if not dmSQL.Prazno then
    begin
      dmMICE.sqlStrMestoDest.ParamByName('DESTINACIJA_ID').AsInteger :=  dmSQL.SQL.Fields[0].AsInteger;
      dmMICE.sqlStrMestoDest.Active := True;
    end;
  end;
end;

procedure TdlgMiceVr.RazprsiStoritevPoDnevih(pMiceVrAi: Integer);
var
  varCopyData: Variant;
  i, new_ai: Integer;
  sql, sqlWhere: string;
  dt1, dt2: TDateTime;
  d1, d2, d: TDate;
  t1, t2: TTime;
begin

  dt1 := dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_OD').AsDateTime;
  dt2 := dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime;
  d1 := DateOf(dt1);
  d2 := DateOf(dt2);
  t1 := Frac(dt1);
  t2 := Frac(dt2);

  if d1 = d2 then Exit;
  if t1 > t2 then Exit;

  varCopyData := VarArrayCreate([0, dmMICE.dsMICE_vr.DataSet.FieldCount - 1], varVariant);
  d := IncDay(d1, 1);  // Zaènemo z drugim dnevom. Prvega bomo samo spremenili
  while d <= d2 do
  begin
    for i := 0 to dmMICE.dsMICE_vr.DataSet.FieldCount - 1 do
    begin
      if dmMICE.dsMICE_vr.DataSet.Fields[i].FieldName = 'MICEVR_AI' then
      begin
        new_ai := dmMICE.VrniMICE_VR_AI;
        varCopyData[i] := new_ai;
        dodaniStoritveAi.Add(IntToStr(new_ai));
      end
      else if dmMICE.dsMICE_vr.DataSet.Fields[i].FieldName = 'DATUM_URA_OD' then varCopyData[i] := d + t1
      else if dmMICE.dsMICE_vr.DataSet.Fields[i].FieldName = 'DATUM_URA_DO' then varCopyData[i] := d + t2
      else varCopyData[i] := dmMICE.dsMICE_vr.DataSet.Fields[i].Value;
    end;

    // Dodamo skopiran zapis
    dmMICE.dsMICE_vr.DataSet.Append;
    for i := 0 to dmMICE.dsMICE_vr.DataSet.FieldCount - 1 do
      dmMICE.dsMICE_vr.DataSet.Fields[i].Value := varCopyData[i];
    dmMICE.dsMICE_vr.DataSet.Post;

    d := IncDay(d, 1);
  end;
  // Naredimo update prvega dneva
  if dmMICE.dsMICE_vr.DataSet.Locate('MICEVR_AI', pMiceVrAi, []) then
  begin
    dmMICE.dsMICE_vr.DataSet.Edit;
    dmMICE.dsMICE_vr.DataSet.FieldByName('DATUM_URA_DO').AsDateTime := (d1 + t2);
    dmMICE.dsMICE_vr.DataSet.Post;
  end;

end;

procedure TdlgMiceVr.PripraviPovezaneStoritve(pVrID: Integer);
begin

end;

procedure TdlgMiceVr.ShraniPovezaneStoritve(pVrID: Integer);
begin

end;


procedure TdlgMiceVr.PripraviPredlogeOpomb;
var
  dmSQL1: TdmSQL;
  mi: TMenuItem;
  f: string;
begin
  dmSQL1 := TdmSQL.Create(Self);
  try
    f := '';
    if cbTip.EditValue <> Null then f := ' OR FILTER2 = ' + IntToStr(Integer(cbTip.EditValue));
    // TIP_NAST = 2 nastavitve predlog opomb
    dmSQL1.Query('SELECT MICE_NASTAVITEV_AI, NAZIV FROM MICE_NASTAVITVE WHERE TIP_NAST = 2 AND (FILTER1 = 0 OR FILTER1 = 2) AND (FILTER2 = 0 ' + f + ') AND V_UPORABI = 1 ORDER BY SORT', 'DBRECEPC');

    pmOpombePredloga.Items.Clear;
    if not dmSQL1.Prazno then
    begin
      while not dmSQL1.SQL.Eof do
      begin
        mi := TMenuItem.Create(pmOpombePredloga);
        mi.Caption := dmSQL1.SQL.FieldByName('NAZIV').AsString;
        mi.Name := 'PREDLOGA' + dmSQL1.SQL.FieldByName('MICE_NASTAVITEV_AI').AsString;
        mi.GroupIndex := 1;
        mi.OnClick := pmOpombepredlogaNASLOVClick;
        pmOpombePredloga.Items.Add(mi);
        dmSQL1.SQL.Next;
      end;
    end else
    begin
      mi := TMenuItem.Create(pmOpombePredloga);
      mi.Caption := 'Nobena predloga opomb ni nastavljena';
      mi.Name := 'PRAZNO';
      mi.GroupIndex := 1;
      pmOpombePredloga.Items.Add(mi);
    end;
  finally
    FreeAndNil(dmSQL1);
  end;
end;


procedure TdlgMiceVr.pmOpombepredlogaNASLOVClick(Sender: TObject);
var
  i, recId, dokId, predlogaAi, tip_posiljanja: Integer;
  predlogaMeni: string;
  dmSQL1: TdmSQL;
  s: WideString;
begin

  // Katera predloga je bila izbrana
  predlogaMeni := (Sender as TMenuItem).Name;
  if not predlogaMeni.StartsWith('PREDLOGA') then Exit;
  predlogaAi := StrToInt(predlogaMeni.Substring(8));

  if (predlogaAi > 0) then
  begin
    dmSQL1 := TdmSQL.Create(Self);
    try
      dmSQL1.Query('SELECT OPIS FROM MICE_NASTAVITVE WHERE MICE_NASTAVITEV_AI = ' + IntToStr(predlogaAi) , 'DBRECEPC');
      s := '';
      if not dmSQL1.Prazno then
      begin
        s := dmSQL1.SQL.Fields[0].AsWideString;
      end;
      if pcMiceVrNoga.TabIndex = 0 then // Opomba 1
      begin
        if Assigned(htmlEditorOpomba1Local) then
        begin
          htmlEditorOpomba1Local.editorHTML.AddHTMLAtCursor(s); //.LoadFromString(s);
  //        htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML := s;
        end;
      end
      else if pcMiceVrNoga.TabIndex = 1 then // Opomba 2
      begin
        if Assigned(htmlEditorOpomba2Local) then
        begin
          htmlEditorOpomba2Local.editorHTML.AddHTMLAtCursor(s);
  //        htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML := s;
        end;
      end;
    finally
      FreeAndNil(dmSQL1);
    end;
  end;
end;


end.
