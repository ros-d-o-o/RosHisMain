unit DialogMicePlacila;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, Vcl.StdCtrls, cxButtons, cxControls, cxContainer, cxEdit, cxTextEdit, cxCurrencyEdit, cxDBEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdlgMicePlacila = class(TForm)
    pnlPlacilo: TPanel;
    pnlButtons: TPanel;
    btnPotrdi: TcxButton;
    btnPreklici: TcxButton;
    Label3: TLabel;
    Label13: TLabel;
    edZnesekPlacilo: TcxDBCurrencyEdit;
    Label1: TLabel;
    edZnesekKorisceno: TcxDBCurrencyEdit;
    Label2: TLabel;
    Label4: TLabel;
    dtDatumPlacila: TcxDBDateEdit;
    cbPartner: TcxDBLookupComboBox;
    Label5: TLabel;
    edFakturaID: TcxDBTextEdit;
    edSklic: TcxDBTextEdit;
    pnlPartner: TPanel;
    pnlZahteva: TPanel;
    Label6: TLabel;
    edRokPlacilaAvansa: TcxDBDateEdit;
    Label7: TLabel;
    edProcentAvansa: TcxDBCurrencyEdit;
    Label8: TLabel;
    edZnesekAvansa: TcxDBCurrencyEdit;
    Label9: TLabel;
    edTekst: TcxDBTextEdit;
    pnlInfoTrenPlac: TPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    Shape1: TShape;
    lblTrenPlacZahtevano: TLabel;
    lblTrenPlacPlacano: TLabel;
    lblTrenPlacRazlika: TLabel;
    Panel1: TPanel;
    sqlPlacila: TFDQuery;
    Panel2: TPanel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Shape2: TShape;
    lblVsiPlacZahtevano: TLabel;
    lblVsiPlacPlacano: TLabel;
    lblVsiPlacRazlika: TLabel;
    Panel3: TPanel;
    Label21: TLabel;
    Label18: TLabel;
    lblTrenPlacStoritve: TLabel;
    lblVsiPlacStoritve: TLabel;
    Label20: TLabel;
    Label22: TLabel;
    lblTrenPlacStoritveBiv: TLabel;
    lblTrenPlacStoritveSkupaj: TLabel;
    Shape3: TShape;
    Shape4: TShape;
    Label19: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    lblVsiPlacStoritveBiv: TLabel;
    lblVsiPlacStoritveSkupaj: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnPrekliciClick(Sender: TObject);
    procedure btnPotrdiClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbPartnerPropertiesChange(Sender: TObject);
    procedure edProcentAvansaExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    var pnlZahtevaH, pnlPlaciloH, formH: Integer;
    procedure PrikaziFinancniInfo;
    var skupaj_storitve_mice_tren_plac, skupaj_storitve_mice_vsi_plac,
        skupaj_storitve_biva_tren_plac, skupaj_storitve_biva_vsi_plac: Double;
  public
    { Public declarations }
    isEdited: Boolean;
  end;

var
  dlgMicePlacila: TdlgMicePlacila;

implementation

{$R *.dfm}

uses Globals1, DataMICE, FormStyles, System.Math;

procedure TdlgMicePlacila.btnPotrdiClick(Sender: TObject);
begin

  // Kontrole
  if dmMICE.dsMicePlacila.DataSet.FieldByName('PARTNER_ID').AsInteger = 0 then
  begin
    ShowMessage('Partner/plaènik je obvezen podatek!');
    dmMICE.dsMicePlacila.DataSet.FieldByName('PARTNER_ID').FocusControl;
    Exit;
  end;
  if dmMICE.dsMicePlacila.DataSet.FieldByName('DATUM_PLAC').AsDateTime = 0 then  // StrToDateTime('30.12.1899', GlobalFormatSettings) then
  begin
    ShowMessage('Datum plaèila ne sme biti prazen!');
    dmMICE.dsMicePlacila.DataSet.FieldByName('DATUM_PLAC').FocusControl;
    Exit;
  end;
  if dmMICE.dsMicePlacila.DataSet.FieldByName('TIP_VNOSA').AsInteger = 1 then
  begin
    if dmMICE.dsMicePlacila.DataSet.FieldByName('ZNESEK').AsFloat = 0 then
    begin
      ShowMessage('Vnesite znesek plaèila!');
      dmMICE.dsMicePlacila.DataSet.FieldByName('ZNESEK').FocusControl;
      Exit;
    end;
  end else
  if dmMICE.dsMicePlacila.DataSet.FieldByName('TIP_VNOSA').AsInteger = 0 then
  begin
    if dmMICE.dsMicePlacila.DataSet.FieldByName('ZAHTEVANO').AsFloat = 0 then
    begin
      ShowMessage('Vnesite zahtevani znesek plaèila!');
      dmMICE.dsMicePlacila.DataSet.FieldByName('ZAHTEVANO').FocusControl;
      Exit;
    end;
  end;

  // Shranjevanje
  try
    if dmMICE.dsMicePlacila.DataSet.State in [dsInsert] then
    begin
      dmMICE.dsMicePlacila.DataSet.FieldByName('OSEBA_ID').AsInteger := tekocaoseba;
      dmMICE.dsMicePlacila.DataSet.FieldByName('DATUM_KREIRANJA').AsDateTime := Now;
    end;
    if dmMICE.dsMicePlacila.DataSet.State in [dsEdit] then
    begin
      dmMICE.dsMicePlacila.DataSet.FieldByName('SPREMENIL_ID').AsInteger := tekocaoseba;
      dmMICE.dsMicePlacila.DataSet.FieldByName('DATUM_SPREMEMBE').AsDateTime := Now;
    end;

    if dmMICE.dsMicePlacila.DataSet.State in [dsEdit, dsInsert] then
    begin
      dmMICE.dsMicePlacila.DataSet.Post;
      isEdited := True;
    end;

    modalResult := mrOK;
  except
    on E: Exception do
    begin
      ModalResult := mrNone;
      MessageDlg('Napaka pri shranjevanju podatkov:' + sLineBreak + E.Message,
        mtError, [mbOK], 0);
    end;
  end;
