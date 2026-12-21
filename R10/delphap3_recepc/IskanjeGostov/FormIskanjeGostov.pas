unit FormIskanjeGostov;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, 
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData, 
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView, 
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, 
  cxContainer, cxLabel, cxTextEdit, Provider, DBClient, cxDropDownEdit, 
  cxCheckBox, Menus, StdCtrls, cxButtons, UnitGost, Buttons, cxNavigator,Character,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxDateRanges,
  dxScrollbarAnnotations;

type
  TfrmIskanjeGostov = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    grdw: TcxGridDBTableView;
    grdLvl: TcxGridLevel;
    grid: TcxGrid;
    edIskanje: TcxTextEdit;
    grdwGOST_ID: TcxGridDBColumn;
    grdwTIP_GOST: TcxGridDBColumn;
    grdwSTALNOST: TcxGridDBColumn;
    grdwNAZIV: TcxGridDBColumn;
    grdwSPOL: TcxGridDBColumn;
    grdwDAT_ROJSTVA: TcxGridDBColumn;
    grdwEMSO: TcxGridDBColumn;
    grdwKRAJ_ROJSTVA: TcxGridDBColumn;
    grdwNAS_ULICA: TcxGridDBColumn;
    grdwNAS_POSTA: TcxGridDBColumn;
    grdwNAS_KRAJ: TcxGridDBColumn;
    grdwOBCINA_ID: TcxGridDBColumn;
    grdwDRZAVA_ID: TcxGridDBColumn;
    grdwPODJETJE: TcxGridDBColumn;
    grdwPOKLIC_ID: TcxGridDBColumn;
    grdwDEJAVNOST_ID: TcxGridDBColumn;
    grdwSTOPNJA_IZOB: TcxGridDBColumn;
    grdwSTAN: TcxGridDBColumn;
    grdwTIP_OS_DOK: TcxGridDBColumn;
    grdwID_OS_DOK: TcxGridDBColumn;
    grdwIZD_OS_DOK: TcxGridDBColumn;
    grdwDAT_IZD_OS_DOK: TcxGridDBColumn;
    grdwDAT_VELJ_OS_DOK: TcxGridDBColumn;
    grdwSPOROCILA: TcxGridDBColumn;
    grdwINTERES: TcxGridDBColumn;
    grdwOPOMBA: TcxGridDBColumn;
    grdwSTEVILO_BIVANJ: TcxGridDBColumn;
    grdwTEL: TcxGridDBColumn;
    grdwFAX: TcxGridDBColumn;
    grdwEMAIL: TcxGridDBColumn;
    grdwZZZSSTEV: TcxGridDBColumn;
    grdwTITULA: TcxGridDBColumn;
    grdwKREDIT_KARD: TcxGridDBColumn;
    grdwPRIPADNOST: TcxGridDBColumn;
    grdwPOPUST_ID: TcxGridDBColumn;
    grdwODSTOTEK: TcxGridDBColumn;
    grdwPRIIMEK: TcxGridDBColumn;
    grdwIME: TcxGridDBColumn;
    grdwBONUS: TcxGridDBColumn;
    grdwDRZAVLJAN_ID: TcxGridDBColumn;
    grdwNASLOV_PODJETJE: TcxGridDBColumn;
    grdwKRAJ_PODJETJE: TcxGridDBColumn;
    grdwDAVCNAST_PODJETJE: TcxGridDBColumn;
    grdwCRM_ID: TcxGridDBColumn;
    grdwOPOMBA2: TcxGridDBColumn;
    grdwOSEBA_ID_STAT: TcxGridDBColumn;
    grdwCRM_RAZRED_ID: TcxGridDBColumn;
    grdwDATUM_SPREMEMBE: TcxGridDBColumn;
    grdwSPREJET_OBRAZEC: TcxGridDBColumn;
    grdwDATUM_OBRAZEC: TcxGridDBColumn;
    grdwJEZIK_SK: TcxGridDBColumn;
    grdwCRM: TcxGridDBColumn;
    grdwTEL_GSM: TcxGridDBColumn;
    grdwPZ_KARTICA: TcxGridDBColumn;
    grdwVIR_PRIDOBITVE: TcxGridDBColumn;
    grdwSTRM_PRISTOPA: TcxGridDBColumn;
    grdwOPERATER_PRISTOPA: TcxGridDBColumn;
    grdwDATUM_PRISTOPA: TcxGridDBColumn;
    grdwSKUPAJ_TOCKE: TcxGridDBColumn;
    grdwKORISCENE_TOCKE: TcxGridDBColumn;
    grdwSTANJE: TcxGridDBColumn;
    grdwNIVO_CLANSTVA: TcxGridDBColumn;
    grdwPARTNER_ID: TcxGridDBColumn;
    grdwCRM_OBRAZEC_PODPISAN: TcxGridDBColumn;
    grdwCRM_DATUM_PODPISA: TcxGridDBColumn;
    grdwCRM_STATUS_CLANSTVA: TcxGridDBColumn;
    grdwKREDIT_KARD_2: TcxGridDBColumn;
    grdwOSEBA_ID_SPREMEMBE: TcxGridDBColumn;
    grdwSPOROCILA_PREK: TcxGridDBColumn;
    grdwTIP_OBRAZEC: TcxGridDBColumn;
    grdwWRM: TcxGridDBColumn;
    grdwTIP_STALNOSTI_ID: TcxGridDBColumn;
    grdwTIP_SPECIFIK_ID: TcxGridDBColumn;
    grdwTIP_SLH_ID: TcxGridDBColumn;
    grdwGOST_ID_STR: TcxGridDBColumn;
    grdwLETO_STR: TcxGridDBColumn;
    grdwDAT_ROJSTVA_STR: TcxGridDBColumn;
    grdwDAT_ROJSTVA_STR_KRATKO: TcxGridDBColumn;
    grdwOZNACENO: TcxGridDBColumn;
    btnShraniOznacene: TcxButton;
    btnPobrisiIzbor: TcxButton;
    TimerVpisa: TTimer;
    btnIzberiGosta: TcxButton;
    btnPreklici: TcxButton;
    grdwStili: TcxStyleRepository;
    crmStyle: TcxStyle;
    zzzsStyle: TcxStyle;
    BitBtn2: TcxButton;
    btnLista_KK: TcxButton;
    btnBrisanje: TcxButton;
    BitBtn3: TcxButton;
    grdwPZ: TcxGridDBColumn;
    grdwSTATUS: TcxGridDBColumn;
    BitBtn1: TcxButton;
    Default: TcxStyle;
    styleMaster: TcxStyle;
    grdwDRZAVA_NAZIV: TcxGridDBColumn;
    btnPobrisiOznacbe: TcxButton;
    styleFocused: TcxStyle;
    zzzsCRMstyle: TcxStyle;
    Label1: TLabel;
    grdwPOZOR: TcxGridDBColumn;
    PozorStyle: TcxStyle;
    procedure btnShraniOznaceneClick(Sender: TObject);
    //function btnShraniOznaceneClick(Sender: TObject) : ModalResult;
    procedure btnPobrisiIzborClick(Sender: TObject);
    procedure btnPobrisiOznacbeClick(Sender: TObject);
    procedure TimerVpisaTimer(Sender: TObject);
    procedure btnIzberiGostaClick(Sender: TObject);
    procedure btnPrekliciClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure btnLista_KKClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure grdwCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var FDone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure grdwCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edIskanjePropertiesEditValueChanged(Sender: TObject);
    procedure edIskanjeKeyPress(Sender: TObject; var Key: Char);
    procedure grdwOZNACENOPropertiesEditValueChanged(Sender: TObject);
    procedure grdwOZNACENOPropertiesChange(Sender: TObject);
    procedure gd(Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
    var bNamernoZapiranje : boolean;
    //stOznacenih : integer;
    procedure ResetTimer;
  public
    { Public declarations }
        IzbranGost : TGost;
    LastSearch : string;
    PrviIzbraniGost : TGost;
    OznaceniGosti : TList;
    MasterGost : TGost;
    bDovoliZapiranje : bool;
    procedure FiltrirajGoste;
    function JePrvaCrkaStevilka(beseda : string) : boolean;
    function StringVsebujePiko(beseda : string) : boolean;
    procedure NastaviVhodniParameter(beseda : string);
    ///0 - izbira, 1 - Prikaz
    procedure Prikaz(TipPrikaz : integer; beseda : string = '');
    function ImaVecGostovZZZS(Gosti : TList) : boolean; //TODO - daj v loèen unit
    function ImaVecGostovCRM(Gosti : TList) : boolean; //TODO - daj v loèen unit
    function ImajoRazlicniGostiCRM_in_ZZZS(Gosti : TList; vecCRM : boolean) : boolean; //TODO - daj v loèen unit
    function NajdiGosta_z_ZZZSStevilkoIzNabora(Gosti : TList) : TGost; //TODO - daj v loèen unit
    function NajdiGosta_z_CRMIzNabora(Gosti : TList) : TGost; //TODO - daj v loèen unit
    function NajdiGosta_z_IDIzNabora(GostID : double; Gosti : TList) : TGost; //TODO - daj v loèen unit
    function NajdiMasterGostaIzNabora(Gosti : TList) : TGost; //TODO - daj v loèen unit
    function AliJeVseOK_OznaceniGosti(ListaGostov : TList) : boolean; //TODO - daj v loèen unit
    function NastaviInVrniMasterGosta() : TGost; //TODO - daj v loèen unit
    function AliNobenGostNimaZZZS(ListaGostov : TList) : boolean; //TODO - daj v loèen unit
    function AliNobenGostNimaCRM(ListaGostov : TList) : boolean; //TODO - daj v loèen unit
    procedure BackspacePobris();
    var bIskanjeVTeku : boolean;
  end;

var frmIskanjeGostov: TfrmIskanjeGostov;
function IsGridFocused: Boolean;

implementation

{$R *.dfm}

uses
  AppGlob, Globals, StrUtils, DataIskanjeGostov, DataGosti, DialogGosti, 
  FormZgodovinaGosta, Global_params, UnitKonvertSQL, FormGosti_KK, DataSQL, 
  DataKronologija, UnitPrevod, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client, FormStylesRcp;

function TfrmIskanjeGostov.AliNobenGostNimaZZZS(ListaGostov : TList) : boolean;
var i : integer;
var curGost : TGost;
var stGostovKiImaZZZSStevilko : integer;
begin
  stGostovKiImaZZZSStevilko := 0;

  for I := 0 to ListaGostov.Count - 1 do
  begin
    curGost := TGost(ListaGostov[i]);
    if(curGost.ImaGostZZZSStevilko) then
    begin
      stGostovKiImaZZZSStevilko := stGostovKiImaZZZSStevilko + 1;
    end;
  end;

  if(stGostovKiImaZZZSStevilko = 0)
  then Result := true
  else Result := false;
end;

function TfrmIskanjeGostov.AliNobenGostNimaCRM(ListaGostov : TList) : boolean;
var i : integer;
var curGost : TGost;
var stGostovKiImaCRMStevilko : integer;
begin
  stGostovKiImaCRMStevilko := 0;

  for I := 0 to ListaGostov.Count - 1 do
  begin
    curGost := TGost(ListaGostov[i]);
    if(curGost.ImaGostCRM) then
    begin
      stGostovKiImaCRMStevilko := stGostovKiImaCRMStevilko + 1;
    end;
  end;

  if(stGostovKiImaCRMStevilko = 0)
  then Result := true
  else Result := false;
end;

procedure TfrmIskanjeGostov.Prikaz(TipPrikaz : integer; beseda : string = '');
begin
  if(TipPrikaz = 0) then
  begin
    {BitBtn2.Visible := false;
    BitBtn3.Visible := false;
    btnBrisanje.Visible := false;
    btnLista_KK.Visible := false;}
    BitBtn2.Visible := true;
    BitBtn3.Visible := true;
    btnBrisanje.Visible := Glob_DeleteGost;
    btnBrisanje.Enabled := Glob_DeleteGost;
    btnLista_KK.Visible := Rez_KredKard_prm AND Glob_KK_Gost;

    BitBtn1.Visible := false;
    btnIzberiGosta.Visible := true;
    btnPreklici.Visible := true;
  end
  else if (TipPrikaz = 1) then
  begin
    BitBtn2.Visible := true;
    BitBtn3.Visible := true;
    btnBrisanje.Visible := Glob_DeleteGost;
    btnBrisanje.Enabled := Glob_DeleteGost;
    btnLista_KK.Visible := Rez_KredKard_prm AND Glob_KK_Gost;

    BitBtn1.Visible := true;
    BitBtn1.Left := btnPreklici.Left;
    btnIzberiGosta.Visible := false;
    btnPreklici.Visible := false;
  end;

  if(OznaceniGosti <> nil) then OznaceniGosti.Clear;
  MasterGost := nil;
  IzbranGost := nil;
  NastaviVhodniParameter(beseda);
  ShowModal;
end;

procedure TfrmIskanjeGostov.NastaviVhodniParameter(beseda : string);
begin
  edIskanje.Text := beseda;
  FiltrirajGoste;
  ActiveControl := edIskanje;
  //edIskanje.SelStart := Length(edIskanje.Text)
end;

procedure TfrmIskanjeGostov.ResetTimer;
begin
  TimerVpisa.Enabled := false;
  TimerVpisa.Interval := 600;
  TimerVpisa.Enabled := true;
end;

function TfrmIskanjeGostov.JePrvaCrkaStevilka(beseda : string) : boolean;
begin
  if(Length(beseda) = 0) then Result := false
  else
  begin
    if (beseda[1] in ['0'..'9'])
    then Result := true
    else Result := false;
  end;
end;

function TfrmIskanjeGostov.StringVsebujePiko(beseda : string) : boolean;
begin
  if(ContainsText(beseda,'.'))
  then Result := true
  else Result := false;
end;

procedure TfrmIskanjeGostov.TimerVpisaTimer(Sender: TObject);
begin
  TimerVpisa.Enabled := false;

  if(Length(edIskanje.Text) >= 3) then
  begin
    FiltrirajGoste;
  end;
end;

{
Nastavimo filter glede na vnešen tekst - v primeru
 - MODE1 - integer je filter na ID Gosta
 - MODE2 - string je filter na naziv
 - MODE3 - string + 4 mestna številka = naziv + letnica rojstva
 - MODE4 - string + 8 mestna številka = naziv + datum rojstva
 }
procedure TfrmIskanjeGostov.FiltrirajGoste;
  var
  iskalniString : string;
  StringLista : TStringList;
  nazivString : string;
  I: Integer;
  bIskanjePoNazivu, bIskanjePoLetu, bIskanjePoDatumu, bIskanjePoDatumuPika : boolean;
  Leto : integer;
  DatumString,DatumStringPika : string;
  Nazivi : TStringList;
begin
  if(edIskanje.Text = LastSearch) then Exit;

  if OznaceniGosti <> nil then OznaceniGosti.Clear;
  
  dmIskanjeGostov.tblGosti.Active := false;
  iskalniString := edIskanje.Text;



  if(MsSQL = false) then
  begin
    dmIskanjeGostov.sqlGosti.SQL.Text := 'SELECT 0.0 AS OZNACENO,';
    dmIskanjeGostov.sqlGosti.SQL.Append(' SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ,');
    dmIskanjeGostov.sqlGosti.SQL.Append(' SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status,');
  end
  else dmIskanjeGostov.sqlGosti.SQL.Text := 'SELECT 0.0 AS OZNACENO,';
  
  dmIskanjeGostov.sqlGosti.SQL.Append(' DRZAVA.NAZIV AS NAZIV_DRZAVA,');
  dmIskanjeGostov.sqlGosti.SQL.Append(' case when STATUS_GOSTA.STATUS=''2'' then STATUS_GOSTA.STATUS else '''' end POZOR,');
  dmIskanjeGostov.sqlGosti.SQL.Append(' GOST.* FROM GOST');
  dmIskanjeGostov.sqlGosti.SQL.Append(' LEFT OUTER JOIN STATUS_GOSTA ON GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID');
  dmIskanjeGostov.sqlGosti.SQL.Append(' LEFT OUTER JOIN CRMRAZRED ON GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID');
  dmIskanjeGostov.sqlGosti.SQL.Append(' LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID');  
//  dmIskanjeGostov.sqlGosti.SQL.Append(' WHERE 0=0');
  dmIskanjeGostov.sqlGosti.SQL.Append(' WHERE GOST.V_UPORABI=1');


  if(Length(iskalniString) = 0) then
  begin
    Exit;
  end;

  //Mode 1
  if JePrvaCrkaStevilka(iskalniString[1]) then
  begin
    grdwGOST_ID_STR.Visible := true;
    grdwGOST_ID.Visible := false;
    
    if(MsSQL)
    then dmIskanjeGostov.sqlGosti.SQL.Append(' AND CAST(CAST(GOST_ID AS INT) AS VARCHAR) LIKE ''' + iskalniString + '%''')
    else dmIskanjeGostov.sqlGosti.SQL.Append(' AND TO_CHAR(GOST_ID) LIKE ''' + iskalniString + '%''');

    //dmIskanjeGostov.sqlGosti.SQL.Append(' ORDER BY GOST.NAZIV,GOST.DAT_ROJSTVA');
  end
  //Mode2,3,4
  else
  begin
    grdwGOST_ID_STR.Visible := false;
    grdwGOST_ID.Visible := true;

    StringLista := TStringList.Create;
    StringLista.Delimiter := ' ';
    StringLista.StrictDelimiter := true;
    StringLista.DelimitedText := iskalniString;

    Nazivi := TStringList.Create;

    //prvo normaliziramo input
    for i := 0 to StringLista.Count - 1 do
    begin
      StringLista[i] := Trim(StringLista[i]);
      StringLista[i] := StringReplace(StringLista[i],' ','',[rfReplaceAll, rfIgnoreCase]);
      StringLista[i] := StringReplace(StringLista[i],'''','''''',[rfReplaceAll, rfIgnoreCase]);
      if(JePrvaCrkaStevilka(StringLista[i]) and (Length(StringLista[i]) = 4) and (StringVsebujePiko(StringLista[i]) = false))then
      begin
        bIskanjePoLetu := true;
        Leto := StrToInt(StringLista[i]);
      end
      else if((JePrvaCrkaStevilka(StringLista[i])) and (StringVsebujePiko(StringLista[i]) = false)) then
      begin
        bIskanjePoDatumu := true;
        DatumString := StringLista[i];
      end
      else if(StringVsebujePiko(StringLista[i])) then
      begin
        bIskanjePoDatumuPika := true;
        DatumStringPika := StringLista[i];
      end
      else
      begin
        bIskanjePoNazivu := true;
        Nazivi.Add(StringLista[i]);
      end;
    end;

    if(bIskanjePoNazivu) then
    begin
      if(PolnoIskanjeGostov_prm = true) then
      begin
        for i := 0 to Nazivi.Count - 1 do
        begin
          dmIskanjeGostov.sqlGosti.SQL.Append(' AND GOST.NAZIV LIKE UPPER(''%' + Nazivi[i] + '%'')');
        end;
      end
      else
      begin
         //dmIskanjeGostov.sqlGosti.SQL.Append(' AND UPPER(GOST.NAZIV) LIKE UPPER(''');

         for i := 0 to Nazivi.Count - 1 do
         begin
          if(i <> Nazivi.Count -1)
          then nazivString := nazivString + (Nazivi[i] + ' ')
          else nazivString := nazivString + (Nazivi[i]);
         end;

         //dmIskanjeGostov.sqlGosti.SQL.Text := dmIskanjeGostov.sqlGosti.SQL.Text + ('%'')');

         dmIskanjeGostov.sqlGosti.SQL.Append(' AND GOST.NAZIV LIKE UPPER(''' + nazivString + '%'')');
      end;
    end;

    if(bIskanjePoLetu) then
    begin
      dmIskanjeGostov.sqlGosti.SQL.Append(' AND TO_CHAR(DAT_ROJSTVA,''YYYY'') LIKE ''' + IntToStr(Leto) + '%''');
    end;

    if(bIskanjePoDatumu) then
    begin
      dmIskanjeGostov.sqlGosti.SQL.Append(' AND (');
      dmIskanjeGostov.sqlGosti.SQL.Append(' TO_CHAR(DAT_ROJSTVA,''DDMMYYYY'') LIKE ''' + DatumString + '%''');
      dmIskanjeGostov.sqlGosti.SQL.Append(' OR TO_CHAR(DAT_ROJSTVA,''fmDDMMYYYY'') LIKE ''' + DatumString + '%''');
      dmIskanjeGostov.sqlGosti.SQL.Append(' )');
    end;

    if(bIskanjePoDatumuPika) then
    begin
      dmIskanjeGostov.sqlGosti.SQL.Append(' AND (');
      dmIskanjeGostov.sqlGosti.SQL.Append(' TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') LIKE ''' + DatumStringPika + '%''');
      dmIskanjeGostov.sqlGosti.SQL.Append(' OR TO_CHAR(DAT_ROJSTVA,''fmDD.MM.YYYY'') LIKE ''' + DatumStringPika + '%''');
      dmIskanjeGostov.sqlGosti.SQL.Append(' )');
    end;

    Nazivi.Free;
    StringLista.Free;
  end;
  dmIskanjeGostov.sqlGosti.SQL.Append(' ORDER BY GOST.NAZIV,GOST.DAT_ROJSTVA');

  grdw.DataController.DataSource := dmIskanjeGostov.dsGosti;
  dmIskanjeGostov.tblGosti.Active := true;
  LastSearch := edIskanje.Text;

  if(grdw.DataController.RecordCount > 0) then
  begin
    grdw.DataController.FocusedRowIndex := 0;
    grdw.Controller.FocusedRow.Selected := True;
  end;
