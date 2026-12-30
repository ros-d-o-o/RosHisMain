unit DialogMiceGl;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinOffice2010Silver, cxColorComboBox, cxDBColorComboBox, System.DateUtils, cxCheckBox, cxImage, cxSplitter,
  FormHtmlEditor, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid, Vcl.ComCtrls, cxDBExtLookupComboBox, System.UITypes;

type
  TdlgMiceGl = class(TForm)
    Label1: TLabel;
    cbJS: TcxDBLookupComboBox;
    pnlButtons: TPanel;
    btnPotrdi: TcxButton;
    btnPreklici: TcxButton;
    Label6: TLabel;
    edNaziv: TcxDBTextEdit;
    pnlData: TPanel;
    Label7: TLabel;
    Label8: TLabel;
    dtStart: TcxDBDateEdit;
    dtEnd: TcxDBDateEdit;
    Label9: TLabel;
    edPlacnik_ID: TcxTextEdit;
    edPlacnik_IME: TcxTextEdit;
    btnSelectPLACNIK: TcxButton;
    btnClearPLACNIK: TcxButton;
    Label10: TLabel;
    edPartner_ID: TcxTextEdit;
    edPartner_IME: TcxTextEdit;
    btnSelectPARTNER: TcxButton;
    btnClearPARTNER: TcxButton;
    Label38: TLabel;
    cbStatus: TcxDBLookupComboBox;
    Label4: TLabel;
    pnlPogodba: TPanel;
    Label5: TLabel;
    edPogodba_ID: TcxTextEdit;
    edPogodba_IME: TcxTextEdit;
    btnSelectPOGODBA: TcxButton;
    btnClearPOGODBA: TcxButton;
    Label11: TLabel;
    clrBarva: TcxDBColorComboBox;
    Label12: TLabel;
    edKon_oseba: TcxDBTextEdit;
    Label13: TLabel;
    edKon_email: TcxDBTextEdit;
    Label14: TLabel;
    edKon_telefon: TcxDBTextEdit;
    edDN_ID: TcxTextEdit;
    edDN_IME: TcxTextEdit;
    btnSelectDN: TcxButton;
    btnClearDN: TcxButton;
    chkVidnoNaPlahti: TcxDBCheckBox;
    Label2: TLabel;
    dtOpcija: TcxDBDateEdit;
    imgStatus: TcxImage;
    Label3: TLabel;
    edStOseb: TcxDBTextEdit;
    cxSplitter1: TcxSplitter;
    pnlOpombeHTML: TPanel;
    btRazsiriSkrci: TcxButton;
    pnlMiceGlPlacniki: TPanel;
    grd_mice_gl_placniki: TcxGrid;
    grd_mice_gl_placniki_tv: TcxGridDBTableView;
    grd_mice_gl_placniki_lv: TcxGridLevel;
    grd_mice_gl_placniki_tvMICEGL_AI: TcxGridDBColumn;
    grd_mice_gl_placniki_tvPLACNIK_ID: TcxGridDBColumn;
    grd_mice_gl_placniki_tvKON_OSEBA: TcxGridDBColumn;
    grd_mice_gl_placniki_tvKON_EMAIL: TcxGridDBColumn;
    grd_mice_gl_placniki_tvKON_TEL: TcxGridDBColumn;
    grd_mice_gl_placniki_tvV_UPORABI: TcxGridDBColumn;
    grd_mice_gl_placniki_tvNAZIV: TcxGridDBColumn;
    pnlMiceGlPlacila: TPanel;
    Panel1: TPanel;
    btMicePlaciloUredi: TcxButton;
    btMicePlaciloBrisi: TcxButton;
    grdPlacila: TcxGrid;
    grdPlacila_tv: TcxGridDBTableView;
    grdPlacila_tvTIP_VNOSA_NAZIV: TcxGridDBColumn;
    grdPlacila_tvMICEPLACILO_AI: TcxGridDBColumn;
    grdPlacila_tvMICEGL_AI: TcxGridDBColumn;
    grdPlacila_tvPOGODBA_ID: TcxGridDBColumn;
    grdPlacila_tvPARTNER_ID: TcxGridDBColumn;
    grdPlacila_tvPARTNER_NAZIV: TcxGridDBColumn;
    grdPlacila_tvZAHTEVANO: TcxGridDBColumn;
    grdPlacila_tvZNESEK: TcxGridDBColumn;
    grdPlacila_tvKORISCENO: TcxGridDBColumn;
    grdPlacila_tvDATUM_PLAC: TcxGridDBColumn;
    grdPlacila_tvFAKTURA_ID: TcxGridDBColumn;
    grdPlacila_tvVALUTA_ID: TcxGridDBColumn;
    grdPlacila_tvSKLIC: TcxGridDBColumn;
    grdPlacila_tvOSEBA_ID: TcxGridDBColumn;
    grdPlacila_tvDATUM_KREIRANJA: TcxGridDBColumn;
    grdPlacila_tvSPREMENIL_ID: TcxGridDBColumn;
    grdPlacila_tvDATUM_SPREMEMBE: TcxGridDBColumn;
    grdPlacila_tvTIP_VNOSA: TcxGridDBColumn;
    grdPlacila_tvPROCENT: TcxGridDBColumn;
    grdPlacila_tvTEKST: TcxGridDBColumn;
    grdPlacila_tvMGUID: TcxGridDBColumn;
    grdPlacila_lv: TcxGridLevel;
    pmMicePlacila: TPopupMenu;
    pmniMiceDodajZahtevek: TMenuItem;
    pmniMiceDodajPlacilo: TMenuItem;
    btMicePlaciloDodaj: TcxButton;
    Label15: TLabel;
    cbStrMesto: TcxDBExtLookupComboBox;
    pcMiceGlNoga: TPageControl;
    tsOpomba1: TTabSheet;
    tsOpomba2: TTabSheet;
    tsPlacniki: TTabSheet;
    tsPlacila: TTabSheet;
    btMiceGlDodajOp1: TcxButton;
    pmOpombePredloga: TPopupMenu;
    pmOpombepredlogaNASLOV: TMenuItem;
    MenuItem11: TMenuItem;
    M1: TMenuItem;
    M2: TMenuItem;
    lblSkrbnikInfo: TLabel;
    btPopraviDatume: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btnPrekliciClick(Sender: TObject);
    procedure btnPotrdiClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSelectPARTNERClick(Sender: TObject);
    procedure edPartner_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edPlacnik_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnClearPARTNERClick(Sender: TObject);
    procedure btnClearPLACNIKClick(Sender: TObject);
    procedure btnSelectPLACNIKClick(Sender: TObject);
    procedure btnSelectPOGODBAClick(Sender: TObject);
    procedure btnClearPOGODBAClick(Sender: TObject);
    procedure edPogodba_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edKon_emailExit(Sender: TObject);
    procedure dtStartKeyPress(Sender: TObject; var Key: Char);
    procedure btnSelectDNClick(Sender: TObject);
    procedure btnClearDNClick(Sender: TObject);
    procedure edDN_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure NaloziSlikoStatusa(pStatusID: Variant; var pImage: TcxImage);
    procedure cbStatusPropertiesChange(Sender: TObject);
    procedure cxSplitter1AfterClose(Sender: TObject);
    procedure cxSplitter1AfterOpen(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btRazsiriSkrciClick(Sender: TObject);
    procedure grd_mice_gl_placniki_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure btMicePlaciloBrisiClick(Sender: TObject);
    procedure btMicePlaciloUrediClick(Sender: TObject);
    procedure pmniMiceDodajZahtevekClick(Sender: TObject);
    procedure pmniMiceDodajPlaciloClick(Sender: TObject);
    procedure PripraviStrmCombo(pPogodbaID: Integer);
    procedure pmOpombepredlogaNASLOVClick(Sender: TObject);
    procedure pcMiceGlNogaChange(Sender: TObject);
    procedure dtStartExit(Sender: TObject);
    procedure dtEndExit(Sender: TObject);
    procedure btPopraviDatumeClick(Sender: TObject);
  private
    { Private declarations }
    var memOpomba1HTML, memOpomba2HTML: string;
    var htmlEditorOpomba1Local, htmlEditorOpomba2Local: TfrmHtmlEditor;
    procedure PripraviPredlogeOpomb;
    procedure OsveziGumbePlacila;
    {$IFNDEF PROGRAM_PRODAJA} const g_prio_UrejanjeKongresov = False; {$ENDIF}
  public
    { Public declarations }
    pPogodbaID: Integer;
    pTipOperacije : integer; //0 = dodajanje, 1 = edit, 2 = copy, 3 = Readonly
    isEdited: Boolean;
    pVirKlica: Integer;  // 0 = iz pogodbe, 1 = iz plahte, 2 = iz Knjiženja avansov
    function NajdiNaslednjoBarvo(): TColor;
  end;

var
  dlgMiceGl: TdlgMiceGl;

implementation

{$R *.dfm}

uses {$IFDEF PROGRAM_PRODAJA}
       Globals1, DialogNaborPogodba, DialogMicePlacila, FormStyles,
     {$ELSE}
       Globals,
     {$ENDIF}
      FormStylesRcp, DataMICE, DataSQL, UnitListeREC;


// Èe bomo delali urejanje skozi plahto je enako kot pri storitvah potrebno handlat razliène datasete.
// Za ta namen je že pripravljen query dmMICE.sqlMICE_gl_edit ni pa še implementirano prekljapljanje!!!
// dmMICE.sqlMICE_gl _> dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').

procedure TdlgMiceGl.btMicePlaciloBrisiClick(Sender: TObject);
var msg: string;
begin
  if dmMICE.dsMICEPlacila.DataSet.RecordCount > 0 then
  begin
    if dmMICE.dsMicePlacila.DataSet.FieldByName('TIP_VNOSA').AsInteger = 0
      then msg := 'Ali ste preprièani, da želite izbrisati izbrani zahtevek?'
      else msg := 'Ali ste preprièani, da želite izbrisati izbrano plaèilo?';
    if MessageDlg(msg, mtWarning,[mbYes,mbNo],0) = mrYes then
    begin
      dmMICE.dsMicePlacila.DataSet.Delete;
      OsveziGumbePlacila;
    end;
  end;
end;

procedure TdlgMiceGl.btMicePlaciloUrediClick(Sender: TObject);
begin

  if (not Assigned(dmMICE.dsMICEPlacila.DataSet)) or
     dmMICE.dsMICEPlacila.DataSet.IsEmpty then Exit;

  {$IFDEF PROGRAM_PRODAJA}

  dmMICE.dsMICEPlacila.DataSet.Edit;
  dlgMicePlacila.ShowModal;
  if dlgMicePlacila.isEdited then
  begin
    dmMICE.dsMICEPlacila.DataSet.Refresh;
  end;

  {$ENDIF}
end;

procedure TdlgMiceGl.btnClearDNClick(Sender: TObject);
begin
  edDN_ID.Text := '';
  edDN_IME.Text := '';

  if not (dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_gl.DataSet.Edit;
  dmMICE.dsMICE_gl.DataSet.FieldByName('DN_ID').AsVariant := Null;
end;

procedure TdlgMiceGl.btnClearPARTNERClick(Sender: TObject);
begin
  edPartner_ID.Text := '';
  edPartner_IME.Text := '';

  if not (dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_gl.DataSet.Edit;
  dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').AsVariant := Null;
end;

procedure TdlgMiceGl.btnClearPLACNIKClick(Sender: TObject);
begin
  edPlacnik_ID.Text := '';
  edPlacnik_IME.Text := '';
  if not (dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_gl.DataSet.Edit;
  dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').AsVariant := Null;
end;

procedure TdlgMiceGl.btnClearPOGODBAClick(Sender: TObject);
begin
  edPogodba_ID.Text := '';
  edPogodba_IME.Text := '';
  lblSkrbnikInfo.Caption := '';
  PripraviStrmCombo(0);
  if not (dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_gl.DataSet.Edit;
  dmMICE.dsMICE_gl.DataSet.FieldByName('POGODBA_ID').AsVariant := Null;
end;

//procedure TdlgMiceGl.btnPotrdiClick(Sender: TObject);
//var
//  qryCheck: TFDQuery;
//  pogodbaDatumOd, pogodbaDatumDo: TDateTime;
//
//  timeStart, timeEnd, timeStartNew, timeEndNew, maxTimeEnd: TDateTime;
//  diff: Int64;
//  sqlFnd, sqlUpd: TFDQuery;
//  htmlOpomba1, htmlOpomba2: WideString;
//  oldPartnerId, newPartnerId: Integer;
//begin
//
//  // Kontrole pred postom
//  if dmMICE.dsMICE_gl.DataSet.FieldByName('NAZIV').AsString = '' then
//  begin
//    ShowMessage('Naziv dogodka je obvezen podatek!');
//    dmMICE.dsMICE_gl.DataSet.FieldByName('NAZIV').FocusControl;
//    Exit;
//  end;
//  if dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').AsDateTime = 0 then // StrToDateTime('30.12.1899', GlobalFormatSettings) then
//  begin
//    ShowMessage('Zaèetni èas ne sme biti prazen!');
//    dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').FocusControl;
//    Exit;
//  end;
//  if dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').AsDateTime = 0 then //StrToDateTime('30.12.1899', GlobalFormatSettings) then
//  begin
//    ShowMessage('Konèni èas ne sme biti prazen!');
//    dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').FocusControl;
//    Exit;
//  end;
//  if dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').AsDateTime < dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').AsDateTime then
//  begin
//    ShowMessage('Zaèetni èas ne more biti veèji od konènega!');
//    dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').FocusControl;
//    Exit;
//  end;
//// WHEN 1 THEN 'Ponudba'
//// WHEN 2 THEN 'V teku'
//// WHEN 3 THEN 'Potrjena'
//// WHEN 4 THEN 'Stornirano'
//  if (not (dmMICE.dsMICE_gl.DataSet.FieldByName('STATUS').AsInteger in [3,4])) and  // Za statusa 'Potrjena' in 'Stornirano' ne delamo kontrole datuma
//     (dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_OPCIJE').AsDateTime = 0) then // StrToDateTime('30.12.1899', GlobalFormatSettings)) then
//  begin
//    if dmMICE.dsMICE_gl.DataSet.FieldByName('STATUS').AsInteger = 1   //'Ponudba'
//      then ShowMessage('Za ponudbo je datum opcije obvezen!')
//    else if dmMICE.dsMICE_gl.DataSet.FieldByName('STATUS').AsInteger = 2  //'V teku'
//     then ShowMessage('Rok naroèila/plaèila je obvezen!');
//    dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_OPCIJE').FocusControl;
//    Exit;
//  end;
//  if dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').AsInteger = 0 then
//  begin
//    ShowMessage('Partner je obvezen podatek!');
//    dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').FocusControl;
//    Exit;
//  end;
//  if dmMICE.dsMICE_gl.DataSet.FieldByName('KON_EMAIL').AsString = '' then
//  begin
//    ShowMessage('Email naslov je obvezen podatek!');
//    dmMICE.dsMICE_gl.DataSet.FieldByName('KON_EMAIL').FocusControl;
//    Exit;
//  end;
//  if dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').AsInteger = 0 then
//  begin
//    ShowMessage('Plaènik je obvezen podatek!');
//    dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').FocusControl;
//    Exit;
//  end;
//  if dmMICE.dsMICE_gl.DataSet.FieldByName('STRM_ID').AsInteger = 0 then
//  begin
//    ShowMessage('Nosilno stroškovno mesto je obvezen podatek!');
//    dmMICE.dsMICE_gl.DataSet.FieldByName('STRM_ID').FocusControl;
//    Exit;
//  end;
//
//  // Pri spremembi zaèetnega èasa v glavi popravimo èas na storitvah in konèni èas na glavi
//  if (dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').OldValue <> dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').Value) and
//     ((dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').OldValue <> Null) and (dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').Value <> Null)) and
//     (not (dmMICE.dsMICE_gl.DataSet.State in [dsInsert])) then
//  begin
//
//    maxTimeEnd := 0;
//    diff := MinutesBetween(dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').OldValue, dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').Value);
//    // MinutesBetween vrne samo razliko, ne pa tudi +/- zato je treba roèno nastavit
//    if dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').OldValue > dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').Value
//      then diff := diff * -1;
//
//    dmSQL.Query('SELECT * FROM MICE_VR WHERE MICEGL_AI = ' + dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsString, 'DBRECEPC');
//    if not dmSQL.Prazno then
//    begin
//      if MessageDlg('Spremenili ste zaèetni èas na glavi dogodka!' + sLineBreak + sLineBreak +
//                    'Ali želite premakniti tudi èase na storitvah?', mtWarning,[mbYes,mbNo],0) = mrYes then
//      begin
//        sqlFnd := TFDQuery.Create(nil);
//        sqlFnd.ConnectionName := 'DBRECEPC';
//        sqlUpd := TFDQuery.Create(nil);
//        sqlUpd.ConnectionName := 'DBRECEPC';
//
//        try
//          sqlFnd.SQL.Text := 'SELECT DATUM_URA_OD, DATUM_URA_DO FROM MICE_VR WHERE MICEVR_AI = :MICEVR_AI';
//          sqlUpd.SQL.Text := 'UPDATE MICE_VR SET DATUM_URA_OD = :DATUM_URA_OD, DATUM_URA_DO = :DATUM_URA_DO, DATUM_SPREMEMBE = :DATUM_SPREMEMBE, SPREMENIL_ID = :SPREMENIL_ID WHERE MICEVR_AI = :MICEVR_AI';
//
//          while not dmSQL.SQL.Eof do
//          begin
//            sqlFnd.Close;
//            sqlFnd.ParamByName('MICEVR_AI').AsInteger := dmSQL.SQL.FieldByName('MICEVR_AI').AsInteger;
//            sqlFnd.Active := True;
//            if sqlFnd.RecordCount > 0 then
//            begin
//              timeStart := sqlFnd.FieldByName('DATUM_URA_OD').AsDateTime;
//              timeEnd := sqlFnd.FieldByName('DATUM_URA_DO').AsDateTime;
//
//              timeStartNew := IncMinute(timeStart, diff);
//              timeEndNew := IncMinute(timeEnd, diff);
//              if maxTimeEnd < timeEndNew then maxTimeEnd := timeEndNew;
//
//              sqlUpd.Close;
//              sqlUpd.ParamByName('MICEVR_AI').AsInteger := dmSQL.SQL.FieldByName('MICEVR_AI').AsInteger;
//              sqlUpd.ParamByName('DATUM_URA_OD').AsDateTime := timeStartNew;
//              sqlUpd.ParamByName('DATUM_URA_DO').AsDateTime := timeEndNew;
//              sqlUpd.ParamByName('DATUM_SPREMEMBE').AsDateTime := Now;
//              sqlUpd.ParamByName('SPREMENIL_ID').AsInteger := tekocaoseba;
//              sqlUpd.ExecSQL;
//
//            end;
//            dmSQL.SQL.Next;
//          end;
//
//          // Premaknimo še konèni èas na glavi:
//          // - èe uporabnik ni roèno spremenil konènega èasa
//          // - samo èe imamo kake storitve
//          if (dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').OldValue = dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').Value) then
//          begin
//            timeEnd := dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').AsDateTime;
//            timeEndNew := IncMinute(timeEnd, diff);
//            // Èe je konèni èas glave manjši kot je zadnji èas storitve naredimo korekcijo, da bo enak
//            if timeEndNew <> maxTimeEnd then timeEndNew := maxTimeEnd;
//
//            if not (dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_gl.DataSet.Edit;
//            dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').AsDateTime := timeEndNew;
//          end;
//        finally
//          FreeAndNil(sqlFnd);
//          FreeAndNil(sqlUpd);
//        end;
//      end;
//    end;
//  end;
//
//  // Zamenjal se je PARTNER -> zamenjaj ga na vseh storitvah
//  oldPartnerId := StrToIntDef(VarToStr(dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').OldValue), 0);
//  newPartnerId := dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').AsInteger;
//  if (oldPartnerId <> newPartnerId) and
//     (not (dmMICE.dsMICE_gl.DataSet.State in [dsInsert])) then
//  begin
//    sqlUpd := TFDQuery.Create(nil);
//    try
//      sqlUpd.ConnectionName := 'DBRECEPC';
//      // Sprememba partnerja
//      sqlUpd.SQL.Text := 'UPDATE MICE_VR SET PARTNER_ID = :PARTNER_ID, DATUM_SPREMEMBE = :DATUM_SPREMEMBE, SPREMENIL_ID = :SPREMENIL_ID WHERE MICEGL_AI = :MICEGL_AI';
//      sqlUpd.ParamByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
//      sqlUpd.ParamByName('DATUM_SPREMEMBE').AsDateTime := Now;
//      sqlUpd.ParamByName('SPREMENIL_ID').AsInteger := tekocaoseba;
//      sqlUpd.ParamByName('PARTNER_ID').AsInteger := newPartnerId;
//      sqlUpd.ExecSQL;
//      // Kontrola samo èe je prejšnji partner obstajal (ni bil Null/0)
//      if oldPartnerId > 0 then
//      begin
//        sqlUpd.SQL.Text := 'SELECT COUNT(PLACNIK_ID) FROM MICE_VR WHERE MICEGL_AI = :MICEGL_AI AND PLACNIK_ID = :PLACNIK_ID';
//        sqlUpd.ParamByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
//        sqlUpd.ParamByName('PLACNIK_ID').AsInteger := oldPartnerId;
//        sqlUpd.Active := True;
//        if sqlUpd.Fields[0].AsInteger > 0 then
//        begin
//          sqlUpd.Close;
//          if (MessageDlg('Obstajajo storitve, ki imajo plaènika enakega kot partnerja.' + sLineBreak +
//                         'Ali želiš, da se na vseh storitvah Plaènik izenaèi z novim Partnerjem?', mtConfirmation, mbYesNo, 0) = mrYes) then
//          begin
//            sqlUpd.SQL.Text := 'UPDATE MICE_VR SET PLACNIK_ID = :NEW_PLACNIK_ID, DATUM_SPREMEMBE = :DATUM_SPREMEMBE, SPREMENIL_ID = :SPREMENIL_ID WHERE MICEGL_AI = :MICEGL_AI AND PLACNIK_ID = :OLD_PLACNIK_ID';
//            sqlUpd.ParamByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
//            sqlUpd.ParamByName('NEW_PLACNIK_ID').AsInteger := newPartnerId;
//            sqlUpd.ParamByName('DATUM_SPREMEMBE').AsDateTime := Now;
//            sqlUpd.ParamByName('SPREMENIL_ID').AsInteger := tekocaoseba;
//            sqlUpd.ParamByName('OLD_PLACNIK_ID').AsInteger := oldPartnerId;
//            sqlUpd.ExecSQL;
//          end;
//        end;
//      end;
//    finally
//      FreeAndNil(sqlUpd);
//    end;
//  end;
//
//  htmlOpomba1 := dmMICE.PocistiHTML(htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML);
//  if memOpomba1HTML <> htmlOpomba1 then
//  begin
//    if (dmMICE.dsMICE_gl.DataSet.State in [dsInsert, dsEdit]) = False then dmMICE.dsMICE_gl.DataSet.Edit;
//    if (htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML <> '<p>&nbsp;</p>') and (htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML <> '<body><p>&nbsp;</p></body>')
//      then dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA').AsWideString := htmlOpomba1
//      else dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA').AsWideString := '';
//  end;
//
//  htmlOpomba2 := dmMICE.PocistiHTML(htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML);
//  if memOpomba2HTML <> htmlOpomba2 then
//  begin
//    if (dmMICE.dsMICE_gl.DataSet.State in [dsInsert, dsEdit]) = False then dmMICE.dsMICE_gl.DataSet.Edit;
//    if (htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML <> '<p>&nbsp;</p>') and (htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML <> '<body><p>&nbsp;</p></body>')
//      then dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA2').AsWideString := htmlOpomba2
//      else dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA2').AsWideString := '';
//  end;
//
//
//  try
//    if dmMICE.dsMICE_gl.DataSet.State in [dsInsert] then
//    begin
//      dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger := dmMICE.VrniMICE_GL_AI;
//    end;
//
//    if dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert] then
//    begin
//      isEdited := True;
//      dmMICE.dsMICE_gl.DataSet.Post;
//    end;
//
//    if dmMICE.sqlMiceGlPlacniki.State in [dsEdit] then
//    begin
//      dmMICE.sqlMiceGlPlacniki.Post;
//      dmMICE.sqlMiceGlPlacniki.ApplyUpdates(-1);
//      dmMICE.sqlMiceGlPlacniki.CommitUpdates;
//    end;
//
//    modalResult := mrOK;
//  except
//    on E: EFDDBEngineException do
//    begin
//      if E.Kind = ekUKViolated then
//        ShowMessage('Podvojen vnos. Popravite podatke!')
//      else
//        ShowMessage('Napaka baze podatkov: ' + E.Message);
//    end;
//    on E: Exception do
//    begin
//      ShowMessage('Napaka: ' + E.Message);
//    end;
//  end;
//
//end;

procedure TdlgMiceGl.btnPotrdiClick(Sender: TObject);
var
  timeStart, timeEnd, timeStartNew, timeEndNew, maxTimeEnd: TDateTime;
  diff: Int64;
  sqlVr, sqlUpd: TFDQuery;
  htmlOpomba1, htmlOpomba2: WideString;
  oldPartnerId, newPartnerId, miceGlId: Integer;
  isInsert, premakniStoritve, izenaciPlacnika, startedTx: Boolean;
  conn: TFDCustomConnection;
begin

  // Kontrole pred postom
  if dmMICE.dsMICE_gl.DataSet.FieldByName('NAZIV').AsString = '' then
  begin
    ShowMessage('Naziv dogodka je obvezen podatek!');
    dmMICE.dsMICE_gl.DataSet.FieldByName('NAZIV').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').AsDateTime = 0 then // StrToDateTime('30.12.1899', GlobalFormatSettings) then
  begin
    ShowMessage('Zaèetni èas ne sme biti prazen!');
    dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').AsDateTime = 0 then //StrToDateTime('30.12.1899', GlobalFormatSettings) then
  begin
    ShowMessage('Konèni èas ne sme biti prazen!');
    dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').AsDateTime < dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').AsDateTime then
  begin
    ShowMessage('Zaèetni èas ne more biti veèji od konènega!');
    dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').FocusControl;
    Exit;
  end;
// WHEN 1 THEN 'Ponudba'
// WHEN 2 THEN 'V teku'
// WHEN 3 THEN 'Potrjena'
// WHEN 4 THEN 'Stornirano'
  if (not (dmMICE.dsMICE_gl.DataSet.FieldByName('STATUS').AsInteger in [3,4])) and  // Za statusa 'Potrjena' in 'Stornirano' ne delamo kontrole datuma
     (dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_OPCIJE').AsDateTime = 0) then // StrToDateTime('30.12.1899', GlobalFormatSettings)) then
  begin
    if dmMICE.dsMICE_gl.DataSet.FieldByName('STATUS').AsInteger = 1   //'Ponudba'
      then ShowMessage('Za ponudbo je datum opcije obvezen!')
    else if dmMICE.dsMICE_gl.DataSet.FieldByName('STATUS').AsInteger = 2  //'V teku'
     then ShowMessage('Rok naroèila/plaèila je obvezen!');
    dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_OPCIJE').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').AsInteger = 0 then
  begin
    ShowMessage('Partner je obvezen podatek!');
    dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_gl.DataSet.FieldByName('KON_EMAIL').AsString = '' then
  begin
    ShowMessage('Email naslov je obvezen podatek!');
    dmMICE.dsMICE_gl.DataSet.FieldByName('KON_EMAIL').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').AsInteger = 0 then
  begin
    ShowMessage('Plaènik je obvezen podatek!');
    dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').FocusControl;
    Exit;
  end;
  if dmMICE.dsMICE_gl.DataSet.FieldByName('STRM_ID').AsInteger = 0 then
  begin
    ShowMessage('Nosilno stroškovno mesto je obvezen podatek!');
    dmMICE.dsMICE_gl.DataSet.FieldByName('STRM_ID').FocusControl;
    Exit;
  end;

  isInsert := dmMICE.dsMICE_gl.DataSet.State in [dsInsert];
  miceGlId := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
  premakniStoritve := False;
  izenaciPlacnika := False;
  diff := 0;
  sqlVr := nil;

  try
    // 1. FAZA: Vprašanja uporabniku PRED transakcijo
    // Pri spremembi zaèetnega èasa v glavi popravimo èas na storitvah in konèni èas na glavi
    if (not isInsert) and
       (not VarIsNull(dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').OldValue)) and
       (not VarIsNull(dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').Value)) and
       (dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').OldValue <> dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').Value) then
    begin
      diff := MinutesBetween(dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').OldValue, dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').Value);
      // MinutesBetween vrne samo razliko, ne pa tudi +/- zato je treba roèno nastavit
      if dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').OldValue > dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').Value
        then diff := diff * -1;

      sqlVr := TFDQuery.Create(nil);
      sqlVr.ConnectionName := 'DBRECEPC';
      sqlVr.SQL.Text := 'SELECT MICEVR_AI, DATUM_URA_OD, DATUM_URA_DO FROM MICE_VR WHERE MICEGL_AI = :MICEGL_AI';
      sqlVr.ParamByName('MICEGL_AI').AsInteger := miceGlId;
      sqlVr.Active := True;

      if not sqlVr.IsEmpty then
      begin
        premakniStoritve :=
          MessageDlg('Spremenili ste zaèetni èas na glavi dogodka!' + sLineBreak + sLineBreak +
                     'Ali želite premakniti tudi èase na storitvah?', mtWarning, [mbYes, mbNo], 0) = mrYes;
      end;
    end;

    // Zamenjal se je PARTNER -> zamenjaj ga na vseh storitvah
    oldPartnerId := StrToIntDef(VarToStr(dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').OldValue), 0);
    newPartnerId := dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').AsInteger;

    // Kontrola samo èe je prejšnji partner obstajal (ni bil Null/0)
    if (not isInsert) and (oldPartnerId <> newPartnerId) and (oldPartnerId > 0) then
    begin
      sqlUpd := TFDQuery.Create(nil);
      try
        sqlUpd.ConnectionName := 'DBRECEPC';
        sqlUpd.SQL.Text := 'SELECT COUNT(PLACNIK_ID) FROM MICE_VR WHERE MICEGL_AI = :MICEGL_AI AND PLACNIK_ID = :PLACNIK_ID';
        sqlUpd.ParamByName('MICEGL_AI').AsInteger := miceGlId;
        sqlUpd.ParamByName('PLACNIK_ID').AsInteger := oldPartnerId;
        sqlUpd.Active := True;
        if sqlUpd.Fields[0].AsInteger > 0 then
        begin
          izenaciPlacnika :=
            MessageDlg('Obstajajo storitve, ki imajo plaènika enakega kot partnerja.' + sLineBreak +
                       'Ali želiš, da se na vseh storitvah Plaènik izenaèi z novim Partnerjem?', mtConfirmation, mbYesNo, 0) = mrYes;
        end;
      finally
        FreeAndNil(sqlUpd);
      end;
    end;

    htmlOpomba1 := dmMICE.PocistiHTML(htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML);
    if memOpomba1HTML <> htmlOpomba1 then
    begin
      if (dmMICE.dsMICE_gl.DataSet.State in [dsInsert, dsEdit]) = False then dmMICE.dsMICE_gl.DataSet.Edit;
      if (htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML <> '<p>&nbsp;</p>') and (htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML <> '<body><p>&nbsp;</p></body>')
        then dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA').AsWideString := htmlOpomba1
        else dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA').AsWideString := '';
    end;

    htmlOpomba2 := dmMICE.PocistiHTML(htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML);
    if memOpomba2HTML <> htmlOpomba2 then
    begin
      if (dmMICE.dsMICE_gl.DataSet.State in [dsInsert, dsEdit]) = False then dmMICE.dsMICE_gl.DataSet.Edit;
      if (htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML <> '<p>&nbsp;</p>') and (htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML <> '<body><p>&nbsp;</p></body>')
        then dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA2').AsWideString := htmlOpomba2
        else dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA2').AsWideString := '';
    end;

    // 2. FAZA: Vse spremembe baze v eni transakciji
    conn := FDManager.FindConnection('DBRECEPC');
    startedTx := False;
    try
      if Assigned(conn) and (not conn.InTransaction) then
      begin
        conn.StartTransaction;
        startedTx := True;
      end;

      // Pri spremembi zaèetnega èasa v glavi popravimo èas na storitvah in konèni èas na glavi
      if premakniStoritve and Assigned(sqlVr) then
      begin
        maxTimeEnd := 0;
        sqlUpd := TFDQuery.Create(nil);
        try
          sqlUpd.ConnectionName := 'DBRECEPC';
          sqlUpd.SQL.Text := 'UPDATE MICE_VR SET DATUM_URA_OD = :DATUM_URA_OD, DATUM_URA_DO = :DATUM_URA_DO, DATUM_SPREMEMBE = :DATUM_SPREMEMBE, SPREMENIL_ID = :SPREMENIL_ID WHERE MICEVR_AI = :MICEVR_AI';

          sqlVr.First;
          while not sqlVr.Eof do
          begin
            timeStart := sqlVr.FieldByName('DATUM_URA_OD').AsDateTime;
            timeEnd := sqlVr.FieldByName('DATUM_URA_DO').AsDateTime;

            timeStartNew := IncMinute(timeStart, diff);
            timeEndNew := IncMinute(timeEnd, diff);
            if maxTimeEnd < timeEndNew then maxTimeEnd := timeEndNew;

            sqlUpd.ParamByName('MICEVR_AI').AsInteger := sqlVr.FieldByName('MICEVR_AI').AsInteger;
            sqlUpd.ParamByName('DATUM_URA_OD').AsDateTime := timeStartNew;
            sqlUpd.ParamByName('DATUM_URA_DO').AsDateTime := timeEndNew;
            sqlUpd.ParamByName('DATUM_SPREMEMBE').AsDateTime := Now;
            sqlUpd.ParamByName('SPREMENIL_ID').AsInteger := tekocaoseba;
            sqlUpd.ExecSQL;

            sqlVr.Next;
          end;
        finally
          FreeAndNil(sqlUpd);
        end;

        // Premaknimo še konèni èas na glavi:
        // - èe uporabnik ni roèno spremenil konènega èasa
        // - samo èe imamo kake storitve
        if (dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').OldValue = dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').Value) then
        begin
          timeEnd := dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').AsDateTime;
          timeEndNew := IncMinute(timeEnd, diff);
          // Èe je konèni èas glave manjši kot je zadnji èas storitve naredimo korekcijo, da bo enak
          if timeEndNew <> maxTimeEnd then timeEndNew := maxTimeEnd;

          if not (dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_gl.DataSet.Edit;
          dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').AsDateTime := timeEndNew;
        end;
      end;

      // Zamenjal se je PARTNER -> zamenjaj ga na vseh storitvah
      if (not isInsert) and (oldPartnerId <> newPartnerId) then
      begin
        sqlUpd := TFDQuery.Create(nil);
        try
          sqlUpd.ConnectionName := 'DBRECEPC';

          // Sprememba partnerja
          sqlUpd.SQL.Text := 'UPDATE MICE_VR SET PARTNER_ID = :PARTNER_ID, DATUM_SPREMEMBE = :DATUM_SPREMEMBE, SPREMENIL_ID = :SPREMENIL_ID WHERE MICEGL_AI = :MICEGL_AI';
          sqlUpd.ParamByName('MICEGL_AI').AsInteger := miceGlId;
          sqlUpd.ParamByName('DATUM_SPREMEMBE').AsDateTime := Now;
          sqlUpd.ParamByName('SPREMENIL_ID').AsInteger := tekocaoseba;
          sqlUpd.ParamByName('PARTNER_ID').AsInteger := newPartnerId;
          sqlUpd.ExecSQL;

          // Kontrola èe obstajajo storitve, ki imajo enakega plaènik in partnerja.
          if izenaciPlacnika and (oldPartnerId > 0) then
          begin
            sqlUpd.SQL.Text := 'UPDATE MICE_VR SET PLACNIK_ID = :NEW_PLACNIK_ID, DATUM_SPREMEMBE = :DATUM_SPREMEMBE, SPREMENIL_ID = :SPREMENIL_ID WHERE MICEGL_AI = :MICEGL_AI AND PLACNIK_ID = :OLD_PLACNIK_ID';
            sqlUpd.ParamByName('MICEGL_AI').AsInteger := miceGlId;
            sqlUpd.ParamByName('NEW_PLACNIK_ID').AsInteger := newPartnerId;
            sqlUpd.ParamByName('DATUM_SPREMEMBE').AsDateTime := Now;
            sqlUpd.ParamByName('SPREMENIL_ID').AsInteger := tekocaoseba;
            sqlUpd.ParamByName('OLD_PLACNIK_ID').AsInteger := oldPartnerId;
            sqlUpd.ExecSQL;
          end;
        finally
          FreeAndNil(sqlUpd);
        end;
      end;

      if dmMICE.dsMICE_gl.DataSet.State in [dsInsert] then
      begin
        dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger := dmMICE.VrniMICE_GL_AI;
      end;

      if dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert] then
      begin
        isEdited := True;
        dmMICE.dsMICE_gl.DataSet.Post;
      end;

      if dmMICE.sqlMiceGlPlacniki.State in [dsEdit] then
      begin
        dmMICE.sqlMiceGlPlacniki.Post;
        dmMICE.sqlMiceGlPlacniki.ApplyUpdates(-1);
        dmMICE.sqlMiceGlPlacniki.CommitUpdates;
      end;

      if startedTx and Assigned(conn) and conn.InTransaction then
        conn.Commit;

      modalResult := mrOK;
    except
      on E: EFDDBEngineException do
      begin
        if startedTx and Assigned(conn) and conn.InTransaction then
          conn.Rollback;
        if E.Kind = ekUKViolated then
          ShowMessage('Podvojen vnos. Popravite podatke!')
        else
          ShowMessage('Napaka baze podatkov: ' + E.Message);
      end;
      on E: Exception do
      begin
        if startedTx and Assigned(conn) and conn.InTransaction then
          conn.Rollback;
        ShowMessage('Napaka: ' + E.Message);
      end;
    end;
  finally
    FreeAndNil(sqlVr);
  end;

end;

procedure TdlgMiceGl.btnPrekliciClick(Sender: TObject);
begin
  dmMICE.dsMICE_gl.DataSet.EnableControls;
  if dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert]
    then dmMICE.dsMICE_gl.DataSet.Cancel;
  if dmMICE.sqlMiceGlPlacniki.State in [dsEdit]
    then dmMICE.sqlMiceGlPlacniki.Cancel;

  modalResult := mrCancel;
end;

procedure TdlgMiceGl.btnSelectDNClick(Sender: TObject);
var sifra, P_id:integer;
    naziv: string;
begin
  // Vsaka pogodba ima samo en Delovni nalog zato vsi podatki iz pogodbe
  if dmMICE.dsMICE_gl.DataSet.FieldByName('POGODBA_ID').AsString <> '' then
  begin
    dmSQL.Query('SELECT * FROM POGODBA WHERE POGODBA_ID = ' + dmMICE.dsMICE_gl.DataSet.FieldByName('POGODBA_ID').AsString, 'DBRECEPC');
    if not dmSQL.Prazno then
    begin
      if ListaDelovniNalog(2,
                           dmSQL.SQL.FieldByName('POG_PARTNER_ID').AsInteger,
                           dmSQL.SQL.FieldByName('DAT_VELJ_OD').AsDateTime,
                           dmSQL.SQL.FieldByName('DAT_VELJ_DO').AsDateTime,
                           sifra,P_id,naziv) then begin

        edDN_ID.EditValue := Sifra;
        edDN_IME.Text := Naziv;

        if not (dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_gl.DataSet.Edit;
        dmMICE.dsMICE_gl.DataSet.FieldByName('DN_ID').AsInteger := StrToInt(edDN_ID.Text);
      end;
    end;
  end;
end;

procedure TdlgMiceGl.btnSelectPARTNERClick(Sender: TObject);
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
  dlgNaborPogodba.currentPogodbaID := pPogodbaID; //  StrToInt(edPogodba_ID.Text);
  dlgNaborPogodba.ShowModal;

  if (dlgNaborPogodba.grdw.Controller.SelectedRecordCount > 0) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecords[0] <> nil) then
  begin
    id := 0;
    if edPartner_ID.Text <> '' then id := StrToInt(edPartner_ID.Text);
    if (dlgNaborPogodba.ModalResult = mrOk) and (id <> dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0]) then
    begin
      edPartner_ID.Text := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0];
      edPartner_IME.Text := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[1];

      if not (dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_gl.DataSet.Edit;
      dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').AsInteger := StrToInt(edPartner_ID.Text);

    end;
  end;
  {$ENDIF}
end;

procedure TdlgMiceGl.btnSelectPLACNIKClick(Sender: TObject);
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
  dlgNaborPogodba.currentPogodbaID := pPogodbaID; // StrToInt(edPogodba_ID.Text);
  dlgNaborPogodba.ShowModal;

  if (dlgNaborPogodba.grdw.Controller.SelectedRecordCount > 0) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecords[0] <> nil) then
  begin
    id := 0;
    if edPlacnik_ID.Text <> '' then id := StrToInt(edPlacnik_ID.Text);
    if (dlgNaborPogodba.ModalResult = mrOk) and (id <> dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0]) then
    begin
      edPlacnik_ID.Text := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0];
      edPlacnik_IME.Text := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[1];

      if not (dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert]) then dmMICE.dsMICE_gl.DataSet.Edit;
      dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').AsInteger := StrToInt(edPlacnik_ID.Text);

    end;
  end;
  {$ENDIF}
