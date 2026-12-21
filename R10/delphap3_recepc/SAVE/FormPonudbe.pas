unit FormPonudbe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, MipsComp, 
  Wwquery, Wwdatsrc, Wwdbigrd, Wwdbgrid, checklst, wwdbdatetimepicker, 
  wwSpeedButton, wwDBNavigator, DBClient, Provider, BdeProv, wwclient, SMDBGrid, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPonudbe = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    Query1: TFDQuery;
    grdPonudbe: TwwDBGrid;
    dsPonudbe: TwwDataSource;
    sqlPonudbe: TFDQuery;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    pnlGlava: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    pnlSkupine: TPanel;
    Label1: TLabel;
    cbSkupine: TCheckListBox;
    pnlDestinac: TPanel;
    Label2: TLabel;
    cbDestinac: TCheckListBox;
    pnlHoteli: TPanel;
    Label3: TLabel;
    cbHoteli: TCheckListBox;
    sqlHoteli: TFDQuery;
    sqlH_osn: TFDQuery;
    sqlSkupine: TFDQuery;
    sqlS_osn: TFDQuery;
    sqlPon_osn: TFDQuery;
    pnlService: TPanel;
    Label6: TLabel;
    cbPostrezba: TCheckListBox;
    edDatumOd: TwwDBDateTimePicker;
    edDni: TEdit;
    edDatumDo: TwwDBDateTimePicker;
    Label7: TLabel;
    Label18: TLabel;
    Naslov: TLabel;
    Label8: TLabel;
    Label24: TLabel;
    Label16: TLabel;
    Label9: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    edGost: TEdit;
    edNaslov: TEdit;
    edPosta: TEdit;
    edDrz_id: TEdit;
    edDrzava: TEdit;
    edTel: TEdit;
    edMail: TEdit;
    edFax: TEdit;
    Panel5: TPanel;
    btnPodatGosta: TSpeedButton;
    btnVsebinaGosta: TSpeedButton;
    btnRezerviraj: TSpeedButton;
    btnSeznamRez: TSpeedButton;
    sqlSubGost: TFDQuery;
    sqlSubGostNAZIV: TStringField;
    sqlSubGostNAS_KRAJ: TStringField;
    sqlSubGostNAS_ULICA: TStringField;
    sqlSubGostDAT_ROJSTVA: TDateTimeField;
    sqlSubGostCRM: TStringField;
    sqlSubGostSTATUS: TStringField;
    sqlSubGostOPOMBA: TStringField;
    sqlSubGostOZNAKA: TStringField;
    sqlSubGostTEL: TStringField;
    sqlSubGostEMAIL: TStringField;
    sqlSubGostSPOL: TStringField;
    sqlSubGostNAS_POSTA: TStringField;
    sqlSubGostDRZAVA_ID: TFloatField;
    sqlSubGostFAX: TStringField;
    sqlSubGostGOST_ID: TFloatField;
    sqlSubGostPOPUST_ID: TFloatField;
    sqlSubGostODSTOTEK: TFloatField;
    wwDataSource1: TwwDataSource;
    grdSubGost: TwwDBGrid;
    edPosta_id: TEdit;
    BitBtn1: TBitBtn;
    edGost_id: TEdit;
    Panel9: TPanel;
    lbl_R: TLabel;
    lbl_R_vr: TLabel;
    lbl_K: TLabel;
    lbl_K_vr: TLabel;
    SpeedButton5: TSpeedButton;
    edSpol: TRadioGroup;
    Label10: TLabel;
    edOseb: TEdit;
    btnPocisti: TSpeedButton;
    Panel6: TPanel;
    wwDBNavigator1: TwwDBNavigator;
    wwDBNavigator1First: TwwNavButton;
    wwDBNavigator1PriorPage: TwwNavButton;
    wwDBNavigator1Prior: TwwNavButton;
    wwDBNavigator1Next: TwwNavButton;
    wwDBNavigator1NextPage: TwwNavButton;
    wwDBNavigator1Last: TwwNavButton;
    wwDBNavigator1Insert: TwwNavButton;
    wwDBNavigator1Delete: TwwNavButton;
    wwDBNavigator1Edit: TwwNavButton;
    wwDBNavigator1Post: TwwNavButton;
    wwDBNavigator1Cancel: TwwNavButton;
    wwDBNavigator1Refresh: TwwNavButton;
    wwDBNavigator1SaveBookmark: TwwNavButton;
    wwDBNavigator1RestoreBookmark: TwwNavButton;
    wwDBNavigator1FilterDialog: TwwNavButton;
    wwDBNavigator1RecordViewDialog: TwwNavButton;
    wwDBNavigator1LocateDialog: TwwNavButton;
    wwDBNavigator1SearchDialog: TwwNavButton;
    pnlCenik: TPanel;
    btnPonudba: TSpeedButton;
    sqlPonudbeOBRAT_ID: TFloatField;
    sqlPonudbeNAZIV_OBRAT: TStringField;
    sqlPonudbePOGODBA_ID: TFloatField;
    sqlPonudbePARTNER_ID: TFloatField;
    sqlPonudbeVRSTA_STORITVE: TFloatField;
    sqlPonudbeSTORITEV_ID: TFloatField;
    sqlPonudbeCENIK_OPIS: TStringField;
    sqlPonudbeNAZIV_STORITVE: TStringField;
    sqlPonudbeTIP_PROSTOR_ID: TFloatField;
    sqlPonudbeNATIV_TIP_PROSTORA: TStringField;
    sqlPonudbeCENIK_AI: TFloatField;
    sqlPonudbeCENA: TFloatField;
    sqlPonudbeCENA_IZ_CENIKA: TFloatField;
    sqlPonudbeCENA_NA_SOBO: TFloatField;
    sqlPonudbeKATEGORIJA_ID: TFloatField;
    sqlPonudbeSKUPINA_ID: TFloatField;
    sqlPonudbeLEGA_ID: TFloatField;
    sqlPonudbeSERVICE: TStringField;
    sqlPonudbeOBROKI: TStringField;
    sqlPonudbeHOTEL_ID: TFloatField;
    sqlPonudbePROSTIH: TFloatField;
    sqlPonudbeMIN_OSEB: TFloatField;
    sqlPonudbeMAX_OSEB: TFloatField;
    sqlPonudbeVrednost: TFloatField;
    cbPog: TCheckBox;
    Label11: TLabel;
    tblPonudbe: TwwClientDataSet;
    SpeedButton2: TSpeedButton;
    SpeedButton1: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    Label12: TLabel;
    cbSkup: TCheckBox;
    sqlPonudbeTIP_GOST_ID: TFloatField;
    sqlPonudbeTIP_PROGRAM_ID: TFloatField;
    sqlPonudbeTIP_PK_ID: TFloatField;
    tblPonudbeNAZIV_OBRAT: TStringField;
    tblPonudbeCENIK_OPIS: TStringField;
    tblPonudbeSTORITEV_ID: TFloatField;
    tblPonudbeNAZIV_STORITVE: TStringField;
    tblPonudbeSERVICE: TStringField;
    tblPonudbeCENA: TFloatField;
    tblPonudbeCENA_IZ_CENIKA: TFloatField;
    tblPonudbeVrednost: TFloatField;
    tblPonudbeNATIV_TIP_PROSTORA: TStringField;
    tblPonudbePROSTIH: TFloatField;
    tblPonudbeMIN_OSEB: TFloatField;
    tblPonudbeMAX_OSEB: TFloatField;
    tblPonudbeOBRAT_ID: TFloatField;
    tblPonudbePOGODBA_ID: TFloatField;
    tblPonudbePARTNER_ID: TFloatField;
    tblPonudbeVRSTA_STORITVE: TFloatField;
    tblPonudbeTIP_PROSTOR_ID: TFloatField;
    tblPonudbeCENIK_AI: TFloatField;
    tblPonudbeCENA_NA_SOBO: TFloatField;
    tblPonudbeKATEGORIJA_ID: TFloatField;
    tblPonudbeSKUPINA_ID: TFloatField;
    tblPonudbeLEGA_ID: TFloatField;
    tblPonudbeOBROKI: TStringField;
    tblPonudbeHOTEL_ID: TFloatField;
    tblPonudbeTIP_GOST_ID: TFloatField;
    tblPonudbeTIP_PROGRAM_ID: TFloatField;
    tblPonudbeTIP_PK_ID: TFloatField;
    SMDBGrid1: TSMDBGrid;
    procedure cbDestinacChange(Sender: TObject);
    procedure grdPonudbeEnter(Sender: TObject);
    procedure cbDestinacClickCheck(Sender: TObject);
    procedure cbHoteliClickCheck(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDniChange(Sender: TObject);
    procedure grdSubGostCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure grdSubGostExit(Sender: TObject);
    procedure grdSubGostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edGostChange(Sender: TObject);
    procedure edGostEnter(Sender: TObject);
    procedure edGostExit(Sender: TObject);
    procedure edGostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure btnPodatGostaClick(Sender: TObject);
    procedure btnVsebinaGostaClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edPosta_idKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDrz_idKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDrz_idExit(Sender: TObject);
    procedure edPosta_idExit(Sender: TObject);
    procedure btnSeznamRezClick(Sender: TObject);
    procedure btnRezervirajClick(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure btnPocistiClick(Sender: TObject);
    procedure sqlPonudbeCalcFields(DataSet: TDataSet);
    procedure edOsebChange(Sender: TObject);
    procedure btnPonudbaClick(Sender: TObject);
    procedure grdPonudbeTitleButtonClick(Sender: TObject;
      AFieldName: String);
    procedure tblPonudbeCalcFields(DataSet: TDataSet);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure SpeedButton7Click(Sender: TObject);
    procedure grdPonudbeCalcTitleAttributes(Sender: TObject;
      AFieldName: String; AFont: TFont; ABrush: TBrush;
      var ATitleAlignment: TAlignment);
    procedure grdPonudbeCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
  private
    { Private declarations }
    StDni,StOseb : Integer;
    IzbranaDestinac : Integer;
    Destinac_str,Hoteli_str,Skupine_str,Postrezba_str,VrstaCenika_str : string;
    SeznamDestinac,SeznamHotelov,SeznamSkupin : TStringList;

    OdKreditor,DoKreditor : LongInt;
    S_Sob,S_Gostov,S_Nocitev : LongInt;

    SifraGosta : Double;
    TestGost : Boolean;
    procedure PostaviPregled;
    function NizDestinacij : string;
    function NizHotelov : string;
    function NizSkupin : string;
    function NizPostrezba : string;
    function NizVrstaCenika : string;
    procedure PostaviVisino;
    procedure KreirajSeznamDestinac;
    procedure KreirajSeznamHotelov;
    procedure KreirajSeznamSkupin;
    procedure IzbiraGostaIzSeznama;
    procedure PrikaziCRM_HOTEL;
    function KopirajPodatke:TwwClientdataset;
  public
    { Public declarations }
    procedure PrikaziPonudbe;
  end;

var
  frmPonudbe: TfrmPonudbe;

implementation

uses
  DataObracun, DataSQL, UnitListeREC, FormQR_Prom_kreditor, Global_params, 
  UnitKonvertSQL, FormQR_Rezerv_kreditor, StrFunc, UnitPrevod, AsciiStandard, 
  OdjavaGlob, RecpGlob, DataGosti, DialogGosti, DataGostiIzbira, DialogOsnova, 
  Rezervacije, DataAIRezervacije, AppGlob, FormOpombeCrmGost, DataProstori;

{$R *.DFM}

function SifraDestinacIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmPonudbe.SeznamDestinac.Count) then
    Pozicija := 0;
  if frmPonudbe.SeznamDestinac.Count=0 then
    Result := 0
  else
    Result := Integer(frmPonudbe.SeznamDestinac.Objects[Pozicija]);
end;

function SifraHotelaIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmPonudbe.SeznamHotelov.Count) then
    Pozicija := 0;
  if frmPonudbe.SeznamHotelov.Count=0 then
    Result := 0
  else
    Result := Integer(frmPonudbe.SeznamHotelov.Objects[Pozicija]);
