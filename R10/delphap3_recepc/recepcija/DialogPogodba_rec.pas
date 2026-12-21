unit DialogPogodba_rec;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, ComCtrls, StdCtrls, Mask, DBCtrls, Grids, DBGrids, Buttons, 
  DB, Menus, wwdblook, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdlgPogodba = class(TForm)
    StatusBar1: TStatusBar;
    Panel3: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Panel2: TPanel;
    btnBrisanje: TSpeedButton;
    btnSpreminjanje: TSpeedButton;
    btnIzbira: TSpeedButton;
    btnCene: TSpeedButton;
    grdCenik: TDBGrid;
    TabSheet2: TTabSheet;
    Panel1: TPanel;
    btnNovaR: TSpeedButton;
    btnSpreminjanjeR: TSpeedButton;
    btnBrisanjeR: TSpeedButton;
    fldSearch: TEdit;
    btnPrenos: TSpeedButton;
    btnCarovnik: TBitBtn;
    btnSestava: TSpeedButton;
    btnKopiranjeBivanja: TSpeedButton;
    Panel6: TPanel;
    pnlPopProv: TPanel;
    Panel5: TPanel;
    btnDodajanjePopust: TSpeedButton;
    btnSpreminjanjePopust: TSpeedButton;
    btnBrisanjePopust: TSpeedButton;
    Label25: TLabel;
    grdPopust: TDBGrid;
    Panel7: TPanel;
    Label1: TLabel;
    edPogodba: TDBEdit;
    Label2: TLabel;
    edPartner: TDBEdit;
    edNazivPartnerja: TEdit;
    btnPartner: TSpeedButton;
    Label3: TLabel;
    edNarocnik: TDBEdit;
    edNazivNarocnika: TEdit;
    btnNarocnik: TSpeedButton;
    Label4: TLabel;
    edDatum: TDBEdit;
    Label5: TLabel;
    DBEdit1: TDBEdit;
    Label6: TLabel;
    DBEdit2: TDBEdit;
    Label10: TLabel;
    edKontOseba: TDBEdit;
    Label7: TLabel;
    Label11: TLabel;
    edProdajnik: TDBEdit;
    edNazivProdajnik: TEdit;
    btnProdajnik: TSpeedButton;
    Label8: TLabel;
    Label9: TLabel;
    edProvizija: TDBEdit;
    btnTiskaj_C: TBitBtn;
    BitBtn1: TBitBtn;
    Memo1: TMemo;
    cbObracTT: TComboBox;
    cbProvBN: TComboBox;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    DBEdit3: TDBEdit;
    Panel4: TPanel;
    Panel8: TPanel;
    Label28: TLabel;
    SumSob: TLabel;
    Label29: TLabel;
    SumOseb: TLabel;
    Label30: TLabel;
    SumDol: TLabel;
    Label15: TLabel;
    SumRez: TLabel;
    btnSpreminjanjeDolocila: TSpeedButton;
    btnStorno: TBitBtn;
    btnWord: TBitBtn;
    popWord: TPopupMenu;
    miObvestilo: TMenuItem;
    Obvestilorezervacija1: TMenuItem;
    Obvestilodoloilo1: TMenuItem;
    Ponudba1: TMenuItem;
    miOpozorilo: TMenuItem;
    Potrdilo1: TMenuItem;
    N1: TMenuItem;
    Polonica1: TMenuItem;
    btnTiskaj: TBitBtn;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    Panel9: TPanel;
    Panel10: TPanel;
    Label16: TLabel;
    cbVrstaC: TwwDBLookupCombo;
    DBGrid2: TDBGrid;
    btnMail: TBitBtn;
    Obvestilovsadoloila1: TMenuItem;
    cbWEB: TDBCheckBox;
    Panel11: TPanel;
    Label17: TLabel;
    edTG: TDBEdit;
    edNazivTG: TEdit;
    btnTG: TSpeedButton;
    Label18: TLabel;
    edTP: TDBEdit;
    edNazivTP: TEdit;
    btnTP: TSpeedButton;
    Label19: TLabel;
    edPK: TDBEdit;
    edNazivPK: TEdit;
    btnPK: TSpeedButton;
    Panel12: TPanel;
    pnlPlacila: TPanel;
    Panel13: TPanel;
    btnDodajanjePlacila: TSpeedButton;
    btnSpreminjanjePlacila: TSpeedButton;
    btnBrisanjePlacila: TSpeedButton;
    Label20: TLabel;
    grdPlacila: TDBGrid;
    Panel14: TPanel;
    cbVsi: TCheckBox;
    cbStorno: TCheckBox;
    Label21: TLabel;
    edDatumOd: TMaskEdit;
    Label22: TLabel;
    edDatumDo: TMaskEdit;
    pnlPavsal: TPanel;
    Label23: TLabel;
    Label24: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    cbNacObr: TComboBox;
    cbInretval: TComboBox;
    DBEdit4: TDBEdit;
    Label31: TLabel;
    cbDestinacije: TwwDBLookupCombo;
    sqlDestinacije: TFDQuery;
    sqlDestinacijeDESTINACIJA_ID: TFloatField;
    sqlDestinacijeNAZIV: TStringField;
    BitBtn2: TBitBtn;
    btnKopiranje: TSpeedButton;
    cbPrijavnina: TComboBox;
    cbcPrijavnina: TCheckBox;
    DBEdit5: TDBEdit;
    cbMaxDat: TCheckBox;
    Label32: TLabel;
    Label33: TLabel;
    edDN: TDBEdit;
    edNazivDN: TEdit;
    btnDN: TSpeedButton;
    btnOpomba: TSpeedButton;
    pnlDokum: TPanel;
    Label38: TLabel;
    btn_W1: TSpeedButton;
    btnBrowse1: TSpeedButton;
    btnBrowse2: TSpeedButton;
    btnBrowse3: TSpeedButton;
    btn_W2: TSpeedButton;
    btn_W3: TSpeedButton;
    btnMail1: TSpeedButton;
    btnMail2: TSpeedButton;
    btnMail3: TSpeedButton;
    btnBrowse4: TSpeedButton;
    btn_W4: TSpeedButton;
    btnMail4: TSpeedButton;
    btnBrowse5: TSpeedButton;
    btn_W5: TSpeedButton;
    btnMail5: TSpeedButton;
    btnBrowse6: TSpeedButton;
    btn_W6: TSpeedButton;
    btnMail6: TSpeedButton;
    edDok_1: TDBEdit;
    edDok_2: TDBEdit;
    edDok_3: TDBEdit;
    edDok_4: TDBEdit;
    edDok_5: TDBEdit;
    edDok_6: TDBEdit;
    btnRazbij: TBitBtn;
    sqlCenik: TFDQuery;
    sqlCenikVRSTA_STORITVE: TFloatField;
    sqlCenikNAZIV_VRSTE: TStringField;
    sqlCenikSTORITEV_ID: TFloatField;
    sqlCenikNAZIV_STORITVE: TStringField;
    sqlCenikOBRAT_ID: TFloatField;
    sqlCenikNAZIV_OBRATA: TStringField;
    sqlCenikDAT_VELJ_OD: TDateTimeField;
    sqlCenikDAT_VELJ_DO: TDateTimeField;
    sqlCenikCENA: TFloatField;
    sqlCenikCENA2: TFloatField;
    sqlCenikOZNAKA: TStringField;
    dsCenik: TDataSource;
    procedure edPogodbaExit(Sender: TObject);
    procedure btnIzbiraClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure btnCeneClick(Sender: TObject);
    procedure grdCenikDblClick(Sender: TObject);
    procedure grdCenikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPrenosClick(Sender: TObject);
    procedure btnCarovnikClick(Sender: TObject);
    procedure btnSestavaClick(Sender: TObject);
    procedure btnKopiranjeBivanjaClick(Sender: TObject);
    procedure btnTiskaj_CClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure DBGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure btnNovaRClick(Sender: TObject);
    procedure btnSpreminjanjeRClick(Sender: TObject);
    procedure btnBrisanjeRClick(Sender: TObject);
    procedure DBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure edPartnerExit(Sender: TObject);
    procedure edNarocnikExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnPartnerClick(Sender: TObject);
    procedure edPartnerKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnNarocnikClick(Sender: TObject);
    procedure edNarocnikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnDodajanjePopustClick(Sender: TObject);
    procedure btnSpreminjanjePopustClick(Sender: TObject);
    procedure btnBrisanjePopustClick(Sender: TObject);
    procedure grdPopustDblClick(Sender: TObject);
    procedure grdPopustKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pnlPopProvEnter(Sender: TObject);
    procedure PageControl1Enter(Sender: TObject);
    procedure edProdajnikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnProdajnikClick(Sender: TObject);
    procedure edProdajnikExit(Sender: TObject);
    procedure edPartnerEnter(Sender: TObject);
    procedure Memo1Change(Sender: TObject);
    procedure cbObracTTChange(Sender: TObject);
    procedure cbProvBNChange(Sender: TObject);
    procedure btnSpreminjanjeDolocilaClick(Sender: TObject);
    procedure btnStornoClick(Sender: TObject);
    procedure btnWordClick(Sender: TObject);
    procedure miObvestiloClick(Sender: TObject);
    procedure Obvestilorezervacija1Click(Sender: TObject);
    procedure Obvestilodoloilo1Click(Sender: TObject);
    procedure Ponudba1Click(Sender: TObject);
    procedure miOpozoriloClick(Sender: TObject);
    procedure Potrdilo1Click(Sender: TObject);
    procedure Polonica1Click(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure cbVrstaCChange(Sender: TObject);
    procedure edTGExit(Sender: TObject);
    procedure edTGKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnTGClick(Sender: TObject);
    procedure edTPExit(Sender: TObject);
    procedure edTPKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnTPClick(Sender: TObject);
    procedure edPKExit(Sender: TObject);
    procedure edPKKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPKClick(Sender: TObject);
    procedure btnMailClick(Sender: TObject);
    procedure Obvestilovsadoloila1Click(Sender: TObject);
    procedure btnDodajanjePlacilaClick(Sender: TObject);
    procedure btnSpreminjanjePlacilaClick(Sender: TObject);
    procedure btnBrisanjePlacilaClick(Sender: TObject);
    procedure grdPlacilaDblClick(Sender: TObject);
    procedure grdPlacilaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbVsiClick(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure cbStornoClick(Sender: TObject);
    procedure DBGrid2Enter(Sender: TObject);
    procedure cbNacObrChange(Sender: TObject);
    procedure cbInretvalChange(Sender: TObject);
    procedure cbDestinacijeChange(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure btnKopiranjeClick(Sender: TObject);
    procedure cbPrijavninaChange(Sender: TObject);
    procedure cbcPrijavninaClick(Sender: TObject);
    procedure cbMaxDatClick(Sender: TObject);
    procedure edDNExit(Sender: TObject);
    procedure edDNKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnDNClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnOpombaClick(Sender: TObject);
    procedure btnBrowse1Click(Sender: TObject);
    procedure btnBrowse2Click(Sender: TObject);
    procedure btnBrowse3Click(Sender: TObject);
    procedure btnBrowse4Click(Sender: TObject);
    procedure btnBrowse5Click(Sender: TObject);
    procedure btnBrowse6Click(Sender: TObject);
    procedure btn_W1Click(Sender: TObject);
    procedure btn_W2Click(Sender: TObject);
    procedure btn_W3Click(Sender: TObject);
    procedure btn_W4Click(Sender: TObject);
    procedure btn_W5Click(Sender: TObject);
    procedure btn_W6Click(Sender: TObject);
    procedure btnRazbijClick(Sender: TObject);
  private
    { Private declarations }
    P_ID_old : integer;
    PrvotnaPogodba : Integer;
    FPrikaziDveProviziji, Init, E_mail : Boolean;
    SaveMaxDat : TDateTime;

    procedure PreklopiNaSpreminjanje(Pog:Integer);
    procedure PreklopiNaDodajanje(Pog:Integer);
    procedure PoazurirajGrid;
    procedure PoazurirajGumbe;
    procedure PoazurirajGumbeRezervacij;
    procedure PripraviGrid;
    procedure OdpriPopuste;
    procedure OdpriPlacila;
    procedure OdpriCenik;
    procedure PoazurirajGumbePopust;
    procedure PoazurirajGumbePlacil;
    procedure PodajSkupajDol_Sob_Oseb;
    procedure PostaviFiltre;
    procedure dsDataChange(Sender: TObject; Field: TField);
  public
    { Public declarations }
    procedure Dodajanje(var Pog:Integer);
    procedure Spreminjanje(Pog:Integer);
    procedure Kopiranje(var Pog : Integer);
  end;

var
  dlgPogodba: TdlgPogodba;

implementation

uses
  {$IFDEF REC_PRODAJA}
  DataCenik,
  DataCenikOsnova, 
  DataStoritveOsnova, FormStoritveZaIzbiro, DialogPogodbenaStoritev, 
  FormCenikSestava, DataCeneCenika, FormCeneEnostavneStoritve, Ceniki, 
  FormIzbiraSpremebeCene, FormCenikEnostavnaSestava, DataSestavaOsnova, 
  DataCeneOsnova, DialogCarovnik, {$ENDIF}
  DataPogodbe, DataRezervacije, 
  DialogRezervacije, DialogOsnova, DataPartner, FrmPartnerOracle, FinGlob, 
  RecpGlob, Globals, FormDodajPartner, Global_params, DataImena, FormPogPopust, 
  DataSQL, UnitListeREC, FormIzpisPogodba, UnitKonvertSQL, DataDolocila, 
  DialogDolocila, FormIzpisRezervacij, UnitPrevod, AppGlob, DataPlacilaRez, 
  FormPlacilaRez, FormRezervAvans, DataKronologija, AsciiStandard,
  FormPog_Pavsali, DataAIRezervacije, {DataOpombe, DialogOpombe,} RecpWord;
  //FormDelam;

{$R *.DFM}

procedure TdlgPogodba.PageControl1Enter(Sender: TObject);
begin
  with dmPogodbe do
    begin
     if tblPogodbe.State<>dsBrowse then
       begin
         tblPogodbe.Post;
         PrvotnaPogodba := tblPogodbe['POGODBA_ID'];
         PoazurirajGrid;
         btnCancel.Enabled := False;
       end;
    end;
end;



procedure TdlgPogodba.edPogodbaExit(Sender: TObject);
begin
  if Trim(edPogodba.Text)='' then
    begin
      MessageBeep(0);
      edPogodba.SetFocus;
      Exit;
    end;
  with dmPogodbe do
    begin
      case tblPogodbe.State of
      dsEdit :
        begin
          if tblPogodbe['POGODBA_ID']<>PrvotnaPogodba then
            begin
              if dmPogodbe.PogodbaObstaja(tblPogodbe['POGODBA_ID']) then
                PreklopiNaSpreminjanje(tblPogodbe['POGODBA_ID'])
              else
                PreklopiNaDodajanje(tblPogodbe['POGODBA_ID']);
            end;
        end;
      dsInsert :
        begin
          if dmPogodbe.PogodbaObstaja(tblPogodbe['POGODBA_ID']) then
            PreklopiNaSpreminjanje(tblPogodbe['POGODBA_ID']);
        end;
      end;
    end;
end;

procedure TdlgPogodba.PoazurirajGumbe;
var
  Prazno : Boolean;
begin
{$IFDEF REC_PRODAJA}
  if JeProdaja then begin
    with dmCenik do
      Prazno := tblCenik.BOF and tblCenik.EOF;
    btnSpreminjanje.Enabled := not Prazno;
    btnBrisanje.Enabled := not Prazno;
    btnCene.Enabled := not Prazno;
    btnSestava.Enabled := not Prazno;
    btnKopiranjeBivanja.Enabled := not Prazno;
    btnCarovnik.Enabled := not Prazno;
  end;
{$ENDIF}
end;

procedure TdlgPogodba.PreklopiNaSpreminjanje(Pog:Integer);
begin
  with dmPogodbe do
    begin
    //  tblPogodbe.Cancel;
    //  tblPogodbe.Locate('POGODBA_ID',Pog,[]);
      LocatePogodba(Pog);
      PrvotnaPogodba := Pog;
      tblPogodbe.Edit;
      Caption := PrevedenTekst('Spreminjanje pogodbe');
      PostaviFiltre;
      PoazurirajGrid;
    end;
end;

procedure TdlgPogodba.PreklopiNaDodajanje(Pog:Integer);
begin
  with dmPogodbe do
    begin
      tblPogodbe.Cancel;
      tblPogodbe.Insert;
      if Pog>0 then
        tblPogodbe['POGODBA_ID'] := Pog;
      PrvotnaPogodba := -1;
      Caption := PrevedenTekst('Dodajanje nove pogodbe');
      PostaviFiltre;
      PoazurirajGrid;
    end;
end;

procedure TdlgPogodba.PoazurirajGrid;
begin
{$IFDEF REC_PRODAJA}
  if JeProdaja then begin
    dmCenik.TekocaPogodba := PrvotnaPogodba;
    dmCenik.TekocaVrsta   := VSE_VRSTE;
    dmCenik.TekocaValuta  := -1;
    with dmCenik do
      PoazurirajGumbe;
  end;
{$ENDIF}

  PripraviGrid;
end;

procedure TdlgPogodba.PostaviFiltre;
begin
  dmPogodbe.PrikaziVseRez := false;
  cbVsi.Checked := dmPogodbe.PrikaziVseRez;

  edDatumOd.Enabled := not cbVsi.Checked;
  edDatumDo.Enabled := not cbVsi.Checked;
  dmPogodbe.DatumOd := Date;
  dmPogodbe.DatumDo := 0;

  edDatumOd.Text := DateToStr(dmPogodbe.DatumOd);
  edDatumDo.Text := '';//DateToStr(dmPogodbe.DatumDo);

  dmPogodbe.PrikaziStorno := false;
end;

procedure TdlgPogodba.PripraviGrid;
begin
{$IFDEF REC_PRODAJA}
  if JeProdaja then begin
    with dmCenik.tblCenik do
      begin
        with FieldByName('Naziv obrata') do
          Visible := True;
        with FieldByName('DAT_VELJ_OD') do
          Visible := True;
        with FieldByName('DAT_VELJ_DO') do
          Visible := True;
      end;
  end;
{$ENDIF}
  with dmGlaveRezervacij,dmPogodbe do
    begin
      IzPogodbe := True;
      IzNapotnice := False;
      TekocaPogodba := tblPogodbePOGODBA_ID.AsInteger;
      dmGlaveRezervacij.TekociObrat := RecpGlob.TekociObrat;
      Globals.TekociObrat := RecpGlob.TekociObrat;

      PostaviRangeIzPogodbe;
    end;
end;

procedure TdlgPogodba.Dodajanje(var Pog:Integer);
begin
  Panel7.Enabled := true;
  Panel6.Visible := true;
  Panel10.Visible := true;
  Panel4.Visible := false;
  pnlDokum.Enabled := true;

//  PripraviGrid;
{  PageControl1.ActivePage := TabSheet1;
  if JeProdaja then
    ActiveControl := edPartner
  else
    ActiveControl := DBGrid2;}
  btnCancel.Enabled := True;
  fldSearch.Text := '';
  Pog := 0;
  with dmPogodbe do
    begin
      PreklopiNaDodajanje(-1);
      repeat
        if ShowModal = mrOk then
          begin
            if tblPogodbe.State<>dsBrowse then
              tblPogodbe.Post;
            Pog := tblPogodbePOGODBA_ID.AsInteger;
          end
        else
          tblPogodbe.Cancel;
      until tblPogodbe.State=dsBrowse;
    end;
end;

procedure TdlgPogodba.Spreminjanje(Pog:Integer);
begin
  Panel7.Enabled := true;
  Panel6.Visible := true;
  Panel10.Visible := true;
  Panel4.Visible := false;
  pnlDokum.Enabled := true;

//  PripraviGrid;

  btnCancel.Enabled := True;
  fldSearch.Text := '';
  with dmPogodbe do
    begin
      PreklopiNaSpreminjanje(Pog);
      repeat
        if ShowModal = mrOk then
          begin
            if tblPogodbe.State<>dsBrowse then
              tblPogodbe.Post;
          end
        else
          tblPogodbe.Cancel;
      until tblPogodbe.State=dsBrowse;
    end;
end;

procedure TdlgPogodba.Kopiranje(var Pog : Integer);
begin
  {$IFDEF REC_PRODAJA}
  Panel7.Enabled := true;
  Panel6.Visible := true;
  Panel10.Visible := true;
  Panel4.Visible := false;
  pnlDokum.Enabled := true;

  with dmPogodbe do begin
//    tblPogodbe.Cancel;
//    tblPogodbe.Locate('POGODBA_ID',Pog,[]);
    LocatePogodba(Pog);
    PrvotnaPogodba := Pog;

    tblPogodbe.GetCurrentRecord(PogKopija);

    tblPogodbe.Cancel;
    tblPogodbe.Insert;

    Pog := tblPogodbe['POGODBA_ID'];

    Move(PogKopija,tblPogodbe.ActiveBuffer[0],tblPogodbe.RecordSize);

    tblPogodbe['POGODBA_ID'] := Pog;
    Memo1.Text := dmPogodbe.tblPogodbeOPOMBE.AsString + dmPogodbe.tblPogodbeOPOMBA2.AsString;

    tblPogodbe.Post;

    dmSQL.Exec('insert INTO POGODBA_POPUSTI (POG_REZ_ID, POPUST_ID, ODSTOTEK, ZNESEK, VALUTA_ID, POZICIJA, LETO_OD, LETO_DO) '+
               '(select '+IntToStr(Pog)+', POPUST_ID, ODSTOTEK, ZNESEK, VALUTA_ID, POZICIJA, LETO_OD, LETO_DO '+
                ' from POGODBA_POPUSTI '+
               ' where POG_REZ_ID='+IntToStr(PrvotnaPogodba)+')', 'dbRecepc');

    dmCenik.KopirajCelPogCenik(PrvotnaPogodba, Pog);
  end;

//  PripraviGrid;

  btnCancel.Enabled := True;
  fldSearch.Text := '';
  with dmPogodbe do
    begin
      PreklopiNaSpreminjanje(Pog);
      repeat
        if ShowModal = mrOk then
          begin
            if tblPogodbe.State<>dsBrowse then
              tblPogodbe.Post;
          end
        else
          tblPogodbe.Cancel;
      until tblPogodbe.State=dsBrowse;
    end;
{$ENDIF}
end;

procedure TdlgPogodba.btnIzbiraClick(Sender: TObject);
var
  Vrsta, Sifra,NSifraAI : Integer;
  Dodano : Boolean;
begin
{$IFDEF REC_PRODAJA}
  if frmStoritveZaIzbiro.IzbiraStoritve([0..VSE_VRSTE],
                                        3,
                                        Vrsta,Sifra) then
    begin
      dlgPogodbenaStoritev.edVrsta.Text := dmImena.ImeVrste[Vrsta];
      dlgPogodbenaStoritev.edStoritev.Text := dmStoritveOsnova.ImeStoritve(Vrsta,Sifra);

      Dodano := dlgPogodbenaStoritev.PripraviPodatke;
      if Dodano then
        Dodano := dlgPogodbenaStoritev.Dodajanje(Vrsta,Sifra,Def_VkljucTT_prm, NSifraAI);
      PoazurirajGumbe;
      if Dodano then
        btnCeneClick(Self);
    end;
{$ENDIF}
end;

function BrisanjeDovoljeno : boolean;

  function StoritevAktivna : boolean;
  begin
{$IFDEF REC_PRODAJA}
    Result := false;
    if StopDelete_prm then begin
      dmSQL.Query('select PREMESTITEV.CENIK_AI '+
                  'from PREMESTITEV '+
                  'where PREMESTITEV.PRIJAVLJEN<>'+#39+'S'+#39+
                   ' and PREMESTITEV.VRSTA_STORITVE=3 '+
                   ' and PREMESTITEV.CENIK_AI='+IntToStr(dmCenik.tblCenikCENIK_AI.AsInteger), 'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('CENIK_AI').AsInteger=dmCenik.tblCenikCENIK_AI.AsInteger) then
        Result := true;
    end;
{$ENDIF}
  end;

begin
{$IFDEF REC_PRODAJA}
  Result := true;
  if (dmCenik.tblCenikVRSTA_STORITVE.AsInteger = 3) AND StoritevAktivna then begin
    Result := false;
    if Prevedi_prm then
      SplosnaNapaka('Usluga '+dmCenik.tblCenikNAZIV.AsString+' je veè aktivna!  BRISANJE NIJE DOZVOLJENO!')
    else
      SplosnaNapaka('Storitev '+dmCenik.tblCenikNAZIV.AsString+' je že aktivna!  BRISANJE NI DOVOLJENO!');
  end;
{$ENDIF}
end;

procedure TdlgPogodba.btnBrisanjeClick(Sender: TObject);
var
  Tekst : string;
  i : integer;
begin
{$IFDEF REC_PRODAJA}
  if (not btnBrisanje.Enabled) OR (not BrisanjeDovoljeno) then Exit;
  {Panel1Enter(Self);}
  if grdCenik.SelectedRows.Count > 1 then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi brisanje usluga'
    else
      Tekst := 'Brišem oznaèene storitve ?';
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Potvrdi brisanje usluge'
    else
      Tekst := 'Brišem tekoèo storitev ?';
  end;

  if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
//  SplosnoBrisanje(dmCenik.tblCenik,Tekst);
    if grdCenik.SelectedRows.Count > 1 then begin
      with grdCenik, grdCenik.datasource.dataset do
        for i:= 0 to SelectedRows.Count-1 do begin
          GotoBookmark(TBookmark(SelectedRows.items[i]));
          if BrisanjeDovoljeno then
            dmCenik.tblCenik.Delete;
        end;
    end
    else
      dmCenik.tblCenik.Delete;
  end;

  if grdCenik.SelectedRows.Count > 0 then
    grdCenik.SelectedRows.Clear;

  PoazurirajGumbe;
{$ENDIF}
end;

procedure TdlgPogodba.btnSpreminjanjeClick(Sender: TObject);
var
  i : integer;
  IstiObrat, IstiDatum : boolean;
  Obr : Integer;
  D1,D2 : TDAteTime;

  function StoritevOK : boolean;
  begin
{$IFDEF REC_PRODAJA}
    Result := true;

    dmsql.query('select distinct DAT_VELJ_OD, DAT_VELJ_DO '+
                  'from CENIK '+
                ' where POGODBA_ID = '+IntToStr(dmCenik.tblCenik['POGODBA_ID'])+
                  ' and OBRAT_ID = '+IntToStr(dmCenik.tblCenik['OBRAT_ID'])+
                  ' and CENIK_AI <> '+IntToStr(dmCenik.tblCenik['CENIK_AI'])+
                  ' and VRSTA_STORITVE = '+IntToStr(dmCenik.tblCenik['VRSTA_STORITVE'])+
                  ' and STORITEV_ID = '+IntToStr(dmCenik.tblCenik['STORITEV_ID'])+
                  ' and DAT_VELJ_OD <> '+FormatSQLDate(dmCenik.tblCenik['DAT_VELJ_OD'])+
                  ' and DAT_VELJ_OD <= '+FormatSQLDate(dmCenik.tblCenik['DAT_VELJ_DO'])+
                  ' and DAT_VELJ_DO >= '+FormatSQLDate(dmCenik.tblCenik['DAT_VELJ_OD']), 'dbRecepc');
    if (not dmsql.Prazno) then
      Result := MessageDlg(PrevedenTekst('Storitev se prekriva z že obstojeèo ! NADALJUJEM ? '), mtConfirmation, [mbYes, mbNo], 0) = mrYes
    else
      Result := true;
{$ENDIF}
  end;

begin
{$IFDEF REC_PRODAJA}
  if not btnSpreminjanje.Enabled then Exit;
  {Panel1Enter(Self);}

  if grdCenik.SelectedRows.Count > 1 then begin
    dlgPogodbenaStoritev.edVrsta.Text := '';
    dlgPogodbenaStoritev.edStoritev.Text := '';
    IstiObrat := true;
    IstiDatum := true;

    with grdCenik, grdCenik.datasource.dataset do
      GotoBookmark(TBookmark(SelectedRows.items[0]));
    Obr := dmCenik.tblCenik['OBRAT_ID'];
    D1 := dmCenik.tblCenik['DAT_VELJ_OD'];
    D2 := dmCenik.tblCenik['DAT_VELJ_DO'];
    with grdCenik, grdCenik.datasource.dataset do
      for i:= 0 to SelectedRows.Count-1 do begin
        GotoBookmark(TBookmark(SelectedRows.items[i]));

        if IstiObrat then
          IstiObrat := Obr = dmCenik.tblCenik['OBRAT_ID'];

        if IstiDatum then
          IstiDatum := (D1 = dmCenik.tblCenik['DAT_VELJ_OD']) AND
                       (D2 = dmCenik.tblCenik['DAT_VELJ_DO']);
      end;

    dlgPogodbenaStoritev.cbObrat.Enabled := IstiObrat;
    dlgPogodbenaStoritev.EditDatumOd.Enabled := IstiDatum;
    dlgPogodbenaStoritev.EditDatumDo.Enabled := IstiDatum;
  end
  else begin
    dlgPogodbenaStoritev.edVrsta.Text := dmCenik.tblCenikNazivVrste.AsString;
    dlgPogodbenaStoritev.edStoritev.Text := dmCenik.tblCenikNAZIV.AsString;
    dlgPogodbenaStoritev.cbObrat.Enabled := true;
    dlgPogodbenaStoritev.EditDatumOd.Enabled := true;
    dlgPogodbenaStoritev.EditDatumDo.Enabled := true;
  end;

  if dlgPogodbenaStoritev.Spreminjanje then begin
    if grdCenik.SelectedRows.Count > 1 then begin
      with grdCenik, grdCenik.datasource.dataset do
        for i:= 0 to SelectedRows.Count-1 do begin
          GotoBookmark(TBookmark(SelectedRows.items[i]));
          with dmCenik,dlgPogodbenaStoritev do begin
            tblCenik.Edit;

            if dlgPogodbenaStoritev.EditDatumOd.Enabled then begin
              tblCenik['DAT_VELJ_OD'] := DatVeljOd;
              tblCenik['DAT_VELJ_DO'] := DatVeljDo;
            end;

            if dlgPogodbenaStoritev.cbObrat.Enabled then
              tblCenik['OBRAT_ID'] := ObratStoritve;

            if StoritevOK then
              tblCenik.Post
            else
              tblCenik.Cancel;
          end;
        end;
    end
    else begin
      with dmCenik,dlgPogodbenaStoritev do begin
        tblCenik.Edit;
        tblCenik['DAT_VELJ_OD'] := DatVeljOd;
        tblCenik['DAT_VELJ_DO'] := DatVeljDo;
        tblCenik['OBRAT_ID'] := ObratStoritve;
        if StoritevOK then
          tblCenik.Post
        else
          tblCenik.Cancel;
      end;
    end;
  end;

  if grdCenik.SelectedRows.Count > 0 then
    grdCenik.SelectedRows.Clear;

  dlgPogodbenaStoritev.cbObrat.Enabled := true;
  dlgPogodbenaStoritev.EditDatumOd.Enabled := true;
  dlgPogodbenaStoritev.EditDatumDo.Enabled := true;

  PoazurirajGumbe;
{$ENDIF}
end;

procedure TdlgPogodba.btnCeneClick(Sender: TObject);
var
{$IFDEF REC_PRODAJA}
  Seznam : TSeznamCen;
{$ENDIF}
  I : Integer;
  C : Double;
begin
{$IFDEF REC_PRODAJA}
  if not btnCene.Enabled then Exit;

  if (dmCeneCenika.DS_SestavaCene_JeOK(dmCenik.tblCenikVRSTA_STORITVE.AsInteger) AND
      StoritevJeSestavljenaExt(dmCenik.tblCenikVRSTA_STORITVE.AsInteger,
                               dmCenik.tblCenikSTORITEV_ID.AsInteger) ) OR
     StoritevJeSestavljena(dmCenik.tblCenik['VRSTA_STORITVE']) then
    begin
      { shranimo seznam dosedanjih cen }
      Seznam := TSeznamCen.Create;
      dmCeneCenika.NapolniSeznamCen(dmCenik.CenikAI,Seznam);

      frmCeneEnostavneStoritve.Prikaz(dmCenik.CenikAI,True);

      { preracunamo morebitne razlike }
      for I:=0 to Seznam.Count-1 do
        with TElSeznamaCen(Seznam[I]) do
          begin
            C := dmCeneCenika.CenaStoritve(dmCenik.CenikAI,Valuta);
            if Abs(Cena-C)>=0.01 then begin
              if StoritevJeSestavljena(dmCenik.tblCenik['VRSTA_STORITVE']) then
                dmSestavaOsnova.PoazurirajCenoBivanja(dmCenik.CenikAI,Valuta,Cena-C)
              else
                dmSestavaOsnova.PoazurirajCenoDS(dmCenik.CenikAI,Valuta,Cena-C);

              dmKronologija.VpisiKronologijo(dmCenik.tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                 'VPIS CENE STORITVE CENIKA -  CENIK:'+ IntToStr(dmCenik.tblCenikPOGODBA_ID.AsInteger)+
                                             ' Datum:'+ DateToStr(dmCenik.tblCenikDAT_VELJ_OD.AsDateTime)+
                                            ' - STOR:'+ IntToStr(dmCenik.tblCenikVRSTA_STORITVE.AsInteger)+'/'+
                                                        IntToStr(dmCenik.tblCenikSTORITEV_ID.AsInteger)+' '+
                                                        dmCenik.tblCenikNAZIV.AsString+'  '+
                                                        FormatFloat('###,###,##0.00',C));

            end;
          end;
      if dmCeneCenika.TestCeneOK(2, dmCenik.tblCenikVRSTA_STORITVE.AsInteger,dmCenik.CenikAI) then
        dmCeneCenika.PoazurirajCeneSestavljeneStoritve(dmCenik.CenikAI);
      Seznam.Free;
    end
  else
    begin
      frmCeneEnostavneStoritve.Prikaz(dmCenik.CenikAI,False);
    end;
  dmCenik.tblCenik.Refresh;
{$ENDIF}
end;

procedure TdlgPogodba.btnSestavaClick(Sender: TObject);
begin
{$IFDEF REC_PRODAJA}
  if not btnSestava.Enabled then Exit;
  if StoritevJeSestavljenaExt(dmCenik.tblCenikVRSTA_STORITVE.AsInteger,
                              dmCenik.tblCenikSTORITEV_ID.AsInteger) then
    begin
// 27.10.2011 - sestava in cene tudi za dodatne stor
      if dmCeneCenika.DS_SestavaCene_JeOK(dmCenik.tblCenikVRSTA_STORITVE.AsInteger) OR
         StoritevJeSestavljena(dmCenik.tblCenikVRSTA_STORITVE.AsInteger) then
        begin
          if dmCeneCenika.TestCeneOK(1, dmCenik.tblCenikVRSTA_STORITVE.AsInteger,dmCenik.CenikAI) then
            frmCenikSestava.Prikaz;

          if dmCeneCenika.TestCeneOK(2, dmCenik.tblCenikVRSTA_STORITVE.AsInteger,dmCenik.CenikAI) then
            dmCeneCenika.PoazurirajCeneSestavljeneStoritve(dmCenik.CenikAI);
        end
      else
        frmCenikEnostavnaSestava.Prikaz;
    end
  else
    begin
      frmCeneEnostavneStoritve.Prikaz(dmCenik.CenikAI,False);
    end;
  dmCenik.tblCenik.Refresh;
{$ENDIF}
end;


procedure TdlgPogodba.grdCenikDblClick(Sender: TObject);
begin
  if grdCenik.ReadOnly then Exit;

  btnSpreminjanjeClick(Sender);
end;

procedure TdlgPogodba.grdCenikKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
{$IFDEF REC_PRODAJA}
  if grdCenik.ReadOnly then Exit;

  case Key of
  VK_ESCAPE:
    begin
      Close;
      Key := 0;
    end;
  VK_F2:
    begin
      dmCenik.TekociSort := 1-dmCenik.TekociSort;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnIzbiraClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      btnCeneClick(Sender);
      {btnSpreminjanjeClick(Sender);}
      Key := 0;
    end;
  end;
{$ENDIF}
end;

procedure TdlgPogodba.btnPrenosClick(Sender: TObject);
var
  Pogodba,Obrat:Integer;
  Datum,DatumDo:TDateTime;
  NSifraAI:Integer;
  Povezava:Integer;
  Vrsta, Sifra, VkljTT : Integer;
  Dodano : Boolean;
  i : Integer;

  procedure PostaviZapis;
  begin
{$IFDEF REC_PRODAJA}
    with dmCenikOsnova do begin
      if not tblCenik.Locate('CENIK_AI',Povezava,[]) then
        Dodano := False
      else begin
        Dodano := true;
        Vrsta := tblCenikVRSTA_STORITVE.AsInteger;
        Sifra := tblCenikSTORITEV_ID.AsInteger;
        VkljTT:= tblCenikTT_VKLJUCENA.AsInteger;
      end;
    end;
{$ENDIF}
  end;

  procedure ObdelajStoritev;
  begin
{$IFDEF REC_PRODAJA}
    StopKronologija := true;

    Dodano := dlgPogodbenaStoritev.Dodajanje(Vrsta,Sifra,VkljTT, NSifraAI);

    if Dodano then begin
      if not dmCenikOsnova.tblCenik.Locate('CENIK_AI',NSifraAI,[]) then Exit;

      dmKronologija.VpisiKronologijo(dmCenikOsnova.tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                   'KOPIRANJE STORITVE CENIKA - CENIK:'+ IntToStr(Pogodba)+
                                              ' Obrat:'+ IntToStr(Obrat)+
                                              ' Datum:'+ DateToStr(Datum)+
                                          ' --> CENIK:'+ IntToStr(dmCenikOsnova.tblCenikPOGODBA_ID.AsInteger)+
                                              ' Datum:'+ DateToStr(dmCenikOsnova.tblCenikDAT_VELJ_OD.AsDateTime)+' '+
                                             ' - STOR:'+ IntToStr(dmCenikOsnova.tblCenikVRSTA_STORITVE.AsInteger)+'/'+
                                                         IntToStr(dmCenikOsnova.tblCenikSTORITEV_ID.AsInteger)+' '+
                                                         dmCenikOsnova.tblCenikNAZIV.AsString);

      if dmCenikOsnova.tblCenik.Locate('CENIK_AI',Povezava,[]) then
        dmCenikOsnova.DopolniTekocoCeno(NSifraAI);
    end;
    StopKronologija := false;
{$ENDIF}
  end;

begin
{$IFDEF REC_PRODAJA}
  if not btnIzbira.Enabled then Exit;
  {Panel1Enter(Self);}
  Pogodba := dmGlaveRezervacij.TekocaPogodba{IND_CENIK};
  Obrat := TekociObrat;
  grdCenik.DataSource := nil;
  Dodano := False;
  if Ceniki.IzbiraCenika(Pogodba,Obrat,Datum,DatumDo) then
    begin
      if Ceniki.IzbiraStoritveIzCenika(Pogodba,Obrat,Datum,DatumDo) then
        begin

          if dmCenik.ListaZaPrenos.Count > 1 then begin

            dlgPogodbenaStoritev.edVrsta.Text := '';
            dlgPogodbenaStoritev.edStoritev.Text := '';
            Dodano := dlgPogodbenaStoritev.PripraviPodatke;

            if Dodano then begin
              for i:=0 to dmCenik.ListaZaPrenos.Count-1 do begin
                Povezava := Integer(dmCenik.ListaZaPrenos[i]);
                PostaviZapis;
                if Dodano then
                  ObdelajStoritev;
              end;
            end;
          end
          else begin
            Povezava := Integer(dmCenik.ListaZaPrenos[0]);
            PostaviZapis;
            if Dodano then begin
              with dmCenikOsnova do begin
                dlgPogodbenaStoritev.edVrsta.Text := tblCenik['Naziv vrste'];
                dlgPogodbenaStoritev.edStoritev.Text := tblCenik['NAZIV'];
              end;

              Dodano := dlgPogodbenaStoritev.PripraviPodatke;
              if Dodano then
                ObdelajStoritev;
            end;
          end;

          dmCenik.ListaZaPrenos.Free;
        end;

      dmCenik.TekocaPogodba := dmPogodbe.tblPogodbePOGODBA_ID.AsInteger;
      dmCenik.TekocaVrsta := VSE_VRSTE;
      dmCenik.TekocaValuta := -1;
      with dmCenik.tblCenik do
        with FieldByName('Naziv obrata') do
          Visible := True;
    end;
  grdCenik.DataSource := dmCenik.dsCenik;
  if Dodano then
    PoazurirajGumbe;
{$ENDIF}
end;

procedure TdlgPogodba.btnKopiranjeBivanjaClick(Sender: TObject);
var
  Pogodba,Obrat:Integer;
  Datum:TDateTime;
  NSifraAI:Integer;
  Povezava:Integer;
  Vrsta, Sifra, VkljTT : Integer;
  Dodano : Boolean;
  i : integer;

  procedure PostaviZapis;
  begin
{$IFDEF REC_PRODAJA}
    with dmCenikOsnova do begin
      if not tblCenik.Locate('CENIK_AI',Povezava,[]) then
        Dodano := False
      else begin
        Dodano := true;
        Vrsta := tblCenikVRSTA_STORITVE.AsInteger;
        Sifra := tblCenikSTORITEV_ID.AsInteger;
        VkljTT:= tblCenikTT_VKLJUCENA.AsInteger;

        Pogodba := tblCenikPOGODBA_ID.AsInteger;
        Obrat   := tblCenikOBRAT_ID.AsInteger;
        Datum   := tblCenikDAT_VELJ_OD.AsDateTime;

      end;
    end;
{$ENDIF}
  end;

  procedure ObdelajStoritev;
  begin
{$IFDEF REC_PRODAJA}
    StopKronologija := true;

    Dodano := dlgPogodbenaStoritev.Dodajanje(Vrsta,Sifra,VkljTT, NSifraAI);

    if Dodano AND dmCenikOsnova.tblCenik.Locate('CENIK_AI',NSifraAI,[]) then begin

      dmKronologija.VpisiKronologijo(dmCenikOsnova.tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                   'KOPIRANJE STORITVE CENIKA - CENIK:'+ IntToStr(Pogodba)+
                                              ' Obrat:'+ IntToStr(Obrat)+
                                              ' Datum:'+ DateToStr(Datum)+
                                          ' --> CENIK:'+ IntToStr(dmCenikOsnova.tblCenikPOGODBA_ID.AsInteger)+
                                              ' Datum:'+ DateToStr(dmCenikOsnova.tblCenikDAT_VELJ_OD.AsDateTime)+' '+
                                             ' - STOR:'+ IntToStr(dmCenikOsnova.tblCenikVRSTA_STORITVE.AsInteger)+'/'+
                                                         IntToStr(dmCenikOsnova.tblCenikSTORITEV_ID.AsInteger)+' '+
                                                         dmCenikOsnova.tblCenikNAZIV.AsString);


      if dmCenikOsnova.tblCenik.Locate('CENIK_AI',Povezava,[]) then
        dmCenikOsnova.DopolniTekocoCeno(NSifraAI);
    end;
    StopKronologija := false;
{$ENDIF}
  end;

begin
{$IFDEF REC_PRODAJA}
  if not btnIzbira.Enabled then Exit;
  {Panel1Enter(Self);}


  if grdCenik.SelectedRows.Count > 1 then begin

    dlgPogodbenaStoritev.edVrsta.Text := '';
    dlgPogodbenaStoritev.edStoritev.Text := '';
    Dodano := dlgPogodbenaStoritev.PripraviPodatke;

    if Dodano then
      with grdCenik, grdCenik.datasource.dataset do
        for i:= 0 to SelectedRows.Count-1 do begin
          GotoBookmark(TBookmark(SelectedRows.items[i]));
          Povezava := dmCenik.tblCenikCENIK_AI.AsInteger;
          PostaviZapis;
          if Dodano then
            ObdelajStoritev;
        end;

  end
  else begin
    Povezava := dmCenik.tblCenikCENIK_AI.AsInteger;
    PostaviZapis;
    if Dodano then begin
      with dmCenikOsnova do begin
        dlgPogodbenaStoritev.edVrsta.Text := tblCenik['Naziv vrste'];
        dlgPogodbenaStoritev.edStoritev.Text := tblCenik['NAZIV'];
      end;

      Dodano := dlgPogodbenaStoritev.PripraviPodatke;
      if Dodano then
        ObdelajStoritev;
    end;
  end;

  if grdCenik.SelectedRows.Count > 0 then
    grdCenik.SelectedRows.Clear;

  dmCenik.tblCenik.Refresh;
  PoazurirajGumbe;
{$ENDIF}
end;

procedure TdlgPogodba.btnCarovnikClick(Sender: TObject);
var
  StaraCena,Faktor : Double;

  Ohrani:Boolean;
  Valuta:Integer;
  Razlika:Double;
  Vrsta,Storitev:Integer;
  Dat : TDateTime;
begin
{$IFDEF REC_PRODAJA}
  if frmStoritveZaIzbiro.IzbiraStoritve([0..VSE_VRSTE]-[3],VSE_VRSTE,Vrsta,Storitev) then
    begin
      if dlgCarovnik.SpremembaCene(0,Vrsta,Storitev, Razlika,Valuta,Ohrani,Dat) then
        begin
          dmCenik.KorigirajCene(dmCenik.TekocaPogodba,{dmCenik.TekociObrat,}
                                dmCenik.tblCenikOBRAT_ID.AsInteger,
                                dmCenik.tblCenikDAT_VELJ_OD.AsDateTime,
                                {dmCenik.TekociDatum,}
                                Vrsta,Storitev,
                                Valuta,Razlika,Ohrani);
          dmCenik.tblCenik.Refresh;
        end;
    end;

  {if dmCenik.tblCenik.EOF and dmCenik.tblCenik.BOF then Exit;
  if not dmCeneCenika.CenaObstaja(dmCenik.tblCenikCENIK_AI.AsInteger,Valuta) then
    SplosnaNapaka('Ne najdem tolarske cene za izbrano storitev !')
  else
    begin
      StaraCena := dmCeneCenika.tblCeneCENA.AsFloat;
      if StaraCena<1 then
        SplosnaNapaka('Cena je napaèna !')
      else if frmIzbiraSpremembeCene.IzbiraSpremebeCene(StaraCena,Valuta,Faktor) then
        begin
          dmCenik.SpremeniCeneEneValuteTekocega(Valuta,Faktor);
          dmCenik.tblCenik.Refresh;
        end;
    end;}
{$ENDIF}
end;

procedure TdlgPogodba.btnRazbijClick(Sender: TObject);
begin
{$IFDEF REC_PRODAJA}
  if btnRazbij.Enabled then begin
    if Application.MessageBox(PChar(PrevedenTekst('Program bo rezdelil cenik po terminih za VSE obrate !')),
                              PChar(PrevedenTekst('Priprava cenikov po terminih')),
                              MB_YESNO+MB_ICONQUESTION)= IDYES then
      if Application.MessageBox(PChar(PrevedenTekst('Potrdi operacijo   ')),
                                PChar(PrevedenTekst('Priprava cenikov po terminih')),
                                MB_YESNO+MB_ICONQUESTION)= IDYES then begin
        frmDelam.Prikaz(PrevedenTekst('Priprava cenikov po terminih'));

        dmCenik.RazdeliPoTerminih(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger);

        frmDelam.Zapri;
        dmCenik.tblCenik.Refresh;
      end;
  end;
{$ENDIF}
end;

procedure TdlgPogodba.BitBtn1Click(Sender: TObject);
var
  Tekst : string;
begin
{$IFDEF REC_PRODAJA}
  if Prevedi_prm then
    Tekst := 'Izpis cijenovnika na štampaè?'
  else
    Tekst := 'Izpis cenika na tiskalnik?';

  if Application.MessageBox(PChar(PrevedenTekst(Tekst)) ,PChar(PrevedenTekst('Izpis cenika')),
                              MB_YESNO+MB_ICONQUESTION)= IDYES then begin
    frmQRIzpisPogodba.IzpisPogodba(dmCenik.TekocaPogodba,TekociObrat,Date,1);
  end;
{$ENDIF}
end;

procedure TdlgPogodba.btnTiskaj_CClick(Sender: TObject);
var
  Tekst : string;
begin
{$IFDEF REC_PRODAJA}
  if Prevedi_prm then
    Tekst := 'Izpis cijenovnika na štampaè?'
  else
    Tekst := 'Izpis cenika na tiskalnik?';

  if Application.MessageBox(PChar(PrevedenTekst(Tekst)) ,PChar(PrevedenTekst('Izpis cenika')),
                              MB_YESNO+MB_ICONQUESTION)= IDYES then begin
    frmQRIzpisPogodba.IzpisPogodba(dmCenik.TekocaPogodba,TekociObrat,Date,0);
  end;
{$ENDIF}
end;




procedure TdlgPogodba.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      Close;
      Key := 0;
    end;
  end;
end;

procedure TdlgPogodba.OdpriPopuste;
begin
  with frmPogPopust do begin
    sqlPopust.SQL.Clear;
    sqlPopust.SQL.Add('SELECT * FROM POGODBA_POPUSTI '+
                      'WHERE POG_REZ_ID = '+IntToStr(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger)+
                      ' ORDER BY POZICIJA');
    sqlPopust.Open;
    Pog_Rez := 0;
  end;
end;

procedure TdlgPogodba.OdpriPlacila;
begin
  with dmPlacilaRez do begin
    sqlPlacila.Close;
    sqlPlacila.SQL.Clear;
    sqlPlacila.SQL.Add('SELECT * FROM RACUNI_PLACILA '+
                        'WHERE POGODBA_ID = :Rez '+
                         ' and STATUS<>3');
    sqlPlacila.paramByName('Rez').AsInteger:=dmPogodbe.tblPogodbePOGODBA_ID.AsInteger;
    sqlPlacila.Open;
  end;
end;

procedure TdlgPogodba.OdpriCenik;
begin
  sqlCenik.Close;
  sqlCenik.paramByName('Pog_id').AsInteger:=dmPogodbe.tblPogodbePOGODBA_ID.AsInteger;
  sqlCenik.Open;
end;


procedure TdlgPogodba.FormShow(Sender: TObject);
var
  NacObrac,vrstacenik:integer;
begin
  fldSearch.Text := '';
//  lblDrugaProvizija.Visible := FPrikaziDveProviziji;
//  fldDrugaProvizija.Visible := FPrikaziDveProviziji;


  Init := true;
  sqlCeniki.Close;
  sqlCeniki.SQL.Text := 'select NAZIV,CENIK_ID from VRSTA_CENIKA '+
                        ' where VRSTA<=2 '+
                        '   and REC_ZDR='+IntToStr(1)+
                        FilterCenika_prm+
                        ' order by NAZIV ';
                        {' order by CENIK_ID DESC ';}
  sqlCeniki.Open;
  sqlCeniki.Locate('CENIK_ID',dmPogodbe.tblPogodbeCENIK_ID.AsInteger,[]);
  Init := false;
  cbVrstaC.LookupValue :=  sqlCenikiNAZIV.AsString;

  if RecpGlob.KontrolaPogOce_prm AND (dmPogodbe.tblPogodbeSTATUS.AsString<>'L') AND (dmPogodbe.tblPogodbeSTATUS.AsString<>'C') AND (Destinacija_prm=0) then begin
    Init := true;
    sqlDestinacije.Close;
    sqlDestinacije.Open;
    sqlDestinacije.Locate('DESTINACIJA_ID',dmPogodbe.tblPogodbeOCE_STRM_ID.AsInteger,[]);
    Init := false;
    cbDestinacije.LookupValue :=  sqlDestinacijeNAZIV.AsString;
    cbDestinacije.Visible := true;
  end
  else
    cbDestinacije.Visible := false;


  if dmPogodbe.tblPogodbe.State=dsInsert then
    begin
      P_ID_old := 0;
      SaveMaxDat := 0;
      edNazivPartnerja.Clear;
      edNazivNarocnika.Clear;
      edNazivProdajnik.Clear;
      edNazivTG.Clear;
      edNazivTP.Clear;
      edNazivPK.Clear;
      edNazivDN.Clear;
    end
  else with dmPogodbe do
    begin
      P_ID_old := tblPogodbePOG_PARTNER_ID.AsInteger;
      SaveMaxDat := dmPogodbe.tblPogodbeDAT_MAX_VPIS.AsDateTime;
      edNazivPartnerja.Text := NazivPartnerja(tblPogodbePOG_PARTNER_ID.AsInteger);
      edNazivNarocnika.Text := NazivPartnerja(tblPogodbeNAR_PARTNER_ID.AsInteger);
      edNazivProdajnik.Text := NazivOsebja(tblPogodbeOSEBA_ID.AsInteger);
      edNazivTG.Text := NazivTipaGosta(tblPogodbeTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
      edNazivTP.Text := NazivTipaPrograma(tblPogodbeTIP_PROGRAM_ID.AsInteger,vrstacenik);
      edNazivPK.Text := NazivProdKanal(tblPogodbeTIP_PK_ID.AsInteger);
      edNazivDN.Text := NazivDelovniNalog(dmPogodbe.tblPogodbeDN_AI.AsInteger);
    end;

  Init := true;
  Memo1.Text := dmPogodbe.tblPogodbeOPOMBE.AsString + dmPogodbe.tblPogodbeOPOMBA2.AsString;
  cbProvBN.ItemIndex := dmPogodbe.tblPogodbeNAC_OBRAC_PRO.AsInteger;
  cbObracTT.ItemIndex := dmPogodbe.tblPogodbeNAC_OBR_TT.AsInteger;
  cbcPrijavnina.Checked := dmPogodbe.tblPogodbePRIJAVNINA.AsInteger > 0;
  cbPrijavnina.ItemIndex := dmPogodbe.tblPogodbePRIJAVNINA.AsInteger;
  cbPrijavnina.Enabled := dmPogodbe.tblPogodbePRIJAVNINA.AsInteger > 0;
  cbNacObr.ItemIndex := dmPogodbe.tblPogodbeNAC_OBR.AsInteger;
  cbInretval.ItemIndex := dmPogodbe.tblPogodbeINTERVAL_OBR.AsInteger;
  cbMaxDat.Checked := dmPogodbe.tblPogodbe['DAT_MAX_VPIS'] <> null;
  DBEdit5.Enabled := cbMaxDat.Checked;

  Init := false;

  OdpriPopuste;
  PoazurirajGumbePopust;

  OdpriPlacila;
  PoazurirajGumbePlacil;

  OdpriCenik;

  dmGlaveRezervacij.dsGlaveRezervacijSQL.OnDataChange := dsDataChange;
  if (RezOtrok_prm OR RezOtrokPopust_prm) then
    DBGrid2.Columns.Items[9].Title.Caption := PrevedenTekst('Oseb(otrok)')
  else
    DBGrid2.Columns.Items[9].Title.Caption := PrevedenTekst('Št. oseb');



  TabSheet1.Enabled := JeProdaja;

  Panel4.Visible := true;
  PodajSkupajDol_Sob_Oseb;

  Panel12.Visible := AvansPogodba_prm OR (dmPogodbe.tblPogodbeSTATUS.AsString='L') OR (dmPogodbe.tblPogodbeSTATUS.AsString='C');
  if not Panel12.Visible then
    Panel10.Height := 104
  else
    Panel10.Height := 118;

  Label33.Visible := DelovniNalog_prm AND (dmPogodbe.tblPogodbeSTATUS.AsString='K');
  edDN.Visible := DelovniNalog_prm AND (dmPogodbe.tblPogodbeSTATUS.AsString='K');
  edNazivDN.Visible := DelovniNalog_prm AND (dmPogodbe.tblPogodbeSTATUS.AsString='K');
  btnDN.Visible := DelovniNalog_prm AND (dmPogodbe.tblPogodbeSTATUS.AsString='K');

  pnlPavsal.Visible := (dmPogodbe.tblPogodbeSTATUS.AsString='L') OR (dmPogodbe.tblPogodbeSTATUS.AsString='C'); { pavšal }
  btnDodajanjePlacila.Enabled := (dmPogodbe.tblPogodbeSTATUS.AsString<>'L') AND (dmPogodbe.tblPogodbeSTATUS.AsString<>'C');


  if JePosebnaPogodba(dmPogodbe.tblPogodbeSTATUS.AsString) then begin
    PageControl1.ActivePage := TabSheet2;
    if dmPogodbe.tblPogodbe.State<>dsInsert then
      ActiveControl := DBGrid2
    else
      ActiveControl := edPartner;

    Panel7.Enabled := JeProdaja;
    Panel6.Visible := JeProdaja;
    Panel10.Visible := JeProdaja;
    pnlDokum.Enabled := JeProdaja;
//    Panel4.Visible := true;

//    PodajSkupajDol_Sob_Oseb;
  end
  else begin
    PageControl1.ActivePage := TabSheet1;
    ActiveControl := edPartner;
  end;

  if (dmPogodbe.tblPogodbe.State<>dsInsert) AND (dmPogodbe.tblPogodbeOSEBA_ID.AsInteger<>AppGlob.Uporabnik) AND (not Glob_pogodba_Edit) then begin
    Panel7.Enabled := false;
    pnlPavsal.Enabled := false;
    Panel6.Enabled := false;
    Panel11.Enabled := false;
    Panel2.Enabled := false;
    pnlDokum.Enabled := false;
    grdCenik.ReadOnly := true;
    btnCancel.SetFocus;
  end
  else begin
    Panel7.Enabled := true;
    pnlPavsal.Enabled := true;
    Panel6.Enabled := true;
    Panel11.Enabled := true;
    pnlDokum.Enabled := true;
    Panel2.Enabled := true;
    grdCenik.ReadOnly := false;
  end;

  btnRazbij.Visible := Glob_RazbijTermine;
  btnRazbij.Enabled := Glob_RazbijTermine;

end;

function PrivilegijOK : boolean;
begin
  Result := not Prioriteta_prm;

  if (not Result) AND (AppGlob.Privilegiji <> '') then
    Result := (AppGlob.Privilegiji[1] = 'X');{ OR
              (AppGlob.Privilegiji[1] = 'L');}
end;

function Privilegij_S_OK : boolean;
begin
  Result := not Prioriteta_prm;

  if (not Result) AND (AppGlob.Privilegiji <> '') then
    Result := (AppGlob.Privilegiji[1] <> 'S');
end;

function Privilegij_XX_OK : boolean;
begin
  Result := not Prioriteta_prm;

  Result := false;

  if (not Result) AND (AppGlob.Privilegiji <> '') then
    Result := copy(AppGlob.Privilegiji,1,2) = 'XX';
end;

procedure TdlgPogodba.PoazurirajGumbePopust;
var
  Prazno : Boolean;
begin
  with frmPogPopust do
    Prazno := sqlPopust.EOF and sqlPopust.BOF;

  btnSpreminjanjePopust.Enabled := not Prazno;
  btnBrisanjePopust.Enabled := not Prazno;
end;

procedure TdlgPogodba.PoazurirajGumbePlacil;
var
  Prazno : Boolean;
begin
  with dmPlacilaRez do
    Prazno := sqlPlacila.EOF and sqlPlacila.BOF;

  {btnDodajanjePlacila.Enabled := (Recepcija_prm<>'CATEZ') OR ((Recepcija_prm='CATEZ') and PrivilegijOK);}
  btnSpreminjanjePlacila.Enabled := not Prazno {and PrivilegijOK};
  btnBrisanjePlacila.Enabled := (not Prazno) and PrivilegijOK and (dmPogodbe.tblPogodbeSTATUS.AsString<>'L') and (dmPogodbe.tblPogodbeSTATUS.AsString<>'C');
end;

procedure TdlgPogodba.DBGrid2KeyPress(Sender: TObject; var Key: Char);
begin
  if ActiveControl<>DBGrid2 then Exit;
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if Key <> #8 then
    begin
      fldSearch.Text := fldSearch.Text+Key;
      fldSearch.SelStart := Length(fldSearch.Text)+1;
      if not dmGlaveRezervacij.SearchSQL(fldSearch.Text,0) then
        fldSearch.Text := '';
      Key := #0;
    end
  else if Key = #8 then { del }
    begin
      if fldSearch.Text<>'' then
        begin
          {fldSearch.Text := Copy(fldSearch.Text,1,Length(fldSearch.Text)-1);
          if not dmGlaveRezervacij.SearchSQL(fldSearch.Text,FSort) then}
            fldSearch.Text := '';
          Key := #0;
        end;
    end;

end;

procedure TdlgPogodba.btnNovaRClick(Sender: TObject);
begin
  if not btnNovaR.Enabled then Exit;

  with dmGlaveRezervacij do begin
    TekociStatus := '';
  end;

//  if(RezervacijeNovaForma_prm)
//  then dlgRezervacijeNovo.Dodajanje
//  else
  dlgRezervacije.Dodajanje;

  dmGlaveRezervacij.RefreshSQL;
//  PoazurirajGumbeRezervacij;
  OdpriPopuste;
  OdpriPlacila;
//  if JePosebnaPogodba(dmPogodbe.tblPogodbeSTATUS.AsString) then
    PodajSkupajDol_Sob_Oseb;
end;

procedure TdlgPogodba.btnOpombaClick(Sender: TObject);
//var
//  Izvor : TIzvor;
begin
//  with Izvor do begin
//    Cenik := 0;
//    Pogodba := dmPogodbe.tblPogodbePOGODBA_ID.AsInteger;
//    Rezervac := 0;
//    Dolocilo := 0;
//    Prijava := 0;
//    Gost := 0;
//    Racun := 0;
//  end;
//
//  dmOpombe.OpombaInit := true;
//  dlgOpombe.SetZapisIzvor(Izvor);
//  dlgOpombe.SetIzvor(2);  //pogodba
//  dlgOpombe.SetTip(0);    //rezervacija
//  dlgOpombe.SetID(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger,0);
//  dmOpombe.OpombaInit := false;
//
//  if dlgOpombe.Visible then
//    dlgOpombe.RefreshOpombe();
//  dlgOpombe.Show;
end;

procedure TdlgPogodba.btnSpreminjanjeRClick(Sender: TObject);
begin
  if not btnSpreminjanjeR.Enabled then Exit;
  if UporabiSQL and not dmGlaveRezervacij.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger) then Exit;
  dmDolocila.tblDolocila.Filtered := not dmPogodbe.PrikaziStorno;
//  if(RezervacijeNovaForma_prm) then
//  begin
//    if dlgRezervacijeNovo.Spreminjanje then
//      if not UporabiSQL then
//        dmGlaveRezervacij.tblGlaveRezervacij.Refresh
//      else
//        dmGlaveRezervacij.RefreshSQL;
//  end
//  else
//  begin
    if dlgRezervacije.Spreminjanje then
      if not UporabiSQL then
        dmGlaveRezervacij.tblGlaveRezervacij.Refresh
      else
        dmGlaveRezervacij.RefreshSQL;
//  end;
//  PoazurirajGumbeRezervacij;
  OdpriPopuste;
  OdpriPlacila;
//  if JePosebnaPogodba(dmPogodbe.tblPogodbeSTATUS.AsString) then
    PodajSkupajDol_Sob_Oseb;
end;

procedure TdlgPogodba.btnSpreminjanjeDolocilaClick(Sender: TObject);
begin
  if not btnSpreminjanjeDolocila.Enabled then Exit;
  if UporabiSQL and
     not dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger,dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
        Exit;

  if dmDolocila.DolociloJeStornirano then
    dlgDolocila.Vpogled
  else
    dlgDolocila.Spreminjanje;
  if not UporabiSQL then
    dmGlaveRezervacij.tblGlaveRezervacij.Refresh
  else
    dmGlaveRezervacij.RefreshSQLDol;
//  PoazurirajGumbeRezervacij;
  OdpriPopuste;
  OdpriPlacila;
//  if JePosebnaPogodba(dmPogodbe.tblPogodbeSTATUS.AsString) then
    PodajSkupajDol_Sob_Oseb;
end;

procedure TdlgPogodba.btnKopiranjeClick(Sender: TObject);

  procedure KopirajGlavoRezervacije;
  var
    Rez_id_org : integer;
  begin
    Rez_id_org := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];
    dmGlaveRezervacij.AktivnaRezerv := dmAIRezervacije.NovaSifra('REZERVACIJA_ID');

    dmsql.exec('INSERT INTO REZERVACIJA '+
                  '( REZERVACIJA_ID, OBRAT_ID, STATUS, DAT_REZERVACIJA, DAT_OPCIJA, PARTNER_ID, POGODBA_ID, '+
                  '  NAZIV_OSEBA, NAS_ULICA, POSTA_ID, NAS_POSTA, SPOL, OSEBA_ID, OPOMBA, NAC_OBRAC_PRO, '+
                  '  ZNE_PROVIZIJA1, ZNE_PROVIZIJA2, DATUM_UPDATE, TEL, FAX, EMAIL, ZZZS_ZDRAV, STAT_ZDRAV, '+
                  '  OPIS_ZDRAV, PARTICIPAC, STEVILO_DNI, DEL_FAKT_1, DEL_FAKT_2, DEL_FAKT_3, KONC_FAKT, DRZAVA_ID, '+
                  '  DOKUMENT, PLACILO_ID, NAS_ZNAK, PROC_AVANS, DAVCNASTEVILKA, DAT_ZDRAVNIK, NOSILEC_ID, ZNES_AVANS, '+
                  '  NAR_PARTNER_ID, BARVA, PODATKI, AMBULANTA, PODATKI2, TUJA_SIFRA, POT_DOKUMENT_1, POT_DOKUMENT_2, POT_DOKUMENT_3 ) '+
                  '( select '+IntToStr(dmGlaveRezervacij.AktivnaRezerv)+', OBRAT_ID, STATUS, DAT_REZERVACIJA, DAT_OPCIJA, PARTNER_ID, POGODBA_ID, '+
                  '  NAZIV_OSEBA, NAS_ULICA, POSTA_ID, NAS_POSTA, SPOL, OSEBA_ID, OPOMBA, NAC_OBRAC_PRO, '+
                  '  ZNE_PROVIZIJA1, ZNE_PROVIZIJA2, DATUM_UPDATE, TEL, FAX, EMAIL, ZZZS_ZDRAV, STAT_ZDRAV, '+
                  '  OPIS_ZDRAV, PARTICIPAC, STEVILO_DNI, DEL_FAKT_1, DEL_FAKT_2, DEL_FAKT_3, KONC_FAKT, DRZAVA_ID, '+
                  '  DOKUMENT, PLACILO_ID, NAS_ZNAK, PROC_AVANS, DAVCNASTEVILKA, DAT_ZDRAVNIK, NOSILEC_ID, ZNES_AVANS, '+
                  '  NAR_PARTNER_ID, BARVA, PODATKI, AMBULANTA, PODATKI2, TUJA_SIFRA, POT_DOKUMENT_1, POT_DOKUMENT_2, POT_DOKUMENT_3 '+
                  '  from REZERVACIJA '+
                  '  where REZERVACIJA_ID = '+IntToStr(Rez_id_org)+ ')', 'dbRecepc');

    dmSQL.Exec('insert INTO REZERV_POPUSTI (POG_REZ_ID, POPUST_ID, ODSTOTEK, ZNESEK, VALUTA_ID, POZICIJA) '+
                 '(select '+IntToStr(dmGlaveRezervacij.AktivnaRezerv)+', POPUST_ID, ODSTOTEK, ZNESEK, VALUTA_ID, POZICIJA '+
                  ' from REZERV_POPUSTI '+
                 ' where POG_REZ_ID='+IntToStr(Rez_id_org)+')', 'dbRecepc');

    dmGlaveRezervacij.tblGlaveRezervacij.Close;
    dmGlaveRezervacij.tblGlaveRezervacij.Open;
  end;

begin
  if not btnKopiranje.Enabled then Exit;
  if UporabiSQL and
     not dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger,dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
        Exit;

  dmDolocila.tblDolocila.GetCurrentRecord(dmDolocila.RecKopija);

  KopirajGlavoRezervacije;

//  if(RezervacijeNovaForma_prm) then
//  begin
//    if dlgRezervacijeNovo.KopirajPogDolocilo then
//      dmGlaveRezervacij.RefreshSQL;
//  end
//  else
//  begin
    if dlgRezervacije.KopirajPogDolocilo then
      dmGlaveRezervacij.RefreshSQL;
//  end;

  OdpriPopuste;
  OdpriPlacila;
//  if JePosebnaPogodba(dmPogodbe.tblPogodbeSTATUS.AsString) then
    PodajSkupajDol_Sob_Oseb;
end;

procedure TdlgPogodba.btnStornoClick(Sender: TObject);
var
  Tekst : string;
  R_id_prehod : integer;
begin
  if not btnStorno.Enabled then Exit;
  if Prevedi_prm then
    Tekst := 'Storno odredbe rezervacije ?'
  else
    Tekst := 'Storniram izbrano doloèilo ?';
  if MessageDlg(PrevedenTekst(Tekst), mtConfirmation, [mbYes, mbNo], 0) <> mrYes then Exit;
  if UporabiSQL and
     not dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger,dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
        Exit;
  dmDolocila.StorniranjeDolocila(R_id_prehod);
  if not UporabiSQL then
    dmGlaveRezervacij.tblGlaveRezervacij.Refresh
  else
    dmGlaveRezervacij.RefreshSQLDol;
//  PoazurirajGumbeRezervacij;
  OdpriPopuste;
  OdpriPlacila;
//  if JePosebnaPogodba(dmPogodbe.tblPogodbeSTATUS.AsString) then
    PodajSkupajDol_Sob_Oseb;
end;

procedure TdlgPogodba.btnBrisanjeRClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnBrisanjeR.Enabled then Exit;
  if UporabiSQL and not dmGlaveRezervacij.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger) then Exit;
  with dmGlaveRezervacij do begin
    if Prevedi_prm then
      Tekst := 'Potvrdi brisanje èitave rezervacije'
    else
      Tekst := 'Brišem celotno rezervacijo ?';

    SplosnoBrisanje(tblGlaveRezervacij,Tekst);
  end;
  if not UporabiSQL then
    dmGlaveRezervacij.tblGlaveRezervacij.Refresh
  else
    dmGlaveRezervacij.RefreshSQL;
//  PoazurirajGumbeRezervacij;
//  if JePosebnaPogodba(dmPogodbe.tblPogodbeSTATUS.AsString) then
    PodajSkupajDol_Sob_Oseb;
end;

procedure TdlgPogodba.btnBrowse1Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_1.AsString;
  if dmGlaveRezervacij.PodajImeDoc('P'+IntToStr(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger)+'_1', PotW) then begin
    if dmPogodbe.tblPogodbe.State=dsBrowse then
      dmPogodbe.tblPogodbe.Edit;
    dmPogodbe.tblPogodbePOT_DOKUMENT_1.AsString := PotW;
  end;
end;

procedure TdlgPogodba.btnBrowse2Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_2.AsString;
  if dmGlaveRezervacij.PodajImeDoc('P'+IntToStr(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger)+'_2', PotW) then begin
    if dmPogodbe.tblPogodbe.State=dsBrowse then
      dmPogodbe.tblPogodbe.Edit;
    dmPogodbe.tblPogodbePOT_DOKUMENT_2.AsString := PotW;
  end;
end;

procedure TdlgPogodba.btnBrowse3Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_3.AsString;
  if dmGlaveRezervacij.PodajImeDoc('P'+IntToStr(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger)+'_3', PotW) then begin
    if dmPogodbe.tblPogodbe.State=dsBrowse then
      dmPogodbe.tblPogodbe.Edit;
    dmPogodbe.tblPogodbePOT_DOKUMENT_3.AsString := PotW;
  end;
end;

procedure TdlgPogodba.btnBrowse4Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_4.AsString;
  if dmGlaveRezervacij.PodajImeDoc('P'+IntToStr(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger)+'_4', PotW) then begin
    if dmPogodbe.tblPogodbe.State=dsBrowse then
      dmPogodbe.tblPogodbe.Edit;
    dmPogodbe.tblPogodbePOT_DOKUMENT_4.AsString := PotW;
  end;
end;

procedure TdlgPogodba.btnBrowse5Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_5.AsString;
  if dmGlaveRezervacij.PodajImeDoc('P'+IntToStr(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger)+'_5', PotW) then begin
    if dmPogodbe.tblPogodbe.State=dsBrowse then
      dmPogodbe.tblPogodbe.Edit;
    dmPogodbe.tblPogodbePOT_DOKUMENT_5.AsString := PotW;
  end;
end;

procedure TdlgPogodba.btnBrowse6Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_6.AsString;
  if dmGlaveRezervacij.PodajImeDoc('P'+IntToStr(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger)+'_6', PotW) then begin
    if dmPogodbe.tblPogodbe.State=dsBrowse then
      dmPogodbe.tblPogodbe.Edit;
    dmPogodbe.tblPogodbePOT_DOKUMENT_6.AsString := PotW;
  end;
end;

procedure TdlgPogodba.PoazurirajGumbeRezervacij;

begin
  with dmGlaveRezervacij do
    btnSpreminjanjeR.Enabled := not (sqlGlaveRezervacij.BOF and sqlGlaveRezervacij.EOF);
  btnSpreminjanjeDolocila.Enabled := btnSpreminjanjeR.Enabled;
  btnKopiranje.Enabled := btnSpreminjanjeR.Enabled;
  btnBrisanjeR.Enabled := btnSpreminjanjeR.Enabled AND Privilegij_XX_OK;
  btnWord.Enabled := btnSpreminjanjeR.Enabled;
  btnMail.Enabled := btnSpreminjanjeR.Enabled;

  btnStorno.Enabled := btnSpreminjanjeR.Enabled and
                       (not dmGlaveRezervacij.DolociloJeStorniranoSQL) and PrivilegijOK;
end;

procedure TdlgPogodba.DBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_INSERT:
    begin
      btnNovaRClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeRClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      if btnSpreminjanjeR.Enabled then
        btnSpreminjanjeRClick(Sender)
      else
        btnNovaRClick(Sender);
      Key := 0;
    end;
  end;
end;

procedure TdlgPogodba.DBGrid2DblClick(Sender: TObject);
begin
  with dmGlaveRezervacij do
    if sqlGlaveRezervacij.EOF and sqlGlaveRezervacij.BOF then
    {if tblGlaveRezervacij.EOF and tblGlaveRezervacij.BOF then}
      btnNovaRClick(Sender)
    else
      btnSpreminjanjeRClick(Sender);
end;

procedure TdlgPogodba.edPartnerEnter(Sender: TObject);
begin
  P_ID_old := dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger;
end;

procedure TdlgPogodba.edPartnerExit(Sender: TObject);
begin
  if P_ID_old <> dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger then begin
    edNazivPartnerja.Clear;
    if dmPogodbe.PreveriPartnerja and
      (dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger>0) then begin
      edNazivPartnerja.Text := dmPartner.wstblPartnerNAZIV.AsString;
      dmPogodbe.tblPogodbeZNE_PROVIZIJA1.AsFloat := dmPartner.wstblPartnerPROVIZIJA.AsFloat;
      dmPogodbe.tblPogodbeNAC_OBRAC_PRO.AsFloat := dmPartner.wstblPartnerNAC_OBRACUN.AsFloat;

      try
        dmSQL.Exec('delete from POGODBA_POPUSTI where POGODBA_POPUSTI.POG_REZ_ID='+IntToStr(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger)+
                   ' and POGODBA_POPUSTI.POPUST_ID in (select PARTNER_POPUST.POPUST_ID from PARTNER_POPUST '+
                   'where PARTNER_POPUST.PARTNER_ID='+IntToStr(P_ID_old)+
                    ' and PART_GOST=0 and (OBRAT_ID is null OR OBRAT_ID = '+IntToStr(TekociObrat)+'))', 'dbRecepc');

        dmSQL.Exec('insert INTO POGODBA_POPUSTI (POG_REZ_ID, POPUST_ID, ODSTOTEK, POZICIJA) '+
                   '(select '+IntToStr(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger)+
                   ', POPUST_ID, ODSTOTEK,'+IntToStr(1)+' from PARTNER_POPUST '+
                   'where PARTNER_POPUST.PARTNER_ID='+IntToStr(dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger)+
                    ' and PART_GOST=0 and (OBRAT_ID is null OR OBRAT_ID = '+IntToStr(TekociObrat)+'))', 'dbRecepc');

        with frmPogPopust do begin
          sqlPopust.Close;
          sqlPopust.Open;
        end;
        PoazurirajGumbePopust;
      except
      end;
    end;
  end;
end;

procedure TdlgPogodba.edNarocnikExit(Sender: TObject);
begin
  edNazivNarocnika.Clear;
  if dmPogodbe.PreveriNarocnika and
    (dmPogodbe.tblPogodbeNAR_PARTNER_ID.AsInteger>0) then
    edNazivNarocnika.Text := dmPartner.wstblPartnerNAZIV.AsString;
end;

procedure TdlgPogodba.FormCreate(Sender: TObject);

  procedure PostaviVidnost;
  var
    I,T : integer;
  begin
    T := 2;
    for I:=0 to DBGrid2.Columns.Count-1 do
      if DBGrid2.Columns.Items[I].FieldName = 'TUJA_SIFRA' then
        T := I;

    DBGrid2.Columns[T].Visible := ShowTujaSifraRez_prm;
  end;


begin
{$IFDEF REC_PRODAJA}
  grdCenik.DataSource := dmCenik.dsCenik;
{$ENDIF}

  OnKeyPress := dlgOsnova.FormKeyPress;

  Potrdilo1.Visible := ObdelajPrejemek_prm OR PotrdiloVzorec_prm;
  Ponudba1.Visible := PonudbaVzorec_prm;
  N1.Visible := Poloznica_prm;
  Polonica1.Visible := Poloznica_prm;

  miObvestilo.Visible  := not PotrdiDolocilo_prm;

  Obvestilorezervacija1.Visible := PotrdiDolocilo_prm;
  Obvestilodoloilo1.Visible := PotrdiDolocilo_prm;
  Obvestilovsadoloila1.Visible := PotrdiDolocilo_prm;

  cbWEB.Visible := CheckWEB_prm;

  Label8.Visible := Recepcija_prm <> 'BLED_GHT';
  cbProvBN.Visible := Recepcija_prm <> 'BLED_GHT';
  Label9.Visible := Recepcija_prm <> 'BLED_GHT';
  edProvizija.Visible := Recepcija_prm <> 'BLED_GHT';
  Label13.Visible := Recepcija_prm <> 'BLED_GHT';

  cbcPrijavnina.Visible := SifPrijavnina_prm<>0;
  cbPrijavnina.Visible := SifPrijavnina_prm<>0;

  PostaviVidnost;

  pnlDokum.Visible := DokumentiWord_prm AND (DokumentiWordCnt_prm > 0);
  btnMail1.Visible := false; //pnlDokum.Visible AND (Recepcija_prm='BLED_GHT');
  btnMail2.Visible := false; //pnlDokum.Visible AND (Recepcija_prm='BLED_GHT');
  btnMail3.Visible := false; //pnlDokum.Visible AND (Recepcija_prm='BLED_GHT');
  btnMail4.Visible := false; //pnlDokum.Visible AND (Recepcija_prm='BLED_GHT');
  btnMail5.Visible := false; //pnlDokum.Visible AND (Recepcija_prm='BLED_GHT');
  btnMail6.Visible := false; //pnlDokum.Visible AND (Recepcija_prm='BLED_GHT');
  if pnlDokum.Visible then begin
    pnlDokum.Height := DokumentiWordCnt_prm * 22 + 4;

    dlgPogodba.Height := dlgPogodba.Height + pnlDokum.Height;
  end;


  {Panel12.Visible := AvansPogodba_prm;
  if not Panel12.Visible then
    Panel10.Height := 78;}

  btnOpomba.Visible := g_ModulOpombe;
end;


procedure TdlgPogodba.btnPartnerClick(Sender: TObject);
var
  Sif : LongInt;
  Naz : string;
begin
  if ListaPartnerjev(Sif,Naz) then
    with dmPogodbe do begin
      if tblPogodbe.State=dsBrowse then
        tblPogodbe.Edit;
      tblPogodbePOG_PARTNER_ID.AsInteger := Sif;
      edNazivPartnerja.Text := Naz;
      ActiveControl := edNarocnik;
    end;
end;

procedure TdlgPogodba.edPartnerKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Partner : Integer;
  Prov,Obr : Double;
  OK : boolean;
begin
  if Key = VK_F2 then
    begin
      btnPartnerClick(Self);
      Key := 0;
    end
  else if Key = VK_F4 then
    begin
            if NoviKreditor_prm then begin
              Key:=0;
              try
                if frmDodajPartner = nil then begin
                  frmDodajPartner:=TfrmDodajPartner.create(self);
                  Prevedi_formo(14, frmDodajPartner);
                end;

                Partner := dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger;
                if Partner = 0 then
                  OK := frmDodajPartner.VstaviPartnerja(TekociObrat,AppGlob.Uporabnik,Partner)
                else
                  OK := frmDodajPartner.VsebinaVstaviPartnerja(TekociObrat,AppGlob.Uporabnik,Partner);

                if OK then begin
                  if dmPogodbe.tblPogodbe.State=dsBrowse then
                    dmPogodbe.tblPogodbe.Edit;
                  dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger := Partner;
                  edNazivPartnerja.Text := NazivPartnerja(Partner);
                end;
              finally
                frmDodajPartner.Free;
                frmDodajPartner:=Nil;
              end;
            end;
    end
  else if Key = VK_F12 then
    begin
      if FrmPartnerSQL.IzbiraPartnerja(Partner) then
        begin
          dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger := Partner;
          edNazivPartnerja.Text := NazivPartnerja(Partner);
        end;
     Key := 0;
    end;
end;


procedure TdlgPogodba.btnNarocnikClick(Sender: TObject);
var
  Sif : LongInt;
  Naz : string;
begin
  if ListaPartnerjev(Sif,Naz) then
    with dmPogodbe do begin
      if tblPogodbe.State=dsBrowse then
        tblPogodbe.Edit;
      tblPogodbeNAR_PARTNER_ID.AsInteger := Sif;
      edNazivNarocnika.Text := Naz;
        ActiveControl := edDatum;
    end;
end;

procedure TdlgPogodba.edNarocnikKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Partner : Integer;
  OK : boolean;
begin
  if Key = VK_F2 then
    begin
      btnNarocnikClick(Self);
      Key := 0;
    end
  else if Key = VK_F4 then
    begin
            if NoviKreditor_prm then begin
              Key:=0;
              try
                if frmDodajPartner = nil then begin
                  frmDodajPartner:=TfrmDodajPartner.create(self);
                  Prevedi_formo(14, frmDodajPartner);
                end;

                Partner := dmPogodbe.tblPogodbeNAR_PARTNER_ID.AsInteger;
                if Partner = 0 then
                  OK := frmDodajPartner.VstaviPartnerja(TekociObrat,AppGlob.Uporabnik,Partner)
                else
                  OK := frmDodajPartner.VsebinaVstaviPartnerja(TekociObrat,AppGlob.Uporabnik,Partner);

                if OK then begin
                  if dmPogodbe.tblPogodbe.State=dsBrowse then
                    dmPogodbe.tblPogodbe.Edit;

                  dmPogodbe.tblPogodbeNAR_PARTNER_ID.AsInteger := Partner;
                  edNazivNarocnika.Text := NazivPartnerja(Partner);
                end;
              finally
                frmDodajPartner.Free;
                frmDodajPartner:=Nil;
              end;
            end;
    end
  else if Key = VK_F12 then
    begin
      if FrmPartnerSQL.IzbiraPartnerja(Partner) then
        begin
          dmPogodbe.tblPogodbeNAR_PARTNER_ID.AsInteger := Partner;
          edNazivNarocnika.Text := NazivPartnerja(Partner);
        end;
     Key := 0;
    end;
end;



procedure TdlgPogodba.btnDodajanjePopustClick(Sender: TObject);
begin
  if not btnDodajanjePopust.Enabled then Exit;

  with frmPogPopust do begin
    sqlPopust.Insert;
    sqlPopust['POG_REZ_ID'] := dmPogodbe.tblPogodbePOGODBA_ID.AsInteger;
    sqlPopust['POZICIJA'] := NovaPozicija_pop_pog(sqlPopustPOG_REZ_ID.AsInteger);

    if RecpGlob.KontrolaPogOce_prm AND (dmPogodbe.tblPogodbeSTATUS.AsString<>'L') AND (dmPogodbe.tblPogodbeSTATUS.AsString<>'C') AND
       (Destinacija_prm=0) AND (dmPogodbe.tblPogodbeOCE_STRM_ID.AsInteger<>0) then begin
      dmsql.query(KonvertSQL.Prevedi_SQL(
                  'select min(SM.STR_MESTO_ID) SM_ID '+
                   ' from DESTINACIJE D, STR_MESTO SM '+
                  ' where SM.STR_MESTO_ID between D.STRM_ID_OD and D.STRM_ID_DO '+
                    ' and SM.TIP_STR_MESTO = 14 '+
                    ' and coalesce(SM.V_UPORABI,0)<>2 '+
                    ' and D.DESTINACIJA_ID = '+IntToStr(dmPogodbe.tblPogodbeOCE_STRM_ID.AsInteger)),'DBRECEPC');
      if not dmsql.Prazno then
        PopObrat := dmsql.sql.fieldbyname('SM_ID').AsInteger
      else
        PopObrat := TekociObrat;
    end
    else
      PopObrat := TekociObrat;

    DodajanjePopusta;

    sqlPopust.Close;
    sqlPopust.Open;
  end;

  PoazurirajGumbePopust;
end;

procedure TdlgPogodba.btnSpreminjanjePopustClick(Sender: TObject);
begin
  if not btnSpreminjanjePopust.Enabled then Exit;

  with frmPogPopust do begin

    if RecpGlob.KontrolaPogOce_prm AND (dmPogodbe.tblPogodbeSTATUS.AsString<>'L') AND (dmPogodbe.tblPogodbeSTATUS.AsString<>'C') AND
       (Destinacija_prm=0) AND (dmPogodbe.tblPogodbeOCE_STRM_ID.AsInteger<>0) then begin
      dmsql.query(KonvertSQL.Prevedi_SQL(
                  'select min(SM.STR_MESTO_ID) SM_ID '+
                   ' from DESTINACIJE D, STR_MESTO SM '+
                  ' where SM.STR_MESTO_ID between D.STRM_ID_OD and D.STRM_ID_DO '+
                    ' and SM.TIP_STR_MESTO = 14 '+
                    ' and coalesce(SM.V_UPORABI,0)<>2 '+
                    ' and D.DESTINACIJA_ID = '+IntToStr(dmPogodbe.tblPogodbeOCE_STRM_ID.AsInteger)),'DBRECEPC');
      if not dmsql.Prazno then
        PopObrat := dmsql.sql.fieldbyname('SM_ID').AsInteger
      else
        PopObrat := TekociObrat;
    end
    else
      PopObrat := TekociObrat;

    SpreminjanjePopusta;

    sqlPopust.Close;
    sqlPopust.Open;
  end;

  PoazurirajGumbePopust;
end;

procedure TdlgPogodba.btnBrisanjePopustClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnBrisanjePopust.Enabled then Exit;

  if Prevedi_prm then
    Tekst := 'Potvrdi brisanje popusta'
  else
    Tekst := 'Brišem tekoèi popust ?';

  SplosnoBrisanje(frmPogPopust.sqlPopust,Tekst);
  PoazurirajGumbePopust;

end;

procedure TdlgPogodba.grdPopustDblClick(Sender: TObject);
begin
  with frmPogPopust do
    if sqlPopust.EOF and sqlPopust.BOF then
      btnDodajanjePopustClick(Sender)
    else
      btnSpreminjanjePopustClick(Sender);
end;

procedure TdlgPogodba.grdPopustKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      ModalResult := mrCancel;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnDodajanjePopustClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjePopustClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      btnSpreminjanjePopustClick(Sender);
      Key := 0;
    end;
  end;
end;

procedure TdlgPogodba.pnlPopProvEnter(Sender: TObject);
begin
  with dmPogodbe.tblPogodbe do
    if State<>dsBrowse then
      Post;
  btnCancel.Enabled := False;

end;

procedure TdlgPogodba.edProdajnikKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnProdajnikClick(Self);
      Key := 0;
    end
end;

procedure TdlgPogodba.btnProdajnikClick(Sender: TObject);
var
  Sif : LongInt;
  Naz : string;
begin
  if ListaOsebja(ID_Prodajnik_prm, Sif,Naz) then
    with dmPogodbe do begin
      if tblPogodbe.State=dsBrowse then
        tblPogodbe.Edit;
      tblPogodbeOSEBA_ID.AsInteger := Sif;
      edNazivProdajnik.Text := Naz;
    end;
end;

procedure TdlgPogodba.edProdajnikExit(Sender: TObject);
begin
  if ObvezenProdajnik_prm OR ObvezenProdajnikRez_prm OR (dmPogodbe.tblPogodbeOSEBA_ID.AsInteger>0) then begin
    if ObvezenProdajnik_prm OR ObvezenProdajnikRez_prm then
      edNazivProdajnik.Text := NazivOsebjaFunkcija(ID_Prodajnik_prm, dmPogodbe.tblPogodbeOSEBA_ID.AsInteger)
    else
      edNazivProdajnik.Text := NazivOsebja(dmPogodbe.tblPogodbeOSEBA_ID.AsInteger);
    if edNazivProdajnik.Text='' then
      ActiveControl := edProdajnik;
  end;
end;

procedure TdlgPogodba.Memo1Change(Sender: TObject);
begin
  if dmPogodbe.tblPogodbe.State=dsBrowse then
    dmPogodbe.tblPogodbe.Edit;
end;

procedure TdlgPogodba.cbObracTTChange(Sender: TObject);
begin
  if dmPogodbe.tblPogodbe.State=dsBrowse then
    dmPogodbe.tblPogodbe.Edit;

  dmPogodbe.tblPogodbeNAC_OBR_TT.AsInteger := cbObracTT.ItemIndex;
end;

procedure TdlgPogodba.cbPrijavninaChange(Sender: TObject);
begin
  if dmPogodbe.tblPogodbe.State=dsBrowse then
    dmPogodbe.tblPogodbe.Edit;

  if cbPrijavnina.ItemIndex = 0 then
    cbPrijavnina.ItemIndex := 1;

  dmPogodbe.tblPogodbePRIJAVNINA.AsInteger := cbPrijavnina.ItemIndex;
end;

procedure TdlgPogodba.cbcPrijavninaClick(Sender: TObject);
begin
  if (not cbcPrijavnina.Visible) OR Init then
    Exit;

  if dmPogodbe.tblPogodbe.State=dsBrowse then
    dmPogodbe.tblPogodbe.Edit;

  if cbcPrijavnina.Checked then begin

    if dmPogodbe.tblPogodbeTIP_GOST_ID.AsInteger <> 0 then begin

      dmsql.query(KonvertSQL.Prevedi_SQL(
                  'SELECT PRIJAVNINA FROM TIP_GOST '+
                  'WHERE TIP_GOST_ID='+IntToStr(dmPogodbe.tblPogodbeTIP_GOST_ID.AsInteger)),'DBRECEPC');

      if not dmsql.Prazno then begin

        if dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger = 2  then begin // agencija, ko je TT na  prostem raèunu
          if dmPogodbe.tblPogodbeNAC_OBR_TT.AsInteger = 1 then
            dmPogodbe.tblPogodbePRIJAVNINA.AsInteger := 2
          else
            dmPogodbe.tblPogodbePRIJAVNINA.AsInteger := 1;
        end
        else
          dmPogodbe.tblPogodbePRIJAVNINA.AsInteger := dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger + 1;
      end
      else
        dmPogodbe.tblPogodbePRIJAVNINA.AsInteger := 1;


    end
    else
      dmPogodbe.tblPogodbePRIJAVNINA.AsInteger := 1;
  end
  else begin
    dmPogodbe.tblPogodbePRIJAVNINA.AsInteger := 0;
  end;
  cbPrijavnina.ItemIndex := dmPogodbe.tblPogodbePRIJAVNINA.AsInteger;
  cbPrijavnina.Enabled := dmPogodbe.tblPogodbePRIJAVNINA.AsInteger > 0;
end;

procedure TdlgPogodba.cbProvBNChange(Sender: TObject);
begin
  if dmPogodbe.tblPogodbe.State=dsBrowse then
    dmPogodbe.tblPogodbe.Edit;

  dmPogodbe.tblPogodbeNAC_OBRAC_PRO.AsInteger := cbProvBN.ItemIndex;
end;

procedure TdlgPogodba.PodajSkupajDol_Sob_Oseb;
var
  R,D,S,O, V : integer;
  Stavek : string;
begin
  R := 0;
  D := 0;
  S := 0;
  O := 0;

  try
    Stavek := 'SELECT COUNT(distinct REZERVACIJA_ID) as Rez, COUNT(DOLOCILO_ID) as Dol, SUM(KOLIKO_SOB) as Sob, SUM(KOLIKO_OSEB) as Oseb ' +
                'FROM REZERV_DOLOCILA '+
               'WHERE nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
                ' and POGODBA_ID = '+IntToStr(dmPogodbe.tblPogodbePOGODBA_ID.AsInteger);

    if not dmPogodbe.PrikaziVseRez then begin
      Stavek := Stavek + ' and REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(dmPogodbe.DatumOd);
      if dmPogodbe.DatumDo  <> 0 then
        Stavek := Stavek + ' and REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(dmPogodbe.DatumDo);
    end;


    dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek),'dbRecepc');
    if not dmSQL.Prazno then begin
      R := dmSQL.SQL.FieldByName('Rez').AsInteger;
      D := dmSQL.SQL.FieldByName('Dol').AsInteger;
      S := dmSQL.SQL.FieldByName('Sob').AsInteger;
      O := dmSQL.SQL.FieldByName('Oseb').AsInteger;
    end;
  except
  end;

  SumRez.Caption := IntToStr(R);
  SumDol.Caption := IntToStr(D);
  SumSob.Caption := IntToStr(S);
  SumOseb.Caption := IntToStr(O);
  {VredRez.Caption := FormatFloat('###,###,##0.00',
                                 dmDolocila.PodajVrednostRezervacije(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger,0, 0, V));}