end;

procedure TdlgMiceGl.btnSelectPOGODBAClick(Sender: TObject);
var
  oldId, newId: Integer;
  skrb_id, skrb_naziv: string;
  sqlTemp: TFDQuery;
begin
  {$IFDEF PROGRAM_PRODAJA}
  dlgNaborPogodba.izbor := 6; // pogodba
  dlgNaborPogodba.Sett_NazivForme := Self.Name;
  dlgNaborPogodba.Sett_UniqeID := 0;
  dlgNaborPogodba.Sett_TipSeznama := 6; // pogodba
  if (edPogodba_ID.EditingValue = Null) or (VarToStr(edPogodba_ID.EditingValue) = '') then
    dlgNaborPogodba.Sett_TrenutniID := 0
  else
    dlgNaborPogodba.Sett_TrenutniID := StrToIntDef(VarToStr(edPogodba_ID.EditingValue), 0);

  dlgNaborPogodba.lblNaslov.Caption := 'Iskanje pogodbe';
  dlgNaborPogodba.Caption := dlgNaborPogodba.lblNaslov.Caption;
  dlgNaborPogodba.currentPogodbaID := pPogodbaID;
  dlgNaborPogodba.ShowModal;

  if (dlgNaborPogodba.ModalResult = mrOk) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecordCount > 0) and
     (dlgNaborPogodba.grdw.Controller.SelectedRecords[0] <> nil) then
  begin
    oldId := StrToIntDef(edPogodba_ID.Text, 0);
    newId := StrToIntDef(VarToStr(dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0]), 0);

    if (newId > 0) and (newId <> oldId) then
    begin
      sqlTemp := TFDQuery.Create(nil);
      try
        sqlTemp.ConnectionName := 'DBRECEPC';
        sqlTemp.SQL.Text :=
          'SELECT POG.POGODBA_ID, POG.KON_OSEBA, POG.POG_PARTNER_ID AS PARTNER_ID, ' +
          '       PAR.NAZIV AS PARTNER_NAZIV, POG.NAR_PARTNER_ID AS PLACNIK_ID, ' +
          '       PLA.NAZIV AS PLACNIK_NAZIV, POG.EMAIL_PARTNER_KONTAKT ' +
          'FROM POGODBA POG ' +
          'LEFT JOIN PARTNER PAR ON POG.POG_PARTNER_ID = PAR.PARTNER_ID ' +
          'LEFT JOIN PARTNER PLA ON POG.NAR_PARTNER_ID = PLA.PARTNER_ID ' +
          'WHERE POGODBA_ID = :POGODBA_ID';
        sqlTemp.ParamByName('POGODBA_ID').AsInteger := newId;
        sqlTemp.Active := True;

        if not sqlTemp.IsEmpty then
        begin
          if not (dmMICE.dsMICE_gl.DataSet.State in [dsEdit, dsInsert]) then
            dmMICE.dsMICE_gl.DataSet.Edit;

          dmMICE.dsMICE_gl.DataSet.FieldByName('POGODBA_ID').AsInteger := newId;
          edPogodba_ID.Text := IntToStr(newId);
          edPogodba_IME.Text := dmMICE.VrniNazivPogodbe(newId, skrb_id, skrb_naziv);
          lblSkrbnikInfo.Caption := 'Nosilec pogodbe: ' + UpperCase(skrb_naziv) + ' (' + skrb_id + ')';

          // Osvežimo seznam stroškovnih mest za novo pogodbo
          PripraviStrmCombo(newId);

          // Prazna polja na glavi dopolnimo iz pogodbe
          if dmMICE.dsMICE_gl.DataSet.FieldByName('NAZIV').AsString = '' then
            dmMICE.dsMICE_gl.DataSet.FieldByName('NAZIV').AsString := sqlTemp.FieldByName('KON_OSEBA').AsString;

          if dmMICE.dsMICE_gl.DataSet.FieldByName('KON_EMAIL').AsString = '' then
            dmMICE.dsMICE_gl.DataSet.FieldByName('KON_EMAIL').AsString := sqlTemp.FieldByName('EMAIL_PARTNER_KONTAKT').AsString;

          if dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').AsInteger = 0 then
          begin
            dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').AsInteger := sqlTemp.FieldByName('PARTNER_ID').AsInteger;
            edPartner_ID.Text := sqlTemp.FieldByName('PARTNER_ID').AsString;
            edPartner_IME.Text := sqlTemp.FieldByName('PARTNER_NAZIV').AsString;
          end;

          if dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').AsInteger = 0 then
          begin
            if sqlTemp.FieldByName('PLACNIK_ID').AsInteger = 0 then
            begin
              dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').AsInteger := sqlTemp.FieldByName('PARTNER_ID').AsInteger;
              edPlacnik_ID.Text := sqlTemp.FieldByName('PARTNER_ID').AsString;
              edPlacnik_IME.Text := sqlTemp.FieldByName('PARTNER_NAZIV').AsString;
            end else
            begin
              dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').AsInteger := sqlTemp.FieldByName('PLACNIK_ID').AsInteger;
              edPlacnik_ID.Text := sqlTemp.FieldByName('PLACNIK_ID').AsString;
              edPlacnik_IME.Text := sqlTemp.FieldByName('PLACNIK_NAZIV').AsString;
            end;
          end;
        end
        else
          ShowMessage('Pogodba št. ' + IntToStr(newId) + ' ne obstaja!');
      finally
        FreeAndNil(sqlTemp);
      end;
    end;
  end;
  {$ENDIF}