end;

function SifraSkupineIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmPonudbe.SeznamSkupin.Count) then
    Pozicija := 0;
  if frmPonudbe.SeznamSkupin.Count=0 then
    Result := 0
  else
    Result := Integer(frmPonudbe.SeznamSkupin.Objects[Pozicija]);
end;

function TfrmPonudbe.KopirajPodatke:TwwClientDataset;
var i:Integer;
    tabela:TwwclientDataset;
begin
  tabela:=TwwClientDataset.Create(self);
  tabela.active:=false;

  tabela.FieldDefs.Clear;
  tabela.FieldDefs.Assign(sqlPonudbe.FieldDefs);
  //dodama calculated field vrednost

  tabela.FieldDefs.Add('Vrednost',ftFloat,0,false);
 //podatki
  tabela.CreateDataSet;
  tabela.Open;

//  sqlponudbe.First;

  while not sqlPonudbe.EOF do begin
    tabela.Insert;
    for i:=0 to sqlPonudbe.FieldCount-1 do
      try
        tabela.FieldByName(sqlPonudbe.Fields[i].FieldName).asVariant:=sqlPonudbe.Fields[i].AsVariant;
      //  tabela.Fields[i].AsVariant:=sqlponudbe.Fields[i].AsVariant;
      except
        on e:Exception do
           Showmessage('NAPAKA :'+e.message);
      end;
      //      tblponudbe.Fields[i].AsVariant:=sqlponudbe.Fields[i].AsVariant;

    tabela.post;
    try
      sqlPonudbe.Next;
    except
    end;
  end;

  tabela.FieldByName('STORITEV_ID').Alignment := taLeftJustify;
  tabela.FieldByName('PROSTIH').Alignment := taLeftJustify;
  tabela.FieldByName('MIN_OSEB').Alignment := taLeftJustify;
  tabela.FieldByName('MAX_OSEB').Alignment := taLeftJustify;
  TFloatField(tabela.FieldByName('CENA')).DisplayFormat := '##,###,##0.00';
  TFloatField(tabela.FieldByName('CENA_IZ_CENIKA')).DisplayFormat := '##,###,##0.00';
  TFloatField(tabela.FieldByName('Vrednost')).DisplayFormat := '##,###,##0.00';

  result:=tabela;