end;

procedure TfrmIskanjeGostov.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  bDovoliZapiranje := true;
  if(ModalResult <> mrOK) then
  begin
    if(OznaceniGosti.Count > 1) then
    begin
      btnShraniOznaceneClick(Sender);
    end;

    btnPrekliciClick(Sender);
  end;
end;

procedure TfrmIskanjeGostov.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if(Key = VK_UP) then
  begin
    grid.SetFocus;
  end
  else if (Key = VK_DOWN) then
  begin
    grid.SetFocus;
  end
  else if (Key = VK_NEXT) then
  begin
    grid.SetFocus;
  end
  else if (Key = VK_PRIOR) then
  begin
    grid.SetFocus;
  end
  else if (Key = VK_RETURN) then
  begin
    if(btnIzberiGosta.Visible) then btnIzberiGostaClick(Sender);
  end
  else if (Key = VK_DELETE) then
  begin
    ResetTimer;
  end
  else if (Key = VK_ESCAPE) then
  begin
    btnPrekliciClick(Sender);
  end;
end;

procedure TfrmIskanjeGostov.FormKeyPress(Sender: TObject; var Key: Char);
var
tempText : string;
shranjenaLokacija : integer;
begin
  tempText := edIskanje.Text;

  if(Key.IsLetterOrDigit) or (Key in ['.','''','-','/',' ',#32]) then
  begin
    if(ActiveControl.Parent = edIskanje) then
    begin
      //preverimo èe je kaj izbrano preden gremo pisat
      if(edIskanje.SelText<>'') then
      begin
        shranjenaLokacija := edIskanje.SelStart;
        Delete(tempText,edIskanje.SelStart+1,Length(edIskanje.SelText));
        edIskanje.Text := tempText;
        edIskanje.SelStart := shranjenaLokacija;
      end;

      //potem dodamo èrke
      if(edIskanje.SelStart <> 0) then
      begin
        shranjenaLokacija := edIskanje.SelStart+1;
        Insert(Key, TempText,shranjenaLokacija);
        edIskanje.Text := TempText;
        edIskanje.SelStart := shranjenaLokacija;
        Key := #0;
      end
      else
      begin
        edIskanje.Text := edIskanje.Text + Key;
        edIskanje.SelStart := Length(edIskanje.Text);
      end;
      Key := #0;
    end
    else
    begin
      if(edIskanje.SelText = edIskanje.Text) then edIskanje.Text := '';
      edIskanje.Text := edIskanje.Text + Key;
      Key := #0;
    end;
  end
  else if Key = #8 then
  begin
    if(ActiveControl.Parent = edIskanje) then
    begin
      if(edIskanje.SelText <> '') then
      begin
        shranjenaLokacija := edIskanje.SelStart;
        Delete(tempText,edIskanje.SelStart+1,Length(edIskanje.SelText));
        edIskanje.Text := tempText;
        edIskanje.SelStart := shranjenaLokacija;
        Key := #0;
      end
      else
      begin
        BackspacePobris();
        Key := #0;
      end;
    end
    else
    begin
      BackspacePobris();
      Key := #0;
    end;
  end;
end;

procedure TfrmIskanjeGostov.BackspacePobris();
var
  PozicijaBrisanja : integer;
  TempText : string;
begin
  TempText := edIskanje.Text;

  if(edIskanje.SelStart<>0)
  then PozicijaBrisanja := edIskanje.SelStart
  else PozicijaBrisanja := Length(edIskanje.Text);

  Delete(tempText, PozicijaBrisanja,1);
  edIskanje.Text := tempText;
  edIskanje.SelStart := PozicijaBrisanja-1;
end;

procedure TfrmIskanjeGostov.FormShow(Sender: TObject);
begin
  bDovoliZapiranje := false;
  IzbranGost := nil;
  PrviIzbraniGost := nil;
  MasterGost := nil;
  if(OznaceniGosti <> nil)
  then OznaceniGosti.Clear
  else OznaceniGosti := TList.Create();
  
  //stOznacenih := 0;
  
  if(edIskanje.Text = '')
  then grdw.DataController.DataSource := nil;

  //ActiveControl := edIskanje;
  //edIskanje.SelStart := Length(edIskanje.Text);

  if(MsSQL) then
  begin
    grdwPZ.Visible := false;
    grdwPZ.Hidden := true;
    grdwSTATUS.Visible := false;
    grdwSTATUS.Hidden := true;
    grdwPZ_Kartica.Visible := false;
    grdwPZ_Kartica.Hidden := true;
    grdwVIR_PRIDOBITVE.Visible := false;
    grdwVIR_PRIDOBITVE.Hidden := true;
    grdwSTRM_PRISTOPA.Visible := false;
    grdwSTRM_PRISTOPA.Hidden := true;
    grdwOPERATER_PRISTOPA.Visible := false;
    grdwOPERATER_PRISTOPA.Hidden := true;
    grdwKORISCENE_TOCKE.Visible := false;
    grdwKORISCENE_TOCKE.Hidden := true;
    grdwSKUPAJ_TOCKE.Visible := false;
    grdwSKUPAJ_TOCKE.Hidden := true;
    grdwCRM_OBRAZEC_PODPISAN.Visible := false;
    grdwCRM_OBRAZEC_PODPISAN.Hidden := true;
    grdwCRM_STATUS_CLANSTVA.Visible := true;
    grdwCRM_STATUS_CLANSTVA.Hidden := true;
  end;
  grid.SetFocus;
end;

procedure TfrmIskanjeGostov.gd(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  VrednostCRM : integer;
  CRM, isZZZS, Pozor : boolean;
  AColumn : TcxGridColumn;
  vrednostZZZS,vrednostPozor: string;
begin
   isZZZS := False;
   AColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('ZZZSSTEV');
   if(VarIsNull(ARecord.Values[AColumn.Index]))
   then isZZZS := False
   else
   begin
     vrednostZZZS := Trim(Variant(ARecord.Values[AColumn.Index]));
     if vrednostZZZS <> '' then isZZZS := true;
   end;
   if(isZZZS) then AStyle := zzzsStyle;

   CRM := false;
   AColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('CRM');
   if(VarIsNull(ARecord.Values[AColumn.Index]))
   then CRM := false
   else
   begin
     VrednostCRM := Variant(ARecord.Values[AColumn.Index]);
     if VrednostCRM = 1 then CRM := true;
   end;
   if(CRM) then AStyle := crmStyle;

   Pozor := false;
   AColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('POZOR');
   if(VarIsNull(ARecord.Values[AColumn.Index]))
   then Pozor := false
   else
   begin
     vrednostPozor := Variant(ARecord.Values[AColumn.Index]);
     if vrednostPozor = '2' then Pozor := true;
   end;
   if(Pozor) then AStyle := PozorStyle;
end;

procedure TfrmIskanjeGostov.grdwCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  if(btnIzberiGosta.Visible) then btnIzberiGostaClick(Sender);
end;

procedure TfrmIskanjeGostov.grdwCustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var FDone: Boolean);
  //var curCol : TcxGridDBColumn;
  var ColIdx , ColIdx_GostID : integer;
begin
  inherited;
  //curCol := AViewInfo as TcxGridDBColumn
  {
  ColIdx := grdw.DataController.GetItemByFieldName('CRM').Index;

  if(AViewInfo.GridRecord.Values[ColIdx] = 1) then
  begin
    ACanvas.Font.Color := clGreen;
    ACanvas.Font.Style := [fsBold];
  end;
  }
//  if AViewInfo.GridRecord.Selected then ACanvas.Brush.Color := frmStylesRcp.styleCelicaIzbrana.Color;
  if(MasterGost <> nil) then
  begin
    ColIdx := grdw.DataController.GetItemByFieldName('GOST_ID').Index;
    if(AViewInfo.GridRecord.Values[ColIdx] = MasterGost.Gost_ID) then
    begin
      ACanvas.Font.Style := [fsBold];
    end;
  end;
end;

procedure TfrmIskanjeGostov.grdwOZNACENOPropertiesChange(Sender: TObject);
begin
//
end;

procedure TfrmIskanjeGostov.grdwOZNACENOPropertiesEditValueChanged(
  Sender: TObject);
  var curCheckbox : TcxCheckbox;
  recNo,topRecIndex : Integer;
  i : integer;
  bVseOK : boolean;
  curGost : TGost;
begin
  curCheckbox := Sender as TcxCheckBox;

  if(OznaceniGosti.Count = 0) then PrviIzbraniGost := nil;

  if(PrviIzbraniGost <> nil) then
  begin
    if(curCheckbox.Checked = false) and (PrviIzbraniGost.Gost_ID = dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').AsFloat)
    then PrviIzbraniGost := nil;
  end;

  if((PrviIzbraniGost = nil) and (curCheckbox.Checked))
  then PrviIzbraniGost := TGost.Create(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').AsFloat);

  if(curCheckbox.Checked)
  then OznaceniGosti.Add(TGost.Create(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').AsFloat));

  if(curCheckbox.Checked = false) then
  begin
    curGost := NajdiGosta_z_IDIzNabora(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').AsFloat, OznaceniGosti);
    if(curGost <> nil) then curGost.MasterRecord := 0;

    if(MasterGost <> nil) then
    begin
      if MasterGost.Gost_ID = curGost.Gost_ID then MasterGost := nil;
    end;
    
    OznaceniGosti.Remove(curGost);
  end;

  if(OznaceniGosti.Count >= 2) then
  begin
    bVseOK := AliJeVseOK_OznaceniGosti(OznaceniGosti);
    if(bVseOK)
    then MasterGost := NastaviInVrniMasterGosta()
    else curCheckbox.Checked := false;
  end
  else
  begin
    if(MasterGost <> nil) then
    begin
      MasterGost.MasterRecord := 0;
      MasterGost := nil;
    end;
  end;

  grdw.Invalidate(true);
end;

procedure TfrmIskanjeGostov.btnPobrisiOznacbeClick(Sender: TObject);
var
recNo,topRecIndex : integer;
begin
  PrviIzbraniGost := nil;
  MasterGost := nil;
  //stOznacenih := 0;
  if(OznaceniGosti <> nil) then OznaceniGosti.Clear;
  
  if(dmIskanjeGostov.tblGosti.Active) then
  begin
    recNo := dmIskanjeGostov.tblGosti.RecNo;
    topRecIndex := grdw.Controller.TopRecordIndex;

    dmIskanjeGostov.tblGosti.DisableControls;
    dmIskanjeGostov.tblGosti.First;

    while not (dmIskanjeGostov.tblGosti.Eof) do
    begin
      if(dmIskanjeGostov.tblGosti.FieldByName('OZNACENO').AsInteger = 1) then
      begin
        if(dmIskanjeGostov.tblGosti.State <> dsEdit) then dmIskanjeGostov.tblGosti.Edit;
        dmIskanjeGostov.tblGosti.FieldByName('OZNACENO').AsInteger := 0;
      end;
      dmIskanjeGostov.tblGosti.Next;
    end;
    dmIskanjeGostov.tblGosti.EnableControls;

    dmIskanjeGostov.tblGosti.RecNo := recNo;
    grdw.Controller.TopRecordIndex := topRecIndex;
  end;
end;

procedure TfrmIskanjeGostov.btnPrekliciClick(Sender: TObject);
begin
  IzbranGost := nil;
  LastSearch := '';
  Close;
end;

function TfrmIskanjeGostov.ImaVecGostovZZZS(Gosti : TList) : boolean;
var
i : integer;
curGost : TGost;
stevecZZZSStev : integer;
begin
  stevecZZZSStev := 0;

  for I := 0 to Gosti.Count - 1 do
  begin
    curGost := TGost(Gosti[i]);
    if(curGost.ImaGostZZZSStevilko) then stevecZZZSStev := stevecZZZSStev + 1;
  end;

  if(stevecZZZSStev <= 1)
  then Result := false
  else Result := true;
end;

function TfrmIskanjeGostov.ImaVecGostovCRM(Gosti : TList) : boolean;
var
i : integer;
curGost : TGost;
stevecCRM : integer;
begin
  stevecCRM := 0;

  for I := 0 to Gosti.Count - 1 do
  begin
    curGost := TGost(Gosti[i]);
    if(curGost.ImaGostCRM) then stevecCRM := stevecCRM + 1;
  end;

  if(stevecCRM <= 1)
  then Result := false
  else Result := true;
end;

function TfrmIskanjeGostov.ImajoRazlicniGostiCRM_in_ZZZS(Gosti : TList; vecCRM : boolean) : boolean;
var i,j : integer;
curGost,primerjanGost : TGost;
begin
  //Predpostavka je da je prej v kodi že bilo preverjeno da veè gostov nima ZZZS
  
  for I := 0 to Gosti.Count - 1 do
  begin
    curGost := TGost(Gosti[i]);

    if((curGost.ImaGostZZZSStevilko) or (curGost.ImaGostCRM)) then
    begin
      for j := 0 to Gosti.Count - 1 do
      begin
        primerjanGost := TGost(Gosti[j]);

        if(primerjanGost.Gost_ID = curGost.Gost_ID)
        then Continue;

        if(vecCRM = false) then
        begin
          if((primerjanGost.ImaGostZZZSStevilko) or (primerjanGost.ImaGostCRM)) then
          begin
            Result := true;
            Exit;
          end;
        end
        else
        begin
          if(primerjanGost.ImaGostZZZSStevilko) then
          begin
            Result := true;
            Exit;
          end;
        end;
      end;
    end;

    Result := false;
  end;
end;

function TfrmIskanjeGostov.NajdiGosta_z_ZZZSStevilkoIzNabora(Gosti : TList) : TGost;
var i : integer;
curGost : TGost;
begin
  for I := 0 to Gosti.Count - 1 do
  begin
    curGost := TGost(Gosti[i]);
    if(curGost.ZZZSStev <> '') then
    begin
      Result := curGost;
      Exit;
    end;
  end;

  Result := nil;
end;

function TfrmIskanjeGostov.NajdiGosta_z_CRMIzNabora(Gosti : TList) : TGost;
var i,st_CRMGostov : integer;
curGost : TGost;
begin
  for I := 0 to Gosti.Count - 1 do
  begin
    curGost := TGost(Gosti[i]);
    
    if(curGost.CRM = 1) then
    begin
        Result := curGost;
        Exit;
    end;
  end;

  Result := nil;
end;

function TfrmIskanjeGostov.NajdiGosta_z_IDIzNabora(GostID : double; Gosti : TList) : TGost;
var i : integer;
curGost : TGost;
begin
  for I := 0 to Gosti.Count - 1 do
  begin
    curGost := TGost(Gosti[i]);
    if(curGost.Gost_ID = GostID) then
    begin
      Result := curGost;
      Exit;
    end;
  end;

  Result := nil;
end;

function TfrmIskanjeGostov.NajdiMasterGostaIzNabora(Gosti : TList) : TGost;
var i : integer;
curGost : TGost;
begin
  for I := 0 to Gosti.Count - 1 do
  begin
    curGost := TGost(Gosti[i]);
    if(curGost.MasterRecord = 1) then
    begin
      Result := curGost;
      Exit;
    end;
  end;

  Result := nil;
end;

function TfrmIskanjeGostov.AliJeVseOK_OznaceniGosti(ListaGostov : TList) : boolean;
var
i : integer;
curGost : TGost;
PreverbeniSQL : TFDQuery;
StRecordov : integer;
bDovoljenoVecGostovCRM : boolean;
begin
      //SQL Priprava
      PreverbeniSQL := TFDQuery.Create(self);
      PreverbeniSQL.ConnectionName := 'DBRECEPC';
      PreverbeniSQL.SQL.Text := 'SELECT COUNT(1) AS STRECORDOV FROM DUPLIKAT_VEZA WHERE GOST_ID=:GOST_ID AND STATUS = 0';

      if(ListaGostov.Count < 2) then
      begin
        ShowMessage('Za shranjevanje potrebujete vsaj 2 izbrana gosta.');
        Result := False;
        Exit;
      end;

      //Preverimo, èe ima veè gostov ZZZSStev
      if(ImaVecGostovZZZS(ListaGostov)) then
      begin
        ShowMessage('Veè izmed izbranih gostov imajo vneseno ZZZS Številko, prosim roèno uredite goste ali spremenite izbor.');
        Result := False;
        Exit;
      end;

      bDovoljenoVecGostovCRM := false;

      if(ImaVecGostovCRM(ListaGostov)) then
      begin
        if (MessageDlg('Veè izmed izbranih gostov imajo CRM Status, ali ste preprièani, da želite nadaljevati?',mtConfirmation, mbOKCancel, 0) = mrOK) then
        begin
          bDovoljenoVecGostovCRM := true;
        end
        else
        begin
          Result := False;
          Exit;
        end;
      end;

      if(ImajoRazlicniGostiCRM_in_ZZZS(ListaGostov,bDovoljenoVecGostovCRM)) then
      begin
        ShowMessage('Izmed izbranih gostov imajo razlièni gosti CRM in ZZZS Številko, prosim roèno uredite goste ali spremenite izbor.');
        Result := False;
        Exit;
      end;

      for I := 0 to ListaGostov.Count - 1 do
      begin
        curGost := TGost(ListaGostov[i]);

        PreverbeniSQL.ParamByName('GOST_ID').AsFloat := curGost.Gost_ID;
        PreverbeniSQL.Open;
        StRecordov := PreverbeniSQL.FieldByName('STRECORDOV').AsInteger;
        PreverbeniSQL.Close;

        if(StRecordov <> 0) then
        begin
          ShowMessage('Gost #' + FloatToStr(curGost.Gost_ID) + ' - ' + curGost.Naziv + ' je že v obstojeèi povezavi.');
          Result := False;
          Exit;
        end;
      end;

      Result := true;
end;

function TfrmIskanjeGostov.NastaviInVrniMasterGosta() : TGost;
var curGost : TGost;
begin
    //najdi gosta z ZZZS
    curGost := NajdiGosta_z_ZZZSStevilkoIzNabora(OznaceniGosti);

    //èe ga ne najdemo poišèemo tistega z CRM
    if(curGost = nil) then curGost := NajdiGosta_z_CRMIzNabora(OznaceniGosti);

    //Èe je imel gost ali CRM ali ZZZS mu nastavimo, da je master drugaèe nastavimo prvemu izbranemu, da je master
    if(curGost <> nil) then
    begin
      if(MasterGost <> nil) then
      begin
        MasterGost.MasterRecord := 0;
      end;
      
      curGost.MasterRecord := 1
    end
    else
    begin
      if(PrviIzbraniGost <> nil) then
      curGost := NajdiGosta_z_IDIzNabora(PrviIzbraniGost.Gost_ID,OznaceniGosti);
      
      if(curGost <> nil) then
      begin
        if(MasterGost <> nil) then
        begin
          MasterGost.MasterRecord := 0;
        end;

        curGost.MasterRecord := 1
      end
      else
      begin
        if(MasterGost <> nil) then
        begin
          MasterGost.MasterRecord := 0;
        end;
        
        TGost(OznaceniGosti[0]).MasterRecord := 1;
        PrviIzbraniGost := TGost(OznaceniGosti[0]);
        curGost := TGost(OznaceniGosti[0]);
      end;
    end;

    Result := curGost;
end;

procedure TfrmIskanjeGostov.btnShraniOznaceneClick(Sender: TObject);
var
recNo,topRecIndex,i : integer;
curGost,tempMasterGost : TGost;
PreverbeniSQL,ID_SQL,InsertSQL,CRMZdruzitevInsert : TFDQuery;
StRecordov : integer;
bVseOK : boolean;
nextVezaID : integer;
begin
  if(dmIskanjeGostov.tblGosti.RecordCount = 0) then Exit;

  if (MessageDlg('Ali želite shraniti oznaèene podvojene goste?',mtConfirmation, mbOKCancel, 0) = mrOK) then
  begin

    InsertSQL := TFDQuery.Create(self);
    InsertSQL.ConnectionName := 'DBRECEPC';
    InsertSQL.SQL.Text := 'INSERT INTO DUPLIKAT_VEZA (VEZA_ID,GOST_ID,OSEBA_ID,DATUM_SPREMEMBE,STATUS,MASTER) VALUES(:VEZA_ID,:GOST_ID,:OSEBA_ID,:DATUMCAS,0,:MASTER)';

    ID_SQL := TFDQuery.Create(self);
    ID_SQL.ConnectionName := 'DBRECEPC';
    ID_SQL.SQL.Text := 'SELECT COALESCE(MAX(VEZA_ID),0) AS VEZA_ID FROM DUPLIKAT_VEZA';

    if(dmIskanjeGostov.tblGosti.Active) then
    begin
      bVseOK := AliJeVseOK_OznaceniGosti(OznaceniGosti);

      if(bVseOK) then
      begin
        //èe je vse ok pol vnesemo veze
        ID_SQL.Open;
        nextVezaID := ID_SQL.FieldByName('VEZA_ID').AsInteger + 1;
        ID_SQL.Close;

        tempMasterGost := NajdiMasterGostaIzNabora(OznaceniGosti);
        if(tempMasterGost = nil) then
        begin
          ShowMessage('Napaka. Master Gosta ni bilo mogoèe doloèiti.');
          Exit;
        end;

        for I := 0 to OznaceniGosti.Count - 1 do
        begin
          InsertSQL.ParamByName('VEZA_ID').AsInteger := nextVezaID;
          InsertSQL.ParamByName('GOST_ID').AsFloat := TGost(OznaceniGosti[i]).Gost_ID;
          InsertSQL.ParamByName('OSEBA_ID').AsInteger := TekocaOseba;
          InsertSQL.ParamByName('DATUMCAS').AsDateTime := Now;
          InsertSQL.ParamByName('MASTER').AsInteger := TGost(OznaceniGosti[i]).MasterRecord;
          InsertSQL.ExecSQL;
        end;

        btnPobrisiOznacbeClick(Sender);
      end
      else Exit;
      begin
        if not (bDovoliZapiranje) then Abort;
      end;
    end;
  end
  else
  begin
    if not (bDovoliZapiranje)
    then Abort;
  end;
end;

procedure TfrmIskanjeGostov.edIskanjeKeyPress(Sender: TObject; var Key: Char);
begin
 if(Key.IsLetterOrDigit) or (Key in ['.','''','-','/',' ',#32,#8,#46])
 then ResetTimer
 else Abort;
end;

procedure TfrmIskanjeGostov.edIskanjePropertiesEditValueChanged(
  Sender: TObject);
begin
  ResetTimer;
end;

procedure TfrmIskanjeGostov.BitBtn2Click(Sender: TObject);
begin
  if(dmIskanjeGostov.tblGosti.RecordCount > 0) and (grdw.Controller.SelectedRecordCount > 0) then
  begin
    if BitBtn2.Visible then begin
      dmGosti.aktivengost:= dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value; //SQL.FieldByName('GOST_ID').Value;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      dlgGosti.IzPrijave := false;
      if DlgGosti.Spreminjanje then begin
        dmIskanjeGostov.tblGosti.Close;
        dmIskanjeGostov.tblGosti.Open;
        dmIskanjeGostov.tblGosti.Locate('GOST_ID',dmGosti.aktivengost,[]);
      end;
    end;
  end;
end;

procedure TfrmIskanjeGostov.BitBtn3Click(Sender: TObject);
begin
  if(dmIskanjeGostov.tblGosti.RecordCount > 0) and (grdw.Controller.SelectedRecordCount > 0) then
  begin
    if BitBtn3.Visible then begin

      try
        if frmZgodovinaGosta = nil then begin
          frmZgodovinaGosta:=TfrmZgodovinaGosta.create(self);
          Prevedi_formo(18, frmZgodovinaGosta);
        end;

        frmZgodovinaGosta.ObdelajZgodovinoGosta(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value);

      finally
        frmZgodovinaGosta.Free;
        frmZgodovinaGosta:=Nil;
      end;
    end;
  end;
end;

procedure TfrmIskanjeGostov.btnBrisanjeClick(Sender: TObject);
var
  OK : boolean;
  G_id : double;

  function GostJeProst : boolean;
  begin
    dmSQL.Query('select GOST_ID, ZZZSSTEV from GOST where GOST_ID = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');

    Result := not (dmSQL.Prazno OR
                   (dmSQL.SQL.FieldByName('GOST_ID').Value<>dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value) OR
                   (dmSQL.SQL.FieldByName('ZZZSSTEV').AsString <> '')
                   );
  end;

begin
  inherited;

  if not btnBrisanje.Enabled then Exit;

  OK := true;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from RCP0.prijava where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct GOST_ID from RCP0.RACUNI where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct gost_id from RCP0.rezerv_dolocila where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from RCP1.prijava where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct GOST_ID from RCP1.RACUNI where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct gost_id from RCP1.rezerv_dolocila where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from RCP2.prijava where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct GOST_ID from RCP2.RACUNI where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct gost_id from RCP2.rezerv_dolocila where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from RCP3.prijava where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct GOST_ID from RCP3.RACUNI where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value) +
                  ' union '+
                  'select distinct gost_id from RCP3.rezerv_dolocila where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value));
    except
    end;



  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR0.OBRAVNAV where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR1.OBRAVNAV where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR2.OBRAVNAV where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR3.OBRAVNAV where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR0_W1.OBRAVNAV where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value));
    except
    end;

  if OK then
    try
      dmSQL.Query('select distinct gost_id from ZDR3_W1.OBRAVNAV where gost_id = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');

      OK := not ((not dmSQL.Prazno) AND
                 (dmSQL.SQL.FieldByName('GOST_ID').Value=dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value));
    except
    end;

  if OK AND GostJeProst then begin
    if Application.MessageBox(PChar(PrevedenTekst('Potrdi brisanje podatkov o gostu iz arhiva!')),
                              PChar(PrevedenTekst('Brisanje')),
                              MB_ICONINFORMATION+MB_YESNO) = IDYES then begin

      dmSQL.Exec('delete GOST where GOST_ID = '+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value), 'dbRecepc');
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'BRISANJE GOSTA  -G:'+FloatToStr(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value)+' -'+dmIskanjeGostov.tblGosti.FieldByName('NAZIV').AsString);

      if not dmIskanjeGostov.tblGosti.FindNext then dmIskanjeGostov.tblGosti.FindPrior;
      G_id := dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value;

      dmIskanjeGostov.tblGosti.Close;
      dmIskanjeGostov.tblGosti.Open;
      dmIskanjeGostov.tblGosti.Locate('GOST_ID', G_id,[]);
    end;
  end
  else
    MessageDlg('Gost je aktiviran v prometnih datotekah. Brisanje ni dovoljeno!',mtWarning,[mbOk],0);