end;

procedure TdlgMiceGl.btPopraviDatumeClick(Sender: TObject);
var s,k:TDateTime;
begin
  dmMICE.VrniMinMaxCasDogodkaIzStoritev(dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger, s, k);
  if (s > 0) and (k > 0) then
  begin
    if not (dmMICE.dsMICE_gl.DataSet.State in [dsEdit]) then dmMICE.dsMICE_gl.DataSet.Edit;
    dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_OD').AsDAteTime := s;
    dmMICE.dsMICE_gl.DataSet.FieldByName('DATUM_URA_DO').AsDAteTime := k;
//    dtStart.Date := s;
//    dtEnd.Date := k;
  end;
end;

procedure TdlgMiceGl.btRazsiriSkrciClick(Sender: TObject);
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

procedure TdlgMiceGl.cbStatusPropertiesChange(Sender: TObject);
begin
  NaloziSlikoStatusa(cbStatus.EditValue, imgStatus);
  dtOpcija.Visible := (cbStatus.EditValue <> Null) and ((cbStatus.EditValue = 1) or (cbStatus.EditValue = 2));
  if cbStatus.EditValue = 1
    then Label2.Caption := 'Datum opcije ponudbe:'
    else Label2.Caption := 'Rok naroèila/plaèila:';
  Label2.Visible := dtOpcija.Visible;