end;


function TfrmPonudbe.NizDestinacij : string;
var
  I : integer;
  D_str : string;
begin
  Result := '';
  D_str := '';
  for I := 0 to cbDestinac.Items.Count-1 do begin
    if cbDestinac.Checked[I] then begin
      if D_str<>'' then
        D_str := D_str + ',';

      D_str := D_str + IntToStr(SifraDestinacIzPozicije(I));
    end;
  end;
  Result := D_str;
end;

function TfrmPonudbe.NizHotelov : string;
var
  I : integer;
  H_str : string;
begin
  Result := '';
  H_str := '';
  for I := 0 to cbHoteli.Items.Count-1 do begin
    if cbHoteli.Checked[I] then begin
      if H_str<>'' then
        H_str := H_str + ',';

      H_str := H_str + IntToStr(SifraHotelaIzPozicije(I));
    end;
  end;
  Result := H_str;
end;

function TfrmPonudbe.NizSkupin : string;
var
  I : integer;
  S_str : string;
begin
  Result := '';
  S_str := '';
  for I := 0 to cbSkupine.Items.Count-1 do begin
    if cbSkupine.Checked[I] then begin
      if S_str<>'' then
        S_str := S_str + ',';

      S_str := S_str + IntToStr(SifraSkupineIzPozicije(I));
    end;
  end;
  Result := S_str;
end;

function TfrmPonudbe.NizPostrezba : string;
var
  I,N : integer;
  P_str : string;
begin
  Result := '';
  P_str := '';
  N := 0;

  for I := 0 to cbPostrezba.Items.Count-1 do begin
    if cbPostrezba.Checked[I] then begin
      Inc(N);
      if P_str<>'' then
        P_str := P_str + ',';

      P_str := P_str + ''''+cbPostrezba.Items.Strings[I]+'''';
    end;
  end;

  if (P_str = '') OR (N = cbPostrezba.Items.Count) then
    P_str := '-1';

  Result := P_str;
end;

function TfrmPonudbe.NizVrstaCenika : string;
begin
  Result := '0';

  if cbSkup.Checked then
    Result := Result + ',1';

  if cbPog.Checked then
    Result := Result + ',2';
end;


procedure TfrmPonudbe.KreirajSeznamDestinac;
begin
  if Assigned(SeznamDestinac) then
    SeznamDestinac.free;

  SeznamDestinac := TStringList.Create;
  SeznamDestinac.Clear;

