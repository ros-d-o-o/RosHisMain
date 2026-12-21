unit FormPristopnica;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  vcl.wwdbdatetimepicker, vcl.wwdbedit, vcl.wwdotdot, vcl.wwdbcomb, Vcl.Mask,
  Vcl.DBCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, vcl.wwdblook, vcl.wwdbdlg,
  Vcl.CheckLst, vcl.wwcheckbox, vcl.wwspeedbutton, vcl.wwdbnavigator,
  vcl.wwclearpanel, Vcl.Grids, vcl.wwdbigrd, vcl.wwdbgrid, Vcl.DBGrids,
  Vcl.WinXCtrls, Datasnap.DBClient, Datasnap.Provider, FireDAC.UI.Intf,
  FireDAC.VCLUI.Async, FireDAC.Comp.UI, System.ImageList, Vcl.ImgList,System.Character,System.DateUtils,System.RegularExpressions,
  vcl.wwdialog, vcl.wwidlg, vcl.wwintl, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Phys, FireDAC.Phys.Oracle, FireDAC.Phys.OracleDef, FireDAC.VCLUI.Wait;

type
  TfrmPristopnica = class(TForm)
    CatPanelGroupPristopnica: TCategoryPanelGroup;
    cpGostNaziv: TCategoryPanel;
    pnlIskalnik: TPanel;
    cpGostNaslovPosiljanje: TCategoryPanel;
    cpGostInteresi: TCategoryPanel;
    SPsplosno2: TPanel;
    dbGostId: TDBEdit;
    dbIme: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dbPriimek: TDBEdit;
    Label5: TLabel;
    dsJezikivnaSkupina: TDataSource;
    sqlJezikovnaSkupina: TFDQuery;
    sqlDrzave: TFDQuery;
    dsDrzave: TDataSource;
    cbJezik: TwwDBLookupComboDlg;
    StackPanel4: TPanel;
    Label10: TLabel;
    cbDrzavaPosiljanje: TwwDBLookupComboDlg;
    Label11: TLabel;
    edPostaPosiljanje: TDBEdit;
    Label12: TLabel;
    edKrajPosiljanje: TDBEdit;
    Label13: TLabel;
    edNaslovPosiljanje: TDBEdit;
    cbZanimaMe: TCheckListBox;
    pnlOtroci: TPanel;
    grdOtroci: TwwDBGrid;
    pnlIskalnikGumbi: TPanel;
    gpISKALNIK: TGridPanel;
    SearchBox1: TSearchBox;
    pnlIskalnikGrid: TPanel;
    DBGrid1: TwwDBGrid;
    DBNavigator1: TDBNavigator;
    TimerSearchBox: TTimer;
    dsEntitete: TDataSource;
    sqlGOSTIiskanje: TFDQuery;
    FDGUIxAsyncExecuteDialog1: TFDGUIxAsyncExecuteDialog;
    ilNaborIkon: TImageList;
    btnNew: TButton;
    btnOk: TButton;
    btnCancel: TButton;
    sqlGost: TFDQuery;
    sqlPom: TFDQuery;
    sqlGostGOST_ID: TFloatField;
    sqlGostTIP_GOST: TStringField;
    sqlGostNAZIV: TStringField;
    sqlGostSPOL: TStringField;
    sqlGostDAT_ROJSTVA: TDateTimeField;
    sqlGostEMSO: TStringField;
    sqlGostKRAJ_ROJSTVA: TStringField;
    sqlGostNAS_ULICA: TStringField;
    sqlGostNAS_POSTA: TStringField;
    sqlGostNAS_KRAJ: TStringField;
    sqlGostOBCINA_ID: TFloatField;
    sqlGostDRZAVA_ID: TFloatField;
    sqlGostPOKLIC_ID: TStringField;
    sqlGostDEJAVNOST_ID: TStringField;
    sqlGostSTOPNJA_IZOB: TFloatField;
    sqlGostSTAN: TFloatField;
    sqlGostINTERES: TFloatField;
    sqlGostOPOMBA: TStringField;
    sqlGostTEL: TStringField;
    sqlGostFAX: TStringField;
    sqlGostEMAIL: TStringField;
    sqlGostTITULA: TStringField;
    sqlGostPRIPADNOST: TStringField;
    sqlGostPRIIMEK: TStringField;
    sqlGostIME: TStringField;
    sqlGostBONUS: TFloatField;
    sqlGostDRZAVLJAN_ID: TFloatField;
    sqlGostCRM_ID: TStringField;
    sqlGostOPOMBA2: TStringField;
    sqlGostOSEBA_ID_STAT: TFloatField;
    sqlGostCRM_RAZRED_ID: TFloatField;
    sqlGostDATUM_SPREMEMBE: TDateTimeField;
    sqlGostSPREJET_OBRAZEC: TStringField;
    sqlGostDATUM_OBRAZEC: TDateTimeField;
    sqlGostJEZIK_SK: TFloatField;
    sqlGostCRM: TFloatField;
    sqlGostTEL_GSM: TStringField;
    sqlGostPZ_KARTICA: TStringField;
    sqlGostVIR_PRIDOBITVE: TStringField;
    sqlGostSTRM_PRISTOPA: TFloatField;
    sqlGostOPERATER_PRISTOPA: TFloatField;
    sqlGostDATUM_PRISTOPA: TDateTimeField;
    sqlGostSKUPAJ_TOCKE: TFloatField;
    sqlGostKORISCENE_TOCKE: TFloatField;
    sqlGostSTANJE: TFloatField;
    sqlGostNIVO_CLANSTVA: TFloatField;
    sqlGostPARTNER_ID: TFloatField;
    sqlGostCRM_DATUM_PODPISA: TDateTimeField;
    sqlGostCRM_STATUS_CLANSTVA: TFloatField;
    sqlGostOSEBA_ID_SPREMEMBE: TFloatField;
    sqlGostSPOROCILA_PREK: TStringField;
    sqlGostTIP_OBRAZEC: TStringField;
    sqlGostWRM: TStringField;
    sqlGostTIP_STALNOSTI_ID: TFloatField;
    sqlGostTIP_SPECIFIK_ID: TFloatField;
    sqlGostTIP_SLH_ID: TFloatField;
    sqlGostINDEKS: TFloatField;
    sqlGostPRISTOPNA_IZJAVA: TStringField;
    sqlGostDATUM_VPISA: TDateTimeField;
    sqlGostTUJA_SIFRA: TStringField;
    sqlGostDATUM_PREKLIC: TDateTimeField;
    sqlGostDATUM_CLAN: TDateTimeField;
    sqlGostV_UPORABI: TFloatField;
    dsGost: TDataSource;
    sqlOtroci: TFDQuery;
    dsOtroci: TDataSource;
    sqlNaslovi: TFDQuery;
    dsNaslovi: TDataSource;
    sqlSDP: TFDQuery;
    dsSDP: TDataSource;
    sqlStatus: TFDQuery;
    dsStatus: TDataSource;
    sqlZanimaMeCRM_PONUDBE: TFDQuery;
    dsZanimaMe: TDataSource;
    sqlCrm_Gost_Ponudbe: TFDQuery;
    dsCrm_Gost_Ponudbe: TDataSource;
    sqlStanjeTock: TFDQuery;
    dsStanjeTock: TDataSource;
    sqlPoste: TFDQuery;
    dsPoste: TDataSource;
    IsciPoste: TwwLookupDialog;
    sqlGostCRM_OBRAZEC_PODPISAN: TFloatField;
    btnIskanje: TButton;
    sqlGostSTALNOST: TStringField;
    sqlGostZZZSSTEV: TStringField;
    sqlGdprGost: TFDQuery;
    wwIntl1: TwwIntl;
    cbSpolOtroci: TwwDBComboBox;
    dbRecepcija: TFDConnection;
    wc: TFDGUIxWaitCursor;
    FDPhysOracleDriverLink1: TFDPhysOracleDriverLink;
    sqlRazred: TFDQuery;
    dsRazred: TDataSource;
    IsciDrzavo: TwwLookupDialog;
    Label4: TLabel;
    cbSpol: TwwDBComboBox;
    Label15: TLabel;
    dtDatRojstva: TwwDBDateTimePicker;
    Label9: TLabel;
    cbDrzavaNaslov: TwwDBLookupComboDlg;
    Label8: TLabel;
    edNaslov: TDBEdit;
    Label6: TLabel;
    edPosta: TDBEdit;
    Label7: TLabel;
    edKraj: TDBEdit;
    Label29: TLabel;
    dbKrajRojstva: TDBEdit;
    Label21: TLabel;
    edTelefon: TDBEdit;
    Label18: TLabel;
    edEmail: TDBEdit;
    Label16: TLabel;
    dbSTclanovGospod: TDBEdit;
    Label26: TLabel;
    DBstotrok: TDBEdit;
    Label17: TLabel;
    cbPoklic: TwwDBComboBox;
    cbVirPridobitve: TwwDBComboBox;
    Label14: TLabel;
    DBNavigator2: TDBNavigator;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure SearchBox1Change(Sender: TObject);
    procedure TimerSearchBoxTimer(Sender: TObject);
    procedure sqlGOSTIiskanjeBeforeOpen(DataSet: TDataSet);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure SearchBox1Enter(Sender: TObject);
    procedure sqlGostBeforeOpen(DataSet: TDataSet);
    procedure btnNewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure sqlGostNewRecord(DataSet: TDataSet);
    procedure btnOkClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure sqlOtrociBeforeOpen(DataSet: TDataSet);
    procedure sqlNasloviBeforeOpen(DataSet: TDataSet);
    procedure sqlOtrociNewRecord(DataSet: TDataSet);
    procedure sqlNasloviNewRecord(DataSet: TDataSet);
    procedure sqlSDPNewRecord(DataSet: TDataSet);
    procedure cbZanimaMeClickCheck(Sender: TObject);
    procedure sqlGostBeforePost(DataSet: TDataSet);
    procedure sqlGostAfterPost(DataSet: TDataSet);
    procedure sqlSDPBeforeOpen(DataSet: TDataSet);
    procedure edPostaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPostaPosiljanjeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SearchBox1Exit(Sender: TObject);
    procedure btnIskanjeClick(Sender: TObject);
    procedure SearchBox1KeyPress(Sender: TObject; var Key: Char);
    procedure dbPriimekExit(Sender: TObject);
    procedure CatPanelGroupPristopnicaEnter(Sender: TObject);
    procedure dbImeExit(Sender: TObject);
    procedure cbDrzavaNaslovExit(Sender: TObject);
    procedure edPostaExit(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edEmailExit(Sender: TObject);
    procedure sqlGostBeforeEdit(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edNaslovExit(Sender: TObject);
    procedure edNaslovPosiljanjeExit(Sender: TObject);
    procedure sqlStanjeTockBeforeOpen(DataSet: TDataSet);
    procedure DBGrid1TitleClick(Column: TColumn);
    procedure dbDrzavljanstvoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edPostaPosiljanjeExit(Sender: TObject);
    procedure cbDrzavaNaslovKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbDrzavaPosiljanjeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbJezikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sqlGostAfterOpen(DataSet: TDataSet);
    procedure sqlGostAfterInsert(DataSet: TDataSet);
    procedure DBGrid1CalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont; ABrush: TBrush);
    procedure dtDatRojstvaExit(Sender: TObject);
    procedure dtDatRojstvaEnter(Sender: TObject);
  private
    { Private declarations }
   KontrolaAjpes :Boolean;
   IniDrzavaId:Integer;
   GlobalCrmGostId, GostCRM_1:Integer;
   TekociVirPridobitve:String;
   DatRojen_save:TDateTime;
   Function  preveripodatke:String;
   Procedure GostUrejanje(const pgostid:Integer; const popis:string);
   Procedure GostVpogled(const pgostid:Integer; const popis:string);
   Function gdpr_gost( poseba_id, pgostid,pvo:integer;  pizvor, popis:string):Boolean;
   function GostJePrijava_ajpes(Gost_id : double) : boolean;
   Procedure NapolniCBTip;
   Procedure UrediZanimaMe(const pponudbaid:String; const pChecked:Boolean);
   Function Drzavljanstvo(const pdrzavaid:integer):string;
   Function PoveziDB:Boolean;
   Function PreveriZakleniGosta:string;
    procedure PripraviPodatkeDetails;
   function PreveriObstajaEmail(G_id : Double; email : string) : boolean;
  public
    { Public declarations }
    pTekociObrat:Integer;
    pTekocaOseba:Integer;
    procedure PrikaziPristopnico(const pOseba,pObrat, pFD,pGostId:Integer;pKontrolaAJpes:Boolean=False);
  end;

var
  frmPristopnica: TfrmPristopnica;

implementation

{$R *.dfm}

uses BazeRos, Global_params;

Function PreveriEmail(const pemail:string):Boolean;
const
  EMAIL_REGEX = '^((?>[a-zA-Z\d!#$%&''*+\-/=?^_`{|}~]+\x20*|"((?=[\x01-\x7f])'
             +'[^"\\]|\\[\x01-\x7f])*"\x20*)*(?<angle><))?((?!\.)'
             +'(?>\.?[a-zA-Z\d!#$%&''*+\-/=?^_`{|}~]+)+|"((?=[\x01-\x7f])'
             +'[^"\\]|\\[\x01-\x7f])*")@(((?!-)[a-zA-Z\d\-]+(?<!-)\.)+[a-zA-Z]'
             +'{2,}|\[(((?(?<!\[)\.)(25[0-5]|2[0-4]\d|[01]?\d?\d))'
             +'{4}|[a-zA-Z\d\-]*[a-zA-Z\d]:((?=[\x01-\x7f])[^\\\[\]]|\\'
             +'[\x01-\x7f])+)\])(?(angle)>)$';
Begin
Result := Tregex.IsMatch(pemail, EMAIL_REGEX);
End;

function TfrmPristopnica.PreveriObstajaEmail(G_id : Double; email : string) : boolean;
begin
  result := false;
  if email <> '' then begin

    TRY
      sqlPom.Close;
      sqlPom.SQL.Text:='select EMAIL, NAZIV '+
                        ' from GOST '+
                       ' where lower(EMAIL) like '''+AnsiLowerCase(email)+''''+
                         ' and GOST_ID <> '+FloatToStr(G_id);
      sqlPom.open;

      Result := not (sqlPom.eof and sqlPom.bof);

      if Result then
        ShowMessage('Email je vpisan na kartoteki gosta '+sqlPom.fieldbyname('NAZIV').asstring+'!');

    FINALLY
     sqlPom.Close;
    END;

  end;
end;


Function PreveriAlpha(const pvstop:string):String;
var i:integer;
begin
 for i := low(pvstop) to high(pvstop) do begin
     if IsLetter(pvstop[i]) or IsWhiteSpace(pvstop[i])
//     if IsLetterOrDigit(pvstop[i]) or IsWhiteSpace(pvstop[i])
       or (pvstop[i]='-')
       or (pvstop[i]='''')
         then
       Result:=Result+pvstop[i];

 end;
end;

Function PreveriAlphaNumericOstalo(const pvstop:string):String;
var i:integer;
begin
 for i := low(pvstop) to high(pvstop) do begin
     if IsLetterOrDigit(pvstop[i]) or IsWhiteSpace(pvstop[i])
       or (pvstop[i]='-')
       or (pvstop[i]='''')
       or (pvstop[i]='/')
         then
       Result:=Result+pvstop[i];

 end;
end;

Function TfrmPristopnica.Drzavljanstvo(const pdrzavaid:integer):string;
Begin
  if not sqlDrzave.active then
     sqlDrzave.OPEN();
  if sqlDrzave.Locate('DRZAVA_ID',pdrzavaid,[]) then
    result:=sqlDrzave.FieldByName('NAZIV').AsString
  else
    result:='';
End;

procedure TfrmPristopnica.dtDatRojstvaEnter(Sender: TObject);
begin
  DatRojen_save := Int(sqlGostDAT_ROJSTVA.AsDateTime);
end;

procedure TfrmPristopnica.dtDatRojstvaExit(Sender: TObject);
var
  DatRojen : TDateTime;
begin
  if (sqlGostDAT_ROJSTVA.asdatetime<=StrToDate('01.01.1900')) then begin
    ShowMessage('Napaka Datum rojstva !');
    if dtDatRojstva.canfocus then
       dtDatRojstva.setfocus;
    Exit;
  end;

  DatRojen := Int(sqlGostDAT_ROJSTVA.AsDateTime);
//  if Trunc(Date-dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime) <= (18 * 365) + Trunc((Date-dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime)/(365*4))  then begin
  if Trunc(Date-DatRojen) <= (18 * 365) + Trunc((Date-DatRojen)/(365*4))  then begin
    ShowMessage('Gost je mladoleten. Pristopnica ni možna!');
    sqlGostDAT_ROJSTVA.AsDateTime := DatRojen_save;
    if dtDatRojstva.canfocus then
       dtDatRojstva.setfocus;
  end;
end;

procedure TfrmPristopnica.btnCancelClick(Sender: TObject);
begin
sqlGost.Cancel;
self.Close;
end;

procedure TfrmPristopnica.btnIskanjeClick(Sender: TObject);
begin
  if Length(SearchBox1.Text) > 2 then Begin
    if sqlGOSTIiskanje.FetchOptions.Mode=fmAll then
       sqlGOSTIiskanje.FetchOptions.Mode:=fmOnDemand;
    sqlGOSTIiskanje.close;
    sqlGOSTIiskanje.open;
  end;
  if dbpriimek.canfocus then
     dbpriimek.setfocus;
end;

procedure TfrmPristopnica.btnNewClick(Sender: TObject);
begin
CatPanelGroupPristopnica.Enabled:=true;
pnlIskalnik.Height:=35;
//SPnoviGost.Enabled:=True;
//dmai.NovaSifra('GOST_ID'); SELECT GOST_ID.nextval FROM dual
TRY
sqlPom.Close;
sqlPom.SQL.Text:='SELECT GOST_ID.nextval FROM dual';
sqlPom.open;
GlobalCrmGostId:=sqlPom.Fields[0].AsInteger;
sqlGost.Close;
sqlGost.Open;
sqlGost.Insert;
if dbPriimek.CanFocus then
  dbPriimek.SetFocus;
FINALLY
 sqlPom.Close;
END;
end;

procedure TfrmPristopnica.btnOkClick(Sender: TObject);
var st:string;
begin
st:=frmPristopnica.preveripodatke;
if st<>''then
   ShowMessage('Manjkajo podatki !'+st)
else if PreveriObstajaEmail(sqlGostGOST_ID.AsFloat, Trim(sqlGostEMAIL.AsString)) then begin
  edEmail.SetFocus;
end
else Begin
if sqlGost.State<>DSBROWSE then
  sqlGost.Post;
self.Close;
End;
end;



procedure TfrmPristopnica.CatPanelGroupPristopnicaEnter(Sender: TObject);
begin
if pnlIskalnik.Height>35 then
  pnlIskalnik.Height:=35;

end;

procedure TfrmPristopnica.DBGrid1CalcCellColors(Sender: TObject; Field: TField;
  State: TGridDrawState; Highlight: Boolean; AFont: TFont; ABrush: TBrush);
begin
 if sqlGOSTIiskanje.Active then begin
   if sqlGOSTIiskanje.FieldByName('CRM').AsInteger=1 then Begin
     AFont.Color:=clGreen;
     Afont.Style:= [fsbold];
   End;
 end;

end;

procedure TfrmPristopnica.DBGrid1DblClick(Sender: TObject);
var poms:string;
begin
CatPanelGroupPristopnica.Enabled:=true;
pnlIskalnik.Height:=35;
GlobalCrmGostId:=sqlGOSTIiskanje.FieldByName('GOST_ID').AsInteger;
sqlGost.Close;
sqlGost.Open;
sqlGost.edit;
GostVpogled(sqlGostGOST_ID.AsInteger,'PZ PRISTOPNICA ');
poms:=frmPristopnica.PreveriZakleniGosta;
if poms<>'' then
  ShowMessage(poms);

//SPnoviGost.Enabled:=False;
end;

procedure TfrmPristopnica.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if key=VK_RETURN then
    DBGrid1DblClick(SELF);

end;

procedure TfrmPristopnica.DBGrid1TitleClick(Column: TColumn);
begin

//try
// if sqlGost.IndexFieldNames<>Column.FieldName then Begin
//    sqlGost.IndexFieldNames:=Column.FieldName;
// End;
//except
//end;
end;

procedure TfrmPristopnica.dbImeExit(Sender: TObject);
begin
sqlGostIME.AsString:= PreveriAlpha(Trim(sqlGostIME.AsString));
end;

procedure TfrmPristopnica.dbPriimekExit(Sender: TObject);
begin
sqlGostPRIIMEK.AsString:=  PreveriAlpha(Trim(sqlGostPRIIMEK.AsString));
end;

procedure TfrmPristopnica.edEmailExit(Sender: TObject);
begin
if edEmail.Text='' then exit;

if not PreveriEmail(Trim(sqlGostEMAIL.AsString)) then Begin
  ShowMessage('Napaka email !');
  edEmail.SetFocus;
end
else if PreveriObstajaEmail(sqlGostGOST_ID.AsFloat, Trim(sqlGostEMAIL.AsString)) then Begin
  edEmail.SetFocus;
end;
end;

procedure TfrmPristopnica.edNaslovExit(Sender: TObject);
begin
//sqlGostNAS_ULICA.AsString:=  PreveriAlphaNumericOstalo(Trim(sqlGostNAS_ULICA.AsString));
end;

procedure TfrmPristopnica.edNaslovPosiljanjeExit(Sender: TObject);
begin
//sqlNaslovi.FieldByName('NASLOV').AsString:=  PreveriAlphaNumericOstalo(Trim(sqlNaslovi.FieldByName('NASLOV').AsString));
end;

procedure TfrmPristopnica.edPostaExit(Sender: TObject);
begin

   if not sqlPoste.active then
      sqlPoste.Open();
   if sqlPoste.Locate('POSTA_ID',sqlGostNAS_POSTA.AsString,[]) then Begin
      if sqlGostDRZAVA_ID.AsInteger=sqlPoste.FieldByName('DRZAVA_ID').AsInteger then
        sqlGostNAS_KRAJ.AsString:=sqlPoste.FieldByName('NAZIVPOSTA').AsString;
   END;

end;

procedure TfrmPristopnica.edPostaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if key=vk_f2 then begin
   key:=0;
   if not sqlPoste.active then
      sqlPoste.Open();
   if IsciPoste.Execute then Begin
     sqlGostNAS_POSTA.AsString:=sqlPoste.FieldByName('POSTA_ID').AsString;
     sqlGostNAS_KRAJ.AsString:=sqlPoste.FieldByName('NAZIVPOSTA').AsString;
   end;
end;
end;

procedure TfrmPristopnica.edPostaPosiljanjeExit(Sender: TObject);
begin
   if not sqlPoste.active then
      sqlPoste.Open();
   if sqlPoste.Locate('POSTA_ID',sqlGostNAS_POSTA.AsString,[]) then Begin
      if sqlPoste.FieldByName('DRZAVA_ID').AsInteger=sqlNaslovi.fieldByName('DRZAVA').AsInteger then
        sqlNaslovi.FieldByName('POSTA_KRAJ').AsString:=sqlPoste.FieldByName('NAZIVPOSTA').AsString;

   END;
end;

procedure TfrmPristopnica.edPostaPosiljanjeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
if key=vk_f2 then begin
   key:=0;
   if not sqlPoste.active then
      sqlPoste.Open();
   if IsciPoste.Execute then Begin
     sqlNaslovi.FieldByName('POSTA').AsString:=sqlPoste.FieldByName('POSTA_ID').AsString;
     sqlNaslovi.FieldByName('POSTA_KRAJ').AsString:=sqlPoste.FieldByName('NAZIVPOSTA').AsString;
   end;
end;

end;

procedure TfrmPristopnica.SearchBox1Enter(Sender: TObject);
begin
CatPanelGroupPristopnica.Enabled:=false;
pnlIskalnik.Height:=250;
SearchBox1.SelectAll;
end;


procedure TfrmPristopnica.SearchBox1Exit(Sender: TObject);
begin
//if cbVirPridobitve.CanFocus then
//  cbVirPridobitve.SetFocus;

end;

procedure TfrmPristopnica.SearchBox1KeyPress(Sender: TObject; var Key: Char);
begin
   if (ActiveControl=SearchBox1) and (key=#13) then
        btnIskanje.Click;
end;

procedure TfrmPristopnica.FormCreate(Sender: TObject);
begin
IniDrzavaId:=1;
frmPristopnica.Height:=CatPanelGroupPristopnica.Height+pnlIskalnik.Height+45;
end;

procedure TfrmPristopnica.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if key=vk_escape then
  btnCancelClick(self);
end;

procedure TfrmPristopnica.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #10 then
  begin
    Key := #0;
    exit;
  end
  else if Key <> #13 then
    Exit; { if isnt's an enter key }
  with Sender as TForm do
    begin
      if  (ActiveControl is TDBMemo) then
      else
      if (ActiveControl=SearchBox1) and (key=#13) then begin
           btnIskanje.Click;
      end
      else
      if (ActiveControl is TwwDBGrid) then
      Else begin
        Key := #0; { eat enter key }
        Perform(WM_NEXTDLGCTL, 0, 0); { move to next control }
      end;
    end;
end;

Procedure TfrmPristopnica.NapolniCBTip;
var
 i:integer;
begin
sqlCrm_Gost_Ponudbe.close;
sqlCrm_Gost_Ponudbe.parambyname('pgostid').AsInteger:=sqlGostGOST_ID.AsInteger;
sqlCrm_Gost_Ponudbe.open;

cbZanimaMe.Items.Clear;
sqlZanimaMeCRM_PONUDBE.Close;
sqlZanimaMeCRM_PONUDBE.open;
i:=0;
while not sqlZanimaMeCRM_PONUDBE.Eof do begin
//  cbZanimaMe.Items.Add(sqlZanimaMeCRM_PONUDBE.FieldByName('NAZIV').AsString);
  cbZanimaMe.Items.Add(sqlZanimaMeCRM_PONUDBE.FieldByName('NAZIV').AsString+'='+sqlZanimaMeCRM_PONUDBE.FieldByName('PONUDBA_ID').AsString);
  if sqlCrm_Gost_Ponudbe.Locate('PONUDBA_ID',sqlZanimaMeCRM_PONUDBE.FieldByName('PONUDBA_ID').AsInteger,[]) then
     cbZanimaMe.Checked[i]:=true;
  i:=i+1;
  sqlZanimaMeCRM_PONUDBE.next;
end;
end;

procedure TfrmPristopnica.cbDrzavaNaslovExit(Sender: TObject);
begin
  if (sqlGostJEZIK_SK.AsInteger=0) and (sqlDrzave.FieldByName('PRIVZET_JEZIK_SK').asinteger<>0) then
     sqlGostJEZIK_SK.AsInteger:=sqlDrzave.FieldByName('PRIVZET_JEZIK_SK').asinteger;

end;

procedure TfrmPristopnica.cbDrzavaNaslovKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if key=vk_f2 then begin
    key:=0;
    cbDrzavaNaslov.DropDown;
 end;
end;

procedure TfrmPristopnica.cbDrzavaPosiljanjeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if key=vk_f2 then begin
    key:=0;
    cbDrzavaPosiljanje.DropDown;
 end;
end;

procedure TfrmPristopnica.cbJezikKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if key=vk_f2 then begin
    key:=0;
    cbJezik.DropDown;
 end;
end;

procedure TfrmPristopnica.cbZanimaMeClickCheck(Sender: TObject);
VAR
 i:Integer;
begin
if not sqlCrm_Gost_Ponudbe.Active then Begin     // chek sqlsdp zakaj se izvede cancel ...
 sqlCrm_Gost_Ponudbe.parambyname('pgostid').AsInteger:=sqlGostGOST_ID.AsInteger;
 sqlCrm_Gost_Ponudbe.open;
End;

for i := 0 to cbZanimaMe.Items.Count-1 do
   UrediZanimaMe(cbZanimaMe.items.ValueFromIndex[i],cbZanimaMe.Checked[i])
end;

procedure TfrmPristopnica.dbDrzavljanstvoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if key=vk_f2 then begin
    key:=0;
    if IsciDrzavo.Execute then
      sqlGostDRZAVLJAN_ID.AsInteger:=sqlDrzave.FieldByName('DRZAVA_ID').AsInteger
 end;
end;

Procedure TfrmPristopnica.UrediZanimaMe(const pponudbaid:String; const pChecked:Boolean);
begin
  if sqlCrm_Gost_Ponudbe.Locate('PONUDBA_ID',StrToInt(pponudbaid),[]) then Begin
     if not pChecked then // briši
        sqlCrm_Gost_Ponudbe.Delete;
  end
  else
  if pChecked then begin
    sqlCrm_Gost_Ponudbe.Insert;
    sqlCrm_Gost_Ponudbe.FieldByName('PONUDBA_ID').AsInteger:=StrToInt(pponudbaid);
    sqlCrm_Gost_Ponudbe.FieldByName('GOST_ID').AsInteger:=sqlGostGOST_ID.AsInteger;
    sqlCrm_Gost_Ponudbe.post;
  end;


end;


procedure TfrmPristopnica.FormShow(Sender: TObject);
begin
dtDatRojstva.ReadOnly := (sqlGost.State = dsEdit) and (not Glob_UpdateCRM_podatkeGosta);
edEmail.ReadOnly := (edEmail.Text<>'') and (GostCRM_1=1) and (sqlGost.State = dsEdit) and (not Glob_UpdateCRM_podatkeGosta);

sqlDrzave.Open();
sqlDrzave.IndexFieldNames:='NAZIV';
sqlJezikovnaSkupina.Open();
sqlStatus.Open();
sqlRazred.Open();
sqlJezikovnaSkupina.IndexFieldNames:='NAZIV';
if SearchBox1.CanFocus and (GlobalCrmGostId=0) then begin
   CatPanelGroupPristopnica.Enabled:=false;
   SearchBox1.SetFocus;
end
else
 CatPanelGroupPristopnica.Enabled:=true;

try
//  sqlPom.SQL.Text:='SELECT STATUS_GOSTA_ID, NAZIV FROM STATUS_GOSTA ORDER BY NAZIV';
//  cbStatusGosta.Items.Clear;
//  sqlPom.Open();
//  while not sqlPom.Eof do Begin
//    cbStatusGosta.Items.Add(sqlPom.FieldByName('NAZIV').AsString +#9+sqlPom.FieldByName('STATUS_GOSTA_ID').AsString);
//    sqlPom.Next;
//  end;
//  cbStatusGosta.ApplyList;
finally
//  sqlPom.close;
end;
end;

procedure TfrmPristopnica.SearchBox1Change(Sender: TObject);
begin
//  TimerSearchBox.Enabled := true;
end;


procedure TfrmPristopnica.sqlGostAfterInsert(DataSet: TDataSet);
begin
  PripraviPodatkeDetails; // crm_gost_ponudbe
end;

procedure TfrmPristopnica.sqlGostAfterOpen(DataSet: TDataSet);
begin
  PripraviPodatkeDetails; // crm_gost_ponudbe
end;

procedure TfrmPristopnica.sqlGostAfterPost(DataSet: TDataSet);
begin
  if sqlOtroci.State<>dsBrowse then
     sqlOtroci.Post;
  if sqlSDP.State<>dsBrowse then
     sqlSDP.Post;
  if sqlNaslovi.State<>dsBrowse then
     sqlNaslovi.Post;
  if sqlZanimaMeCRM_PONUDBE.State<>dsBrowse then
     sqlZanimaMeCRM_PONUDBE.Post;
end;

function TfrmPristopnica.GostJePrijava_ajpes(Gost_id : double) : boolean;
begin
  sqlPom.sql.text:=
            'select PA.PRIJAVA_ID, P.DAT_PRI '+
             ' from PRIJAVA P '+
                  ' inner join PRIJAVA_AJPES PA on PA.PRIJAVA_ID = P.PRIJAVA_ID '+
            ' where P.PRIJAVLJEN = ''D'''+
              ' and P.GOST_ID = '+FloatToStr(Gost_id);
  sqlPom.Open();
  Result := (not (sqlPom.eof and sqlPom.bof)) AND (sqlPom.fieldbyname('DAT_PRI').AsDateTime + 0.5 < Now);   // toleranca 12 ur

end;

procedure TfrmPristopnica.sqlGostBeforeEdit(DataSet: TDataSet);
begin
GostCRM_1 := sqlGostCRM.AsInteger;
if sqlGostCRM.AsInteger<>1 then
  sqlGostCRM.AsInteger:=1;
//if sqlGostDATUM_OBRAZEC.AsDateTime<StrToDate('01.01.1900') then begin
// sqlGostDATUM_OBRAZEC.AsDateTime:=date; // kaj pri edit ?
//sqlGostDATUM_PRISTOPA.AsDateTime:=date; // kaj pri edit ?
//sqlGostCRM_DATUM_PODPISA.AsDateTime:=date;  // ZVOP
//end;
if sqlGostCRM_OBRAZEC_PODPISAN.AsInteger=0 then
  sqlGostCRM_OBRAZEC_PODPISAN.AsInteger:=1; // ZVOP
if sqlGostCRM_STATUS_CLANSTVA.AsInteger=0 then
  sqlGostCRM_STATUS_CLANSTVA.Asinteger:=3;
if sqlGostOPERATER_PRISTOPA.AsInteger=0 then
sqlGostOPERATER_PRISTOPA.AsInteger:=pTekocaOseba;
if sqlGostCRM_RAZRED_ID.AsInteger=0 then
  sqlGostCRM_RAZRED_ID.AsInteger:=1;

if sqlGostSTRM_PRISTOPA.AsInteger=0 then
  sqlGostSTRM_PRISTOPA.AsInteger:=pTekociObrat;
if sqlGostNIVO_CLANSTVA.AsInteger=0 then
  sqlGostNIVO_CLANSTVA.AsInteger:=1;
if sqlGostDRZAVA_ID.AsInteger=0 then
  sqlGostDRZAVA_ID.AsInteger:=1;
if sqlGostSPOL.AsString='' then
 sqlGostSPOL.AsString:='Z';
if sqlGostTIP_GOST.AsString='' then
  sqlGostTIP_GOST.AsString:='D';

if sqlGostVIR_PRIDOBITVE.AsString='' then Begin
if TekociVirPridobitve='' then
 sqlGostVIR_PRIDOBITVE.AsString:='R'
else
 sqlGostVIR_PRIDOBITVE.AsString:=TekociVirPridobitve;
End;
//  PreveriZakleniGosta;
end;

procedure TfrmPristopnica.sqlGostBeforeOpen(DataSet: TDataSet);
begin
   sqlGOST.ParamByName('pgostid').asinteger:=GlobalCrmGostId;
end;

procedure TfrmPristopnica.sqlGostBeforePost(DataSet: TDataSet);
begin
//napolni naslove ce jih ni
//15.01.2020
if (sqlGostDATUM_PRISTOPA.AsDateTime<StrToDate('01.01.1900')) and (sqlGostCRM.AsInteger=1) then
  sqlGostDATUM_PRISTOPA.AsDateTime:=date; // kaj pri edit ?
if (sqlGostCRM_DATUM_PODPISA.AsDateTime<StrToDate('01.01.1900')) and (sqlGostCRM.AsInteger=1) then
  sqlGostCRM_DATUM_PODPISA.AsDateTime:=date;  // ZVOP

sqlGostDRZAVLJAN_ID.AsInteger:=sqlGostDRZAVA_ID.AsInteger;
if sqlGostGOST_ID.asinteger=0 then Begin
   sqlGost.Cancel;
   ShowMessage('Napaka GOST_ID !');
End;
if sqlGost.modified then Begin
sqlGostNAZIV.AsString:=sqlGostPRIIMEK.AsString+' '+sqlGostIME.AsString;
sqlGostOSEBA_ID_SPREMEMBE.AsInteger:=pTekocaOseba;

if sqlGostTIP_GOST.AsString='' then Begin
  if sqlGostDRZAVA_ID.AsInteger<>IniDrzavaId then
    sqlGostTIP_GOST.AsString:='T'
  else
    sqlGostTIP_GOST.AsString:='D'
end;
if sqlGostSTALNOST.AsString='' then
   sqlGostSTALNOST.AsString:='1';

// SDP
if sqlSDP.State<>dsBrowse then Begin
  sqlSDP.FieldByName('DATUM_ROJSTVA').AsDateTime:=sqlGostDAT_ROJSTVA.AsDateTime;
  sqlSDP.FieldByName('SPOL').AsString:=sqlGostSPOL.AsString;
  sqlSDP.post;
end;


if (sqlNaslovi.RecordCount=0) and
(sqlGostNAS_ULICA.AsString<>sqlNaslovi.FieldByName('NASLOV').AsString) and
(sqlGostNAS_KRAJ.AsString<>sqlNaslovi.FieldByName('POSTA_KRAJ').AsString) and
(sqlGostNAS_POSTA.AsString<>sqlNaslovi.FieldByName('POSTA').AsString) and
(sqlNaslovi.FieldByName('NASLOV').AsString<>'') and
(sqlNaslovi.FieldByName('POSTA').AsString<>'') and
(sqlNaslovi.FieldByName('POSTA_KRAJ').AsString<>'')
then begin
   sqlNaslovi.Insert;
   sqlNaslovi.FieldByName('NASLOV').AsString:=sqlGostNAS_ULICA.AsString;
   sqlNaslovi.FieldByName('POSTA').AsString:=sqlGostNAS_POSTA.AsString;
   sqlNaslovi.FieldByName('POSTA_KRAJ').AsString:=sqlGostNAS_KRAJ.AsString;
   sqlNaslovi.FieldByName('DRZAVA').AsInteger:=sqlGostDRZAVA_ID.AsInteger;
   sqlNaslovi.FieldByName('NZP').AsInteger:=1;
   sqlNaslovi.FieldByName('REGIJA').AsInteger:=0;
   sqlNaslovi.post;
end
else
begin
  if sqlNaslovi.State<>dsBrowse then
     sqlNaslovi.post;
end;
try
if (sqlGostDATUM_PRISTOPA.AsDateTime<StrToDate('01.01.2000')) and (sqlGostCRM.AsInteger=1) then
  sqlGostDATUM_PRISTOPA.AsDateTime:=date;
except
end;
GostUrejanje(sqlGostGOST_ID.AsInteger,'PZ ZAPIS PRISTOPNICE ');
end;

end;

procedure TfrmPristopnica.sqlGOSTIiskanjeBeforeOpen(DataSet: TDataSet);
begin
  sqlGOSTIiskanje.ParamByName('PISKALNIK').asstring :=  '%' + SearchBox1.Text + '%';
end;

procedure TfrmPristopnica.sqlGostNewRecord(DataSet: TDataSet);
begin
sqlGostGOST_ID.AsInteger:=GlobalCrmGostId;
GostCRM_1 := 0;
sqlGostCRM.AsInteger:=1;
//sqlGostDATUM_OBRAZEC.AsDateTime:=date; // kaj pri edit ?
sqlGostDATUM_PRISTOPA.AsDateTime:=date; // kaj pri edit ?
sqlGostCRM_DATUM_PODPISA.AsDateTime:=date;  // ZVOP
sqlGostCRM_OBRAZEC_PODPISAN.AsInteger:=1; // ZVOP
sqlGostCRM_STATUS_CLANSTVA.Asinteger:=3;
sqlGostOPERATER_PRISTOPA.AsInteger:=pTekocaOseba;
sqlGostCRM_RAZRED_ID.AsInteger:=1;
sqlGostJEZIK_SK.Asinteger:=2;
//pTekocaOsebaoseb
sqlGostSTRM_PRISTOPA.AsInteger:=pTekociObrat;
sqlGostNIVO_CLANSTVA.AsInteger:=1;
sqlGostV_UPORABI.AsInteger:=1;
sqlGostDRZAVA_ID.AsInteger:=1;
sqlGostSPOL.AsString:='Z';
sqlGostTIP_GOST.AsString:='D';

if TekociVirPridobitve='' then
 sqlGostVIR_PRIDOBITVE.AsString:='R'
else
 sqlGostVIR_PRIDOBITVE.AsString:=TekociVirPridobitve;
//sqlGostPZ_KARTICA.AsString:=
end;

procedure TfrmPristopnica.sqlNasloviBeforeOpen(DataSet: TDataSet);
begin
 sqlNaslovi.ParamByName('pgostid').AsInteger:=sqlGostGOST_ID.AsInteger;
end;

procedure TfrmPristopnica.sqlNasloviNewRecord(DataSet: TDataSet);
begin
TRY
sqlPom.Close;
sqlPom.SQL.Text:='SELECT CRM_GOST_NASLOV_AI.nextval FROM dual';
sqlPom.open;
sqlNaslovi.FieldByName('NASLOV_AI').AsInteger:=sqlPom.Fields[0].AsInteger;
sqlNaslovi.FieldByName('DRZAVA').AsInteger:=sqlGostDRZAVA_ID.AsInteger;
sqlNaslovi.FieldByName('CRM_ID').AsInteger:=sqlGostGOST_ID.AsInteger;
sqlNaslovi.FieldByName('NZP').AsInteger:=1;
sqlNaslovi.FieldByName('POSTA').AsString:=sqlGostNAS_POSTA.AsString;
sqlNaslovi.FieldByName('POSTA_KRAJ').AsString:=sqlGostNAS_KRAJ.AsString;

FINALLY
 sqlPom.Close;
END;
end;

procedure TfrmPristopnica.sqlOtrociBeforeOpen(DataSet: TDataSet);
begin
 sqlOtroci.ParamByName('pgostid').AsInteger:=sqlGostGOST_ID.AsInteger;
end;

procedure TfrmPristopnica.sqlOtrociNewRecord(DataSet: TDataSet);
begin
TRY
sqlPom.Close;
sqlPom.SQL.Text:='SELECT CRM_GOST_OTROCI_AI.nextval FROM dual';
sqlPom.open;
sqlOtroci.FieldByName('OTROK_AI').AsInteger:=sqlPom.Fields[0].AsInteger;
sqlOtroci.FieldByName('CRM_ID').AsInteger:=sqlGostGOST_ID.AsInteger;
FINALLY
 sqlPom.Close;
END;
end;

procedure TfrmPristopnica.sqlSDPBeforeOpen(DataSet: TDataSet);
begin
sqlSDP.ParamByName('pgostid').AsInteger:=sqlGostGOST_ID.AsInteger;
end;

procedure TfrmPristopnica.sqlSDPNewRecord(DataSet: TDataSet);
begin
TRY
sqlPom.Close;
sqlPom.SQL.Text:='SELECT CRM_GOST_SDP_AI.nextval FROM dual';
sqlPom.open;
sqlSDP.FieldByName('SDP_AI').AsInteger:=sqlPom.Fields[0].AsInteger;
sqlSDP.FieldByName('CRM_ID').AsInteger:=sqlGostGOST_ID.AsInteger;
sqlSDP.FieldByName('DATUM_ROJSTVA').AsDateTime:=sqlGostDAT_ROJSTVA.AsDateTime;
sqlSDP.FieldByName('SPOL').AsString:='Z';
sqlSDP.FieldByName('POKLIC').AsString:='Z';
sqlSDP.FieldByName('ST_CLANOV_G').AsInteger:=1;
sqlSDP.FieldByName('ST_OTROK').AsInteger:=0;
FINALLY
 sqlPom.Close;
END;
end;

procedure TfrmPristopnica.sqlStanjeTockBeforeOpen(DataSet: TDataSet);
begin
sqlStanjeTock.ParamByName('PGOSTID').Asinteger:=sqlGostGOST_ID.AsInteger;
end;

procedure TfrmPristopnica.TimerSearchBoxTimer(Sender: TObject);
begin
//  if sqlGOSTIiskanje.FetchOptions.Mode=fmAll then
//     sqlGOSTIiskanje.FetchOptions.Mode:=fmOnDemand;
//  sqlGOSTIiskanje.close;
//  sqlGOSTIiskanje.open;
//  TimerSearchBox.Enabled := FALSE;
//  Iskalnik;
end;

procedure TfrmPristopnica.GostUrejanje(const pgostid:Integer; const popis:string);
const
  sUrejanje='Urejanje podatkov ';
begin
 gdpr_gost(ptekocaOseba, pgostid,1, 'CRM/PZ',sUrejanje+popis);
end;

procedure TfrmPristopnica.GostVpogled(const pgostid: Integer; const popis: string);
const
  sVpogled='Vpogled podatkov ';
begin
 gdpr_gost(ptekocaOseba, pgostid,1, 'CRM/PZ',sVpogled+popis);
end;

function TfrmPristopnica.gdpr_gost(poseba_id, pgostid,pvo:integer;  pizvor, popis:string):Boolean;
begin
try
 result:=false;
 sqlGdprGost.ParamByName('POSEBA_ID').AsInteger:=poseba_id;
// if pgostid<>0 then
    sqlGdprGost.ParamByName('PGOST_ID').AsInteger:=pgostid;
 if pvo=0 then
    pvo:=1;
 sqlGdprGost.ParamByName('PVO').AsInteger:=pvo;
 sqlGdprGost.ParamByName('PIZVOR').AsString:=pizvor;
 sqlGdprGost.ParamByName('POPIS').AsString:=popis;
 sqlGdprGost.ExecSQL;
 if sqlGdprGost.RowsAffected>0 then
    result:=true;
except
end;

end;

Function TfrmPristopnica.PoveziDB:Boolean;
var i:integer;

begin
if not dbRecepcija.Connected then Begin
  for i := frmPristopnica.ComponentCount - 1 downto 0 do
  begin
    if frmPristopnica.Components[i] is TFDQUERY then
     begin
       (frmPristopnica.Components[i] as TFDQuery).Connection:=dbRecepcija;
       (frmPristopnica.Components[i] as TFDQuery).ConnectionName:='DBRECEPC';
     end;
  end;
  dbRecepcija.params.CLEAR;
  dbRecepcija.DriverName := 'Ora';
  dbRecepcija.params.add('DATABASE=' + dmBazeros.dbRecepcija.Params.Values['SERVER NAME']);
  dbRecepcija.params.add('USER_NAME=' + dmBazeros.dbRecepcija.Params.Values['USER NAME']);
  dbRecepcija.params.Values['PASSWORD'] := dmBazeros.dbRecepcija.Params.Values['PASSWORD'];
  dbRecepcija.params.add('BLOB SIZE=200000');
  dbRecepcija.LoginPrompt := FALSE;
  dbRecepcija.Connected := TRUE;
  if not dbRecepcija.Connected then
    ShowMessage('No connection !');
End;

end;


procedure TfrmPristopnica.PrikaziPristopnico(const pOseba,pObrat, pFD,pGostId:Integer;pKontrolaAJpes:Boolean=False);
Begin
 if pKontrolaAJpes then
   KontrolaAJpes:=True;
 pTekociObrat:=pObrat;
 ptekocaOseba:=pOseba;
 if pFd=1 then Begin // nimam Firedac baze ==> poveži s parametri
   if PoveziDB then Begin
     if pGostId<>0 then begin
      pnlIskalnik.Height:=35;
      GlobalCrmGostId:=pGostId;
      sqlGost.Close;
      sqlGost.Open;
      sqlGost.edit;
      GostVpogled(sqlGostGOST_ID.AsInteger,'PZ PRISTOPNICA ');
     end;
     self.ShowModal;
   End;
 end
 else Begin
     if pGostId<>0 then begin
      pnlIskalnik.Height:=35;
      GlobalCrmGostId:=pGostId;
      sqlGost.Close;
      sqlGost.Open;
      sqlGost.edit;
      GostVpogled(sqlGostGOST_ID.AsInteger,'PZ PRISTOPNICA ');
     end;
   self.ShowModal;
 End;
End;

procedure TfrmPristopnica.PripraviPodatkeDetails;
begin
  sqlOtroci.Close;
  sqlNaslovi.Close;
  sqlSDP.Close;
  sqlStanjeTock.Close;
  sqlOtroci.Open;
  sqlNaslovi.Open;
  sqlSDP.Open;
  if sqlSDP.RecordCount = 0 then
    // 16.09.2019 TO SEM PRESTASVIL IZ AFTER OPEN
    sqlSDP.insert
  else
    sqlSDP.edit;
  sqlStanjeTock.Open;
  frmPristopnica.NapolniCBTip;
end;

Function TfrmPristopnica.PreveriZakleniGosta:string;
begin
  dtDatRojstva.ReadOnly := (sqlGost.State = dsEdit) and (not Glob_UpdateCRM_podatkeGosta);
  edEmail.ReadOnly := (edEmail.Text<>'') and (GostCRM_1=1) and (sqlGost.State = dsEdit) and (not Glob_UpdateCRM_podatkeGosta);

  Result:='';
  if not KontrolaAjpes then
    exit;
  sqlGostNAZIV.ReadOnly := false;
  sqlGostPRIIMEK.ReadOnly := false;
  sqlGostIME.ReadOnly := false;
  sqlGostSPOL.ReadOnly := false;
  sqlGostDAT_ROJSTVA.ReadOnly := false;
  sqlGostDRZAVLJAN_ID.ReadOnly := false;
  sqlGostNAS_ULICA.ReadOnly := false;
  sqlGostNAS_POSTA.ReadOnly := false;
  sqlGostNAS_KRAJ.ReadOnly := false;


  if (GostJePrijava_ajpes(sqlGostGOST_ID.AsInteger)) then
//  if (sqlGostZZZSSTEV.AsString <> '') or (GostJePrijava_ajpes(sqlGostGOST_ID.AsInteger)) then
//  if sqlGostZZZSSTEV.AsString <> '' then
//  begin
//    sqlGostNAZIV.ReadOnly := true;
//    sqlGostPRIIMEK.ReadOnly := true;
//    sqlGostIME.ReadOnly := true;
//    sqlGostSPOL.ReadOnly := true;
//    sqlGostDAT_ROJSTVA.ReadOnly := true;
//    sqlGostDRZAVLJAN_ID.ReadOnly := true;
//    sqlGostNAS_ULICA.ReadOnly := true;
//    sqlGostNAS_POSTA.ReadOnly := true;
//    sqlGostNAS_KRAJ.ReadOnly := true;
//    Result:='Izbran gost je ZZZS, popravki osebnih podatkov niso dovoljeni !';
//  end
//  else
  begin
      sqlGostNAZIV.ReadOnly := true;
      sqlGostPRIIMEK.ReadOnly := true;
      sqlGostIME.ReadOnly := true;
      sqlGostSPOL.ReadOnly := true;
      sqlGostDAT_ROJSTVA.ReadOnly := true;
      sqlGostDRZAVLJAN_ID.ReadOnly := true;
      Result:='Izbran gost je prijavljen na Ajpes,popravki osebnih podatkov niso dovoljeni !';
  end
  else begin
    sqlGostNAZIV.ReadOnly := false;
    sqlGostPRIIMEK.ReadOnly := false;
    sqlGostIME.ReadOnly := false;
    sqlGostSPOL.ReadOnly := false;
    sqlGostDAT_ROJSTVA.ReadOnly := false;
    sqlGostDRZAVLJAN_ID.ReadOnly := false;
    sqlGostNAS_ULICA.ReadOnly := false;
    sqlGostNAS_POSTA.ReadOnly := false;
    sqlGostNAS_KRAJ.ReadOnly := false;
  end;
end;

Function  tfrmPristopnica.preveripodatke:String;
Begin
  result:='';

if (sqlGostPRIIMEK.asstring='') then
  Result:=Result+' Priimek';

if  (sqlGostIME.asstring='') then
  Result:=Result+' Ime';

if (sqlGostSPOL.asstring='') then
  Result:=Result+' Spol';
if (sqlGostNAS_ULICA.asstring='') then
  Result:=Result+' Ulica';
if (sqlGostNAS_POSTA.asstring='') then
  Result:=Result+' Pošta';
if (sqlGostNAS_KRAJ.asstring='') then
  Result:=Result+' Kraj';
if (sqlGostDAT_ROJSTVA.asdatetime<=StrToDate('01.01.1900')) then
  Result:=Result+' Datum rojstva';
if (result='') and (Trunc(Date-sqlGostDAT_ROJSTVA.asdatetime) <= (18 * 365) + Trunc((Date-sqlGostDAT_ROJSTVA.asdatetime)/(365*4))) then
  Result:=Result+' Gost je mladoleten. Pristopnica ni možna!';
End;
end.