end;

procedure TdlgMiceGl.cxSplitter1AfterClose(Sender: TObject);
begin
  btRazsiriSkrci.OptionsImage.ImageIndex := 430;
end;

procedure TdlgMiceGl.cxSplitter1AfterOpen(Sender: TObject);
begin
  pnlData.Height := 396;
  btRazsiriSkrci.OptionsImage.ImageIndex := 429;
end;

procedure TdlgMiceGl.dtEndExit(Sender: TObject);
begin
  if (dtEnd.Date > (Date + 365)) or (dtEnd.Date < (Date - 365)) then
  begin
    if MessageDlg('Vnesen datum je veè kot eno leto v prihodnost glede na danes! Ali ste preprièani, da želite nadaljevati?', mtWarning,[mbYes,mbNo],0) = mrNo then
    begin
      dtEnd.SetFocus;
      dtEnd.SelectAll;
    end;
  end;
end;

procedure TdlgMiceGl.dtStartExit(Sender: TObject);
begin
  if (dtStart.Date > (Date + 365)) or (dtStart.Date < (Date - 365)) then
  begin
    if MessageDlg('Vnesen datum je veè kot eno leto v prihodnost glede na danes! Ali ste preprièani, da želite nadaljevati?', mtWarning,[mbYes,mbNo],0) = mrNo then
    begin
      dtStart.SetFocus;
      dtStart.SelectAll;
    end;
  end;