//  SeznamDestinac.AddObject('Vse destinacije', Pointer(0));

  dmSQL.Query('select DESTINACIJA_ID, NAZIV from DESTINACIJE '+
              ' order by DESTINACIJA_ID', 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamDestinac.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;

procedure TfrmPonudbe.KreirajSeznamHotelov;
var
  Stavek : string;
begin
  if Assigned(SeznamHotelov) then
    SeznamHotelov.free;

  Destinac_str := NizDestinacij;

  SeznamHotelov := TStringList.Create;
  SeznamHotelov.Clear;

  if Destinac_str<>'' then begin
    sqlHoteli.Close;
    Stavek := sqlH_osn.SQL.Text;
    sqlHoteli.SQL.Text := Replace(Stavek,':DESTINACIJA_ID_replace',Destinac_str,false);
    sqlHoteli.Open;


    while not sqlHoteli.EOF do begin
      SeznamHotelov.AddObject(sqlHoteli.FieldByName('HOTEL_NAZIV').AsString,
                              Pointer(sqlHoteli.FieldByName('HOTEL_ID').AsInteger));
      sqlHoteli.Next;
    end;
  end;
end;

procedure TfrmPonudbe.KreirajSeznamSkupin;
var
  Stavek : string;
begin
  if Assigned(SeznamSkupin) then
    SeznamSkupin.free;

  Hoteli_str := NizHotelov;

  SeznamSkupin := TStringList.Create;
  SeznamSkupin.Clear;

  if Hoteli_str<>'' then begin
    sqlSkupine.Close;
    Stavek := sqlS_osn.SQL.Text;
    sqlSkupine.SQL.Text := Replace(Stavek,':HOTEL_ID_replace',Hoteli_str,false);
  //  sqlHoteli.ParamByName('DESTINACIJA_ID_replace').AsString := D_str;
    sqlSkupine.Open;


    while not sqlSkupine.EOF do begin
      SeznamSkupin.AddObject(sqlSkupine.FieldByName('SKUPINA_NAZIV').AsString,
                             Pointer(sqlSkupine.FieldByName('SKUPINA_ID').AsInteger));
      sqlSkupine.Next;
    end;
  end;
end;

function StVrstic(C : integer) : Integer;
var
  O : integer;
begin
  if C mod 3 > 0 then
    O := 1
  else
    O := 0;

  Result := Trunc(C / 3) + O;
end;

procedure TfrmPonudbe.PostaviVisino;
var
  V,L : integer;
begin
  V := pnlGlava.Height + pnlDestinac.Height + pnlHoteli.Height + pnlSkupine.Height + pnlService.Height +
       pnlCenik.Height + Panel6.Height + 6;
  if V < 240 then
    Panel2.Height := 240
  else
    Panel2.Height := V;

  grdSubGost.Top := 29;
  L := Panel4.Left + Panel4.Width - grdSubGost.Width;
  if L > Panel4.Left + edGost.Left then
    grdSubGost.Left := Panel4.Left + edGost.Left
  else
    grdSubGost.Left := L;
end;

procedure TfrmPonudbe.cbDestinacClickCheck(Sender: TObject);
var
  I : integer;
begin
  KreirajSeznamHotelov;

  cbHoteli.Height := 600;
  with cbHoteli do begin
    Items.Assign(SeznamHotelov);
    ItemIndex := 0;
    cbHoteli.Height := StVrstic(cbHoteli.Items.Count) * 20;
    if cbHoteli.Height < 20 then
      pnlHoteli.Height := 32
    else
      pnlHoteli.Height := cbHoteli.Height + 12;
  end;
  PostaviVisino;

//  for I := 0 to cbHoteli.Items.Count-1 do begin
//    cbHoteli.Checked[I] := true;
//  end;

  cbHoteliClickCheck(Self);
end;

procedure TfrmPonudbe.cbHoteliClickCheck(Sender: TObject);
var
  I : integer;
begin
  KreirajSeznamSkupin;

  cbSkupine.Height := 600;
  with cbSkupine do begin
    Items.Assign(SeznamSkupin);
    ItemIndex := 0;
    cbSkupine.Height := StVrstic(cbSkupine.Items.Count) * 20;
    if cbSkupine.Height < 20 then
      pnlSkupine.Height := 32
    else
      pnlSkupine.Height := cbSkupine.Height + 12;
  end;
  PostaviVisino;

  for I := 0 to cbSkupine.Items.Count-1 do begin
    if SifraSkupineIzPozicije(I) in [20,21] then
      cbSkupine.Checked[I] := true;
  end;
end;

procedure TfrmPonudbe.PrikaziPonudbe;
var
  D : TDateTime;
  I : integer;
begin
  TestGost := false;

  IzbranaDestinac := 0;
  if RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm<>0) then
    IzbranaDestinac := Destinacija_prm;

  pnlDestinac.Visible := RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm=0);
  if pnlDestinac.Visible then begin
    KreirajSeznamDestinac;
    cbDestinac.Height := 600;
    with cbDestinac do begin
      Items.Assign(SeznamDestinac);
      ItemIndex := 0;
      cbDestinac.Height := StVrstic(cbDestinac.Items.Count-1) * 20;
      if cbDestinac.Height < 20 then
        pnlDestinac.Height := 32
      else
        pnlDestinac.Height := cbDestinac.Height + 12;
    end;
  end;
  cbDestinacClickCheck(Self);


  cbPostrezba.Checked[1] := true;
{  for I := 0 to cbPostrezba.Items.Count-1 do
    cbPostrezba.Checked[I] := true; }


  edDatumOd.Date := Date;
  edDatumDo.Date := Date+1;
  edDatumOdExit(Self);

  edOseb.Text := '2';
  btnPocistiClick(Self);

  ActiveControl := edDatumOd;

  tblPonudbe.Active:=false;

//  ShowModal;
  Show;

end;

procedure TfrmPonudbe.PostaviPregled;
var
  Stavek : string;
  MejniCenik : integer;
begin
  Destinac_str := NizDestinacij;
  Hoteli_str := NizHotelov;
  Skupine_str := NizSkupin;
  Postrezba_str := NizPostrezba;
  VrstaCenika_str := NizVrstaCenika;

  if (Destinac_str<>'') AND (Hoteli_str<>'') AND (Skupine_str<>'') then begin

    sqlponudbe.active:=false;
    sqlPonudbe.Close;
    Stavek := sqlPon_osn.SQL.Text;
    Stavek := Replace(Stavek,'999000',IntToStr(MAX_POG_CENIK),false);
    Stavek := Replace(Stavek,':DESTINACIJA_ID_replace',Destinac_str,false);
    Stavek := Replace(Stavek,':HOTEL_ID_replace',Hoteli_str,false);
    Stavek := Replace(Stavek,':SKUPINA_ID_replace',Skupine_str,false);
    Stavek := Replace(Stavek,':POSTREZBA_replace',Postrezba_str,false);
    Stavek := Replace(Stavek,':VRSTA_CENIKA_replace',VrstaCenika_str,false);

    sqlPonudbe.SQL.Text := Stavek;

    if cbPog.Checked then
      MejniCenik := 0
    else
      MejniCenik := MAX_POG_CENIK;

    sqlPonudbe.ParamByName('DatumOd').AsDateTime := edDatumOd.Date;
    sqlPonudbe.ParamByName('DatumDo').AsDateTime := edDatumDo.Date-1;
    sqlPonudbe.ParamByName('StNocitev').AsInteger := Trunc(edDatumDo.Date - edDatumOd.Date);
    sqlPonudbe.ParamByName('WEB').AsInteger := -1;
    sqlPonudbe.ParamByName('POGODBA_ID_REPLACE').AsString := '-1';
    sqlPonudbe.ParamByName('MEJNI_CENIK_ID').AsInteger := MejniCenik;
    sqlPonudbe.ParamByName('TIP_PROSTOR_ID_REPLACE').AsString := '-1';
    sqlPonudbe.ParamByName('MAX_POG_CENIK').AsInteger := MAX_POG_CENIK;

    sqlPonudbe.Open;

    if tblPonudbe<>nil then begin
      tblPonudbe.Close;
      tblPonudbe.Free;
      tblPonudbe:=nil;
    end;

    tblPonudbe := KopirajPodatke;
    dsPonudbe.DataSet := tblPonudbe;
    sqlPonudbe.Close;
  end;