end;

procedure TdlgPogodba.btnWordClick(Sender: TObject);
begin
  if not btnWord.Enabled then Exit;
  E_mail := false;
  if UporabiSQL and
     not dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger,dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
        Exit;
  with Sender as TBitBtn do
    popWord.Popup(dlgPogodba.Left+Left+3,dlgPogodba.Top+PageControl1.Top+Top+Height+48);
end;

procedure TdlgPogodba.btn_W1Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_1.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgPogodba.btn_W2Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_2.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgPogodba.btn_W3Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_3.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgPogodba.btn_W4Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_4.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgPogodba.btn_W5Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_5.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgPogodba.btn_W6Click(Sender: TObject);
var
  PotW : string;
begin
  PotW := dmPogodbe.tblPogodbePOT_DOKUMENT_6.AsString;

  if PotW <> '' then
    PrikaziDokumentWord(PotW);
end;

procedure TdlgPogodba.btnMailClick(Sender: TObject);
begin
  if not btnMail.Enabled then Exit;
  E_mail := true;
  if UporabiSQL and
     not dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger,dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
        Exit;
  with Sender as TBitBtn do
    popWord.Popup(dlgPogodba.Left+Left+3,dlgPogodba.Top+PageControl1.Top+Top+Height+48);
end;

procedure TdlgPogodba.dsDataChange(Sender: TObject; Field: TField);
begin
  PoazurirajGumbeRezervacij;