end;

procedure TdlgMiceGl.dtStartKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #8) and (TcxDateEdit(Sender).SelLength = Length(TcxDateEdit(Sender).EditingText)) then
    abort;
end;

procedure TdlgMiceGl.edDN_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_F2) and (btnSelectDN.Enabled) then btnSelectDN.Click
  else if (Key = VK_DELETE) and (btnClearDN.Enabled) then btnClearDN.Click;
end;

procedure TdlgMiceGl.edKon_emailExit(Sender: TObject);
begin
  {$IFDEF PROGRAM_PRODAJA}

  edKon_Email.Text := Trim(edKon_Email.Text);
  if (edKon_Email.Text <> '') and (not IsValidEmailRegEx(edKon_Email.Text)) then
  begin
    ShowMessage('Vnešeni email naslov je napaèen!');
    edKon_Email.SetFocus;
    edKon_Email.SelectAll;
  end;
  {$ENDIF}
end;

procedure TdlgMiceGl.edPartner_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_F2) and (btnSelectPARTNER.Enabled) then btnSelectPARTNER.Click
  else if (Key = VK_DELETE) and (btnClearPARTNER.Enabled) then btnClearPARTNER.Click;
end;

procedure TdlgMiceGl.edPlacnik_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_F2) and (btnSelectPLACNIK.Enabled) then btnSelectPLACNIK.Click
  else if (Key = VK_DELETE)  and (btnClearPLACNIK.Enabled) then btnClearPLACNIK.Click;