end;

procedure TdlgMicePlacila.btnPrekliciClick(Sender: TObject);
begin
//    dmMICE.dsMICE_vr.DataSet.EnableControls;
//  if dmMICE.dsMicePlacila.DataSet.State in [dsEdit, dsInsert]
//    then dmMICE.dsMicePlacila.DataSet.Cancel;
  // OnFormClose poskrbi za cancel dataset
  modalResult := mrCancel;
end;

procedure TdlgMicePlacila.cbPartnerPropertiesChange(Sender: TObject);
begin
  pnlZahteva.Enabled := (cbPartner.EditValue <> Null);
  pnlPlacilo.Enabled := (cbPartner.EditValue <> Null);
  PrikaziFinancniInfo;
end;

procedure TdlgMicePlacila.edProcentAvansaExit(Sender: TObject);
var oldv: Variant;
begin
  // Izraèun zahtevanega zneska samo èe je izbran partner
  if cbPartner.EditValue = Null then Exit;

  if (dmMICE.dsMicePlacila.DataSet.FieldByName('PROCENT').OldValue = Unassigned)
    then oldv := Null
    else oldv := dmMICE.dsMicePlacila.DataSet.FieldByName('PROCENT').OldValue;

  // Èe smo spremenili procent izraèunaj zahtevan znesek glede na izbranega plaènika
  if (oldv <> dmMICE.dsMicePlacila.DataSet.FieldByName('PROCENT').NewValue) then
    dmMICE.dsMicePlacila.DataSet.FieldByName('ZAHTEVANO').AsFloat :=
      SimpleRoundTo(((skupaj_storitve_mice_tren_plac + skupaj_storitve_biva_tren_plac) / 100) *
        dmMICE.dsMicePlacila.DataSet.FieldByName('PROCENT').AsFloat, -2);
end;

procedure TdlgMicePlacila.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (ModalResult <> mrOK) and
     Assigned(dmMICE.dsMicePlacila.DataSet) and
     (dmMICE.dsMicePlacila.DataSet.State in [dsEdit, dsInsert]) then
    dmMICE.dsMicePlacila.DataSet.Cancel
end;

procedure TdlgMicePlacila.FormCreate(Sender: TObject);
begin
  formH := Self.Height;
  pnlZahtevaH := pnlZahteva.Height;
  pnlPlaciloH := pnlPlacilo.Height;
end;

procedure TdlgMicePlacila.FormShow(Sender: TObject);
begin
  isEdited := False;

  pnlZahteva.Visible := (dmMICE.dsMicePlacila.DataSet.FieldByName('TIP_VNOSA').AsInteger = 0);
  pnlPlacilo.Visible := (dmMICE.dsMicePlacila.DataSet.FieldByName('TIP_VNOSA').AsInteger = 1);

  // Prilagoditev glede na vidne panele
  if pnlPlacilo.Visible then
  begin
    pnlPlacilo.Align  := alClient;
    pnlZahteva.Align  := alTop;
    Self.Height := formH - pnlZahtevaH;
    Self.Caption := 'Vnos MICE plaèila';
  end;
  if pnlZahteva.Visible then
  begin
    pnlPlacilo.Align  := alTop;
    pnlZahteva.Align  := alClient;
    Self.Height := formH - pnlPlaciloH;
    Self.Caption := 'Vnos MICE zahtevka za avans/plaèilo';
  end;

  dmMICE.sqlPlacniki.Close;
  dmMICE.sqlPlacniki.ParamByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
  dmMICE.sqlPlacniki.Active := True;

  // Èe je samo en plaènik ga kar nastavim
  if (dmMICE.dsMicePlacila.DataSet.State in [dsInsert]) and
     (dmMICE.dsMicePlacila.DataSet.FieldByName('PARTNER_ID').AsInteger = 0) and (dmMICE.sqlPlacniki.RecordCount = 1)
  then dmMICE.dsMicePlacila.DataSet.FieldByName('PARTNER_ID').AsInteger := dmMICE.sqlPlacnikiPLACNIK_ID.AsInteger;

  pnlZahteva.Enabled := (cbPartner.EditValue <> Null); // (dmMICE.dsMicePlacila.DataSet.FieldByName('PARTNER_ID').AsInteger > 0);
  pnlPlacilo.Enabled := (cbPartner.EditValue <> Null);

  PrikaziFinancniInfo;