end;


procedure TdlgPogodba.miObvestiloClick(Sender: TObject);
begin
  dmDolocila.IzpisVWord(1,0, false,E_mail);
end;

procedure TdlgPogodba.Obvestilorezervacija1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(1,0, false,E_mail);
end;

procedure TdlgPogodba.Obvestilodoloilo1Click(Sender: TObject);
begin
  if dmDolocila.tblDolocilaSTATUS.AsString <> 'S' then
    dmDolocila.IzpisVWord(1,1, false,E_mail);
end;

procedure TdlgPogodba.Obvestilovsadoloila1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(1,2, false,E_mail);
end;

procedure TdlgPogodba.Ponudba1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(4,0, false,E_mail);
end;

procedure TdlgPogodba.miOpozoriloClick(Sender: TObject);
begin
  dmDolocila.IzpisVWord(2,0, false,E_mail);
end;

procedure TdlgPogodba.Potrdilo1Click(Sender: TObject);
begin
  dmDolocila.IzpisVWord(3,0, false,E_mail);
end;

procedure TdlgPogodba.Polonica1Click(Sender: TObject);
begin
  dmDolocila.IzpisPoloznice(1, false);
end;

procedure TdlgPogodba.btnTiskajClick(Sender: TObject);
begin
  try
    if frmIzpisRezervacij = nil then begin
      frmIzpisRezervacij:=TfrmIzpisRezervacij.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzpisRezervacij');
      Prevedi_formo(14, frmIzpisRezervacij);
    end;

    TiskajRezervacije(1);
  finally
    frmIzpisRezervacij.Free;
    frmIzpisRezervacij:=Nil;
  end;