end;

procedure TfrmPonudbe.cbDestinacChange(Sender: TObject);
begin
  IzbranaDestinac := SifraDestinacIzPozicije(cbDestinac.ItemIndex);
end;

procedure TfrmPonudbe.grdPonudbeEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPonudbe.edDatumOdExit(Sender: TObject);
begin
  if edDatumDo.Date <= edDatumOd.Date then
    edDatumDo.Date := edDatumOd.Date + 1;

  StDni := Trunc(edDatumDo.date) - Trunc(edDatumOd.date);
  edDni.Text := IntToStr(StDni);
end;

procedure TfrmPonudbe.edDniChange(Sender: TObject);
var
  C : integer;
begin
  try
    Val(edDni.Text,StDni,C);
    if C=0 then
      edDatumDo.date := edDatumOd.date + StDni;
  except
  end;
end;

procedure TfrmPonudbe.edOsebChange(Sender: TObject);
var
  C : integer;
begin
  try
    Val(edOseb.Text,StOseb,C);
  except
  end;
end;


procedure TfrmPonudbe.grdSubGostCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if SAVA_Tocka_prm then
    if Trim(sqlSubGostCRM.AsString) <> '' then begin
      AFont.Color := clGreen;
    end;
end;

procedure TfrmPonudbe.grdSubGostExit(Sender: TObject);
begin
  if ActiveControl <> edNaslov then begin
    grdSubGost.Visible := false;
    ActiveControl := edGost;
  end;
end;

procedure TfrmPonudbe.grdSubGostKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  jezik,valuta : Integer;
begin
  if Key = VK_Return then begin
    SifraGosta := sqlSubGostGOST_ID.Value;
    edGost_id.Text := FloatToStr(SifraGosta);
    edGost.Text := sqlSubGostNAZIV.AsString;
    edNaslov.Text := sqlSubGostNAS_ULICA.AsString;
    edPosta_id.Text := sqlSubGostNAS_POSTA.AsString;
    edPosta.Text := sqlSubGostNAS_KRAJ.AsString;
    edTel.Text := sqlSubGostTEL.AsString;
    edFax.Text := sqlSubGostFAX.AsString;
    edMail.Text := sqlSubGostEMAIL.AsString;
    if sqlSubGostSPOL.AsString='Z' then
      edSpol.ItemIndex := 1
    else
      edSpol.ItemIndex := 0;
    edDrz_id.Text := sqlSubGostDRZAVA_ID.AsString;
    edDrzava.Text := NazivDrzave(sqlSubGostDRZAVA_ID.AsInteger,jezik,valuta);
    ActiveControl := edGost;
    PrikaziCRM_HOTEL;
  end;
end;

procedure TfrmPonudbe.edGostChange(Sender: TObject);

  procedure KontrolaObstojaGosta(Tekst : string);
  var
    Len : integer;
  begin
    Len := Length(Tekst);

    if (Len>4) then begin

      sqlSubGost.Close;
      sqlSubGost.paramByName('Naz').AsString:=Tekst + '%';
      sqlSubGost.Open;
      sqlSubGostCRM.Visible := SAVA_Tocka_prm;

      if not sqlSubGost.EOF then
        grdSubGost.Visible := true
      else
        grdSubGost.Visible := false;

    end
    else
      grdSubGost.Visible := false;
  end;

begin
  if TestGost then begin
    SifraGosta := 0;
    edGost_id.Text := FloatToStr(SifraGosta);
    KontrolaObstojaGosta(edGost.Text);
  end;
end;

procedure TfrmPonudbe.edGostEnter(Sender: TObject);
begin
  TestGost := true;
end;

procedure TfrmPonudbe.edGostExit(Sender: TObject);
begin
  TestGost := false;
  if ActiveControl <> grdSubGost then
    grdSubGost.Visible := false;

  edGost.Text := Trim(edGost.Text);

end;

procedure TfrmPonudbe.IzbiraGostaIzSeznama;
var
  dmSQL1:TdmSql;
  Gost, Pop_proc : double;
  jezik,valuta : Integer;
  Naziv,naslov,kraj,rojen,opomba:string;
  drz_id, Pop_id:integer;
  spo:string;
