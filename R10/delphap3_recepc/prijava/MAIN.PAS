unit Main;

interface

uses
  SysUtils, Windows,Variants, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, Menus, ComCtrls, System.Actions,
  Vcl.ActnList, Vcl.CategoryButtons, Vcl.WinXCtrls, Vcl.Imaging.pngimage,
  System.ImageList, Vcl.ImgList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TMainForm = class(TForm)
    MainMenu: TMainMenu;
    StatusLine: TStatusBar;
    pnlToolbar: TPanel;
    Prijava1: TMenuItem;
    Premestitve1: TMenuItem;
    ifranti1: TMenuItem;
    Gosti1: TMenuItem;
    Nova1: TMenuItem;
    Sobe1: TMenuItem;
    Ohranitevprijave1: TMenuItem;
    Premestitevgosta1: TMenuItem;
    Dodatnestoritve1: TMenuItem;
    zagosta1: TMenuItem;
    P1: TMenuItem;
    Prekolistesob1: TMenuItem;
    PregledvsebineGosta1: TMenuItem;
    cbObrat: TComboBox;
    Obroki1: TMenuItem;
    Prekogosta1: TMenuItem;
    Prekolistesob2: TMenuItem;
    N1: TMenuItem;
    Stornoprijave1: TMenuItem;
    Prekorezervcije1: TMenuItem;
    Ponovnaprijava1: TMenuItem;
    Selitevmedobrati1: TMenuItem;
    Kasnejiprihod1: TMenuItem;
    N2: TMenuItem;
    Kasnejespremembe1: TMenuItem;
    Prekolistegostov1: TMenuItem;
    Prekolistesob3: TMenuItem;
    Predpripravakljuev1: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    Spremembadogodka1: TMenuItem;
    Prekolisteprostoriv1: TMenuItem;
    Prekolistegostov2: TMenuItem;
    Prijavadogodka1: TMenuItem;
    N5: TMenuItem;
    Prijavanovegadogodka1: TMenuItem;
    Praznaprijavnica1: TMenuItem;
    PZprijavnica1: TMenuItem;
    PZ1: TMenuItem;
    IzgubaPZkartice1: TMenuItem;
    OdjavaPZgosta1: TMenuItem;
    Prenoskaplijmedgosti1: TMenuItem;
    PostavitevPZzlati1: TMenuItem;
    N6: TMenuItem;
    PZgostpopust1: TMenuItem;
    Nakupzlategalanstva1: TMenuItem;
    Popresojivodstva1: TMenuItem;
    Povabilovzlatistatus1: TMenuItem;
    N7: TMenuItem;
    Zdruevanjegostov1: TMenuItem;
    btnClose: TButton;
    ActionList1: TActionList;
    actNovaPrijava: TAction;
    actOhraniPrijavo: TAction;
    actPrijavaRezervacija: TAction;
    actPrijavaPonovno: TAction;
    actSelitevObrat: TAction;
    actPrihodKasneje: TAction;
    actKljuciPriprava: TAction;
    actPremestGosti: TAction;
    actPremestSobe: TAction;
    actPremestKasnejeGosti: TAction;
    actPremestKasnejeSobe: TAction;
    actDodatneGosti: TAction;
    actDodatneSobe: TAction;
    actObrokiGosti: TAction;
    actObrokiSobe: TAction;
    actGosti: TAction;
    actGostiVsebina: TAction;
    actPrijavnicaPrazna: TAction;
    actPrijavaStorno: TAction;
    actGostiZdruzevanje: TAction;
    actDogodekprijava: TAction;
    actDogodekLGosti: TAction;
    actPZprijavnica: TAction;
    actPZgostpopust: TAction;
    actPZizgubaKartice: TAction;
    actPZodjava: TAction;
    actPZnakupZlatoClanstvo: TAction;
    actPZvabiloZlatoClanstvo: TAction;
    actPZvodstvoZlatoClanstvo: TAction;
    actPZprenosKapljic: TAction;
    SV: TSplitView;
    catMenuItems: TCategoryButtons;
    pnlMain: TPanel;
    imgMenu: TImage;
    actClose: TAction;
    actDogodekLprostor: TAction;
    imlIcons: TImageList;
    PZprenoskapljicizvendruine1: TMenuItem;
    Action1: TAction;
    actPZNarociFizicnoKartico: TAction;
    PZNarociFizicnoKartico1: TMenuItem;
    tocke: TFDStoredProc;  { &Tile }
    procedure actCloseExecute(Sender: TObject);
    procedure actDodatneGostiExecute(Sender: TObject);
    procedure actDodatneSobeExecute(Sender: TObject);
    procedure actDogodekLGostiExecute(Sender: TObject);
    procedure actDogodekLprostorExecute(Sender: TObject);
    procedure actDogodekprijavaExecute(Sender: TObject);
    procedure actGostiExecute(Sender: TObject);
    procedure actGostiVsebinaExecute(Sender: TObject);
    procedure actGostiZdruzevanjeExecute(Sender: TObject);
    procedure actKljuciPripravaExecute(Sender: TObject);
    procedure actNovaPrijavaExecute(Sender: TObject);
    procedure actObrokiGostiExecute(Sender: TObject);
    procedure actObrokiSobeExecute(Sender: TObject);
    procedure actOhraniPrijavoExecute(Sender: TObject);
    procedure actPremestGostiExecute(Sender: TObject);
    procedure actPremestKasnejeGostiExecute(Sender: TObject);
    procedure actPremestKasnejeSobeExecute(Sender: TObject);
    procedure actPremestSobeExecute(Sender: TObject);
    procedure actPrihodKasnejeExecute(Sender: TObject);
    procedure actPrijavaPonovnoExecute(Sender: TObject);
    procedure actPrijavaRezervacijaExecute(Sender: TObject);
    procedure actPrijavaStornoExecute(Sender: TObject);
    procedure actPrijavnicaPraznaExecute(Sender: TObject);
    procedure actPZgostpopustExecute(Sender: TObject);
    procedure actPZizgubaKarticeExecute(Sender: TObject);
    procedure actPZnakupZlatoClanstvoExecute(Sender: TObject);
    procedure actPZodjavaExecute(Sender: TObject);
    procedure actPZprenosKapljicExecute(Sender: TObject);
    procedure actPZprijavnicaExecute(Sender: TObject);
    procedure actPZvabiloZlatoClanstvoExecute(Sender: TObject);
    procedure actPZvodstvoZlatoClanstvoExecute(Sender: TObject);
    procedure actSelitevObratExecute(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ShowHint(Sender: TObject);
    procedure Sobe1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure imgMenuClick(Sender: TObject);
    procedure PZprenoskapljicizvendruine1Click(Sender: TObject);
    procedure actPZNarociFizicnoKarticoExecute(Sender: TObject);
  private
    Procedure PripraviBMformo(pforma : Tform);
    procedure VpisiCRM_opombo(st_g:double; Opomba:string);
    procedure Izpisi_Izjavo(ID,JS:integer; Parametri:Variant);
    procedure PostavitevZlati(ID : integer);
    procedure FormoVpanelo(Sender:Tform);
    procedure FormoIzpanele(Sender:Tform);
    procedure PostaviBurgerMenu;
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

uses
  IniFiles, AppGlob,
  DialogPrijave,
  Globals, RecpGlob, UnitListeREC, DialogGosti, DataGosti, DataPrijava,
  DialogDodatneStoritve, DataSQL, DialogObroki,
  Global_params, DialogDodajStoritev, FormSeznamRez, DialogSelitevObrata,
  FormPripravaKartPrij, FormDodajPripravaKartPrij, DataPremestitve,
  DialogPrijavaDogodka, FormQR_Obrazec_Morje, UnitKonvertSQL,
  FormListaGostov, FormQR_Obrazec_Sava, UnitPrevod, FormPrenosCrm,
  DataKronologija, FormOpombeCrmGost,
  FormDodajPartnerPopusti, FormPartnerPopusti, FormQR_CrmIzjava, FormZdruzevanjeGostov; {, RecpGlob;}

{$R *.DFM}

procedure KreirajSeznamObratov;
var
  TipSTRM,OceObrat : Integer;
  KontrolaOce_prm,KontrolaFirma_prm : boolean;
  Stavek : string;
  Params : array[0..0] of Variant;
begin
  Globals.TekociObrat := RecpGlob.TekociObrat;

//  Globals.TekociObrat := 1;
//  OceObrat := 1;
//  TipSTRM := 14;
//  KontrolaOce_prm := true;
//
//  if IniFileName<>'' then
//    with TIniFile.Create(IniFileName) do
//      begin
//        RecpGlob.Globals.TekociObrat := ReadInteger('PARAMETRI','Globals.TekociObrat',1);
//        OceObrat    := ReadInteger('PARAMETRI','OceObrat',1);
//// Igor 05.02.2013 >> ok
//        FirmaObrat  := ReadInteger('PARAMETRI','FirmaObrat',0);
//// Igor 05.02.2013 <<
//        TipSTRM     := ReadInteger('PARAMETRI','TipSTRM',14);
//        KontrolaOce_prm   := ReadString('PARAMETRI','KontrolaOce','1') = '1';
//        KontrolaFirma_prm := ReadString('PARAMETRI','KontrolaFirma','0') = '1';
//        Free;
//      end;
//
//  Globals.Globals.TekociObrat := RecpGlob.Globals.TekociObrat;
//
//  SeznamObratov := TStringList.Create;
//  SeznamObratov.Clear;
//
//  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
//             ' from STR_MESTO SM, STR_MESTO T_SM '+
//            ' where T_SM.STR_MESTO_ID = :Obrat ';
//
//  if TipSTRM <> 0 then
//    Stavek := Stavek + ' and T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO ';
//
//  if KontrolaOce_prm then
//    Stavek := Stavek + ' and T_SM.OCE_STR_MESTO_ID = SM.OCE_STR_MESTO_ID ';
//
//  if KontrolaFirma_prm then
//    Stavek := Stavek + ' and T_SM.FIRMA = SM.FIRMA ';
//
//  Stavek := Stavek + ' order by SM.STR_MESTO_ID';
//
//  Params[0] := Globals.TekociObrat;
//  dmSQL.QueryPrm( Stavek, 'dbRecepc', Params);
//
//  while not dmSQL.SQL.EOF do
//    begin
//      SeznamObratov.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
//                              Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
//      dmSQL.SQL.Next;
//    end;
end;

function PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to SeznamObratov.Count-1 do
    if Integer(SeznamObratov.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

procedure TMainForm.actCloseExecute(Sender: TObject);
begin
  self.Close;
end;

procedure TMainForm.actDodatneGostiExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  try
    if DlgDodatneStoritve = nil then begin
       DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
       Prevedi_formo(11, DlgDodatneStoritve);
    end;
    if DlgDodajStoritev = nil then begin
       DlgDodajStoritev:=TDlgDodajStoritev.create(self);
       Prevedi_formo(11, DlgDodajStoritev);
    end;

    if ListaPrijavljenihGostov(Globals.TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
       TekocaValuta:=VodilnaValuta_prm;
       DatumCenika  := DatumAktualnegaCenika(Globals.TekociObrat);
       DlgDodatneStoritve.IzpisDodatnih:=True;
       DlgDodatneStoritve.Showmodal;
    end;
  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
    DlgDodajStoritev.Free;
    DlgDodajStoritev:=Nil;
  end;

end;

procedure TMainForm.actDodatneSobeExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
begin
  try
    if DlgDodatneStoritve = nil then begin
       DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
       Prevedi_formo(11, DlgDodatneStoritve);
    end;
    if DlgDodajStoritev = nil then begin
       DlgDodajStoritev:=TDlgDodajStoritev.create(self);
       Prevedi_formo(11, DlgDodajStoritev);
    end;

    if ListaZasedenihSob(Globals.TekociObrat,0,Soba,Tip) then begin
      if ListaGostovSobe(Globals.TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
        TekocaValuta:=VodilnaValuta_prm;
        DatumCenika := DatumAktualnegaCenika(Globals.TekociObrat);
        dlgPrijave.NovaPrijava:=False;
        DlgDodatneStoritve.IzpisDodatnih:=True;
        DlgDodatneStoritve.Showmodal;
      end;
    end;
  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
    DlgDodajStoritev.Free;
    DlgDodajStoritev:=Nil;
  end;

end;

procedure TMainForm.actDogodekLGostiExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    jezikId,valutaId,sobaId,bivanjeId:integer;
begin
  try
    if dlgPrijavaDogodka = nil then begin
       dlgPrijavaDogodka:=TdlgPrijavaDogodka.create(self);
       Prevedi_formo(11, dlgPrijavaDogodka);
    end;

    if ListaPrijavljenihGostov(Globals.TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then
      if PodatkiPrijave(TekocaPrijava,jezikId,valutaId,sobaId,bivanjeId) then
        if VrstaProstora(Globals.TekociObrat,sobaId) = 1 then begin

          dlgPrijavaDogodka.NovaPrijava:=False;
          IzbranaSoba:=0;
          dmPrijave.tblPrijave.Close;
          dmPrijave.tblPrijave.Open;
          if DanasnjiObracunOK(Globals.TekociObrat) then
            dlgPrijavaDogodka.ShowModal;
        end;

  finally
    dlgPrijavaDogodka.Free;
    dlgPrijavaDogodka:=Nil;
  end;

end;

procedure TMainForm.actDogodekLprostorExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
begin
  try
    if dlgPrijavaDogodka = nil then begin
       dlgPrijavaDogodka:=TdlgPrijavaDogodka.create(self);
       Prevedi_formo(11, dlgPrijavaDogodka);
    end;

    if ListaZasedenihSob(Globals.TekociObrat,1,Soba,Tip) then begin
      if ListaGostovSobe(Globals.TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
        dlgPrijavaDogodka.NovaPrijava:=False;
        IzbranaSoba:=0;
        dmPrijave.tblPrijave.Close;
        dmPrijave.tblPrijave.Open;
        if DanasnjiObracunOK(Globals.TekociObrat) then
          dlgPrijavaDogodka.ShowModal;
      end;
    end;

  finally
    dlgPrijavaDogodka.Free;
    dlgPrijavaDogodka:=Nil;
  end;

end;

procedure TMainForm.actDogodekprijavaExecute(Sender: TObject);
begin
  try
    if dlgPrijavaDogodka = nil then begin
       dlgPrijavaDogodka:=TdlgPrijavaDogodka.create(self);
       Prevedi_formo(11, dlgPrijavaDogodka);
    end;

    dlgPrijavaDogodka.NovaPrijava:=True;
    IzbranaSoba:=-10000;
    IzbranaRez:=0;
    IzbranKart_ai:=0;
    IzbranGost_id:=0;
    if DanasnjiObracunOK(Globals.TekociObrat) then
      dlgPrijavaDogodka.ShowModal;

  finally
    dlgPrijavaDogodka.Free;
    dlgPrijavaDogodka:=Nil;
  end;

end;

procedure TMainForm.actGostiExecute(Sender: TObject);
begin
  ObdelajVsebinaGostov;
end;

procedure TMainForm.actGostiVsebinaExecute(Sender: TObject);
var Obrat_save,Obrat,drzava:integer;
    st_gosta : double;
    naziv,naslov,kraj,rojen,opomba,spol:string;
begin
  try
  if DlgDodatneStoritve = nil then begin
     DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
     Prevedi_formo(11, DlgDodatneStoritve);
  end;

  if ListaVsehGostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin
    Obrat_save := Globals.TekociObrat;
    if Recepcija_prm='HIT' then
      Obrat := Globals.TekociObrat
    else
      Obrat := 0;
    if ListaPrijavGosta(Obrat,st_gosta,Tekocaprijava,Globals.TekociObrat) then begin
      TekocaValuta:=VodilnaValuta_prm;
      DatumCenika  := DatumAktualnegaCenika(Globals.TekociObrat);
      DlgDodatneStoritve.IzpisDodatnih:=False;
      DlgDodatneStoritve.Showmodal;
    end;
    Globals.TekociObrat := Obrat_save;
  end;
  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
  end;

end;

procedure TMainForm.actGostiZdruzevanjeExecute(Sender: TObject);
begin
  try
    if frmZdruzevanjeGostov = nil then begin
      frmZdruzevanjeGostov:=TfrmZdruzevanjeGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZdruzevanjeGostov');
      Prevedi_formo(16, frmZdruzevanjeGostov);
    end;

    frmZdruzevanjeGostov.ShowModal;
  finally
    frmZdruzevanjeGostov.Free;
    frmZdruzevanjeGostov:=Nil;
  end;
end;

procedure TMainForm.actKljuciPripravaExecute(Sender: TObject);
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

    frmPripravaKartPrij.ObdelajPredpripravoPrijave('',0,0,0,0,0, 0,0);

  finally
    frmPripravaKartPrij.Free;
    frmPripravaKartPrij:=Nil;
    frmDodajPripravo.Free;
    frmDodajPripravo:=Nil;
  end;

end;

procedure TMainForm.actNovaPrijavaExecute(Sender: TObject);
begin
  dlgPrijave.NovaPrijava:=True;
  IzbranaSoba:=-10000;
  IzbranaRez:=0;
  IzbranKart_ai:=0;
  IzbranGost_id:=0;
  if DanasnjiObracunOK(Globals.TekociObrat) then Begin
    PripraviBMformo(DlgPrijave);
    DlgPrijave.dodajanje;
  End;

end;

procedure TMainForm.actObrokiGostiExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  try
  if DlgObroki = nil then begin
     DlgObroki:=TDlgObroki.create(self);
     Prevedi_formo(11, DlgObroki);
  end;

  if ListaPrijavljenihGostov(Globals.TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
     dmPrijave.tblPrijave.Close;
     dmPrijave.tblPrijave.Open;
     TekocaValuta:=VodilnaValuta_prm;
     DatumCenika  := DatumAktualnegaCenika(Globals.TekociObrat);
     DlgObroki.Showmodal;
  end;
  finally
    DlgObroki.Free;
    DlgObroki:=Nil;
  end;

end;

procedure TMainForm.actObrokiSobeExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
begin
  try
  if DlgObroki = nil then begin
     DlgObroki:=TDlgObroki.create(self);
     Prevedi_formo(11, DlgObroki);
  end;

  if ListaZasedenihSob(Globals.TekociObrat,0,Soba,Tip) then begin
    if ListaGostovSobe(Globals.TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
      dmPrijave.tblPrijave.Close;
      dmPrijave.tblPrijave.Open;
      TekocaValuta:=VodilnaValuta_prm;
      DatumCenika  := DatumAktualnegaCenika(Globals.TekociObrat);
      DlgObroki.Showmodal;
    end;
  end;
  finally
    DlgObroki.Free;
    DlgObroki:=Nil;
  end;

end;

procedure TMainForm.actOhraniPrijavoExecute(Sender: TObject);
begin
  dlgPrijave.NovaPrijava:=True;
  IzbranaSoba:=-99999;
  IzbranaRez:=0;
  IzbranKart_ai:=0;
  IzbranGost_id:=0;
  if DanasnjiObracunOK(Globals.TekociObrat) then
    DlgPrijave.dodajanje;

end;

procedure TMainForm.actPremestGostiExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  if ListaPrijavljenihGostov(Globals.TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
     dlgPrijave.NovaPrijava:=False;
     IzbranaSoba:=0;
     if DanasnjiObracunOK(Globals.TekociObrat) then
       DlgPrijave.Spreminjanje;
  end;

end;

procedure TMainForm.actPremestKasnejeGostiExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  if ListaPrijavljenihGostov(Globals.TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
     dlgPrijave.NovaPrijava:=False;
     IzbranaSoba:=0;
     dlgPrijave.KasnejsiPrihod:=True;
     DlgPrijave.Spreminjanje;
     dlgPrijave.KasnejsiPrihod:=false;
  end;

end;

procedure TMainForm.actPremestKasnejeSobeExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
begin
  if ListaZasedenihSob(Globals.TekociObrat,0,Soba,Tip) then begin
    if ListaGostovSobe(Globals.TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
      IzbranaSoba:=0;
      dlgPrijave.NovaPrijava:=False;
      dlgPrijave.KasnejsiPrihod:=True;
      DlgPrijave.Spreminjanje;
      dlgPrijave.KasnejsiPrihod:=false;
    end;
  end;

end;

procedure TMainForm.actPremestSobeExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
begin
  if ListaZasedenihSob(Globals.TekociObrat,0,Soba,Tip) then begin
    if ListaGostovSobe(Globals.TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
      IzbranaSoba:=0;
      dlgPrijave.NovaPrijava:=False;
      if DanasnjiObracunOK(Globals.TekociObrat) then
        DlgPrijave.Spreminjanje;
    end;
  end;

end;

procedure TMainForm.actPrihodKasnejeExecute(Sender: TObject);
begin
  dlgPrijave.NovaPrijava:=True;
  IzbranaSoba:=-10000;
  IzbranaRez:=0;
  IzbranKart_ai:=0;
  IzbranGost_id:=0;
  dlgPrijave.KasnejsiPrihod:=True;
  DlgPrijave.dodajanje;
  dlgPrijave.KasnejsiPrihod:=false;

end;

procedure TMainForm.actPrijavaPonovnoExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
begin
  if ListaGostovSobePonovnaP(Globals.TekociObrat,304,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin

    dlgPrijave.NovaPrijava:=False;
    IzbranaSoba:=-9;
    IzbranaRez:=0;
    IzbranKart_ai:=0;
    IzbranGost_id:=0;

    if DanasnjiObracunOK(Globals.TekociObrat) then
      DlgPrijave.Spreminjanje;
  end;

end;

procedure TMainForm.actPrijavaRezervacijaExecute(Sender: TObject);
begin
  try
    if frmSeznamRez = nil then begin
       frmSeznamRez:=TfrmSeznamRez.create(self);
       Prevedi_formo(11, frmSeznamRez);
    end;

    frmSeznamRez.ObdelajSeznamRezervacij;

  finally
    frmSeznamRez.Free;
    frmSeznamRez:=Nil;
  end;
end;

procedure TMainForm.actPrijavaStornoExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  if ListaPrijavljenihGostov(Globals.TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
     dlgPrijave.NovaPrijava:=False;
     DlgPrijave.Vpogled;
  end;

end;

procedure TMainForm.actPrijavnicaPraznaExecute(Sender: TObject);
begin
  if Recepcija_prm = 'BLED_GHT' then begin
    try
      if QR_Obrazec_Sava = nil then begin
        QR_Obrazec_Sava:=TQR_Obrazec_Sava.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Obrazec_Sava');
        Prevedi_formo(18, QR_Obrazec_Sava);
      end;

      TiskajObrazec_Sava(0,0,0,0,
                          '',
                          '',
                          '',
                          '',
                          '',
                          '',
                          '',
                          '',
                          '',
                          '',
                          '');

    finally
      QR_Obrazec_Sava.Free;
      QR_Obrazec_Sava:=Nil;
    end;
  end
  else begin
    try
      if QR_Obrazec_Morje = nil then begin
        QR_Obrazec_Morje:=TQR_Obrazec_Morje.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Obrazec_Morje');
        Prevedi_formo(18, QR_Obrazec_Morje);
      end;

      TiskajObrazec_Morje(0, 0,
                          '',
                          '',
                          '',
                          '',
                          '',
                          '',
                          '',
                          '',
                          '',
                          '',
                          '');

    finally
      QR_Obrazec_Morje.Free;
      QR_Obrazec_Morje:=Nil;
    end;
  end;

end;

procedure TMainForm.actPZgostpopustExecute(Sender: TObject);
begin
  try
    if frmDodajPartner_P = nil then begin
      frmDodajPartner_P:=TfrmDodajPartner_P.create(self);
    end;

    if frmPartnerPopusti = nil then begin
      frmPartnerPopusti:=TfrmPartnerPopusti.create(self);
    end;

    frmPartnerPopusti.Prikaz(1,1);

  finally
    frmDodajPartner_P.Free;
    frmDodajPartner_P:=Nil;
    frmPartnerPopusti.Free;
    frmPartnerPopusti:=Nil;
  end;
end;

procedure TMainForm.actPZizgubaKarticeExecute(Sender: TObject);
var st_gosta : double;
    drzava:integer;
    naziv,naslov,kraj,rojen,opomba,spol:string;
    Nivo, Tekst, TekstOp : string;
    Stanje : double;
begin
  if ListaCRM_Gostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin

    JeCRM_Gost(st_gosta, Nivo, Stanje);

    Tekst := PrevedenTekst('Gost: ')+ Naziv +PrevedenTekst('  (št. kartice: ')+FloatToStr(st_gosta)+') '+#13#10#13#10+
             PrevedenTekst('PZ status: ')+Nivo+#13#10+
             PrevedenTekst('Stanje kapljic: ')+FormatFloat('##,###,##0.00', Stanje)+#13#10#13#10+
             PrevedenTekst('Potrdi operacijo »IZGUBA PZ KARTICE« ')+#13#10;

    TekstOp := 'Operacija ''IZGUBA PZ KARTICE'': '+
               ' Gost: '+ Naziv +'  (št. kartice: '+FloatToStr(st_gosta)+'); '+
               ' PZ status: '+Nivo+'; '+
               ' Stanje kapljic: '+FormatFloat('##,###,##0.00', Stanje);

    Izpisi_Izjavo(1, JS_Gosta(st_gosta), VarArrayOf([Naziv,st_gosta,date,Stanje,'']));

    Application.ProcessMessages;

    if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

      dmsql.exec('UPDATE GOST SET CRM_STATUS_CLANSTVA=5, OSEBA_ID_SPREMEMBE='+IntToStr(AppGlob.Uporabnik)+' where GOST_ID='+FloatToStr(st_gosta),'DBRECEPC');

      if dmSQL.SQL.RowsAffected > 0 then begin
        VpisiCRM_opombo(st_gosta,TekstOp);
        dmKronologija.VpisiKronologijo(Globals.TekociObrat,AppGlob.Uporabnik,now,'PZ GOST  -PZ G:'+FloatToStr(st_gosta)+' -'+Naziv + ' -  Operacijo IZGUBA PZ KARTICE');
        MessageDlg('Status je spremenjen' ,mtInformation,[mbOk],0);
      end
      else
        MessageDlg('NAPAKA - postopek spremembe statusa ni uspel!',mtError,[mbOk],0);
    end;
  end;


end;

procedure TMainForm.actPZNarociFizicnoKarticoExecute(Sender: TObject);
var st_gosta : double;
    drzava:integer;
    naziv,naslov,kraj,rojen,opomba,spol:string;
    Nivo, Tekst, TekstOp : string;
    Stanje,NovoStanje : double;

    procedure SproziOdbitek;
    begin
      if FizicnaKartCRM_S_id_prm <> 0 then
        try

          tocke.Prepare;
          tocke.ParamByName('CRMID').Value := Trunc(st_gosta);
          tocke.ParamByName('ZNESEK').AsFloat := -FizicnaKartCRM_odbitek_prm;
          tocke.ParamByName('STR_MESTO_ID').Value := Globals.TekociObrat;
          tocke.ParamByName('PODROCJE').Value := 1;
          tocke.ParamByName('RACUN_ID').Value := -100;
          tocke.ParamByName('DATUM_RACUNA').AsDatetime := Now;
          tocke.ParamByName('STORITEV_ID').Value := FizicnaKartCRM_S_id_prm;
          tocke.ParamByName('VRSTA_STORITVE').Value := 5;
          tocke.ParamByName('RACUN_ZAP').Value := 0;
          tocke.ParamByName('SIMULACIJA').Value:=0;

//          tocke.ParamByName('RAZLOG').Value:='K';
//          tocke.ParamByName('RAZLOG_OPIS').Value:='NAROÈILO KARTICE';
//          tocke.ParamByName('OPERATER').Value:=AppGlob.Uporabnik;

          tocke.ExecProc;

        except
          on E:exception do
            Showmessage('NAPAKA CRM:' + E.message);
        end;
    end;

begin
  if ListaCRM_Gostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin

    JeCRM_Gost(st_gosta, Nivo, Stanje);

    if Stanje < FizicnaKartCRM_odbitek_prm then begin

      Tekst := PrevedenTekst('Gost: ')+ Naziv +PrevedenTekst('  (št. kartice: ')+FloatToStr(st_gosta)+') '+#13#10#13#10+
               PrevedenTekst('PZ status: ')+Nivo+#13#10+
               PrevedenTekst('Stanje kapljic: ')+FormatFloat('##,###,##0.00', Stanje)+#13#10#13#10+
               PrevedenTekst('Za potrditev operacijo »NAROÈILO FIZIÈNE KARTICE« je stanje kapljic prenizko! ')+#13#10;

        MessageDlg(Tekst,mtError,[mbOk],0);
      Exit;
    end;

    if CRM_Gost_STATUS_CLANSTVA(st_gosta) = 19 then begin

      Tekst := PrevedenTekst('Gost: ')+ Naziv +PrevedenTekst('  (št. kartice: ')+FloatToStr(st_gosta)+') '+#13#10#13#10+
               PrevedenTekst('PZ status: ')+Nivo+#13#10+
               PrevedenTekst('Stanje kapljic: ')+FormatFloat('##,###,##0.00', Stanje)+#13#10#13#10+
               PrevedenTekst('Gostu je že potrjena operacija »NAROÈILO FIZIÈNE KARTICE« ! ')+#13#10;

        MessageDlg(Tekst,mtError,[mbOk],0);
      Exit;
    end;


    Tekst := PrevedenTekst('Gost: ')+ Naziv +PrevedenTekst('  (št. kartice: ')+FloatToStr(st_gosta)+') '+#13#10#13#10+
             PrevedenTekst('PZ status: ')+Nivo+#13#10+
             PrevedenTekst('Stanje kapljic: ')+FormatFloat('##,###,##0.00', Stanje)+#13#10#13#10+
             PrevedenTekst('Potrdi operacijo »NAROÈILO FIZIÈNE KARTICE« ('+FloatToStr(FizicnaKartCRM_odbitek_prm)+' Kapljic) ')+#13#10;

    TekstOp := 'Operacija ''NAROÈILO FIZIÈNE KARTICE'' ('+FloatToStr(FizicnaKartCRM_odbitek_prm)+' Kapljic) – podpisan obrazec na recepciji: '+
               ' Gost: '+ Naziv +'  (št. kartice: '+FloatToStr(st_gosta)+'); '+
               ' PZ status: '+Nivo+'; '+
               ' Stanje kapljic: '+FormatFloat('##,###,##0.00', Stanje);

    Izpisi_Izjavo(6, JS_Gosta(st_gosta), VarArrayOf([Naziv,st_gosta,date,Stanje,'']));

    Application.ProcessMessages;

    if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

      dmsql.exec('UPDATE GOST SET CRM_STATUS_CLANSTVA=19, OSEBA_ID_SPREMEMBE='+IntToStr(AppGlob.Uporabnik)+' where GOST_ID='+FloatToStr(st_gosta),'DBRECEPC');

//FizicnaKartCRM_S_id_prm
//FizicnaKartCRM_odbitek_prm

      if dmSQL.SQL.RowsAffected > 0 then begin

        SproziOdbitek;
//        JeCRM_Gost(st_gosta, Nivo, NovoStanje);

        VpisiCRM_opombo(st_gosta,TekstOp);
        dmKronologija.VpisiKronologijo(Globals.TekociObrat,AppGlob.Uporabnik,now,'PZ GOST  -PZ G:'+FloatToStr(st_gosta)+' -'+Naziv + ' -  Operacijo NAROÈILO FIZIÈNE KARTICE');
        MessageDlg('Status je spremenjen' ,mtInformation,[mbOk],0);
      end
      else
        MessageDlg('NAPAKA - postopek spremembe statusa ni uspel!',mtError,[mbOk],0);
    end;
  end;
end;

procedure TMainForm.actPZnakupZlatoClanstvoExecute(Sender: TObject);
begin
  PostavitevZlati(1);
end;

procedure TMainForm.actPZodjavaExecute(Sender: TObject);
var st_gosta : double;
    drzava:integer;
    naziv,naslov,kraj,rojen,opomba,spol:string;
    Nivo, Tekst, TekstOp : string;
    Stanje : double;
begin
  if ListaCRM_Gostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin

    JeCRM_Gost(st_gosta, Nivo, Stanje);

    Tekst := PrevedenTekst('Gost: ')+ Naziv +PrevedenTekst('  (št. kartice: ')+FloatToStr(st_gosta)+') '+#13#10#13#10+
             PrevedenTekst('PZ status: ')+Nivo+#13#10+
             PrevedenTekst('Stanje kapljic: ')+FormatFloat('##,###,##0.00', Stanje)+#13#10#13#10+
             PrevedenTekst('Potrdi operacijo »GOST SE ŽELI ODJAVITI« ')+#13#10;

    TekstOp := 'Operacija ''GOST SE ŽELI ODJAVITI'': '+
               ' Gost: '+ Naziv +'  (št. kartice: '+FloatToStr(st_gosta)+'); '+
               ' PZ status: '+Nivo+'; '+
               ' Stanje kapljic: '+FormatFloat('##,###,##0.00', Stanje);

    Izpisi_Izjavo(2, JS_Gosta(st_gosta), VarArrayOf([Naziv,st_gosta,date,Stanje,'']));

    Application.ProcessMessages;

    if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

      dmsql.exec('UPDATE GOST SET CRM_STATUS_CLANSTVA=6, OSEBA_ID_SPREMEMBE='+IntToStr(AppGlob.Uporabnik)+' where GOST_ID='+FloatToStr(st_gosta),'DBRECEPC');

      if dmSQL.SQL.RowsAffected > 0 then begin
        VpisiCRM_opombo(st_gosta,TekstOp);
        dmKronologija.VpisiKronologijo(Globals.TekociObrat,AppGlob.Uporabnik,now,'PZ GOST  -PZ G:'+FloatToStr(st_gosta)+' -'+Naziv + ' -  Operacijo GOST SE ŽELI ODJAVITI');
        MessageDlg('Status je spremenjen' ,mtInformation,[mbOk],0);
      end
      else
        MessageDlg('NAPAKA - postopek spremembe statusa ni uspel!',mtError,[mbOk],0);

    end;
  end;


end;

procedure TMainForm.actPZprenosKapljicExecute(Sender: TObject);
begin
  try
    if frmPrenosCRM = nil then begin
       frmPrenosCRM:=TfrmPrenosCRM.create(self);
       Prevedi_formo(11, frmPrenosCRM);
    end;

    frmPrenosCRM.PrenosTockMedGosti(0);

  finally
    frmPrenosCRM.Free;
    frmPrenosCRM:=Nil;
  end;
end;

procedure TMainForm.PZprenoskapljicizvendruine1Click(Sender: TObject);
begin
  try
    if frmPrenosCRM = nil then begin
       frmPrenosCRM:=TfrmPrenosCRM.create(self);
       Prevedi_formo(11, frmPrenosCRM);
    end;

    frmPrenosCRM.PrenosTockMedGosti(1);

  finally
    frmPrenosCRM.Free;
    frmPrenosCRM:=Nil;
  end;
end;


procedure TMainForm.actPZprijavnicaExecute(Sender: TObject);
begin
  Odpri_PZ_prijavnico(0);
end;

procedure TMainForm.actPZvabiloZlatoClanstvoExecute(Sender: TObject);
begin
  PostavitevZlati(3);
end;

procedure TMainForm.actPZvodstvoZlatoClanstvoExecute(Sender: TObject);
begin
  PostavitevZlati(2);
end;

procedure TMainForm.actSelitevObratExecute(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
begin
  if ListaZasedenihSob(Globals.TekociObrat,0,Soba,Tip) then begin
    if ListaGostovSobe(Globals.TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin

      dmPrijave.tblPrijave.Close;
      dmPrijave.tblPrijave.Open;

      dlgSelitevObrata.ShowModal;

    end;
  end;

end;

procedure TMainForm.btnCloseClick(Sender: TObject);
begin
  self.Close;
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;

  if WinMinimize_prm then begin
    Self.BorderIcons := [biSystemMenu,biMaximize];
  end;

  Application.OnHint := ShowHint;

  KreirajSeznamObratov;
  with cbObrat do begin
    Items.Assign(SeznamObratov);
    cbObrat.ItemIndex := PozicijaObrata(Globals.TekociObrat);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(Globals.TekociObrat),'DBRECEPC');
  end;

  if PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
     PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm then begin
    Predpripravakljuev1.Visible := true;
    N3.Visible := true;
  end
  else begin
    Predpripravakljuev1.Visible := false;
    N3.Visible := false;
  end;
  PZ1.Visible := SAVA_Tocka_prm;
end;

procedure TMainForm.cbObratChange(Sender: TObject);
begin
  try
    Globals.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(Globals.TekociObrat),'DBRECEPC');
  except
  end;
end;

procedure TMainForm.ShowHint(Sender: TObject);
begin
  StatusLine.SimpleText := Application.Hint;
end;

procedure TMainForm.Sobe1Click(Sender: TObject);
begin
  {dlgPrijave.NovaPrijava:=True;
  DlgSobe.showmodal;}
end;

procedure TMainForm.FormActivate(Sender: TObject);

  function PrivilegijOK : boolean;
  begin
    if AppGlob.Privilegiji <> '' then begin
      if copy(AppGlob.Privilegiji,1,1) = 'X' then
        Result := true
      else
        Result := false;
    end
    else
      Result := false;
  end;

begin
  TekocaOseba:=AppGlob.Uporabnik;
  TekociNazivOsebe:=dmsql.lookup('SELECT NAZIV FROM OSEBJE WHERE OSEBA_ID='+IntToStr(TekocaOseba),'DBRECEPC');

  cbObrat.ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
  Globals.TekociObrat := RecpGlob.TekociObrat;


  if (Recepcija_prm = 'DOBRNA') then begin
    if PrivilegijOK then begin
      Kasnejiprihod1.Visible := true;
      Kasnejespremembe1.Visible := true;
      N2.Visible := true;
    end
    else begin
      Kasnejiprihod1.Visible := false;
      Kasnejespremembe1.Visible := false;
      N2.Visible := false;
    end;
  end
  else if Prioriteta_prm OR FormSpremembe_prm then begin
    if PrivilegijOK then begin
      Kasnejespremembe1.Visible := true;
      N2.Visible := true;
    end
    else begin
      Kasnejespremembe1.Visible := false;
      N2.Visible := false;
    end;
  end;

  Prijavadogodka1.Visible := Event_prm;
  Praznaprijavnica1.Visible := PrintObrazec_prm;

  Premestitve1.Enabled := Glob_PremestitevGosta;

  Obroki1.Visible := not Kuhinja_NOVO_prm;


  N7.Visible := IskanjeGostovNOVI_prm AND Glob_ZdruzevanjeGostov;
  Zdruevanjegostov1.Visible := IskanjeGostovNOVI_prm AND Glob_ZdruzevanjeGostov;
//marjan
end;

procedure TMainForm.FormKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
begin
  if key=vk_escape then begin
    Close;
    Key := 0;
  end;
end;

procedure TMainForm.VpisiCRM_opombo(st_g:double; Opomba:string);
begin
  try
    if frmOpombeCRMGost = nil then begin
       frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
       Prevedi_formo(11, frmOpombeCRMGost);
    end;

    frmOpombeCRMGost.VpisiOpombeCRMGosta(st_g, Opomba);
  finally
    frmOpombeCRMGost.Free;
    frmOpombeCRMGost:=Nil;
  end;
end;

procedure TMainForm.Izpisi_Izjavo(ID,JS:integer; Parametri:Variant);
begin
  try
    if frmCrmIzjava = nil then begin
       frmCrmIzjava:=TfrmCrmIzjava.create(self);
    end;

    frmCrmIzjava.TiskajIzjavo(ID, JS, Parametri);
  finally
    frmCrmIzjava.Free;
    frmCrmIzjava:=Nil;
  end;
{  try
    if QR_Izjava = nil then begin
       QR_Izjava:=TQR_Izjava.create(self);
    end;

    QR_Izjava.TiskajIzjavo(ID, JS, Parametri);
  finally
    QR_Izjava.Free;
    QR_Izjava:=Nil;
  end;}
end;

procedure TMainForm.PostavitevZlati(ID : integer);
var st_gosta : double;
    drzava:integer;
    naziv,naslov,kraj,rojen,opomba,spol:string;
    Nivo, Tekst, TekstOp, TekstID : string;
    Stanje : double;
begin
  if ListaCRM_Gostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin

    JeCRM_Gost(st_gosta, Nivo, Stanje);

    Tekst := PrevedenTekst('Gost: ')+ Naziv +PrevedenTekst('  (št. kartice: ')+FloatToStr(st_gosta)+') '+#13#10#13#10+
             PrevedenTekst('PZ status: ')+Nivo+#13#10+
             PrevedenTekst('Stanje kapljic: ')+FormatFloat('##,###,##0.00', Stanje)+#13#10#13#10+
             PrevedenTekst('Potrdi postavite v PZ status »ZLATI« ')+#13#10;

    TekstID := '';
    case ID of
      1 : TekstID := ' - nakup èlanstva ';
      2 : TekstID := ' - presoja vodstva ';
      3 : TekstID := ' - povabilo v zlati status ';
    end;

    TekstOp := 'Operacija ''Postavite v PZ status ZLATI'' '+TekstID+
               ' Gost: '+ Naziv +'  (št. kartice: '+FloatToStr(st_gosta)+'); '+
               ' PZ status: '+Nivo+'; '+
               ' Stanje kapljic: '+FormatFloat('##,###,##0.00', Stanje);

    if ID=1 then
      Izpisi_Izjavo(3, JS_Gosta(st_gosta), VarArrayOf([Naziv,st_gosta,date,Stanje,'']));

    Application.ProcessMessages;

    if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

      dmsql.exec('UPDATE GOST SET NIVO_CLANSTVA=2, CRM_STATUS_CLANSTVA=3, OSEBA_ID_SPREMEMBE='+IntToStr(AppGlob.Uporabnik)+' where GOST_ID='+FloatToStr(st_gosta),'DBRECEPC');

      if dmSQL.SQL.RowsAffected > 0 then begin
        VpisiCRM_opombo(st_gosta,TekstOp);
        dmKronologija.VpisiKronologijo(Globals.TekociObrat,AppGlob.Uporabnik,now,'PZ GOST  -PZ G:'+FloatToStr(st_gosta)+' -'+Naziv + ' -  Postavite v PZ status ZLATI'+TekstID);
        MessageDlg('Status je spremenjen' ,mtInformation,[mbOk],0);
      end
      else
        MessageDlg('NAPAKA - postopek spremembe statusa ni uspel!',mtError,[mbOk],0);

    end;
  end;
end;

procedure TMainForm.FormoVpanelo(Sender:Tform);
begin
  Sender.parent:=pnlMain;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsNone;
  if SV.Opened then
    SV.Close
end;

procedure TMainForm.FormoIzPanele(Sender:Tform);
begin
  Sender.parent:=nil;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsSizeable;
  Sender.close;
end;

procedure TMainForm.FormShow(Sender: TObject);
begin
//  MainForm.PostaviBurgerMenu;

end;

procedure TMainForm.imgMenuClick(Sender: TObject);
begin
  if SV.Opened then
    SV.Close
  else
    SV.Open;
end;


Procedure TMainForm.PripraviBMformo(pforma : Tform);
Begin
//pforma.WindowState:=wsMaximized;
pforma.BorderIcons:=pforma.BorderIcons- [biMinimize];
pforma.Top:=MainForm.Top;
pforma.left:=MainForm.Left;
pforma.Position:=poDesigned;
pforma.WindowState:=wsNormal;

//pforma.BorderIcons:=pforma.BorderIcons- [biMinimize];
//pforma.Top:=MainForm.Top+pnlToolbar.Height+31; // 10 za border height
//pforma.left:=MainForm.Left;
//pforma.Position:=poDesigned;
//pforma.WindowState:=wsNormal;

End;

procedure TMainForm.PostaviBurgerMenu;
var i : Integer;
begin
(*
  if PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
     PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm then begin
    Predpripravakljuev1.Visible := true;
    N3.Visible := true;
  end
  else begin
    Predpripravakljuev1.Visible := false;
    N3.Visible := false;
  end;
  PZ1.Visible := SAVA_Tocka_prm;

onshow/activate

  if (Recepcija_prm = 'DOBRNA') then begin
    if PrivilegijOK then begin
      Kasnejiprihod1.Visible := true;
      Kasnejespremembe1.Visible := true;
      N2.Visible := true;
    end
    else begin
      Kasnejiprihod1.Visible := false;
      Kasnejespremembe1.Visible := false;
      N2.Visible := false;
    end;
  end
  else if Prioriteta_prm OR FormSpremembe_prm then begin
    if PrivilegijOK then begin
      Kasnejespremembe1.Visible := true;
      N2.Visible := true;
    end
    else begin
      Kasnejespremembe1.Visible := false;
      N2.Visible := false;
    end;
  end;


  Prijavadogodka1.Visible := Event_prm;
  Praznaprijavnica1.Visible := PrintObrazec_prm;

  Premestitve1.Enabled := Glob_PremestitevGosta;

  N7.Visible := IskanjeGostovNOVI_prm AND Glob_ZdruzevanjeGostov;
  Zdruevanjegostov1.Visible := IskanjeGostovNOVI_prm AND Glob_ZdruzevanjeGostov;

*)

 catMenuItems.Categories[0].items.Clear;
 i:=0;
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actClose;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actNovaprijava;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actOhraniPrijavo;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPrijavaRezervacija;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPrijavaPonovno;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actSelitevObrat;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPrihodKasneje;
 if PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
  PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm then begin
     inc(i);
     catMenuItems.Categories[0].Items.Add;
     catMenuItems.Categories[0].Items[i].Action:=actKljuciPriprava;
 end;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPremestGosti;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPremestSobe;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPremestKasnejeGosti;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPremestKasnejeSobe;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actDodatneGosti;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actDodatneSobe;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actObrokiGosti;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actObrokiSobe;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actGosti;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actGostiVsebina;
 if PrintObrazec_prm then Begin
   inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actPrijavnicaPrazna;
 End;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPrijavaStorno;
 if IskanjeGostovNOVI_prm AND Glob_ZdruzevanjeGostov then Begin
   inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actGostiZdruzevanje;
 End;
 if Event_prm then Begin
 inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actDogodekprijava;
 inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actDogodekLGosti;
 inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actDogodekLprostor;
 End;

 catMenuItems.Categories[1].items.Clear;
 if SAVA_Tocka_prm then Begin
   catMenuItems.Categories[1].Items.Add;
   catMenuItems.Categories[1].Items[0].Action:=actPZprijavnica;
   catMenuItems.Categories[1].Items.Add;
   catMenuItems.Categories[1].Items[1].Action:=actPZodjava;
   catMenuItems.Categories[1].Items.Add;
   catMenuItems.Categories[1].Items[2].Action:=actPZizgubaKartice;
   catMenuItems.Categories[1].Items.Add;
   catMenuItems.Categories[1].Items[3].Action:=actPZprenosKapljic;
   catMenuItems.Categories[1].Items.Add;
   catMenuItems.Categories[1].Items[4].Action:=actPZgostpopust;
   catMenuItems.Categories[1].Items.Add;
   catMenuItems.Categories[1].Items[5].Action:=actPZnakupZlatoClanstvo;
   catMenuItems.Categories[1].Items.Add;
   catMenuItems.Categories[1].Items[6].Action:=actPZvabiloZlatoClanstvo;
   catMenuItems.Categories[1].Items.Add;
   catMenuItems.Categories[1].Items[7].Action:=actPZvodstvoZlatoClanstvo;
 End;

end;

end.