end;


procedure TfrmIskanjeGostov.btnIzberiGostaClick(Sender: TObject);
begin
  if(dmIskanjeGostov.tblGosti.Active = false) or (dmIskanjeGostov.tblGosti.RecordCount = 0) or (grdw.Controller.SelectedRecordCount = 0)
  then IzbranGost := nil
  else IzbranGost := TGost.Create(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').AsInteger);

  if(OznaceniGosti.Count > 1) then
  begin
    bDovoliZapiranje := true;
    btnShraniOznaceneClick(Sender);
  end;

  LastSearch := '';
  ModalResult := mrOK;
end;

procedure TfrmIskanjeGostov.btnLista_KKClick(Sender: TObject);
begin
  if(dmIskanjeGostov.tblGosti.RecordCount > 0) and (grdw.Controller.SelectedRecordCount > 0) then
  begin
    if btnLista_KK.Visible AND Glob_KK_Gost AND (dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value<>null) then begin

    try
      if frmGosti_KK = nil then begin
        frmGosti_KK:=TfrmGosti_KK.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGosti_KK');
        Prevedi_formo(16, frmGosti_KK);
      end;

      frmGosti_KK.ObdelajListoGostov_KK(dmIskanjeGostov.tblGosti.FieldByName('GOST_ID').Value);
    finally
      frmGosti_KK.Free;
      frmGosti_KK:=Nil;
    end;

    end;
  end;
end;

procedure TfrmIskanjeGostov.btnPobrisiIzborClick(Sender: TObject);
begin
  edIskanje.Text := '';
end;

function IsGridFocused: Boolean;
var
AContainer: TcxCustomEdit;
begin
 Result := Screen.ActiveControl is TcxGridSite;
 if not Result then
 begin
   AContainer := nil;
   if Screen.ActiveControl is TcxCustomEdit then
   begin
     AContainer := TcxCustomEdit(Screen.ActiveControl);
     Result := True;
   end
   else

     if (Screen.ActiveControl.Parent <> nil) and
       (Screen.ActiveControl.Parent is TcxCustomEdit) then
     begin
       AContainer := TcxCustomEdit(Screen.ActiveControl.Parent);
       Result := True;
     end;
   Result := Result and (AContainer.Parent is TcxGridSite);
 end;
end;

end.