end;

procedure TdlgMicePlacila.PrikaziFinancniInfo;
var
  plac_id: Integer;
//  pSumVredPlac, pSumVredVsi: Double;
begin
  skupaj_storitve_mice_tren_plac := 0.0;
  skupaj_storitve_mice_vsi_plac := 0.0;
  skupaj_storitve_biva_tren_plac := 0.0;
  skupaj_storitve_biva_vsi_plac := 0.0;

  plac_id := 0;
  if cbPartner.EditValue <> Null then plac_id := cbPartner.EditValue;
//  pSumVredPlac := 0;
//  pSumVredVsi := 0;
  dmMICE.VrniSkupniZnesekBivanj(dmMICE.dsMICE_gl.DataSet.FieldByName('POGODBA_ID').AsInteger,
                                plac_id,
                                skupaj_storitve_biva_tren_plac,
                                skupaj_storitve_biva_vsi_plac);


  // Trenutni plaènik
  //if dmMICE.dsMicePlacila.DataSet.FieldByName('PARTNER_ID').AsInteger = 0 then
  if cbPartner.EditValue = Null then
  begin
    lblTrenPlacStoritve.Caption := '0,00';
    lblTrenPlacStoritveBiv.Caption := '0,00';
    lblTrenPlacStoritveSkupaj.Caption := '0,00';
    lblTrenPlacZahtevano.Caption := '0,00';
    lblTrenPlacPlacano.Caption := '0,00';
    lblTrenPlacRazlika.Caption := '0,00';
  end else
  begin
    sqlPlacila.Close;
    sqlPlacila.ParamByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
    sqlPlacila.ParamByName('PLACNIK_ID').AsInteger := cbPartner.EditValue;
    sqlPlacila.Active := True;
    skupaj_storitve_mice_tren_plac := sqlPlacila.FieldByName('STORITVE').AsFloat;
    lblTrenPlacStoritve.Caption := FormatFloat('##,###,##0.00', skupaj_storitve_mice_tren_plac);
    lblTrenPlacStoritveBiv.Caption := FormatFloat('##,###,##0.00', skupaj_storitve_biva_tren_plac);
    lblTrenPlacStoritveSkupaj.Caption := FormatFloat('##,###,##0.00', skupaj_storitve_mice_tren_plac + skupaj_storitve_biva_tren_plac);
    lblTrenPlacZahtevano.Caption := FormatFloat('##,###,##0.00', sqlPlacila.FieldByName('ZAHTEVANO').AsFloat);
    lblTrenPlacPlacano.Caption := FormatFloat('##,###,##0.00', sqlPlacila.FieldByName('PLACANO').AsFloat);
    lblTrenPlacRazlika.Caption := FormatFloat('##,###,##0.00',
      (skupaj_storitve_mice_tren_plac + skupaj_storitve_biva_tren_plac) -
      sqlPlacila.FieldByName('PLACANO').AsFloat);
  end;

  // Vsi plaèniki
  sqlPlacila.Close;
  sqlPlacila.ParamByName('MICEGL_AI').AsInteger := dmMICE.dsMICE_gl.DataSet.FieldByName('MICEGL_AI').AsInteger;
  sqlPlacila.ParamByName('PLACNIK_ID').AsInteger := 0; // Vsi plaèniki
  sqlPlacila.Active := True;
  skupaj_storitve_mice_vsi_plac := sqlPlacila.FieldByName('STORITVE').AsFloat;
  lblVsiPlacStoritve.Caption := FormatFloat('##,###,##0.00', skupaj_storitve_mice_vsi_plac);
  lblVsiPlacStoritveBiv.Caption := FormatFloat('##,###,##0.00', skupaj_storitve_biva_vsi_plac);
  lblVsiPlacStoritveSkupaj.Caption := FormatFloat('##,###,##0.00', skupaj_storitve_mice_vsi_plac + skupaj_storitve_biva_vsi_plac);
  lblVsiPlacZahtevano.Caption := FormatFloat('##,###,##0.00', sqlPlacila.FieldByName('ZAHTEVANO').AsFloat);
  lblVsiPlacPlacano.Caption := FormatFloat('##,###,##0.00', sqlPlacila.FieldByName('PLACANO').AsFloat);
  lblVsiPlacRazlika.Caption := FormatFloat('##,###,##0.00',
    (skupaj_storitve_mice_vsi_plac + skupaj_storitve_biva_vsi_plac) -
    sqlPlacila.FieldByName('PLACANO').AsFloat);
  sqlPlacila.Close;

end;

end.