end;

procedure TdlgPogodba.BitBtn2Click(Sender: TObject);
var
  ImeDat, Tekst : string;
begin
  dmGlaveRezervacij.RacunajPromet := true;
  try
    if Prevedi_prm then
      Tekst := 'Radnja je završena!'
    else
      Tekst := 'Postopek je zakljuèen!';

    if IzbiraPoti_prm then begin
      if dmGlaveRezervacij.PodajImeExcel(PotGosti_prm, 'SEZNAM_REZERVACIJ_POGODBE', ImeDat) then begin
        SaveToAscii(dmGlaveRezervacij.sqlGlaveRezervacij,ImeDat,true,true);
        MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbOk],0);
      end;
    end
    else begin
      SaveToAscii(dmGlaveRezervacij.sqlGlaveRezervacij,PotGosti_prm+'SEZNAM_REZERVACIJ_POGODBE.CSV',true,true);
      MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbOk],0);
    end;

  except
  end;
  dmGlaveRezervacij.RacunajPromet := false;
end;

procedure TdlgPogodba.cbVrstaCChange(Sender: TObject);
begin
  if Init then Exit;

  if dmPogodbe.tblPogodbe.State=dsBrowse then
    dmPogodbe.tblPogodbe.Edit;

  dmPogodbe.tblPogodbeCENIK_ID.AsInteger := sqlCenikiCENIK_ID.AsInteger;