end;

procedure TdlgMiceGl.edPogodba_IDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_F2) and (btnSelectPOGODBA.Enabled) then btnSelectPOGODBA.Click
  else if (Key = VK_DELETE) and (btnClearPOGODBA.Enabled) then btnClearPOGODBA.Click;
end;

procedure TdlgMiceGl.FormClose(Sender: TObject; var Action: TCloseAction);
begin
//  modalResult := mrCancel;
  if Assigned(dmMICE.dsMICE_gl.DataSet) then
    dmMICE.dsMICE_gl.DataSet.EnableControls;

  dmMICE.dsMICE_gl.DataSet := dmMICE.sqlMICE_gl;
  dmMICE.dsMicePlacila.DataSet := dmMICE.sqlMicePlacila;

  // Sprošèanje PDFviewerja zaradi njegovega timerja èe se sluèajno ustvarjen
  if Assigned(htmlEditorOpomba1Local) then htmlEditorOpomba1Local.ClearPDFViewer;
  if Assigned(htmlEditorOpomba2Local) then htmlEditorOpomba2Local.ClearPDFViewer;
end;

procedure TdlgMiceGl.FormCreate(Sender: TObject);
begin

  if not Assigned(htmlEditorOpomba1Local) then
  begin
    htmlEditorOpomba1Local := TfrmHtmlEditor.Create(tsOpomba1);
    htmlEditorOpomba1Local.BorderStyle := bsNone;
    htmlEditorOpomba1Local.Parent := tsOpomba1;
    htmlEditorOpomba1Local.Align := alClient;
    htmlEditorOpomba1Local.tabPDFPreview.TabVisible := False;
    htmlEditorOpomba1Local.tabHTMLPreview.PageIndex := 0;
    htmlEditorOpomba1Local.pcEditor.TabIndex := 0;
    //htmlEditorOpomba1Local.pcEditor.TabHeight := 1; // 25;
    htmlEditorOpomba1Local.tabHTMLEdit.Caption := ''; // 'Opombe na glavi dogodka';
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
//    htmlEditorOpomba2Local.pcEditor.TabHeight := 1; // 25;
    htmlEditorOpomba2Local.tabHTMLEdit.Caption := ''; // 'Opombe na glavi dogodka';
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
end;