begin
  if ListaVsehGostov(Gost,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then begin

    try
      dmSQL1:=TdmSql.Create(self);
      dmsql1.query('SELECT NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, TEL, FAX, EMAIL, DRZAVA_ID, SPOL, POPUST_ID, ODSTOTEK '+
                     'FROM GOST WHERE GOST_ID='+FloatToStr(Gost),'dbRecepc');
      if not dmsql1.Prazno then begin

        edGost.Text := dmsql1.sql.fieldbyname('NAZIV').AsString;
        edNaslov.Text := dmsql1.sql.fieldbyname('NAS_ULICA').AsString;
        edPosta_id.Text := dmsql1.sql.fieldbyname('NAS_POSTA').AsString;
        edPosta.Text := dmsql1.sql.fieldbyname('NAS_KRAJ').AsString;
        edTel.Text := dmsql1.sql.fieldbyname('TEL').AsString;
        edFax.Text := dmsql1.sql.fieldbyname('FAX').AsString;
        edMail.Text := dmsql1.sql.fieldbyname('EMAIL').AsString;
        if dmsql1.sql.fieldbyname('SPOL').AsString='Z' then
          edSpol.ItemIndex := 1
        else
          edSpol.ItemIndex := 0;
        edDrz_id.Text := dmsql1.sql.fieldbyname('DRZAVA_ID').AsString;
        edDrzava.Text := NazivDrzave(dmsql1.sql.fieldbyname('DRZAVA_ID').AsInteger,jezik,valuta);

        SifraGosta := Gost;
        edGost_id.Text := FloatToStr(SifraGosta);

        if ActiveControl = edGost then
          ActiveControl := edNaslov;

        PrikaziCRM_HOTEL;
      end;

    finally
      dmSQL1.Free;
      dmSQL1:=Nil;
    end;

  end;
end;

procedure TfrmPonudbe.edGostKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      grdSubGost.Visible := false;
      ActiveControl := edGost;
      IzbiraGostaIzSeznama;
      Key := 0;
    end
  else if Key = VK_F4 then
    begin
      grdSubGost.Visible := false;
      btnPodatGostaClick(Self);
      Key := 0;
    end
  else if Key = VK_F5 then
    begin
      grdSubGost.Visible := false;
      btnVsebinaGostaClick(Self);
      Key := 0;
    end

  else if (Key = VK_Down) AND (grdSubGost.Visible) then
    begin
      ActiveControl := grdSubGost;
    end;
end;

procedure TfrmPonudbe.FormCreate(Sender: TObject);
begin
//  OnKeyPress := dlgOsnova.FormKeyPress;
  sqlSubGost.SQL.Text := KonvertSQL.Prevedi_SQL(StavekSqlSubGost);
end;

procedure TfrmPonudbe.btnPodatGostaClick(Sender: TObject);
var
  jezik,valuta : Integer;
begin
  if SifraGosta <> 0 then begin
    dmGosti.aktivengost:=SifraGosta;
    dmGosti.tblgosti.Close;
    dmGosti.tblgosti.Open;
    dlgGosti.IzPrijave := false;
    if dlgGosti.spreminjanje then begin

      edGost.Text := dmGosti.tblGostiNAZIV.AsString;
      edNaslov.Text := dmGosti.tblGostiNAS_ULICA.AsString;
      edPosta_id.Text := dmGosti.tblGostiNAS_POSTA.AsString;
      edPosta.Text := dmGosti.tblGostiNAS_KRAJ.AsString;
      edTel.Text := dmGosti.tblGostiTEL.AsString;
      edFax.Text := dmGosti.tblGostiFAX.AsString;
      edMail.Text := dmGosti.tblGostiEMAIL.AsString;
      if dmGosti.tblGostiSPOL.AsString='Z' then
        edSpol.ItemIndex := 1
      else
        edSpol.ItemIndex := 0;
      edDrz_id.Text := dmGosti.tblGostiDRZAVA_ID.AsString;
      edDrzava.Text := NazivDrzave(dmGosti.tblGostiDRZAVA_ID.AsInteger,jezik,valuta);

      SifraGosta := dmGosti.tblGostiGOST_ID.Value;
      edGost_id.Text := FloatToStr(SifraGosta);

      if ActiveControl = edGost then
        ActiveControl := edNaslov;

      PrikaziCRM_HOTEL;
    end;
  end
  else if not HIT_GOST_prm then begin
    { novi gost}
    dlgGosti.PriimekInImeGosta:=Trim(edGost.Text);
{            DrzavaId := tblGlaveRezervacijDRZAVA_ID.AsInteger;
            DatRojen:=0;
            IzbranaRez := 0;
            IzbraniNazivGosta := tblGlaveRezervacijNAZIV_OSEBA.AsString;}

    dlgGosti.IzPrijave := false;
    if dlgGosti.dodajanje then begin

      edGost.Text := dmGosti.tblGostiNAZIV.AsString;
      edNaslov.Text := dmGosti.tblGostiNAS_ULICA.AsString;
      edPosta_id.Text := dmGosti.tblGostiNAS_POSTA.AsString;
      edPosta.Text := dmGosti.tblGostiNAS_KRAJ.AsString;
      edTel.Text := dmGosti.tblGostiTEL.AsString;
      edFax.Text := dmGosti.tblGostiFAX.AsString;
      edMail.Text := dmGosti.tblGostiEMAIL.AsString;
      if dmGosti.tblGostiSPOL.AsString='Z' then
        edSpol.ItemIndex := 1
      else
        edSpol.ItemIndex := 0;
      edDrz_id.Text := dmGosti.tblGostiDRZAVA_ID.AsString;
      edDrzava.Text := NazivDrzave(dmGosti.tblGostiDRZAVA_ID.AsInteger,jezik,valuta);

      SifraGosta := dmGosti.tblGostiGOST_ID.Value;
      edGost_id.Text := FloatToStr(SifraGosta);

      PrikaziCRM_HOTEL;
    end;
  end;
end;

procedure TfrmPonudbe.btnVsebinaGostaClick(Sender: TObject);
begin
  if SifraGosta <> 0 then
    dmGostiIzbira.PrikazVsebineGosta(SifraGosta);
end;

procedure TfrmPonudbe.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmPonudbe.edPosta_idKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra,naziv:string;
begin
  if Key = VK_F2 then begin
    if ListaPost(sifra,naziv) then begin
      edPosta_id.Text := sifra;
      edPosta.Text := naziv;
    end;
    Key := 0;
  end;
end;

procedure TfrmPonudbe.edPosta_idExit(Sender: TObject);
var p : string;
begin
  p := NazivPoste(edPosta_id.text);
  if p <> '' then
    edPosta.Text := P;
end;

procedure TfrmPonudbe.edDrz_idKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  if Key = VK_F2 then begin
    if ListaDrzav(sifra,naziv) then begin
      edDrz_id.Text:=IntToStr(sifra);
      edDrzava.Text:=naziv;
    end;
    Key := 0;
  end;
end;

procedure TfrmPonudbe.edDrz_idExit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;
begin
  if (ModalResult<>mrCancel) AND (ActiveControl<>BitBtn1) then begin
    val(edDrz_id.text,st,err);
    if (err=0) then begin
      edDrzava.text:=NazivDrzave(st,jezik,valuta);
      if(edDrzava.text='')then begin
        if Prevedi_prm then
          Tekst := 'Država ne postoji!'
        else
          Tekst := 'Vnešena številka države ne obstaja!';
        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        ActiveControl:=edDrz_id;
        edDrz_id.SelectAll;
      end;
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=edDrz_id;
      edDrz_id.SelectAll;
    end;
  end;
end;

procedure TfrmPonudbe.btnSeznamRezClick(Sender: TObject);
begin
  Rezervacije.SeznamRezervacij(TekociObrat);
end;

procedure TfrmPonudbe.btnRezervirajClick(Sender: TObject);
var
  R_id : LongInt;
  KolikoR,KolikoP : LongInt;
  TG,TP,PK : integer;
  ZacObr, Cena_str : string;

  function DatumOpcije_str : string;
  begin
    if DefStatusRez_prm='P' then
      Result := 'NULL'
    else
      Result := FormatSQLDate(Date+DefOpcija_prm);
  end;

  function Partner_id_str : string;
  begin
    if tblPonudbe.fieldByName('PARTNER_ID').AsInteger <> 0 then
      Result := IntToStr(tblPonudbe.fieldByName('PARTNER_ID').AsInteger)
    else
      Result := 'NULL';
  end;

  function Pogodba_id_str : string;
  begin
    if tblPonudbe.fieldByName('PARTNER_ID').AsInteger <> 0 then
      Result := IntToStr(tblPonudbe.fieldByName('POGODBA_ID').AsInteger)
    else
      Result := 'NULL';
  end;

  function Gost_id_str : string;
  begin
    if SifraGosta <> 0 then
      Result := FloatToStr(SifraGosta)
    else
      Result := 'NULL';
  end;

  function Spol_str : string;
  begin
    if edSpol.ItemIndex = 1 then
      Result := 'Z'
    else
      Result := 'M';
  end;

  procedure DolociKoliko(Stat : string; Koliko:LongInt; var Kol_R,Kol_P:LongInt);
  begin
    if (Stat='P') OR (Stat='R') OR (Stat='A') then begin
      Kol_R := 0;
      Kol_P := Koliko;
    end
    else begin
      Kol_R := Koliko;
      Kol_P := 0;
    end;
  end;

begin
  R_id := dmAIRezervacije.NovaSifra('REZERVACIJA_ID');

  if tblPonudbe.fieldByName('TIP_GOST_ID').AsInteger <> 0 then
    TG := tblPonudbe.fieldByName('TIP_GOST_ID').AsInteger
  else
    TG := 1;

  if tblPonudbe.fieldByName('TIP_PROGRAM_ID').AsInteger <> 0 then
    TP := tblPonudbe.fieldByName('TIP_PROGRAM_ID').AsInteger
  else
    TP := 1;

  if tblPonudbe.fieldByName('TIP_PK_ID').AsInteger <> 0 then
    PK := tblPonudbe.fieldByName('TIP_PK_ID').AsInteger
  else
    PK := 1;

  if tblPonudbe.fieldByName('SERVICE').AsString = 'BB' then
    ZacObr := 'N'
  else if tblPonudbe.fieldByName('SERVICE').AsString = 'FB' then
    ZacObr := 'K'
  else
    ZacObr := 'V';

  dmSQL.Exec('INSERT INTO REZERVACIJA ( REZERVACIJA_ID, OBRAT_ID, STATUS, DAT_REZERVACIJA, DAT_OPCIJA, '+
                                       'PARTNER_ID, POGODBA_ID, '+
                                       'NAZIV_OSEBA, NAS_ULICA, POSTA_ID, NAS_POSTA, SPOL, '+
                                       'OSEBA_ID, TEL, FAX, EMAIL, DRZAVA_ID, NOSILEC_ID ) '+
             'VALUES ('+IntToStr(R_id)+','+
                        IntToStr(tblPonudbe.fieldByName('OBRAT_ID').AsInteger)+','+
                        ''''+DefStatusRez_prm+''''+','+
                        FormatSQLDate(Date)+','+
                        DatumOpcije_str+','+
                        Partner_id_str+','+
                        Pogodba_id_str+','+
                        ''''+edGost.Text+''''+','+
                        ''''+edNaslov.Text+''''+','+
                        ''''+edPosta_id.Text+''''+','+
                        ''''+edPosta.Text+''''+','+
                        ''''+Spol_str+''''+','+
                        IntToStr(AppGlob.Uporabnik)+','+
                        ''''+edTel.Text+''''+','+
                        ''''+edFax.Text+''''+','+
                        ''''+edMail.Text+''''+','+
                        edDrz_id.Text+','+
                        IntToStr(AppGlob.Uporabnik)+')', 'DBRECEPC');



  dmSQL.Exec('INSERT INTO REZERV_DOLOCILA ( REZERVACIJA_ID, DOLOCILO_ID, OBRAT_ID, '+
                                           'DATUM_ZAC, DATUM_KON, '+
                                           'NAZIV_OSEBA, GOST_ID, ALI_ZASEDA_LEZ, TIP_PROSTORA, '+
                                           'KOLIKO_SOB, KOLIKO_OSEB, '+
                                           'KOLIKO_OTROK, KOLIKO_OTROK_1, KOLIKO_OTROK_2, KORISTI_OSEB, '+
                                           'TIP_OBROK_P, TIP_OBROK_O, '+
                                           'TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, '+
                                           'OSEBA_ID, SPOL, DRZAVA_ID, '+
                                           'OBROKI, DIETA, FLAMBE, '+
                                           'PARTNER_ID, POGODBA_ID) '+
             'VALUES ('+IntToStr(R_id)+','+
                        IntToStr(1)+','+
                        IntToStr(tblPonudbe.fieldByName('OBRAT_ID').AsInteger)+','+
                        FormatSQLDate(edDatumOd.Date)+','+
                        FormatSQLDate(edDatumDo.Date)+','+
                        ''''+edGost.Text+''''+','+
                        Gost_id_str+','+
                        ''''+'N'+''''+','+
                        IntToStr(tblPonudbe.fieldByName('TIP_PROSTOR_ID').AsInteger)+','+
                        IntToStr(1)+','+
                        edOseb.Text+','+
                        IntToStr(0)+','+
                        IntToStr(0)+','+
                        IntToStr(0)+','+
                        IntToStr(0)+','+
                        ''''+ZacObr+''''+','+
                        ''''+'Z'+''''+','+
                        IntToStr(TG)+','+
                        IntToStr(TP)+','+
                        IntToStr(PK)+','+
                        IntToStr(AppGlob.Uporabnik)+','+
                        ''''+Spol_str+''''+','+
                        edDrz_id.Text+','+
                        ''''+tblPonudbe.fieldByName('OBROKI').AsString+''''+','+
                        ''''+'0'+''''+','+
                        ''''+'0'+''''+','+
                        Partner_id_str+','+
                        Pogodba_id_str+')', 'DBRECEPC');


  str(tblPonudbe.fieldByName('CENA_IZ_CENIKA').AsFloat:13:2,Cena_str);

  dmSQL.Exec('INSERT INTO REZERV_STORITVE (REZERVACIJA_ID, DOLOCILO_ID, OBRAT_ID, '+
                                          'VRSTA_STORITVE, STORITEV_ID, POGODBA_ID, '+
                                          'VALUTA_ID, CENA, CENIK_AI, '+
                                          'OBLIKA_STORITVE, KOLICINA, PLACNIK, AG_POPUST_ODS) '+
             'VALUES ('+IntToStr(R_id)+','+
                        IntToStr(1)+','+
                        IntToStr(tblPonudbe.fieldByName('OBRAT_ID').AsInteger)+','+
                        IntToStr(3)+','+
                        IntToStr(tblPonudbe.fieldByName('STORITEV_ID').AsInteger)+','+
                        IntToStr(tblPonudbe.fieldByName('POGODBA_ID').AsInteger)+','+
                        IntToStr(978)+','+
                        Cena_str+','+
                        IntToStr(tblPonudbe.fieldByName('CENIK_AI').AsInteger)+','+
                        IntToStr(0)+','+
                        IntToStr(1)+','+
                        IntToStr(0)+','+
                        IntToStr(0)+')', 'DBRECEPC');

  DolociKoliko(DefStatusRez_prm, 1, KolikoR,KolikoP);

  Invert_Zasedi(tblPonudbe.fieldByName('OBRAT_ID').AsInteger,
                0,
                tblPonudbe.fieldByName('TIP_PROSTOR_ID').AsInteger,
                0, { stevilka sobe ni podana }
                edDatumOd.Date,
                edDatumDo.Date,
                1, { operacija zasedanja }
                KolikoR,KolikoP,
                $FF);



  Rezervacije.VsebinaRezervacije(R_id);
end;

procedure TfrmPonudbe.PrikaziCRM_HOTEL;
var Nivo : string;
    Stanje : double;
begin
  Panel9.Visible := false;
  if SAVA_Tocka_prm AND (SifraGosta<>0) AND JeCRM_Gost(SifraGosta, Nivo, Stanje) then begin
    Panel9.Visible := true;
    lbl_R_vr.Caption := Nivo;
    lbl_K_vr.Caption := FormatFloat('##,###,##0.00', Stanje);

    if AutoCRM_opombe_prm then
      SpeedButton5Click(Self);
  end

  else if (Recepcija_prm='HIT') AND (SifraGosta <> 0) AND ObstajaCRM_HOTEL(1, SifraGosta) then
    ListaCRM_HOTEL(1, SifraGosta);
end;

procedure TfrmPonudbe.SpeedButton5Click(Sender: TObject);
var Nivo : string;
    Stanje : double;
begin
  if SAVA_Tocka_prm AND (SifraGosta<>0) AND JeCRM_Gost(SifraGosta, Nivo, Stanje) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(SifraGosta, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TfrmPonudbe.btnPocistiClick(Sender: TObject);
begin
  SifraGosta := 0;
  edGost.Text := '';
  edNaslov.Text := '';
  edPosta_id.Text := '';
  edPosta.Text := '';
  edDrz_id.Text := '';
  edDrzava.Text := '';
  edTel.Text := '';
  edMail.Text := '';
  edFax.Text := '';
  edSpol.ItemIndex := 0;
  edGost_id.Text := '';
end;

procedure TfrmPonudbe.sqlPonudbeCalcFields(DataSet: TDataSet);
begin
  sqlPonudbeVrednost.AsFloat := sqlPonudbeCENA.AsFloat * StDni * StOseb;
end;

procedure TfrmPonudbe.tblPonudbeCalcFields(DataSet: TDataSet);
begin
  tblPonudbe.fieldByName('Vrednost').AsFloat := tblPonudbe.fieldByName('CENA').AsFloat * StDni * StOseb;
end;


procedure TfrmPonudbe.btnPonudbaClick(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPonudbe.grdPonudbeTitleButtonClick(Sender: TObject;
  AFieldName: String);
begin
  if AFieldName = 'Vrednost' then Exit;

  if tblponudbe.IndexFieldNames<>AFieldName then
     tblponudbe.IndexFieldNames:=AFieldName;
end;

procedure TfrmPonudbe.grdPonudbeCalcTitleAttributes(Sender: TObject;
  AFieldName: String; AFont: TFont; ABrush: TBrush;
  var ATitleAlignment: TAlignment);
begin
  try
    if tblponudbe.IndexFieldNames = AFieldName then
      ABrush.Color := clHighlightText;
  except
  end;
end;

procedure TfrmPonudbe.SpeedButton2Click(Sender: TObject);
var
  I : integer;
begin
  for I := 0 to cbDestinac.Items.Count-1 do begin
    cbDestinac.Checked[I] := true;
  end;
  cbDestinacClickCheck(Self);
end;

procedure TfrmPonudbe.SpeedButton1Click(Sender: TObject);
var
  I : integer;
begin
  for I := 0 to cbDestinac.Items.Count-1 do begin
    cbDestinac.Checked[I] := false;
  end;
  cbDestinacClickCheck(Self);
end;

procedure TfrmPonudbe.SpeedButton3Click(Sender: TObject);
var
  I : integer;
begin
  for I := 0 to cbHoteli.Items.Count-1 do begin
    cbHoteli.Checked[I] := true;
  end;
  cbHoteliClickCheck(Self);
end;

procedure TfrmPonudbe.SpeedButton4Click(Sender: TObject);
var
  I : integer;
begin
  for I := 0 to cbHoteli.Items.Count-1 do begin
    cbHoteli.Checked[I] := false;
  end;
  cbHoteliClickCheck(Self);
end;

procedure TfrmPonudbe.SpeedButton6Click(Sender: TObject);
var
  I : integer;
begin
  for I := 0 to cbSkupine.Items.Count-1 do begin
    cbSkupine.Checked[I] := true;
  end;
end;

procedure TfrmPonudbe.SpeedButton7Click(Sender: TObject);
var
  I : integer;
begin
  for I := 0 to cbSkupine.Items.Count-1 do begin
    cbSkupine.Checked[I] := false;
  end;
end;

procedure TfrmPonudbe.grdPonudbeCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
var  I : integer;
begin
  if not Highlight then begin
    try
    I := tblponudbe.RecNo;
    except
    end;
//    if odd( tblponudbe.RecNo ) then
      ABrush.Color := clInfoBk;
  end;
end;

end.