end;

procedure TdlgPogodba.cbDestinacijeChange(Sender: TObject);
begin
  if Init then Exit;

  if dmPogodbe.tblPogodbe.State=dsBrowse then
    dmPogodbe.tblPogodbe.Edit;

  if RecpGlob.KontrolaPogOce_prm AND (dmPogodbe.tblPogodbeSTATUS.AsString<>'L') AND (dmPogodbe.tblPogodbeSTATUS.AsString<>'C') AND (Destinacija_prm=0) then
    dmPogodbe.tblPogodbeOCE_STRM_ID.AsInteger := sqlDestinacijeDESTINACIJA_ID.AsInteger;
end;

procedure TdlgPogodba.edTGExit(Sender: TObject);
var
  NacObrac,vrstacenik:integer;
begin
  edNazivTG.Clear;
  if dmPogodbe.Preveri_TG and
    (dmPogodbe.tblPogodbeTIP_GOST_ID.AsInteger>0) then
    if ActiveControl <> edTG then
      edNazivTG.Text := NazivTipaGosta(dmPogodbe.tblPogodbeTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
end;

procedure TdlgPogodba.edTGKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnTGClick(Self);
      Key := 0;
    end;
end;

procedure TdlgPogodba.btnTGClick(Sender: TObject);
var sifra:integer;
    naziv:string;
begin
  if ListaTipovGosta(0,0, sifra,naziv) then begin
    with dmPogodbe do begin
      if tblPogodbe.State=dsBrowse then
        tblPogodbe.Edit;
      tblPogodbe['TIP_GOST_ID']:=Sifra;
      edNazivTG.Text := Naziv;
    end;
  end;
end;

procedure TdlgPogodba.edTPExit(Sender: TObject);
var
  vrstacenik:integer;
begin
  edNazivTP.Clear;
  if dmPogodbe.Preveri_TP and
    (dmPogodbe.tblPogodbeTIP_PROGRAM_ID.AsInteger>0) then
    if ActiveControl <> edTP then
      edNazivTP.Text := NazivTipaPrograma(dmPogodbe.tblPogodbeTIP_PROGRAM_ID.AsInteger,vrstacenik);
end;

procedure TdlgPogodba.edTPKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnTPClick(Self);
      Key := 0;
    end;
end;

procedure TdlgPogodba.btnTPClick(Sender: TObject);
var sifra:integer;
    naziv:string;
begin
  if ListaTipovProgramov(0,dmPogodbe.tblPogodbeTIP_GOST_ID.AsInteger, sifra,naziv) then begin
    with dmPogodbe do begin
      if tblPogodbe.State=dsBrowse then
        tblPogodbe.Edit;
      tblPogodbe['TIP_PROGRAM_ID']:=Sifra;
      edNazivTP.Text := Naziv;
    end;
  end;
end;

procedure TdlgPogodba.edPKExit(Sender: TObject);
begin
  edNazivPK.Clear;
  if dmPogodbe.Preveri_PK and
    (dmPogodbe.tblPogodbeTIP_PK_ID.AsInteger>0) then
    if ActiveControl <> edPK then
      edNazivPK.Text := NazivProdKanal(dmPogodbe.tblPogodbeTIP_PK_ID.AsInteger);
end;

procedure TdlgPogodba.edPKKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnPKClick(Self);
      Key := 0;
    end;
end;

procedure TdlgPogodba.btnPKClick(Sender: TObject);
var sifra:integer;
    naziv:string;
begin
  if ListaProdKanalov(0,dmPogodbe.tblPogodbeTIP_GOST_ID.AsInteger,dmPogodbe.tblPogodbeTIP_PROGRAM_ID.AsInteger, sifra,naziv) then begin
    with dmPogodbe do begin
      if tblPogodbe.State=dsBrowse then
        tblPogodbe.Edit;
      tblPogodbe['TIP_PK_ID']:=Sifra;
      edNazivPK.Text := Naziv;
    end;
  end;
end;

procedure TdlgPogodba.btnDodajanjePlacilaClick(Sender: TObject);
begin
  if not btnDodajanjePlacila.Enabled then Exit;

  with dmPlacilaRez do begin
    sqlPlacila.Insert;
    sqlPlacila['POGODBA_ID'] := dmPogodbe.tblPogodbePOGODBA_ID.AsInteger;
    if dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger<>0 then
      sqlPlacila['TIP_PLACILO_ID'] := AvansDZ_prm
    else
      sqlPlacila['TIP_PLACILO_ID'] := AvansDNZ_prm;
    sqlPlacila['PARTNER_ID'] := dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger;

    frmPlacilaRez.DodajanjePlacila;

    sqlPlacila.Close;
    sqlPlacila.Open;
  end;

  PoazurirajGumbePlacil;

end;

procedure TdlgPogodba.btnSpreminjanjePlacilaClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnSpreminjanjePlacila.Enabled then Exit;

  if (Obdelaj_EMA_prm OR Obdelaj_ICE_prm) AND
     (dmPlacilaRez.sqlPlacilaSTEVILKA_RACUNA_EMA.AsInteger<>0) AND
     (dmPogodbe.tblPogodbeSTATUS.AsString<>'L') AND (dmPogodbe.tblPogodbeSTATUS.AsString<>'C') then
    Exit;


  if AvansJeRacun_prm then begin
    try
      if frmAvans = nil then begin
        frmAvans:=TfrmAvans.create(self);
      end;

      frmAvans.ShowModal;

    finally
      frmAvans.Free;
      frmAvans:=Nil;
    end;

    with dmPlacilaRez do begin
      sqlPlacila.Close;
      sqlPlacila.Open;
    end;
    PoazurirajGumbePlacil;
    Exit;
  end;

  if (dmPogodbe.tblPogodbeSTATUS.AsString='L') OR (dmPogodbe.tblPogodbeSTATUS.AsString='C') then begin
    try
      if frmPog_Pavsali = nil then begin
        frmPog_Pavsali:=TfrmPog_Pavsali.create(self);
      end;

      frmPog_Pavsali.ShowModal;

    finally
      frmPog_Pavsali.Free;
      frmPog_Pavsali:=Nil;
    end;

    Exit;
  end;

  if (dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger <> 0) OR
     ( (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 1) AND
       (dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime < Date) ) then begin
    if Prevedi_prm then
      SplosnaNapaka('Akontaciju veè obuhvaèa raèun. Promjena nije dozvoljena !')
    else
      SplosnaNapaka('Akontacija je obraèunana. Spreminjanje ni možno !');

    if AvansJeRacun_prm then begin
      if Prevedi_prm then
        Tekst := 'Potvrdi izpis raèuna'
      else
        Tekst := 'Potrdi ponovni izpis raèuna';

    //  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    //    IzisiRacun;
    end;

    Exit;
  end;

  frmPlacilaRez.SpreminjanjePlacila;
  with dmPlacilaRez do begin
    sqlPlacila.Close;
    sqlPlacila.Open;
  end;
  PoazurirajGumbePlacil;
end;

function StatusRacunaOK(Rac : LongInt) : boolean;
begin
  Result := false;
  try
    dmSQL.Query('SELECT STATUS FROM RACUNI '+
                 'WHERE RACUN_ID = '+IntToStr(Rac),'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('STATUS').AsInteger = 1;
  except
  end;
end;

procedure TdlgPogodba.btnBrisanjePlacilaClick(Sender: TObject);
var
  OK : boolean;
  TipKartice: String;
  Tekst : string;
begin
  if not btnBrisanjePlacila.Enabled then
    Exit;

  if (AvansJeRacun_prm AND StatusRacunaOK(dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger) AND
       ( (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 0) OR
         (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 1)
       )
     ) OR
     ((not AvansJeRacun_prm) AND
       (dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger = 0) AND
       ( (dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 0) OR
         ((dmPlacilaRez.sqlPlacilaSTATUS.AsInteger = 1) AND
          (dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime > Date))
       )
     ) then begin

    if AvansJeRacun_prm AND (dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger <> 0) then begin
      if Prevedi_prm then
        Tekst := 'Potvrdi storno uplate'
      else
        Tekst := 'Storniranje tekoèega plaèila ?';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        dmPlacilaRez.StornoPlacila;
      //  IzisiRacun;
        with dmPlacilaRez do begin
          sqlPlacila.Close;
          sqlPlacila.Open;
        end;
      end;
    end
    else begin

      if (Recepcija_prm='CATEZ') then begin
        if ((dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansDZ_prm) OR
            (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansDB_prm) OR
            (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansDNZ_prm)) AND (not Privilegij_XX_OK) then begin
          SplosnaNapaka('Brisanje ni dovoljeno !');
          Exit;
        end;
      end;


      OK := true;
      if (Obdelaj_EMA_prm OR Obdelaj_ICE_prm) AND (dmPlacilaRez.sqlPlacilaSTEVILKA_RACUNA_EMA.AsInteger<>0) then begin
        if Prevedi_prm then
          Tekst := 'Potvrdi stornaciju KARTIÈNE UPLATA'
        else
          Tekst := 'Potrdi storniranje KARTIÈNEGA PLAÈILA';
        OK := Application.MessageBox(PChar(PrevedenTekst(Tekst)), PChar(PrevedenTekst('Storno')),
                                     MB_ICONINFORMATION+MB_YESNO) = IDYES;

        if OK then begin
//          if(RezervacijeNovaForma_prm)
//          then dlgRezervacijeNovo.Enabled := false
//          else
          dlgRezervacije.Enabled := false;

          if Obdelaj_ICE_prm then
            OK := ObdelajStorno_ICE(IniDat_ICE_prm, IntToStr(dmPlacilaRez.sqlPlacilaOBRAT_ID.AsInteger)+' REZ:'+IntToStr(dmPlacilaRez.sqlPlacilaREZERVACIJA_ID.AsInteger),
                                    dmPlacilaRez.sqlPlacilaSTEVILKA_RACUNA_EMA.AsString,
                                    dmPlacilaRez.sqlPlacilaREZERVACIJA_ID.AsInteger,
                                    dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat, VodilnaValuta_prm,
                                    St_POS_prm, dmPlacilaRez.sqlPlacilaOSEBA_ID.AsInteger);

          {else if Obdelaj_EMA_prm then
            OK := ObdelajStorno_EMA(tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger,
                                    tblRacuni_placPOZICIJA.AsInteger,
                                    tblRacuni_placOSEBA_ID.AsInteger,
                                    tblRacuni_placZNESEK.AsFloat);}

//          if(RezervacijeNovaForma_prm)
//          then dlgRezervacijeNovo.Enabled := true
//          else
          dlgRezervacije.Enabled := true;

          if OK then
            dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                             'STORNIRANJE KARTIÈNEGA PLAÈILA - REZ:'+
                             IntToStr(dmPlacilaRez.sqlPlacilaREZERVACIJA_ID.AsInteger)+
                             ' - ' + dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+
                             ' - ' + dmPlacilaRez.sqlPlacilaNaziv_placila.Value+' '+
                             FormatFloat('###,###,##0.00',dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat));
        end;
      end;

      if OK then begin
        if Prevedi_prm then
          Tekst := 'Potvrdi brisanje uplate'
        else
          Tekst := 'Brišem tekoèe plaèilo ?';
        SplosnoBrisanje(dmPlacilaRez.sqlPlacila,Tekst);
      end;
    end;
    PoazurirajGumbePlacil;
  end
  else begin
    if Prevedi_prm then
      SplosnaNapaka('Akontaciju veè obuhvaèa raèun. Brisanje nije dozvoljeno !')
    else
      SplosnaNapaka('Akontacija je obraèunana. Brisanje ni možno !');
  end;
end;

procedure TdlgPogodba.grdPlacilaDblClick(Sender: TObject);
begin
  with dmPlacilaRez do
    if sqlPlacila.EOF and sqlPlacila.BOF then
      btnDodajanjePlacilaClick(Sender)
    else
      btnSpreminjanjePlacilaClick(Sender);
end;

procedure TdlgPogodba.grdPlacilaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      ModalResult := mrCancel;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnDodajanjePlacilaClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjePlacilaClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      btnSpreminjanjePlacilaClick(Sender);
      Key := 0;
    end;
  end;
end;

procedure TdlgPogodba.cbVsiClick(Sender: TObject);
begin
  dmPogodbe.PrikaziVseRez := cbVsi.Checked;

  edDatumOd.Enabled := not cbVsi.Checked;
  edDatumDo.Enabled := not cbVsi.Checked;

{  PrikaziStorno : boolean;
    DatumOd, DatumDo : TDateTime;
 }
end;

procedure TdlgPogodba.edDatumOdExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  try
    Datum := Int(StrToDate(edDatumOd.Text));
    dmPogodbe.DatumOd := Datum;

{   if FDatumDo < FDatumOd then begin
      FDatumDo := FDatumOd;
      edDatumDo.Text := DateToStr(FDatumDo);
    end;}
  except
    SplosnaNapaka('Napaèen datum !');
    ActiveControl := edDatumOd;
  end;
end;

procedure TdlgPogodba.edDatumDoExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  try
    Datum := Int(StrToDate(edDatumDo.Text));
    dmPogodbe.DatumDo := Datum;

{   if FDatumDo < FDatumOd then begin
      FDatumDo := FDatumOd;
      edDatumDo.Text := DateToStr(FDatumDo);
    end;}
  except
    edDatumDo.Text := '';
    dmPogodbe.DatumDo := 0;
  end;
end;

procedure TdlgPogodba.cbStornoClick(Sender: TObject);
begin
  dmPogodbe.PrikaziStorno := cbStorno.Checked;
end;

procedure TdlgPogodba.DBGrid2Enter(Sender: TObject);
begin
  dmGlaveRezervacij.PostaviRangeIzPogodbe;
  PodajSkupajDol_Sob_Oseb;
end;

procedure TdlgPogodba.cbNacObrChange(Sender: TObject);
begin
  if dmPogodbe.tblPogodbe.State=dsBrowse then
    dmPogodbe.tblPogodbe.Edit;

  dmPogodbe.tblPogodbeNAC_OBR.AsInteger := cbNacObr.ItemIndex;
end;

procedure TdlgPogodba.cbInretvalChange(Sender: TObject);
begin
  if dmPogodbe.tblPogodbe.State=dsBrowse then
    dmPogodbe.tblPogodbe.Edit;

  dmPogodbe.tblPogodbeINTERVAL_OBR.AsInteger := cbInretval.ItemIndex;
end;

procedure TdlgPogodba.cbMaxDatClick(Sender: TObject);
begin
  if dmPogodbe.tblPogodbe.State=dsBrowse then   { !!! Igor 23.09.2016 !!! }
    dmPogodbe.tblPogodbe.Edit;

  if cbMaxDat.Checked then begin
    if SaveMaxDat <> 0 then
      dmPogodbe.tblPogodbeDAT_MAX_VPIS.AsDateTime := SaveMaxDat
    else
      dmPogodbe.tblPogodbeDAT_MAX_VPIS.AsDateTime := dmPogodbe.tblPogodbeDAT_VELJ_DO.AsDateTime;
  end
  else
    dmPogodbe.tblPogodbe['DAT_MAX_VPIS'] := null;
  DBEdit5.Enabled := cbMaxDat.Checked;
end;

procedure TdlgPogodba.edDNExit(Sender: TObject);
begin
  edNazivDN.Clear;
  if dmPogodbe.Preveri_DN and
    (dmPogodbe.tblPogodbeDN_AI.AsInteger>0) then
    if ActiveControl <> edDN then
      edNazivDN.Text := NazivDelovniNalog(dmPogodbe.tblPogodbeDN_AI.AsInteger);
end;

procedure TdlgPogodba.edDNKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnDNClick(Self);
      Key := 0;
    end;
end;

procedure TdlgPogodba.btnDNClick(Sender: TObject);
var sifra,P_id:integer;
    naziv:string;
begin
  if ListaDelovniNalog(2,
                       dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger,
                       dmPogodbe.tblPogodbeDAT_VELJ_OD.AsDateTime,
                       dmPogodbe.tblPogodbeDAT_VELJ_DO.AsDateTime,
                       sifra,P_id,naziv) then begin
    with dmPogodbe do begin
      if tblPogodbe.State=dsBrowse then
        tblPogodbe.Edit;
      tblPogodbe['DN_AI']:=Sifra;
      edNazivDN.Text := Naziv;
    end;
  end;
end;

procedure TdlgPogodba.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if ModalResult=mrOK then
    CanClose := dmPogodbe.PreveriPodatke;
end;

end.