procedure TdlgMiceGl.FormShow(Sender: TObject);
var
  dn_id, dn_naziv, skrb_id, skrb_naziv: string;
  i: Integer;
begin

  isEdited := False;

  case pTipOperacije of
    0: dlgMiceGl.Caption := 'Dodajanje glave dogodka';
    1: dlgMiceGl.Caption := 'Urejanje glave dogodka';
    2: dlgMiceGl.Caption := 'Kopiranje glave dogodka';
    else dlgMiceGl.Caption := 'Glava dogodka';
  end;

  if pnlPogodba.Visible and (dmMICE.dsMICE_gl.DataSet.FieldByName('POGODBA_ID').AsString <> '') then
  begin
    edPogodba_ID.Text := dmMICE.dsMICE_gl.DataSet.FieldByName('POGODBA_ID').AsString;
    edPogodba_IME.Text := dmMICE.VrniNazivPogodbe(dmMICE.dsMICE_gl.DataSet.FieldByName('POGODBA_ID').AsInteger, skrb_id, skrb_naziv);
    lblSkrbnikInfo.Caption := 'Nosilec pogodbe: ' + UpperCase(skrb_naziv) + ' (' + skrb_id + ')';
  end else
  begin
    lblSkrbnikInfo.Caption := '';
  end;

//  if pnlPogodba.Visible
//    then pnlData.Height := 396 - pnlPogodba.Height
//    else pnlData.Height := 396;

  // Prikaz Partnerja
  if dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').AsString <> '' then
  begin
    edPartner_ID.Text := dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').AsString;
    edPartner_IME.Text := dmMICE.VrniNazivPartnerja(dmMICE.dsMICE_gl.DataSet.FieldByName('PARTNER_ID').AsString);
  end else
  begin
    edPartner_ID.Text := '';
    edPartner_IME.Text := '';
  end;

  //Prikaz Plaènika
  if dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').AsString <> '' then
  begin
    edPlacnik_ID.Text := dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').AsString;
    edPlacnik_IME.Text := dmMICE.VrniNazivPartnerja(dmMICE.dsMICE_gl.DataSet.FieldByName('PLACNIK_ID').AsString);
  end else
  begin
    edPlacnik_ID.Text := '';
    edPlacnik_IME.Text := '';
  end;

  // Prikaz DN
  if dmMICE.dsMICE_gl.DataSet.FieldByName('DN_ID').AsString <> '' then
  begin
    dmMICE.VrniDelovniNalog(dmMICE.dsMICE_gl.DataSet.FieldByName('DN_ID').AsInteger, dn_id, dn_naziv);
    edDN_ID.Text := dmMICE.dsMICE_gl.DataSet.FieldByName('DN_ID').AsString;
    edDN_IME.Text := dn_id + ' - ' + dn_naziv;
  end else
  begin
    edDN_ID.Text := '';
    edDN_IME.Text := '';
  end;

  if dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA').AsString <> '' then
  begin
    htmlEditorOpomba1Local.editorHTML.LoadFromString(dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA').AsString);
    htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML := dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA').AsString;
    htmlEditorOpomba1Local.tabHTMLPreview.TabVisible := False;
  end else
  begin
    htmlEditorOpomba1Local.editorHTML.LoadFromString('<p>&nbsp;</p>');
    htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML := '<p>&nbsp;</p>';
    htmlEditorOpomba1Local.tabHTMLPreview.TabVisible := False;
  end;

  if dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA2').AsString <> '' then
  begin
    htmlEditorOpomba2Local.editorHTML.LoadFromString(dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA2').AsString);
//    htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML := dmMICE.dsMICE_gl.DataSet.FieldByName('OPOMBA2').AsString;
    htmlEditorOpomba2Local.tabHTMLPreview.TabVisible := False;
  end else
  begin
    htmlEditorOpomba2Local.editorHTML.LoadFromString('<p>&nbsp;</p>');
//    htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML := '<p>&nbsp;</p>';
    htmlEditorOpomba2Local.tabHTMLPreview.TabVisible := False;
  end;

  // Zapišem si vsebino opombe za primerjavo na koncu
  memOpomba1HTML := htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML;
  memOpomba2HTML := htmlEditorOpomba2Local.editorHTML.Doc.InnerHTML;

  NaloziSlikoStatusa(dmMICE.dsMICE_gl.DataSet.FieldByName('STATUS').AsVariant, imgStatus);
  PripraviStrmCombo(dmMICE.dsMICE_gl.DataSet.FieldByName('POGODBA_ID').AsInteger);

  if g_prio_UrejanjeKongresov and (pTipOperacije <> 3) {*  <> Readonly*} then
  begin
    // Opombe
    PripraviPredlogeOpomb;

    dmMICE.dsMICE_gl.DataSet.EnableControls;

    btnSelectPOGODBA.Enabled := True;
    btnClearPOGODBA.Enabled := True;
    btnSelectPARTNER.Enabled := True;
    btnClearPARTNER.Enabled := True;
    btnSelectPLACNIK.Enabled := True;
    btnClearPLACNIK.Enabled := True;
    btnSelectDN.Enabled := True;
    btnClearDN.Enabled := True;
    if Assigned(htmlEditorOpomba1Local) then htmlEditorOpomba1Local.editorHTML.ReadOnly := False;
    if Assigned(htmlEditorOpomba2Local) then htmlEditorOpomba2Local.editorHTML.ReadOnly := False;
    btMiceGlDodajOp1.Enabled := True;
    // Pri insertu še nimam storitev
    btPopraviDatume.Enabled := not (dmMICE.dsMICE_gl.DataSet.State in [dsInsert]);

    btnPotrdi.Visible := True;
    btnPreklici.Visible := True;
    btnPreklici.Caption := 'Preklièi';

  end else
  begin
    dmMICE.dsMICE_gl.DataSet.DisableControls;

    btnSelectPOGODBA.Enabled := False;
    btnClearPOGODBA.Enabled := False;
    btnSelectPARTNER.Enabled := False;
    btnClearPARTNER.Enabled := False;
    btnSelectPLACNIK.Enabled := False;
    btnClearPLACNIK.Enabled := False;
    btnSelectDN.Enabled := False;
    btnClearDN.Enabled := False;
    if Assigned(htmlEditorOpomba1Local) then htmlEditorOpomba1Local.editorHTML.ReadOnly := True;
    if Assigned(htmlEditorOpomba2Local) then htmlEditorOpomba2Local.editorHTML.ReadOnly := True;
    btMiceGlDodajOp1.Enabled := False;
    btPopraviDatume.Enabled := False;

    btnPotrdi.Visible := False;
    btnPreklici.Visible := True;
    btnPreklici.Caption := 'Zapri';

  end;

  // Plaèniki
  dmMICE.PosodobiMiceGlPlacnike(dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger);
  dmMICE.sqlMiceGlPlacniki.Close;
  dmMICE.sqlMiceGlPlacniki.ParamByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
  dmMICE.sqlMiceGlPlacniki.Active := True;

  // Plaèila
  if pVirKlica = 0 then  // Pogodba
  begin
    dmMICE.dsMicePlacila.DataSet := dmMICE.sqlMicePlacila;
  end else
  if pVirKlica = 1 then  // Plahta
  begin
    dmMICE.sqlMicePlacila_edit.Close;
    dmMICE.sqlMicePlacila_edit.ParamByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
    dmMICE.sqlMicePlacila_edit.Active := True;
    dmMICE.dsMicePlacila.DataSet := dmMICE.sqlMicePlacila_edit;
  end else
  if pVirKlica = 2 then  // Knjiženje plaèil
  begin
    dmMICE.sqlMicePlacila_edit.Close;
    dmMICE.sqlMicePlacila_edit.ParamByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
    dmMICE.sqlMicePlacila_edit.Active := True;
    dmMICE.dsMicePlacila.DataSet := dmMICE.sqlMicePlacila_Edit;
  end;
  OsveziGumbePlacila;

  if dmMICE.dsMICE_gl.DataSet.State in [dsInsert] then
  begin
    // Skrij tabPlacniki in tabPlacila
    for i := 0 to pcMiceGlNoga.PageCount - 1 do
    begin
      if pcMiceGlNoga.Pages[i].Name = 'tsPlacniki' then pcMiceGlNoga.Pages[i].TabVisible := False;
      if pcMiceGlNoga.Pages[i].Name = 'tsPlacila' then pcMiceGlNoga.Pages[i].TabVisible := False;
    end;
  end else
  begin
    // Prikaži tabPlacniki in tabPlacila
    for i := 0 to pcMiceGlNoga.PageCount - 1 do
    begin
      if pcMiceGlNoga.Pages[i].Name = 'tsPlacniki' then pcMiceGlNoga.Pages[i].TabVisible := True;
      if pcMiceGlNoga.Pages[i].Name = 'tsPlacila' then pcMiceGlNoga.Pages[i].TabVisible := True;
    end;
  end;

  //Èe klièemo iz knjiženja plaèil prikaži tab plaèila
  if pVirKlica = 2 then
  begin
    for i := 0 to pcMiceGlNoga.PageCount - 1 do
    begin
      if (pcMiceGlNoga.Pages[i].Name = 'tsPlacila') and (pcMiceGlNoga.Pages[i].TabVisible = True) then
      begin
        pcMiceGlNoga.ActivePageIndex := i;
        Break;
      end;
    end;
  end;
//  else htmlEditorLocal.pcEditor.ActivePageIndex := 0;


  // Potrebno da prikaže v se kontrole v HTML editorju
  Self.Width := 950;
end;

procedure TdlgMiceGl.grd_mice_gl_placniki_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
  {$IFDEF PROGRAM_PRODAJA}
  if AViewInfo.GridRecord.Selected then ACanvas.Brush.Color := frmStyles.styleCelicaIzbrana.Color;
  {$ENDIF}
end;

function TdlgMiceGl.NajdiNaslednjoBarvo(): TColor;
var
  sqlTemp: TFDQuery;
  i, fnd, zadnjaBarva: Integer;
begin
  if clrBarva.Properties.CustomColors.Count = 0 then
    Exit(clDefault);

  Result := clrBarva.Properties.CustomColors[0].Color;

  sqlTemp := TFDQuery.Create(nil);
  try
    sqlTemp.ConnectionName := 'DBRECEPC';
    sqlTemp.SQL.Text := 'SELECT BARVA FROM MICE_GL WHERE MICEGL_AI = (SELECT MAX(MICEGL_AI) FROM MICE_GL)';
    sqlTemp.Active := True;

    if (not sqlTemp.IsEmpty) and (sqlTemp.FieldByName('BARVA').AsInteger > 0) then
    begin
      zadnjaBarva := sqlTemp.FieldByName('BARVA').AsInteger;
      fnd := -1;
      for i := 0 to clrBarva.Properties.CustomColors.Count - 1 do
      begin
        if clrBarva.Properties.CustomColors[i].Color = zadnjaBarva then
        begin
          fnd := i;
          Break;
        end;
      end;

      // Èe barve ni našel ali je zadnja na seznamu, vrni prvo; sicer naslednjo
      if (fnd <> -1) and (fnd + 1 < clrBarva.Properties.CustomColors.Count) then
        Result := clrBarva.Properties.CustomColors[fnd + 1].Color;
    end;
    sqlTemp.Close;
  finally
    FreeAndNil(sqlTemp);
  end;
end;

procedure TdlgMiceGl.NaloziSlikoStatusa(pStatusID: Variant; var pImage: TcxImage);
begin

//  WHEN 1 THEN 'Ponudba'
//  WHEN 2 THEN 'V teku'
//  WHEN 3 THEN 'Potrjena'
//  WHEN 4 THEN 'Stornirano'

  if pStatusID = Null then 
  begin
    imgStatus.Picture := nil;
    Exit;
  end;

  case pStatusID of
    1: frmStylesRcp.IkoneRcp.GetImage(432, pImage.Picture.Bitmap);
    2: frmStylesRcp.IkoneRcp.GetImage(433, pImage.Picture.Bitmap);
    3: frmStylesRcp.IkoneRcp.GetImage(434, pImage.Picture.Bitmap);
    4: frmStylesRcp.IkoneRcp.GetImage(435, pImage.Picture.Bitmap);
    else pImage.Picture := nil;
  end;
end;

procedure TdlgMiceGl.pcMiceGlNogaChange(Sender: TObject);
begin
  btMiceGlDodajOp1.Visible := pcMiceGlNoga.TabIndex in [0,1];
end;

procedure TdlgMiceGl.pmniMiceDodajPlaciloClick(Sender: TObject);
begin
  {$IFDEF PROGRAM_PRODAJA}
  dmMICE.dsMicePlacila.DataSet.Append;
  dmMICE.dsMicePlacila.DataSet.FieldByName('TIP_VNOSA').AsInteger := 1; // Plaèilo
  dmMICE.dsMicePlacila.DataSet.FieldByName('ZAHTEVANO').AsInteger := 0;
  dmMICE.dsMicePlacila.DataSet.FieldByName('PROCENT').AsFloat := 0;
  dmMICE.dsMicePlacila.DataSet.FieldByName('TEKST').AsString := '';
  dmMICE.dsMicePlacila.DataSet.FieldByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
  dmMICE.dsMicePlacila.DataSet.FieldByName('POGODBA_ID').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('POGODBA_ID').AsInteger;
  dmMICE.dsMicePlacila.DataSet.FieldByName('DATUM_PLAC').AsDateTime := Date;
  dmMICE.dsMicePlacila.DataSet.FieldByName('ZNESEK').AsFloat := 0;
  dmMICE.dsMicePlacila.DataSet.FieldByName('KORISCENO').AsFloat := 0;
  dmMICE.dsMicePlacila.DataSet.FieldByName('VALUTA_ID').AsInteger := DefValuta_prm;
  dlgMicePlacila.ShowModal;
  if dlgMicePlacila.isEdited then
  begin
    dmMICE.dsMicePlacila.DataSet.Refresh;
    OsveziGumbePlacila;
  end;
  {$ENDIF}
end;

procedure TdlgMiceGl.pmniMiceDodajZahtevekClick(Sender: TObject);
begin
  {$IFDEF PROGRAM_PRODAJA}
  dmMICE.dsMicePlacila.DataSet.Append;
  dmMICE.dsMicePlacila.DataSet.FieldByName('TIP_VNOSA').AsInteger := 0; // Zahtevek za plaèilo
  dmMICE.dsMicePlacila.DataSet.FieldByName('ZAHTEVANO').AsInteger := 0;
  dmMICE.dsMicePlacila.DataSet.FieldByName('PROCENT').AsFloat := 0;
  dmMICE.dsMicePlacila.DataSet.FieldByName('TEKST').AsString := '';
  dmMICE.dsMicePlacila.DataSet.FieldByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
  dmMICE.dsMicePlacila.DataSet.FieldByName('POGODBA_ID').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('POGODBA_ID').AsInteger;
  dmMICE.dsMicePlacila.DataSet.FieldByName('DATUM_PLAC').AsDateTime := Date;
  dmMICE.dsMicePlacila.DataSet.FieldByName('ZNESEK').AsFloat := 0;
  dmMICE.dsMicePlacila.DataSet.FieldByName('KORISCENO').AsFloat := 0;
  dmMICE.dsMicePlacila.DataSet.FieldByName('VALUTA_ID').AsInteger := DefValuta_prm;
  dlgMicePlacila.ShowModal;
  if dlgMicePlacila.isEdited then
  begin
    dmMICE.dsMicePlacila.DataSet.Refresh;
    OsveziGumbePlacila;
  end;
  {$ENDIF}
end;

procedure TdlgMiceGl.PripraviStrmCombo(pPogodbaID: Integer);
begin
  dmMICE.sqlStrMestoDest.Close;
  if pPogodbaID > 0 then
  begin
    dmSQL.Query('SELECT OCE_STRM_ID FROM POGODBA WHERE POGODBA_ID = ' + IntToStr(pPogodbaID), 'DBRECEPC');
    if not dmSQL.Prazno then
    begin
      dmMICE.sqlStrMestoDest.ParamByName('DESTINACIJA_ID').AsInteger :=  dmSQL.SQL.Fields[0].AsInteger;
      dmMICE.sqlStrMestoDest.Active := True;
    end;
  end;
end;

procedure TdlgMiceGl.PripraviPredlogeOpomb;
var
  dmSQL1: TdmSQL;
  mi: TMenuItem;
begin
  dmSQL1 := TdmSQL.Create(Self);
  try
    // TIP_NAST = 2 nastavitve predlog opomb
    dmSQL1.Query('SELECT MICE_NASTAVITEV_AI, NAZIV FROM MICE_NASTAVITVE WHERE TIP_NAST = 2 AND (FILTER1 = 0 OR FILTER1 = 1) AND V_UPORABI = 1 ORDER BY SORT', 'DBRECEPC');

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


procedure TdlgMiceGl.pmOpombepredlogaNASLOVClick(Sender: TObject);
var
  predlogaAi: Integer;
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
      if pcMiceGlNoga.TabIndex = 0 then // Opomba 1
      begin
        if Assigned(htmlEditorOpomba1Local) then
        begin
          htmlEditorOpomba1Local.editorHTML.AddHTMLAtCursor(s); //.LoadFromString(s);
  //        htmlEditorOpomba1Local.editorHTML.Doc.InnerHTML := s;
        end;
      end
      else if pcMiceGlNoga.TabIndex = 1 then // Opomba 2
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

procedure TdlgMiceGl.OsveziGumbePlacila;
var
  imaZapise: Boolean;
begin
  imaZapise := Assigned(dmMICE.dsMicePlacila.DataSet) and
               dmMICE.dsMicePlacila.DataSet.Active and
               (not dmMICE.dsMicePlacila.DataSet.IsEmpty);
  btMicePlaciloUredi.Enabled := imaZapise;
  btMicePlaciloBrisi.Enabled := imaZapise;
end;

end.
