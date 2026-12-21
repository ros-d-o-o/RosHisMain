unit DialogPrijave;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls, wwdbedit, 
  Wwdotdot, Wwdbcomb, Db, Wwtable;

type
  TdlgPrijave = class(TdlgOsnova)
    Panel1: TPanel;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    PRIJAVA_ID: TDBEdit;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Label2: TLabel;
    GOST_ID: TDBEdit;
    podatki1: TEdit;
    Label3: TLabel;
    podatki2: TEdit;
    Label4: TLabel;
    podatki3: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    podatki4: TEdit;
    podatki5: TEdit;
    Label8: TLabel;
    REZERVACIJA_ID: TDBEdit;
    Label9: TLabel;
    POSTAVKA_ID: TDBEdit;
    Label10: TLabel;
    skupina: TEdit;
    Label11: TLabel;
    TIP_GOST_ID: TDBEdit;
    tip_gosta: TEdit;
    Label12: TLabel;
    DAT_PRI: TDBEdit;
    Label13: TLabel;
    CAS_PRI: TEdit;
    TIP_OBROK_P: TwwDBComboBox;
    TIP_OBROK_O: TwwDBComboBox;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    prihodOd: TLabel;
    Label19: TLabel;
    JEZIKOVNASKUPINA: TEdit;
    VALUTA: TEdit;
    TIPPROSTORA: TEdit;
    DAJATEV1: TEdit;
    DAJATEV2: TEdit;
    POPUST: TEdit;
    STORITEV: TEdit;
    JEZIKOVNA_SKUPINA: TEdit;
    VALUTA_ID: TEdit;
    TIP_PROSTOR_ID: TEdit;
    PROSTOR_ID: TEdit;
    STORITEV_ID: TEdit;
    DAJATEV1_ID: TEdit;
    DAJATEV2_ID: TEdit;
    POPUST_ID: TEdit;
    ALI_ZASEDA_LEZ: TwwDBComboBox;
    Label20: TLabel;
    POPUST_ODS: TEdit;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    KOLICINA: TEdit;
    Label30: TLabel;
    SKUPINA_ID: TDBEdit;
    CAS_ODH: TwwDBEdit;
    CenaStoritve_B: TEdit;
    CenaDajatve1: TEdit;
    CenaDajatve2: TEdit;
    ov1: TLabel;
    ov2: TLabel;
    ov3: TLabel;
    DAT_ODH: TDBEdit;
    SpeedButton1: TSpeedButton;
    Label18: TLabel;
    cmbFiksnaCena: TwwDBComboBox;
    procedure GOST_IDChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure podatki1Exit(Sender: TObject);
    procedure SKUPINA_IDExit(Sender: TObject);
    procedure SKUPINA_IDChange(Sender: TObject);
    procedure SKUPINA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure TIP_GOST_IDExit(Sender: TObject);
    procedure TIP_GOST_IDChange(Sender: TObject);
    procedure TIP_GOST_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure JEZIKOVNA_SKUPINAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure JEZIKOVNA_SKUPINAChange(Sender: TObject);
    procedure JEZIKOVNA_SKUPINAExit(Sender: TObject);
    procedure VALUTA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure VALUTA_IDExit(Sender: TObject);
    procedure VALUTA_IDChange(Sender: TObject);
    procedure TIP_PROSTOR_IDChange(Sender: TObject);
    procedure TIP_PROSTOR_IDExit(Sender: TObject);
    procedure TIP_PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PROSTOR_IDExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure podatki1Enter(Sender: TObject);
    procedure podatki1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure STORITEV_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DAJATEV1_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DAJATEV2_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnOkClick(Sender: TObject);
    procedure STORITEV_IDExit(Sender: TObject);
    procedure DAT_ODHExit(Sender: TObject);
    procedure DAJATEV1_IDExit(Sender: TObject);
    procedure DAJATEV2_IDExit(Sender: TObject);
    procedure DAJATEV2_IDChange(Sender: TObject);
    procedure POPUST_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure POPUST_IDExit(Sender: TObject);
    procedure POPUST_IDChange(Sender: TObject);
    procedure REZERVACIJA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure REZERVACIJA_IDExit(Sender: TObject);
    procedure REZERVACIJA_IDChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure STORITEV_IDChange(Sender: TObject);
    procedure DAJATEV1_IDChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DAT_PRIChange(Sender: TObject);
    procedure DAT_PRIExit(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
    FKart_ai : LongInt;
    FNovaPrijava : Boolean;
    FTestiraj : Boolean;
    FNacObrac : integer;
    FDolzinaPaketa : integer;
    Sifrapogodbe : Integer;
    PogodbaRezervacije : Boolean;
    DrzavaId : LongInt;
    Gost : String;
    OsnovaBivanja:Double;
    Daj1Cena:Double;
    Daj2Cena:Double;
    PopustOds:Double;
    Storitev_ai:LongInt;
    Dajatev1_ai:LongInt;
    Dajatev2_ai:LongInt;
    PrvoBivanje,PrvaValuta,PrvaSoba,PrviTipPr:Integer;
    PrviPrihod,PrviOdhod:TDateTime;
    RezervacijaSobe : Integer;{stevilka sobe, ki ji zmanjsamo inverte rezervacije}
    Oskupina,Otipgosta,Otipprogram,Orezervacija,Opostavka:integer;
    Odatodh:TDateTime;
    OobrokP,OobrokO,Oalizaseda:string;
    AgPopust : Double;
    procedure zacetek;
    procedure PripraviPremestitev;
    function AliJeGostPrijavljen:boolean;
    procedure PotrditevPremestitve;
    procedure PotrditevPrijave;
    procedure PotrditevStorno;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    Function prepisRezervacije(RezervacijaId,DolociloId:LongInt):boolean;
    procedure PopravljanjePodatkovGosta;
    procedure PomocInsertaGosta;
    procedure PomocEditaGosta;
    Procedure DolocisteviloPaketov;
    Procedure DolocisteviloPaketovPodaljsanja;
  public
    { Public declarations }
    property NovaPrijava: Boolean Read FNovaPrijava Write FNovaPrijava;
  end;

const skupinskinacinobracuna=0;

var
  dlgPrijave: TdlgPrijave;

implementation

uses
  DataPrijave, DialogGosti, Globals, DataSobe, DataGostiOsnova, DataGosti, 
  DataPremestitve, DialogSpoli, DataPrijaveOsnova, UnitListeREC, DataProstori, 
  DataSQL, DataStor_Cenik, DataKronologija, DataKartPrij, Global_params, 
  DataCheckPTT, BazeROS, DataAIOsnovaSeqRCP, AppGlob, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

{$R *.DFM}

function TdlgPrijave.AliJeGostPrijavljen:boolean;
begin
  dmsql.query('SELECT PRIJAVLJEN FROM PRIJAVA WHERE GOST_ID='+
               dmPrijave.tblPrijaveGost_id.asstring+' AND PRIJAVLJEN=''D''','DBRECEPC');
  if not dmsql.Prazno then begin
    MessageDlg('Izbrani gost je že prijavljen!',mtError,[mbOk],0);
    result:=true;
    ActiveControl:=Podatki1;
    Podatki1.SelectAll;
  end else result := false;
end;

Procedure TdlgPrijave.DolocisteviloPaketov;
var dnevi,dni:integer;
begin
  Dnevi:=trunc(int(tekociOdhod)-int(TekociPrihod));
  dmsql.query('SELECT KOLICINA FROM CENIK_SEST WHERE (VRSTA_STORITVE<3) AND (CENIK_AI='+
               IntToStr(Storitev_ai)+')','DBRECEPC');
  if dmsql.sql.fieldbyname('KOLICINA').Asinteger=0
    then Dni:=1
    else Dni:=dmsql.sql.fieldbyname('KOLICINA').Asinteger;
  FdolzinaPaketa:=Dni;
{----------koliko paketov-------}
  if (dnevi mod Dni)=0                                { èe se paket izide veè krat}
    then kolicina.text:=inttostr(dnevi div Dni)
    else if (dnevi div Dni)=0                         { èe ni niti za en paket}
          then kolicina.text:='1'
          else if ((dnevi mod Dni) / Dni)>0.5        {  }
            then kolicina.text:=IntToStr((dnevi div Dni)+1)
            else kolicina.text:=IntToStr(dnevi div Dni);
end;

Procedure TdlgPrijave.DolocisteviloPaketovPodaljsanja;
var dnevi,dni:integer;
begin
  Dnevi:=trunc(int(tekociOdhod)-int(PrviOdhod));
  dmsql.query('SELECT KOLICINA FROM CENIK_SEST WHERE (VRSTA_STORITVE<3) AND (CENIK_AI='+
               IntToStr(Storitev_ai)+')','DBRECEPC');
  if dmsql.sql.fieldbyname('KOLICINA').Asinteger=0
    then Dni:=1
    else Dni:=dmsql.sql.fieldbyname('KOLICINA').Asinteger;
  FdolzinaPaketa:=Dni;
{----------koliko paketov-------}
  if (dnevi mod Dni)=0                                { èe se paket izide veè krat}
    then kolicina.text:=inttostr(dnevi div Dni)
    else if ((dnevi mod Dni) / Dni)>0.5        {  }
      then kolicina.text:=IntToStr((dnevi div Dni)+1)
      else kolicina.text:=IntToStr(dnevi div Dni);
end;

Procedure IzprazniInverteRezervacije(RezervacijaId,DolociloId,TipPr,ProstorId:LongInt;DatZac,DatKon:TDateTime;M_Z:integer);
var status:string;
    modul:double;
    kdaj,potrjena,rezervirana,kolikooseb,kolikosob,koristioseb:integer;
begin
{ izprazni inverte rezervacije }
  if dmprijave.tblprijaverezervacija_id.asinteger>0 then
    if DolociloObstaja(RezervacijaId,DolociloId,status,kolikooseb,kolikosob,koristioseb) then begin
      if not(status='U') then begin    {status U je ponudba, ki ne zasede invertov}
        if status='P' then begin potrjena:=1;rezervirana:=0;end
                      else begin potrjena:=0;rezervirana:=1;end;
        modul:=kolikooseb/kolikosob;
        if frac(modul)=0 then kdaj:=trunc(modul) else kdaj:=trunc(modul)+1;
{ tip rezervacije }
        if (koristioseb=0) then
          Invert_Zasedi (TekociObrat,0,TipPr,0,DatZac,DatKon,0,rezervirana,potrjena,M_Z);
        PostaviKoristiOsebDolocila(RezervacijaId,DolociloId,koristioseb+1);
{ soba rezervacije }
	if dlgPrijave.RezervacijaSobe>=-999999 then begin
          Invert_Zasedi (TekociObrat,0,TipPr,ProstorId,DatZac,DatKon,0,rezervirana,potrjena,M_Z);
          PostaviKoristiOsebProstori(RezervacijaId,DolociloId,TipPr,ProstorId);
        end;
      end;
    end;
end;
{!}
Function CenaSPopustom(ZacCena:Double):Double;
begin
  if dlgPrijave.PopustOds>0 then begin
    Result:=ZacCena-(ZacCena*dlgPrijave.PopustOds/100);
  end else Result:=ZacCena;
end;

Function CenaBivSPopustom(ZacCena:Double):Double;
var CenaDajatev:Double;
begin
  if dlgPrijave.PopustOds>0 then begin
    cenadajatev:=OsnovnaCenaDajatevIzBivanja(dlgPrijave.Storitev_ai,TekocaValuta);
    Result:=ZacCena-((ZacCena-CenaDajatev)*dlgPrijave.PopustOds/100);
  end else Result:=ZacCena;
end;

procedure TdlgPrijave.GOST_IDChange(Sender: TObject);
begin
  inherited;
  podatki1.text:='';
  podatki2.text:='';
  podatki3.text:='';
  podatki4.text:='';
  podatki5.text:='';
end;

procedure TdlgPrijave.PripraviPremestitev;
var st_gosta,drzava,cenikai,daj1ai,daj2ai:integer;
    naziv,naslov,kraj,rojen,opomba,spol:string;
    jezikId,valutaId,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,pogodbaId:integer;
    cena,cenad1,cenad2,popods,cenadajatev:double;
begin
  FTestiraj    := False;
  DatumCenika  := DatumAktualnegaCenika(TekociObrat);
  DatumObracuna:=Trunc(DatumZadnjegaObracuna(Tekociobrat));
  TekocaPrijava:= dmPrijave.tblPrijavePRIJAVA_ID.asinteger;
  PrviPrihod    := dmPrijave.tblPrijaveDAT_PRI.value;
  PrviOdhod    := dmPrijave.tblPrijaveDAT_ODH.value;
  if scrollbox1.enabled then begin
    Activecontrol:= skupina_id;
    dmPrijave.tblPrijaveDAT_PRI.value:=DatumObracuna;
  end;
  TekociPrihod := dmPrijave.tblPrijaveDAT_PRI.value;
  TekociOdhod  := dmPrijave.tblPrijaveDAT_ODH.value;
  if PodatkiGosta(StrToInt(GOST_ID.text),naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin
    Podatki1.text:=Naziv;
    Podatki2.text:=Naslov;
    Podatki3.text:=Kraj;
    Podatki4.text:=Rojen;
    Podatki5.text:=Opomba;
    DrzavaId:=drzava;
    TekociSpol:=spol;
  end else begin
    Podatki1.text:='';
    Podatki2.text:='';
    Podatki3.text:='';
    Podatki4.text:='';
    Podatki5.text:='';
  end;
  if PodatkiBivanjaPrijave(TekocaPrijava,jezikId,valutaId,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,pogodbaId,cenikai,daj1ai,daj2ai,cena,cenad1,cenad2,popods) then begin
    PrvoBivanje:=storitevId;
    PrvaValuta:=ValutaId;
    PrvaSoba:=ProstorId;
    PrviTipPr:=TipProstorId;
    Jezikovna_skupina.text:=inttostr(jezikId);
    valuta_id.text:=inttostr(valutaId);
    TekocaValuta:=ValutaId;
    tip_prostor_id.text:=inttostr(tipprostorId);
    Prostor_id.text:=inttostr(prostorId);
    storitev_id.text:=inttostr(storitevId);
    if dajatev1Id=0 then dajatev1_id.Text:=''
                    else dajatev1_id.text:=inttostr(dajatev1Id);
    if dajatev2Id=0 then dajatev2_id.Text:=''
                    else dajatev2_id.text:=inttostr(dajatev2id);
    if popustId=0 then popust_id.text:=''
                  else popust_id.text:=inttostr(popustId);
    if dmPrijave.TblPrijaveREZERVACIJA_ID.asinteger=0 then PogodbaRezervacije:=False
                                                      else PogodbaRezervacije:=True;
    sifrapogodbe:=pogodbaId;
    Storitev_ai:=cenikai;
    Dajatev1_ai:=daj1ai;Dajatev2_ai:=daj2ai;
    Daj1Cena:=cenad1;Daj2Cena:=cenad2;
    PopustOds:=popods;
    cenaDajatev:=OsnovnaCenaDajatevIzBivanja(Storitev_ai,TekocaValuta);
    cena:=cena-CenaDajatev;
    OsnovaBivanja:=(cena*100)/(100-popods);
    OsnovaBivanja:=OsnovaBivanja+CenaDajatev;
    DolociSteviloPaketov;
  end else begin
    Jezikovna_skupina.text:='';
    valuta_id.text:='';
    tip_prostor_id.text:='';Prostor_id.text:='';
    storitev_id.text:='';
    dajatev1_id.text:='';dajatev2_id.text:='';
    popust_id.text:='';
    sifrapogodbe:=999999;PogodbaRezervacije:=False;
    Storitev_ai:=0;OsnovaBivanja:=0;
    Dajatev1_ai:=0;Dajatev2_ai:=0;
    Daj1Cena:=0;Daj2Cena:=0;
    PopustOds:=0;
    AgPopust := 0;
  end;
end;

procedure TdlgPrijave.zacetek;
begin
  FTestiraj := False;
  podatki1.Text:='';
  FKart_ai := 0;
  DatumCenika  := DatumAktualnegaCenika(TekociObrat);
  if izbranasoba=-9999 then begin
    dmPrijave.tblPrijaveSKUPINA_ID.asinteger:=Oskupina;
    dmPrijave.tblPrijaveTIP_GOST_ID.asinteger:=Otipgosta;
    dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger:=Otipprogram;
    dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger:=Orezervacija;
    dmPrijave.tblPrijavePOSTAVKA_ID.asinteger:=Opostavka;
    dmPrijave.tblPrijaveDAT_ODH.value:=Odatodh;
    dmPrijave.tblPrijaveTIP_OBROK_P.asstring:=OobrokP;
    dmPrijave.tblPrijaveTIP_OBROK_O.asstring:=OobrokO;
    dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring:=Oalizaseda;
    TekociOdhod := dmPrijave.TblPrijavedat_odh.value;
  end else begin
    SifraPogodbe:=999999;PogodbaRezervacije:=False;
    kolicina.text:='1';
    valuta_id.text:='';
    storitev.text:='';
    jezikovna_skupina.text:='';
    storitev_id.text:='';
    dajatev1_id.text:='';
    dajatev2_id.text:='';
    popust_id.text:='';
    tip_prostor_id.text:='';
    if izbranasoba>0 then PROSTOR_ID.text:=inttostr(izbranasoba)
                     else PROSTOR_ID.text:='';
  end;
  activecontrol:=podatki1;
end;

procedure TdlgPrijave.FormActivate(Sender: TObject);
begin
  inherited;
  FTestiraj := True;
end;

procedure TdlgPrijave.PomocInsertaGosta;
begin
    dlggosti.PriimekInImeGosta:=podatki1.text;
    if dlgGosti.dodajanje then with dmGosti do begin
      dmPrijave.tblPrijaveGOST_ID.asinteger:=tblGostiGost_id.asinteger;
      podatki1.text:=tblGostiNaziv.asstring;
      Podatki2.text:=tblGostiNas_ulica.asstring;
      Podatki3.text:=tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;
      Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
      Podatki5.text:=tblGostiOpomba.asstring;
      DrzavaId:=tblGostiDrzava_Id.asInteger;
      Tekocispol:=tblGostiSPOL.asstring;
      gost:=Podatki1.text;
    end;
    activecontrol:=Podatki1;
    Podatki1.selectall;
end;

procedure TdlgPrijave.podatki1Exit(Sender: TObject);
var st_gosta:LongInt;
    naziv,naslov,kraj,rojen,opomba:string;
    jezik,valuta:integer;
begin
  inherited;
  if (not FTestiraj)or(activecontrol=btnCancel) then Exit;
  if podatki1.text='' then begin
    pomocInsertaGosta; exit;
  end else if not(podatki1.text=gost) then begin
    Naziv:=Podatki1.text;
    if dmGosti.PrikaziGosta(naziv,st_gosta,naslov,kraj,rojen,opomba) then begin
      dmPrijave.tblPrijaveGost_id.asinteger:=st_gosta;
      Podatki1.text:=Naziv;
      Podatki2.text:=Naslov;
      Podatki3.text:=Kraj;
      Podatki4.text:=Rojen;
      Podatki5.text:=Opomba;
      DrzavaId:=dmGostiOsnova.tblGostiDrzava_Id.asinteger;
      TekociSpol:=dmGostiOsnova.tblGostiSPOL.asstring;
      if AliJeGostPrijavljen then begin gost:='---'; exit; end
                             else gost:=Podatki1.text;
    end else begin
      dmPrijave.tblPrijaveGost_id.asinteger:=0;
      Podatki1.text:=Naziv;
      Podatki2.text:='';
      Podatki3.text:='';
      Podatki4.text:='';
      Podatki5.text:='';
      DrzavaId:=1;
      repeat until DlgSpoli.showmodal=mrOK;
      gost:=Podatki1.text;
    end;
  end;
    NazivDrzave(DrzavaID,jezik,valuta);
    TekocaValuta:=valuta;
    Valuta_id.text:=inttostr(valuta);
    jezikovna_skupina.text:=inttostr(jezik);
    SpeedButton1.enabled:=False;
end;

procedure TdlgPrijave.SKUPINA_IDExit(Sender: TObject);
begin
  inherited;
  if not FTestiraj then Exit;
  skupina.text:=NazivPartnerja(dmprijave.tblprijaveskupina_id.asinteger);
  if(not((skupina_id.text='0')or(skupina_id.text='')))and(skupina.text='')then begin
    MessageDlg('Vnešena številka skupine ne obstaja!',mtError,[mbOk],0);
    ActiveControl:=Skupina_id;
    Skupina_id.SelectAll;
  end;
end;

procedure TdlgPrijave.SKUPINA_IDChange(Sender: TObject);
begin
  inherited;
  skupina.text:=NazivPartnerja(dmprijave.tblprijaveskupina_id.asinteger);
end;

procedure TdlgPrijave.SKUPINA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPartnerjev(sifra,naziv) then begin
                DmPrijave.TblPrijaveSkupina_id.AsInteger:=sifra;
                Skupina.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave.TIP_GOST_IDExit(Sender: TObject);
var vrstacenik:integer;
begin
  inherited;
  if not FTestiraj then Exit;
  tip_gosta.text:=NazivTipaGosta(DmPrijave.TblPrijaveTip_gost_id.AsInteger,FNacObrac,vrstacenik);
  if(tip_gosta.text='')then begin
    MessageDlg('Vnešena številka tipa gosta ne obstaja!',mtError,[mbOk],0);
    ActiveControl:=Tip_gost_id;
    Tip_gost_id.SelectAll;
  end else if PogodbaRezervacije=False then SifraPogodbe:=999999-vrstacenik;
end;

procedure TdlgPrijave.TIP_GOST_IDChange(Sender: TObject);
var stevilo,err,vrstacenik:integer;
begin
  inherited;
  Val(tip_gost_id.text,stevilo,err);
  if err=0 then tip_gosta.text:=NazivTipaGosta(stevilo,FNacObrac,vrstacenik)
           else tip_gosta.text:='';
end;

procedure TdlgPrijave.TIP_GOST_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovGosta(sifra,naziv) then begin
                DmPrijave.TblPrijaveTip_gost_id.AsInteger:=sifra;
                Tip_gosta.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave.JEZIKOVNA_SKUPINAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaJezikovnihSkupin(sifra,naziv) then begin
                Jezikovna_Skupina.text:=inttostr(sifra);
                JezikovnaSkupina.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave.JEZIKOVNA_SKUPINAChange(Sender: TObject);
var stevilo,err:integer;
begin
  inherited;
  Val(jezikovna_skupina.text,stevilo,err);
  if err=0 then JezikovnaSkupina.text:=NazivJezikovneSkupine(stevilo)
           else JezikovnaSkupina.text:='';
end;

procedure TdlgPrijave.JEZIKOVNA_SKUPINAExit(Sender: TObject);
var stevilo,err:integer;
begin
  inherited;
  if not FTestiraj then Exit;
  Val(jezikovna_skupina.text,stevilo,err);
  if err=0 then begin
    JezikovnaSkupina.text:=NazivJezikovneSkupine(stevilo);
    if(JezikovnaSkupina.text='')then begin
      MessageDlg('Vnešena številka jezikovne skupine ne obstaja!',mtError,[mbOk],0);
      ActiveControl:=Jezikovna_Skupina;
      Jezikovna_Skupina.SelectAll;
    end;
  end else begin
      MessageDlg('Vnešeni znaki niso številke!',mtError,[mbOk],0);
      ActiveControl:=Jezikovna_Skupina;
      Jezikovna_Skupina.SelectAll;
  end;
end;

procedure TdlgPrijave.VALUTA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv,oznaka:string;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaValut(sifra,naziv,oznaka) then begin
                Valuta_id.text:=inttostr(sifra);
                Valuta.text:=naziv;
                ov1.caption:=oznaka;
                ov2.caption:=oznaka;
                ov3.caption:=oznaka;
                TekocaValuta:=sifra;
              end;
            end;
  end;
end;

procedure TdlgPrijave.VALUTA_IDExit(Sender: TObject);
var stevilo,err:integer;
    oznaka:string;
begin
  inherited;
  if not FTestiraj then Exit;
  Val(Valuta_id.text,stevilo,err);
  if err=0 then begin
    Valuta.text:=NazivValute(stevilo,oznaka);
    if(Valuta.text='')then begin
      MessageDlg('Vnešena številka valute ne obstaja!',mtError,[mbOk],0);
      ActiveControl:=Valuta_id;
      Valuta_id.SelectAll;
    end else begin
      ov1.caption:=oznaka;
      ov2.caption:=oznaka;
      ov3.caption:=oznaka;
      TekocaValuta:=stevilo;
    end;
  end else begin
      MessageDlg('Vnešeni znaki niso številke!',mtError,[mbOk],0);
      ActiveControl:=Valuta_id;
      Valuta_id.SelectAll;
  end;
end;

procedure TdlgPrijave.VALUTA_IDChange(Sender: TObject);
var stevilo,err:integer;
    oznaka:string;
begin
  inherited;
  Storitev_id.text:='';
  Dajatev1_id.text:='';
  Dajatev2_id.text:='';
  Val(Valuta_id.text,stevilo,err);
  if err=0 then begin
    Valuta.text:=NazivValute(stevilo,oznaka);
    if not(Valuta.text='')then begin
      ov1.caption:=oznaka;
      ov2.caption:=oznaka;
      ov3.caption:=oznaka;
      TekocaValuta:=stevilo;
    end;
  end else Valuta.text:='';
end;

procedure TdlgPrijave.TIP_PROSTOR_IDChange(Sender: TObject);
var stevilo,err:integer;
begin
  inherited;
  Prostor_id.text:='';
  Val(Tip_prostor_id.text,stevilo,err);
  if err=0 then Tipprostora.text:=NazivTipaSobe(stevilo)
           else TipProstora.text:='';
end;

procedure TdlgPrijave.TIP_PROSTOR_IDExit(Sender: TObject);
var stevilo,err:integer;
begin
  inherited;
  if not FTestiraj then Exit;
  if not(Tip_prostor_id.text='') then begin
    Val(Tip_prostor_id.text,stevilo,err);
    if err=0 then begin
      Tipprostora.text:=NazivTipaSobe(stevilo);
      if(Tipprostora.text='')then begin
        MessageDlg('Vnešena številka tipa prostora ne obstaja!',mtError,[mbOk],0);
        ActiveControl:=Tip_prostor_id;
        Tip_prostor_id.SelectAll;
      end;
    end else begin
        MessageDlg('Vnešeni znaki niso številke!',mtError,[mbOk],0);
        ActiveControl:=Tip_prostor_id;
        Tip_prostor_id.SelectAll;
    end;
  end;
end;

procedure TdlgPrijave.TIP_PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovSob(sifra,naziv) then begin
                Tip_Prostor_id.text:=inttostr(sifra);
                Tipprostora.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave.PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Soba,Tip,status,err:integer;
    st_gosta,prijavaId:integer;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if tip_prostor_id.text='' then begin
                if ListaVsehSob(tekociobrat,Soba,Tip,status) then Prostor_id.text:=inttostr(Soba);
              end else begin
                val(tip_prostor_id.text,tip,err);
                if ListaSobTipa(Tekociobrat,tip,Soba,status) then Prostor_id.text:=inttostr(Soba);
               end;
            end;
    VK_F3 : begin
              Key:=0;
              if ListaVsehSob(tekociobrat,Soba,Tip,status) then Prostor_id.text:=inttostr(Soba);
            end;
    VK_F4 : begin
              if dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger>0 then
                if ListaRezerviranihSob(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger,dmPrijave.tblPrijavePOSTAVKA_ID.asinteger,soba,tip) then Prostor_id.text:=inttostr(Soba);
            end;
    VK_F5 : begin
              val(prostor_id.text,soba,err);
              if err=0 then ListaGostovVSobi(Tekociobrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaID);
            end;
  end;
end;

function Priselitev(soba:integer):boolean;
begin
  if StatusSobe(tekociObrat,soba)=1
    then if MessageDlg('Soba ni prazna! Priselitev?',mtConfirmation,[mbYes,mbNo],0)=mrYes
            then Result:=True
            else Result:=False
  else if StatusSobe(tekociObrat,soba)=2
    then if MessageDlg('Soba ni oèišèena! Prijava gosta?',mtConfirmation,[mbYes,mbNo],0)=mrYes
            then Result:=True
            else Result:=False
    else Result:=True;
end;

procedure TdlgPrijave.PROSTOR_IDExit(Sender: TObject);
var Soba,err:integer;
    tip,status,nadstropje:integer;
begin
  inherited;
  if not FTestiraj then Exit;
  Val(Prostor_id.text,Soba,err);
  if err=0 then begin
    if SobaObstaja(TekociObrat,Soba,tip,status,nadstropje) then begin
      if Tip_prostor_id.text='' then begin
        Tip_prostor_id.text:=inttostr(tip);
        Tipprostora.text:=NazivTipaSobe(tip);
        Prostor_id.text:=inttostr(soba);
        if not Priselitev(soba) then begin
          ActiveControl:=dlgPrijave.Prostor_id;
          Prostor_id.SelectAll;
        end;
      end else begin
        if not(Tip_prostor_id.text=inttostr(tip)) then begin
          if MessageDlg('Tip prostora ni ustrezen! Ali doloèim ustrezen tip?',mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
            Tip_prostor_id.text:=inttostr(tip);
            Tipprostora.text:=NazivTipaSobe(tip);
            Prostor_id.text:=inttostr(soba);
            if not Priselitev(soba) then begin
              ActiveControl:=dlgPrijave.Prostor_id;
              Prostor_id.SelectAll;
            end;
          end else begin
            ActiveControl:=Prostor_id;
            Prostor_id.SelectAll;
          end;
        end else if not Priselitev(soba) then begin
                          ActiveControl:=dlgPrijave.Prostor_id;
                          Prostor_id.SelectAll;
                        end;
      end;
     end else begin
      MessageDlg('Vnešena številka prostora ne obstaja!',mtError,[mbOk],0);
      ActiveControl:=Prostor_id;
      Prostor_id.SelectAll;
    end;
  end else begin
      MessageDlg('Vnešeni znaki niso številke!',mtError,[mbOk],0);
      ActiveControl:=Prostor_id;
      Prostor_id.SelectAll;
  end;
end;

procedure TdlgPrijave.FormShow(Sender: TObject);
begin
  inherited;
  FKart_ai := 0;
  StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;
  StatusBar.Panels[1].text:='Receptor: '+TekociNazivOsebe;
  if FNovaPrijava then begin
                    Panel3.enabled:=True;
                    Rezervacija_id.enabled:=True;
                    Dat_pri.enabled:=False;
                    SpeedButton1.enabled:=True;
                    zacetek;
                  end else begin
                    Panel3.enabled:=False;
                    Rezervacija_id.enabled:=False;
                    Dat_pri.enabled:=True;
                    SpeedButton1.enabled:=False;
                    Pripravipremestitev;
                  end;
end;

procedure TdlgPrijave.podatki1Enter(Sender: TObject);
begin
  inherited;
  Ftestiraj := True;
  SpeedButton1.enabled:=True;
  if not(gost='---') then gost:=Podatki1.text;
end;

procedure TdlgPrijave.PomocEditaGosta;
begin
    if dlgGosti.spreminjanje then with dmGosti do begin
      dmPrijave.tblPrijaveGOST_ID.asinteger:=tblGostiGost_id.asinteger;
      podatki1.text:=tblGostiNaziv.asstring;
      Podatki2.text:=tblGostiNas_ulica.asstring;
      Podatki3.text:=tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;
      Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
      Podatki5.text:=tblGostiOpomba.asstring;
      DrzavaId:=tblGostiDrzava_Id.asInteger;
      Tekocispol:=tblGostiSPOL.asstring;
      gost:=Podatki1.text;
    end;
    activecontrol:=Podatki1;
    Podatki1.selectall;
end;

procedure TdlgPrijave.PopravljanjePodatkovGosta;
var naziv,naslov,kraj,rojen,opomba:string;
    st_gosta:integer;
begin
  if not(gost_id.text='0') then begin
    dmgosti.tblGosti.Locate('GOST_ID',strtoint(Gost_id.text),[]);
    PomocEditaGosta;
  end else begin
    naziv:=podatki1.text;
    if dmGosti.PrikaziGosta(naziv,st_gosta,naslov,kraj,rojen,opomba) then begin
      dmgosti.tblGosti.Locate('GOST_ID',st_gosta,[]);
      PomocEditaGosta;
    end else begin
      PomocInsertaGosta;
    end;
  end;
end;

procedure TdlgPrijave.podatki1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var naziv,naslov,kraj,rojen,opomba:string;
    st_gosta,drz_id:integer;
    spo:string;
    ok:boolean;

begin
inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehGostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drz_id,spo) then begin
                dmPrijave.tblPrijaveGOST_ID.asinteger:=st_gosta;
                podatki1.text:=naziv;
                Podatki2.text:=naslov;
                Podatki3.text:=kraj;
                Podatki4.text:=rojen;
                Podatki5.text:=opomba;
                DrzavaId:=drz_id;
                TekociSpol:=spo;
                if AliJeGostPrijavljen then gost:='---'
                                       else gost:=Podatki1.text;
              end;
              Podatki1.selectall;
            end;
    VK_F4 : begin
              PopravljanjePodatkovGosta;
            end;
    VK_F6 : begin
              SpeedButton1Click(self);
            end;
  end;
end;

procedure TdlgPrijave.STORITEV_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var vrstastor,stor,ceni_ai:Longint;
    cena:Double;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(3,         { 3 - BIVANJE }
                          SifraPogodbe,
                          TekociObrat,
                          TekocaValuta,
                          DatumCenika,
                          vrstastor,stor,ceni_ai,cena) then begin
                storitev_id.text:=inttostr(stor);
                storitev.text:=NazivStoritve(3,stor);
                CenaStoritve_B.text:=FormatFloat('##,###,##0.00',CenaStoritve(ceni_ai,TekocaValuta));
                Storitev_ai:=ceni_ai;
                OsnovaBivanja:=OsnovnaCenaBivanja(Storitev_ai,TekocaValuta);
              end;
            end;
  end;
end;

procedure TdlgPrijave.DAJATEV1_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var vrstastor,stor,ceni_ai:Longint;
    cena:Double;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(4,         { 4 - DAJATVE }
                          SifraPogodbe,
                          TekociObrat,
                          TekocaValuta,
                          DatumCenika,
                          vrstastor,stor,ceni_ai,cena) then begin
                dajatev1_id.text:=inttostr(stor);
                dajatev1.text:=NazivStoritve(4,stor);
                Daj1Cena:=CenaStoritve(ceni_ai,TekocaValuta);
                CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
                Dajatev1_ai:=ceni_ai;
              end;
            end;
  end;
end;

procedure TdlgPrijave.DAJATEV2_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var vrstastor,stor,ceni_ai:Longint;
    cena:Double;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(4,         { 4 - DAJATVE }
                          SifraPogodbe,
                          TekociObrat,
                          TekocaValuta,
                          DatumCenika,
                          vrstastor,stor,ceni_ai,cena) then begin
                dajatev2_id.text:=inttostr(stor);
                dajatev2.text:=NazivStoritve(4,stor);
                Daj2Cena:=CenaStoritve(ceni_ai,TekocaValuta);
                CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
                Dajatev2_ai:=ceni_ai;
              end;
            end;
  end;
end;

function sifraSpola:integer;
begin
  if dmPrijave.tblPrijaveali_zaseda_lez.asstring='N' then result:=$FF else
    if TekociSpol='M' then result:=0 else result:=1;
end;

Procedure prirediDanPrihoda(zacetek:string ;var Z,K,V:integer);
var Zajtrk,Kosilo,Vecerja:Integer;
begin
  Zajtrk:=0;Kosilo:=0;Vecerja:=0;
   if zacetek ='Z' then begin
      Inc(Zajtrk, Z);
      Inc(Kosilo, K);
      Inc(Vecerja, V);
    end
    else if zacetek ='K' then begin
      Inc(Kosilo, K);
      Inc(Vecerja, V);
    end
    else if zacetek ='V' then begin
      Inc(Vecerja, V);
    end;
    Z:=Zajtrk;K:=Kosilo;V:=Vecerja;
end;

procedure PrenesiTelefoneGostu(Soba : LongInt);
var
  Telefon,Cenik_ai : LongInt;

  function VpisStoritveGostuOK(PrijavaID,ObratID,Vrsta,Storitev,CenikAI : LongInt;
                               Kolicina : LongInt; CenaStor : Double;
                               Racun,Izvor : LongInt) : boolean;
  var
    Pozicija,ObracStor : LongInt;
    Sedaj : TDateTime;
    CenaStor_str : string;

    function NovaPozicija  : Integer;
    begin
      Result := 1;
      dmSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
                  ' where PRIJAVA_ID='+IntToStr(PrijavaID), 'DBRECEPC');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
        Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
    end;

    function NacinObracunaStoritve : LongInt;
    begin
      Result := 0;
      dmSQL.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST,PRIJAVA'+
                  ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                    ' and PRIJAVA.OBRAT_ID = '+IntToStr(ObratID)+
                    ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(PrijavaID), 'DBRECEPC');

      if (not dmSQL.Prazno) then
        Result := dmSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
    end;

  begin
    Result := false;

    try
      Sedaj := Now;
      str(CenaStor:13:2,CenaStor_str);
      ObracStor := NacinObracunaStoritve;
      Pozicija := NovaPozicija;

      dmSQL.Exec('insert into PREMESTITEV '+
                 '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                  'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                  'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,POGODBA_ID,OSEBA_ID) '+
                 'values ('+IntToStr(PrijavaID)+','+
                            IntToStr(Pozicija)+','+
                            IntToStr(ObratID)+','+
                            #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                            IntToStr(ObracStor)+','+
                            FormatSQLDateTime(Sedaj)+','+
                            FormatSQLDateTime(Sedaj)+','+
                           '0' +','+
                            IntToStr(Vrsta)+','+
                            IntToStr(Storitev)+','+
                            IntToStr(CenikAI)+','+
                            IntToStr(Kolicina)+','+
                           '705' +','+
                            CenaStor_str+','+
                           '0' +','+
                            IntToStr(Racun)+','+
                            IntToStr(Izvor)+')', 'DBRECEPC');
      Result := true;
    except
    end;
  end;

begin
  if (Recepcija_prm<>'ZDR_DOM') OR (dmprijave.tblPrijaveALI_ZASEDA_LEZ.AsString<>'D') then begin
    Telefon := dmCheckPTT.TelefonVSobi(Soba);

    if Telefon <> 0 then begin

      with dmPremestitve do begin
        sqlPTT_Sobe.Close;
        sqlPTT_Sobe.SQL.Clear;
        sqlPTT_Sobe.SQL.ADD('select * from IMPULZI where TELEFON_ID='+IntToStr(Telefon)+
                            ' and STATUS=0'+
                            ' and DATUM_KLICA>='+FormatSQLDate(Date));
        sqlPTT_Sobe.Open;

        if not sqlPTT_Sobe.EOF then begin
          CenaStoritveNaDan(IND_CENIK,TekociObrat,Dodatne,SifraPTT_prm,SifraTolar,DatumCenika, Cenik_ai);

          while not sqlPTT_Sobe.EOF do begin
            VpisStoritveGostuOK(dmprijave.tblPrijavePRIJAVA_ID.AsInteger,TekociObrat,
                                Dodatne,SifraPTT_prm,Cenik_ai,
                                sqlPTT_Sobe.FieldByName('IMPULZI').AsInteger,
                                sqlPTT_Sobe.FieldByName('CENA').AsFloat,
                                IND_CENIK,0);

            dmCheckPTT.OznaciStatusImpulza(sqlPTT_Sobe.FieldByName('IMPULZI_AI').AsInteger,
                                           dmprijave.tblPrijavePRIJAVA_ID.AsInteger);

            sqlPTT_Sobe.Next;
          end;
        end;
      end;

    end;
  end;
end;

procedure TdlgPrijave.PotrditevPrijave;
var Sql1:TFDQuery;
    PopustId,TipPr,Prostorid,Jezik:LongInt;
    CenaDajatve,CenaDodStor:Double;
    M_Z,stevecKolicine:integer;
    Opis,PriimekInIme:string;
    Z,K,V,SifraZ,SifraK,SifraV:Integer;
    ok:boolean;
begin
{  DmPremestitve.ZapisiVPremestitve
  (Èez_koliko_dni,Tip_Prostora,ProstorId,Jezik,PogodbaId,VrstaStoritve,StoritevId,CenikAi,
  CenaZaVnos,Kolicina,status,Datum_zacetka,Datum_konca,PopustId,Procent_popusta); }
  dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  PriimekInIme:=Podatki1.text;
  M_Z:=SifraSpola;
  TipPr:=strtoint(tip_prostor_id.text);
  ProstorId:=strtoint(prostor_id.text);
  Jezik:=strtoint(jezikovna_skupina.text);
  if popust_id.text='' then PopustId:=0
                       else PopustId:=StrToInt(Popust_id.text);
{  Zapis Bivanja }
  DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,CenaBivSPopustom(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,PopustId,PopustOds);
{  Zapis Dajatev 1 }
  if not((Dajatev1_Id.text='')or(Dajatev1_Id.text='0'))then
    DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,Daj1Cena,0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0);
{  Zapis Dajatev 2 }
  if not((Dajatev2_Id.text='')or(Dajatev2_Id.text='0'))then
    DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,Daj2Cena,0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0);
{  Zapis Dodatnih in zdravstvenih storitev }
  Sql1:=TFDQuery.create(self);
  Sql1.Sql.clear;
  Sql1.sql.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,IZPIS_DANE FROM CENIK_SEST WHERE (CENIK_AI='+
                IntToStr(Storitev_Ai)+') AND (VRSTA_STORITVE>4)');
  sql1.ConnectionName:='DBRECEPC';
  sql1.Open;
  while not(sql1.EOF) do begin
    CenaDodStor:=CenaSestavine(sql1.fieldbyname('SES_CENIK_AI').AsInteger,TekocaValuta);
    stevecKolicine:=0;
    while not(stevecKolicine=strtoint(kolicina.text))do begin
      if (sql1.fieldbyname('KOLICINA').asinteger=1)and
         (sql1.fieldbyname('VRSTA_STORITVE').asinteger=6)  {èe je ena zdravstvena}
          then DmPremestitve.ZapisiVPremestitve(3,TipPr,ProstorId,Jezik,SifraPogodbe,
                          sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                          sql1.fieldbyname('STORITEV_ID').asinteger,
                          sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                          CenaSPopustom(CenaDodStor),
                          (sql1.fieldbyname('KOLICINA').asinteger),
                          sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                          TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,
                          skupinskinacinobracuna,PopustId,PopustOds)
          else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,
                          sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                          sql1.fieldbyname('STORITEV_ID').asinteger,
                          sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                          CenaSPopustom(CenaDodStor),
                          (sql1.fieldbyname('KOLICINA').asinteger),
                          sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                          TekociPrihod+((steveckolicine)*Fdolzinapaketa),TekociOdhod,
                          skupinskinacinobracuna,PopustId,PopustOds);
      stevecKolicine:=StevecKolicine+1;
    end;
    sql1.next;
  end;
  sql1.free;
{  Zapis Gosta èe še ni! }
  If dmPrijave.TblPrijaveGost_id.AsInteger=0 then begin
    TekociGost := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');
    DmSql.exec('INSERT INTO GOST (GOST_ID,TIP_GOST,STALNOST,NAZIV,SPOL,DRZAVA_ID,SPOROCILA)'+
               ' VALUES ('+IntToStr(TekociGost)+','+#39+'D'+#39+','+#39+'P'+#39+','+
               #39+PriimekInIme+#39+','+#39+TekociSpol+#39+','+'1'+','+#39+'N'+#39+')','DBRECEPC');
    DmPrijave.TblPrijaveGost_Id.AsInteger:=TekociGost;
  end;
{  Sprememba statusa prostora! }
  PostaviStatusSobe(TekociObrat,0,ProstorId,1);
{  Inverti }
  IzprazniInverteRezervacije(StrToInt(Rezervacija_Id.text),StrToInt(Postavka_Id.text),TipPr,ProstorId,TekociPrihod,TekociOdhod,M_Z);
  Invert_Zasedi_ST ( TekociObrat,0,TipPr,ProstorId,TekociPrihod,TekociOdhod,1,1,M_Z);
{  Poroèilo kuhinji }
  DolociObrokeStoritve(Storitev_ai,Z,K,V,SifraZ,SifraK,SifraV);
  PrirediDanPrihoda(DmPrijave.TblPrijaveTIP_OBROK_P.asstring,Z,K,V);
  ZapisiPorociloKuhinji(Tekociobrat,dmprijave.tblPrijaveDAT_PRI.value,dmprijave.tblPrijavePRIJAVA_ID.asinteger,ProstorId,Z,K,V,SifraZ,SifraK,SifraV);

{  kronologija }
  opis:='VPIS PRIJAVE GOSTA  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV_ID.text;
  dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,Opis);

                     {Obrat,Prijava,Placnik,Soba,CenikAi : LongInt;
                      ImeGosta,ImeStor : string;
                      DatumOd,DatumDo : TDateTime;}
  if FKart_ai = 0 then
    VpisGostaKartPrijOK(TekociObrat,TekocaPrijava,dmprijave.tblPrijaveSKUPINA_ID.asInteger,
                        ProstorId,Storitev_Ai,
                        PriimekInIme,Storitev.Text,
                        TekociPrihod,TekociOdhod)
  else
    VpisGostaIzPredpripraveKartPrijOK(FKart_ai,TekociObrat,TekocaPrijava,dmprijave.tblPrijaveSKUPINA_ID.asInteger,
                                      ProstorId,Storitev_Ai,
                                      PriimekInIme,Storitev.Text,
                                      TekociPrihod,TekociOdhod);

  dmCheckPTT.SprostiTelefon(ProstorId,PriimekInIme);
  PrenesiTelefoneGostu(ProstorId);


  if (izbranasoba=-9999)or(izbranasoba=-99999) then begin
    izbranasoba:=-9999;
    Oskupina:=dmPrijave.tblPrijaveSKUPINA_ID.asinteger;
    Otipgosta:=dmPrijave.tblPrijaveTIP_GOST_ID.asinteger;
    Otipprogram:=dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger;
    Orezervacija:=dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger;
    Opostavka:=dmPrijave.tblPrijavePOSTAVKA_ID.asinteger;
    Odatodh:=dmPrijave.tblPrijaveDAT_ODH.value;
    OobrokP:=dmPrijave.tblPrijaveTIP_OBROK_P.asstring;
    OobrokO:=dmPrijave.tblPrijaveTIP_OBROK_O.asstring;
    Oalizaseda:=dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring;
    dmprijave.tblprijave.post;
  end else begin
    if izbranaSoba<0 then begin
      izbranasoba:=-10000;
      dmprijave.tblprijave.post;
    end else begin
      dmprijave.tblprijave.post;
    end;
  end;

  dmGosti.PostaviSteviloBivanj(DmPrijave.TblPrijaveGost_Id.AsInteger, 1);

  if dmBazeRos.DBRECEPCIJA.InTransaction then dmBazeRos.DBRECEPCIJA.Commit;
  ok:=True;
EXCEPT
  ok:=False;
  if dmBazeRos.DBRECEPCIJA.InTransaction then dmBazeRos.DBRECEPCIJA.RollBack;
  MessageDlg('Zapis prijave ni uspel! Ponovi prijavo.',mtError,[mbOk],0);
END;

  if ok then begin
    if izbranaSoba<0 then begin
      dmprijave.tblprijave.insert;
      zacetek;
    end;
  end else close;
end;

procedure TdlgPrijave.PotrditevPremestitve;
var Sql1:TFDQuery;
    PopustId,TipPr,Prostorid,Jezik:LongInt;
    CenaDajatve,CenaDodStor:Double;
    M_Z,StevecKolicine:integer;
    Opis,PriimekInIme:string;
    Z,K,V,SifraZ,SifraK,SifraV:Integer;
    ZakleniPTT : boolean;
begin
{  DmPremestitve.ZapisiVPremestitve
  (Èez_koliko_dni,Tip_Prostora,ProstorId,Jezik,PogodbaId,VrstaStoritve,StoritevId,CenikAi,
  CenaZaVnos,Kolicina,status,Datum_zacetka,Datum_konca,PopustId,Procent_popusta); }

  dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  {dodloèimo tekoèo premestitev}
  TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
  PriimekInIme:=Podatki1.text;
  {Odstranimo premestitve planirane naprej}
  BrisiStatusB(TekocaPrijava);
  {èe se je spremenilo bivanje ali valuta potem briši dodatne in zdr storitve}
  if not((PrvoBivanje=StrToInt(Storitev_id.text))and(PrvaValuta=StrToInt(Valuta_id.text)))then
    BrisiDodatneStoritve(TekocaPrijava,trunc(TekociPrihod)+1);
  {èe se je skrajšalo bivanje potem briši presežene dodatne in zdr storitve}
  if (PrvoBivanje=StrToInt(Storitev_id.text))and(PrvaValuta=StrToInt(Valuta_id.text))and
     (trunc(TekociOdhod)<trunc(PrviOdhod))then
    BrisiDodatneStoritve(TekocaPrijava,trunc(TekociOdhod)+1);
  {Premestitve z statusom A priredimo Dat_kon in status èe je potrebno}
  if trunc(TekociPrihod)=DatumObracuna
    then dmsql.exec('UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociPrihod)+
                         ', STATUS='+#39+'N'+#39+
                    ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                      ' AND STATUS='+#39+'A'+#39,'DBRECEPC')
    else dmsql.exec('UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociPrihod)+
                    ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                      ' AND STATUS='+#39+'A'+#39,'DBRECEPC');

  M_Z:=SifraSpola;
  TipPr:=strtoint(tip_prostor_id.text);
  ProstorId:=strtoint(prostor_id.text);
  Jezik:=strtoint(jezikovna_skupina.text);
  if popust_id.text='' then PopustId:=0
                       else PopustId:=StrToInt(Popust_id.text);
{  Zapis Bivanja }
  if trunc(TekociPrihod)=DatumObracuna
    then DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,CenaBivSPopustom(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,PopustId,PopustOds)
    else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,CenaBivSPopustom(OsnovaBivanja),0,0,'B',TekociPrihod,TekociOdhod,skupinskinacinobracuna,PopustId,PopustOds);
{  Zapis Dajatev 1 }
  if not((Dajatev1_Id.text='')or(Dajatev1_Id.text='0'))then
   if trunc(TekociPrihod)=DatumObracuna
    then DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,Daj1Cena,0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0)
    else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,Daj1Cena,0,0,'B',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0);
{  Zapis Dajatev 2 }
  if not((Dajatev2_Id.text='')or(Dajatev2_Id.text='0'))then
   if trunc(TekociPrihod)=DatumObracuna
    then DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,Daj2Cena,0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0)
    else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,Daj2Cena,0,0,'B',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0);
{  Zapis Dodatnih in zdravstvenih storitev èe se je storitev ali valuta spremenila}
  if not((PrvoBivanje=StrToInt(Storitev_id.text))and(PrvaValuta=StrToInt(Valuta_id.text)))then begin
    Sql1:=TFDQuery.create(self);
    Sql1.Sql.clear;
    Sql1.sql.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,IZPIS_DANE FROM CENIK_SEST WHERE (CENIK_AI='+
                  IntToStr(Storitev_Ai)+') AND (VRSTA_STORITVE>4)');
    sql1.ConnectionName:='DBRECEPC';
    sql1.Open;
    while not(sql1.EOF) do begin
      CenaDodStor:=CenaSestavine(sql1.fieldbyname('SES_CENIK_AI').AsInteger,TekocaValuta);
      stevecKolicine:=0;
      while not(stevecKolicine=strtoint(kolicina.text))do begin
        if (sql1.fieldbyname('KOLICINA').asinteger=1)and
           (sql1.fieldbyname('VRSTA_STORITVE').asinteger=6)  {èe je ena zdravstvena}
            then DmPremestitve.ZapisiVPremestitve(3,TipPr,ProstorId,Jezik,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,
                            skupinskinacinobracuna,PopustId,PopustOds)
            else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,
                            skupinskinacinobracuna,PopustId,PopustOds);
        stevecKolicine:=StevecKolicine+1;
      end;
      sql1.next;
    end;
    sql1.free;
  end;
{  Zapis Dodatnih in zdravstvenih storitev èe se je podaljšalo bivanje}
  if (PrvoBivanje=StrToInt(Storitev_id.text))and(PrvaValuta=StrToInt(Valuta_id.text))and
     (trunc(PrviOdhod)<trunc(TekociOdhod))then begin
     {ali je podaljšanje za paket}
     DolocisteviloPaketovPodaljsanja;
     Sql1:=TFDQuery.create(self);
     Sql1.Sql.clear;
     Sql1.sql.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,IZPIS_DANE FROM CENIK_SEST WHERE (CENIK_AI='+
                   IntToStr(Storitev_Ai)+') AND (VRSTA_STORITVE>4)');
     sql1.ConnectionName:='DBRECEPC';
     sql1.Open;
     while not(sql1.EOF) do begin
       CenaDodStor:=CenaSestavine(sql1.fieldbyname('SES_CENIK_AI').AsInteger,TekocaValuta);
       stevecKolicine:=0;
       while not(stevecKolicine=strtoint(kolicina.text))do begin
         if (sql1.fieldbyname('KOLICINA').asinteger=1)and
            (sql1.fieldbyname('VRSTA_STORITVE').asinteger=6)  {èe je ena zdravstvena}
            then DmPremestitve.ZapisiVPremestitve(3,TipPr,ProstorId,Jezik,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,
                            skupinskinacinobracuna,PopustId,PopustOds)
             else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,
                            skupinskinacinobracuna,PopustId,PopustOds);
        stevecKolicine:=StevecKolicine+1;
       end;
       sql1.next;
     end;
     sql1.free;
  end;
{  Sprememba statusa prostora! èe se je prostor spremenil}
  ZakleniPTT := false;
  if not(PrvaSoba=ProstorId) then begin
    if AliJeSobaPrazna(TekociObrat,PrvaSoba) then begin
      PostaviStatusSobe(TekociObrat,0,Prvasoba,StatusSobeOdjava_prm);
      ZakleniPTT := true;
    end;
    PostaviStatusSobe(TekociObrat,0,ProstorId,1);
  end;
{  Inverti èe se je prostor spremenil oz. datumska sprememba}
  if not(PrvaSoba=ProstorId) then begin
    Invert_Zasedi_ST ( TekociObrat,0,PrviTipPr,PrvaSoba,TekociPrihod,PrviOdhod,0,1,M_Z);
    Invert_Zasedi_ST ( TekociObrat,0,TipPr,ProstorId,TekociPrihod,TekociOdhod,1,1,M_Z);
  end else begin
    if TekociOdhod<PrviOdhod then
      Invert_Zasedi_ST ( TekociObrat,0,PrviTipPr,PrvaSoba,TekociOdhod,PrviOdhod,0,1,M_Z);
    if TekociOdhod>PrviOdhod then
      Invert_Zasedi_ST ( TekociObrat,0,PrviTipPr,PrvaSoba,PrviOdhod,TekociOdhod,1,1,M_Z);
  end;
{  Poroèilo kuhinji }
  DolociObrokeStoritve(Storitev_ai,Z,K,V,SifraZ,SifraK,SifraV);
  PrirediDanPrihoda(DmPrijave.TblPrijaveTIP_OBROK_P.asstring,Z,K,V);
  ZapisiPorociloKuhinji(Tekociobrat,dmprijave.tblPrijaveDAT_PRI.value,dmprijave.tblPrijavePRIJAVA_ID.asinteger,ProstorId,Z,K,V,SifraZ,SifraK,SifraV);

{  kronologija }
  opis:='VPIS PREMESTITVE GOSTA  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV_ID.text;
  dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,Opis);

                     {Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                      ImeGosta,ImeStor : string;
                      DatumOd,DatumDo : TDateTime;}
  SpremeniGostaKartPrijOK(TekociObrat,TekocaPrijava,dmprijave.tblPrijaveSKUPINA_ID.asInteger,
                          PrvaSoba, ProstorId,Storitev_Ai,
                          PriimekInIme,Storitev.Text,
                          TekociPrihod,TekociOdhod);

  if ZakleniPTT then
    dmCheckPTT.ZakleniTelefon(PrvaSoba,PriimekInIme);
  dmCheckPTT.SprostiTelefon(ProstorId,PriimekInIme);

  dmPrijave.tblPrijaveDAT_PRI.value := PrviPrihod;
  dmPrijave.tblPrijave.post;

  if dmBazeRos.DBRECEPCIJA.InTransaction then dmBazeRos.DBRECEPCIJA.Commit;
EXCEPT
  if dmBazeRos.DBRECEPCIJA.InTransaction then dmBazeRos.DBRECEPCIJA.RollBack;
  MessageDlg('Zapis premestitve ni uspel! Ponovi premestitev.',mtError,[mbOk],0);
END;

  close;
{  inherited;  }
end;

procedure TdlgPrijave.PotrditevStorno;
var TipPr,Prostorid,Jezik:LongInt;
    M_Z:integer;
    Opis,PriimekInIme:string;
    Z,K,V,SifraZ,SifraK,SifraV:Integer;
    ok:boolean;
    ZakleniPTT : boolean;
begin
  dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  ok:=false;
//  if LahkoStorniramPrijavo(TekociObrat,TekocaPrijava) then begin
  if dmPrijave.TblPrijaveDAT_PRI.value>DatumZadnjegaObracuna(Tekociobrat) then begin
    if AliObstajaKaksenRacun(TekocaPrijava) then begin
      MessageDlg('Gost že ima raèun, stornirat ni mogoèe!',mtError,[mbOk],0);
    end else begin
      if MessageDlg('Storniram prijavo?',mtconfirmation,[mbYes,mbNo],0)=mrYes then begin
        dmsql.exec('UPDATE PRIJAVA SET PRIJAVLJEN=''S'' WHERE PRIJAVA_ID='+
                    IntToStr(TekocaPrijava),'DBRECEPC');
        dmsql.exec('UPDATE PREMESTITEV SET PRIJAVLJEN=''S'' WHERE PRIJAVA_ID='+
                    IntToStr(TekocaPrijava),'DBRECEPC');
        ok:=True;
      end;
    end;
  end else begin
    MessageDlg('Storitve Gosta že zajema obraèun, stornirat ni mogoèe!',mtError,[mbOk],0);
  end;

  if ok then begin
    M_Z:=SifraSpola;
    TipPr:=strtoint(tip_prostor_id.text);
    ProstorId:=strtoint(prostor_id.text);
    Jezik:=strtoint(jezikovna_skupina.text);
  {  Sprememba statusa prostora! }
      ZakleniPTT := false;
      if AliJeSobaPrazna(TekociObrat,ProstorId) then begin
        PostaviStatusSobe(TekociObrat,0,ProstorId,StatusSobeOdjava_prm);
        ZakleniPTT := true;
      end;
  {  Inverti èe se je prostor spremenil oz. datumska sprememba}
      Invert_Zasedi_ST ( TekociObrat,0,TipPr,ProstorId,TekociPrihod,TekociOdhod,0,1,M_Z);
  {  Poroèilo kuhinji }
  //  DolociObrokeStoritve(Storitev_ai,Z,K,V,SifraZ,SifraK,SifraV);
  //  PrirediDanPrihoda(DmPrijave.TblPrijaveTIP_OBROK_P.asstring,Z,K,V);
  //  ZapisiPorociloKuhinji(Tekociobrat,dmprijave.tblPrijaveDAT_PRI.value,dmprijave.tblPrijavePRIJAVA_ID.asinteger,ProstorId,Z,K,V,SifraZ,SifraK,SifraV);
  {  kronologija }
    opis:='STORNO PRIJAVE GOSTA  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV_ID.text;
    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,Opis);

                       {Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                        ImeGosta,ImeStor : string;
                        DatumOd,DatumDo : TDateTime;}
    SpremeniGostaTipKartPrijOK(TekocaPrijava,'X');

    if ZakleniPTT then
      dmCheckPTT.ZakleniTelefon(ProstorId,PriimekInIme);

    dmGosti.PostaviSteviloBivanj(DmPrijave.TblPrijaveGost_Id.AsInteger, -1);
  end;

  if dmBazeRos.DBRECEPCIJA.InTransaction then dmBazeRos.DBRECEPCIJA.Commit;
EXCEPT
  if dmBazeRos.DBRECEPCIJA.InTransaction then dmBazeRos.DBRECEPCIJA.RollBack;
  MessageDlg('Storno prijave ni uspelo! Ponovi prijavo.',mtError,[mbOk],0);
END;

  close;
{  inherited;  }
end;

procedure TdlgPrijave.btnOkClick(Sender: TObject);
begin
  if scrollbox1.enabled
    then if FNovaPrijava then PotrditevPrijave
                         else PotrditevPremestitve
    else PotrditevStorno;
end;

procedure TdlgPrijave.STORITEV_IDExit(Sender: TObject);
var Vrednost,err:Integer;
    OsnCena : Double;
begin
  inherited;
  if not FTestiraj then Exit;
  Val(Storitev_id.text,Vrednost,err);
  if err=0 then begin
    Storitev.text:=NazivStoritve(3,Vrednost);
    if(Storitev.text='')then begin
      MessageDlg('Vnešena številka bivanja ne obstaja!',mtError,[mbOk],0);
      ActiveControl:=Storitev_Id;
      Storitev_Id.SelectAll;
    end else begin
      OsnCena := CenaStoritveNaDan(sifrapogodbe,TekociObrat,3,Vrednost,TekocaValuta,DatumCenika,Storitev_ai);
      if AgPopust<>0 then
        OsnCena := OsnCena * (100-AgPopust) / 100;
      CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnCena);

      if Storitev_ai=0 then begin
        MessageDlg('Izbrano bivanja ne obstaja v ceniku!',mtError,[mbOk],0);
        ActiveControl:=Storitev_Id;
        Storitev_Id.SelectAll;
      end
      else begin
        OsnovaBivanja:=OsnovnaCenaBivanja(Storitev_ai,TekocaValuta);
        DolocisteviloPaketov;

        if OsnovaBivanja=0 then
          if MessageDlg('Osnovna cena bivanja je 0,00! Nadajujem?',mtConfirmation,[mbYes,mbNo],0)=mrNo
             then begin ActiveControl:=Storitev_Id; Storitev_Id.SelectAll; end;
      end;
    end;
  end else begin
    MessageDlg('Vnešeni znaki niso številke!',mtError,[mbOk],0);
    ActiveControl:=Storitev_Id;
    Storitev_Id.SelectAll;
  end;
end;

procedure TdlgPrijave.DAT_ODHExit(Sender: TObject);
begin
  inherited;
  if not FTestiraj then Exit;

 { DatumObracuna:=Trunc(DatumZadnjegaObracuna(Tekociobrat));
  if dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna then begin
    MessageDlg('Datum prihoda ni ustrezen!',mtError,[mbOk],0);
    ActiveControl:=DAT_ODH;
    DAT_ODH.SelectAll;
  end
  else}
  if (dmPrijave.TblPrijaveDat_Pri.value > dmPrijave.TblPrijaveDat_Odh.value)or
     (dmPrijave.TblPrijaveDat_Odh.value<date) then begin
    MessageDlg('Vnešen datum ni ustrezen!',mtError,[mbOk],0);
    ActiveControl:=DAT_ODH;
    DAT_ODH.SelectAll;
  end else begin
    TekociPrihod:=dmPrijave.TblPrijaveDat_Pri.value;
    TekociOdhod :=dmPrijave.TblPrijaveDat_Odh.value;
    if not(storitev_id.Text='')then DolocisteviloPaketov;
  end;
end;

procedure TdlgPrijave.DAJATEV1_IDExit(Sender: TObject);
var Vrednost,err,cen_ai:Integer;
begin
  inherited;
  if not FTestiraj then Exit;
  if Dajatev1_id.text='' then begin
{    if MessageDlg('Ali je dajatev (taksa,zavarovanje) potrebna?',mtWarning,[mbYes,mbNo],0)=mrYes then begin}
    if ZahtevaDajatve_prm then begin
      ActiveControl:=Dajatev1_Id;
      Dajatev1_Id.SelectAll;
    end
    else begin
      Dajatev1.text:='';cenaDajatve1.text:='';
    end;
    exit;
  end;

  Val(Dajatev1_id.text,Vrednost,err);
  if err=0 then begin
    Dajatev1.text:=NazivStoritve(4,vrednost);
    if(Dajatev1.text='')then begin
      MessageDlg('Vnešena številka dajatve ne obstaja!',mtError,[mbOk],0);
      ActiveControl:=Dajatev1_Id;
      Dajatev1_Id.SelectAll;
    end else begin
      Daj1Cena:=CenaStoritveNaDan(SifraPogodbe,TekociObrat,4,vrednost,TekocaValuta,DatumCenika,cen_ai);
      if Cen_ai=0 then begin
        MessageDlg('Izbrana dajatev ne obstaja v ceniku!',mtError,[mbOk],0);
        ActiveControl:=Dajatev1_Id;
        Dajatev1_Id.SelectAll;
      end
      else begin
        Dajatev1_ai:=cen_ai;
        CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
      end;
    end;
  end else begin
    MessageDlg('Vnešeni znaki niso številke!',mtError,[mbOk],0);
    ActiveControl:=Dajatev1_Id;
    Dajatev1_Id.SelectAll;
  end;
end;

procedure TdlgPrijave.DAJATEV2_IDExit(Sender: TObject);
var Vrednost,err,cen_ai:Integer;
begin
  inherited;
  if not FTestiraj then Exit;
  if Dajatev2_id.text='' then begin
{    if MessageDlg('Ali je dajatev (taksa,zavarovanje) potrebna?',mtWarning,[mbYes,mbNo],0)=mrYes then begin}
    if ZahtevaDajatve2_prm then begin
      ActiveControl:=Dajatev2_Id;
      Dajatev2_Id.SelectAll;
    end
    else begin
      Dajatev2.text:='';cenaDajatve2.text:='';
    end;
    exit;
  end;

  Val(Dajatev2_id.text,Vrednost,err);
  if err=0 then begin
    Dajatev2.text:=NazivStoritve(4,vrednost);
    if(Dajatev2.text='')then begin
      MessageDlg('Vnešena številka dajatve ne obstaja!',mtError,[mbOk],0);
      ActiveControl:=Dajatev2_Id;
      Dajatev2_Id.SelectAll;
    end else begin
      if Dajatev1_id.text=Dajatev2_id.text then begin
        MessageDlg('Vnešena številka dajatve se ponavlja!',mtError,[mbOk],0);
        ActiveControl:=Dajatev2_Id;
        Dajatev2_Id.SelectAll;
      end else begin
        Daj2Cena:=CenaStoritveNaDan(SifraPogodbe,TekociObrat,4,vrednost,TekocaValuta,DatumCenika,cen_ai);
        if Cen_ai=0 then begin
          MessageDlg('Izbrana dajatev ne obstaja v ceniku!',mtError,[mbOk],0);
          ActiveControl:=Dajatev2_Id;
          Dajatev2_Id.SelectAll;
        end
        else begin
          Dajatev2_ai:=cen_ai;
          CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
        end;
      end;
    end;
  end else begin
    MessageDlg('Vnešeni znaki niso številke!',mtError,[mbOk],0);
    ActiveControl:=Dajatev2_Id;
    Dajatev2_Id.SelectAll;
  end;
end;

procedure TdlgPrijave.DAJATEV2_IDChange(Sender: TObject);
begin
  inherited;
  dajatev2.text:='';
  cenadajatve2.text:='0,00';
end;

procedure TdlgPrijave.POPUST_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odstotek:double;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPopustov(sifra,naziv,odstotek) then begin
                Popust_id.text:=inttostr(sifra);
                Popust.text:=naziv;
                Popust_ods.text:=FormatFloat('##,###,##0.00',odstotek);
                PopustOds:=odstotek;
              end;
            end;
  end;
end;

procedure TdlgPrijave.POPUST_IDExit(Sender: TObject);
var stevilo,err:integer;
    procent:double;
begin
  inherited;
  if not FTestiraj then Exit;
  if (Popust_id.text='')or(Popust_id.text='0')then begin PopustOds:=0; exit; end;
  Val(Popust_id.text,stevilo,err);
  if err=0 then begin
    Popust.text:=NazivPopusta(stevilo,procent);
    if(Popust.text='')then begin
      MessageDlg('Vnešena številka popusta ne obstaja!',mtError,[mbOk],0);
      ActiveControl:=Popust_id;
      Popust_id.SelectAll;
    end else begin
      Popust_ods.text:=FormatFloat('##,###,##0.00',procent);
      PopustOds:=procent;
    end;
  end else begin
      MessageDlg('Vnešeni znaki niso številke!',mtError,[mbOk],0);
      ActiveControl:=Popust_id;
      Popust_id.SelectAll;
  end;
end;

procedure TdlgPrijave.POPUST_IDChange(Sender: TObject);
var stevilo,err:integer;
    procent:double;
begin
  inherited;
  Val(Popust_id.text,stevilo,err);
  if err=0 then begin
    Popust.text:=NazivPopusta(stevilo,procent);
    Popust_ods.text:=FormatFloat('##,###,##0.00',procent);
    PopustOds:=procent;
  end else begin
    Popust.text:='';
    Popust_ods.text:='0.00';
    PopustOds:=0;
  end;
end;

Function TdlgPrijave.prepisRezervacije(RezervacijaId,DolociloId:LongInt):boolean;
var Sql2:TFDQuery;
    Soba,SteviloSob:Integer;
begin
  Sql2:=TFDQuery.create(self);
  Sql2.Sql.clear;
  sql2.sql.add('SELECT Partner_id,Tip_gost_id,Tip_program_id,datum_kon,Tip_obrok_p,Tip_obrok_o,pogodba_id,Tip_prostora,STATUS FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID='+IntToStr(RezervacijaId)+
              ' AND DOLOCILO_ID='+IntToStr(DolociloId));
  sql2.ConnectionName:='DBRECEPC';
  sql2.Open;
  if sql2.FieldByName('STATUS').asstring='S' then begin
    MessageDlg('Rezervacija je STORNIRANA!',mtError,[mbOk],0);
    Result:=False;
    sql2.free;
    exit;
  end;
  dmPrijave.TblPrijaveSkupina_id.asinteger:=sql2.FieldByName('Partner_id').asinteger;
  dmPrijave.TblPrijaveTip_gost_id.asinteger:=sql2.FieldByName('Tip_gost_id').asinteger;
  dmPrijave.TblPrijaveTip_program_id.asinteger:=sql2.FieldByName('Tip_program_id').asinteger;
  dmPrijave.TblPrijavedat_odh.value:=sql2.FieldByName('datum_kon').value;
  TekociOdhod := dmPrijave.TblPrijavedat_odh.value;
  dmPrijave.TblPrijavetip_obrok_p.asstring:=sql2.FieldByName('Tip_obrok_p').asstring;
  dmPrijave.TblPrijavetip_obrok_o.asstring:=sql2.FieldByName('Tip_obrok_o').asstring;
  if sql2.FieldByName('Pogodba_id').asinteger>0
     then begin
       SifraPogodbe:=sql2.FieldByName('Pogodba_id').asinteger;
       PogodbaRezervacije:=True;
     end else begin
       SifraPogodbe:=999999;
       PogodbaRezervacije:=False;
     end;
  Tip_Prostor_id.text:=sql2.FieldByName('Tip_prostora').asstring;
  SteviloSob:=SteviloRezerviranihSob(RezervacijaId,DolociloId);
  if SteviloSob=1
   then Prostor_id.text:=IntToStr(KateraSobaRezervirana(RezervacijaId,DolociloId,RezervacijaSobe))
   else If SteviloSob>1 then begin  {POTREBNO JE IZBRAT REZERVIRANO SOBO ÈE JE !!!}
          repeat
            Soba:=IzbiraRezerviraneSobe(RezervacijaId,DolociloId,RezervacijaSobe);
            if Soba>-999999 then Prostor_id.text:=IntToStr(Soba);
          until Soba>-999999;
        end else RezervacijaSobe:=-999999;
  {prepisemo se rezervirane storitve}
  sql2.Close;
  Sql2.Sql.clear;
  sql2.SQL.add('SELECT VRSTA_STORITVE, STORITEV_ID, AG_POPUST_ODS FROM REZERV_STORITVE WHERE REZERVACIJA_ID='+
               IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+IntToStr(DolociloId));
  sql2.Open;
  Dajatev1_id.text:='';Dajatev2_id.text:='';
  While not sql2.EOF do begin
    if sql2.fieldbyname('VRSTA_STORITVE').asinteger=3 then begin
       storitev_id.text:=sql2.fieldbyname('STORITEV_ID').asstring;
       AgPopust := sql2.fieldbyname('AG_POPUST_ODS').asFloat;
    end
    else if dajatev1_id.text='' then dajatev1_id.text:=sql2.fieldbyname('STORITEV_ID').asstring
            else dajatev2_id.text:=sql2.fieldbyname('STORITEV_ID').asstring;
    sql2.next;
  end;
  sql2.free;
end;

procedure TdlgPrijave.REZERVACIJA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var rezervacija,dolocilo:integer;
    status:string;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehDolocil(Tekociobrat,rezervacija,dolocilo,status) then begin
                if status='S' then begin
                  MessageDlg('Vnešena rezervacija je stornirana!',mtError,[mbOk],0);
                  ActiveControl:=Rezervacija_id;
                  Rezervacija_id.SelectAll;
                end else begin
                  dmPrijave.tblPrijaveRezervacija_id.asinteger:=rezervacija;
                  dmPrijave.tblPrijavePostavka_id.asinteger:=dolocilo;
                end;
              end;
            end;
  end;
end;

procedure TdlgPrijave.REZERVACIJA_IDExit(Sender: TObject);
var dolociloId,stevdolocil,RezervacijaId:integer;
    status:string;
begin
  inherited;
  if dmPrijave.tblPrijave['REZERVACIJA_ID'] = Null then
    dmPrijave.tblPrijave['REZERVACIJA_ID'] := 0;
  RezervacijaId:=dmPrijave.tblPrijaveRezervacija_id.asinteger;
  if (not FTestiraj)or(RezervacijaId=0) then begin RezervacijaSobe:=0;Exit;end;
  if (RezervacijaId>0)and(dmPrijave.tblPrijavePostavka_id.asinteger=0) then begin
    stevdolocil:=SteviloDolocilRezervacije(RezervacijaId);
    if stevdolocil>0 then begin
      if stevdolocil>1 then begin
        if ListaDolocilRezervacije(TekociObrat,RezervacijaId,dolociloId,status) then begin
          if status='S' then begin
            MessageDlg('Vnešena rezervacija je stornirana!',mtError,[mbOk],0);
            ActiveControl:=Rezervacija_id;
            Rezervacija_id.SelectAll;
          end else begin
            dmPrijave.tblPrijavePostavka_id.asinteger:=dolociloId;
            PrepisRezervacije(RezervacijaId,DolociloId);
          end;
        end else begin
          activecontrol:=rezervacija_id;
          rezervacija_id.selectall;
        end;
      end else begin
        DolociloId:=NajvecjeDolociloRezervacije(RezervacijaId);
        dmPrijave.tblPrijavePostavka_id.asinteger:=DolociloId;
        PrepisRezervacije(RezervacijaId,DolociloId);
      end;
    end else begin
      MessageDlg('Vnešena številka rezervacije ne obstaja!',mtError,[mbOk],0);
      ActiveControl:=Rezervacija_id;
      Rezervacija_id.SelectAll;
    end;
  end else begin
    PrepisRezervacije(dmPrijave.tblPrijaveRezervacija_id.asinteger,dmPrijave.tblPrijavePostavka_id.asinteger);
  end;
end;

procedure TdlgPrijave.REZERVACIJA_IDChange(Sender: TObject);
begin
  inherited;
  If (Dmprijave.tblPrijave.state in [dsEdit, dsInsert]) then
     Dmprijave.tblPrijavePostavka_id.AsInteger:=0;
end;

procedure TdlgPrijave.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
{ contol + enter ne dela !!}
end;

procedure TdlgPrijave.STORITEV_IDChange(Sender: TObject);
begin
  inherited;
  storitev.text:='';
  cenastoritve_b.text:='0,00';
end;

procedure TdlgPrijave.DAJATEV1_IDChange(Sender: TObject);
begin
  inherited;
  dajatev1.text:='';
  cenadajatve1.text:='0,00';
end;

procedure TdlgPrijave.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if izbranasoba<=-9999 then begin
    CanClose := True;
    if ModalResult=mrOk then
      CanClose := False
    else
      if FDataModule.Tabela.State <> dsBrowse then
        FDataModule.Tabela.Cancel;
  end else inherited;
end;

procedure TdlgPrijave.DAT_PRIChange(Sender: TObject);
begin
  inherited;
  CAS_PRI.text:=timeToStr(dmPrijave.tblPrijaveDAT_PRI.Value);
end;

procedure TdlgPrijave.DAT_PRIExit(Sender: TObject);
begin
  inherited;
  if not FTestiraj then Exit;
  DatumObracuna:=Trunc(DatumZadnjegaObracuna(Tekociobrat));
  if dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna then begin
    MessageDlg('Vnešen datum ni ustrezen!',mtError,[mbOk],0);
    ActiveControl:=DAT_PRI;
    DAT_PRI.SelectAll;
  end else TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
end;

procedure TdlgPrijave.KeyDown(var Key: Word; Shift: TShiftState);
begin
   if (ssCtrl in Shift) and (Key=VK_RETURN) then
     begin
       Key := 0;
     end
   else
     inherited;
end;

procedure TdlgPrijave.SpeedButton1Click(Sender: TObject);
var Skupina_id,Prostorid : LongInt;
    Datpri,Datodh : TDateTime;
    st_gosta, drz_id: integer;
    naziv, naslov, kraj, opomba, rojen, spo : string;
    tip,status,nadstropje:integer;
begin
//  inherited;
  if IzbiraPredPripravePrekoGosta(FKart_ai,st_gosta,naziv,Skupina_id,Prostorid,Datpri,Datodh) then begin
    if st_gosta = 0 then begin
      dmPrijave.tblPrijaveGOST_ID.asinteger:=st_gosta;
      podatki1.text:=naziv;
      repeat until DlgSpoli.showmodal=mrOK;
    end else begin
      dmPrijave.tblPrijaveGOST_ID.asinteger:=st_gosta;
      if PodatkiGosta(st_gosta,naziv,naslov,kraj,rojen,opomba,drz_id,spo) then begin
        Podatki1.text:=Naziv;
        Podatki2.text:=Naslov;
        Podatki3.text:=Kraj;
        Podatki4.text:=Rojen;
        Podatki5.text:=Opomba;
        DrzavaId:=drz_id;
        TekociSpol:=spo;
      end else begin
        Podatki1.text:='';
        Podatki2.text:='';
        Podatki3.text:='';
        Podatki4.text:='';
        Podatki5.text:='';
      end;
    end;
    dmPrijave.tblPrijaveSKUPINA_ID.Asinteger:=Skupina_id;
    if SobaObstaja(TekociObrat,Prostorid,tip,status,nadstropje) then begin
      Tip_prostor_id.text:=inttostr(tip);
      Tipprostora.text:=NazivTipaSobe(tip);
    end;
    PROSTOR_ID.text:=inttostr(Prostorid);
    dmPrijave.tblPrijaveDAT_PRI.AsDateTime:=Datpri;
    dmPrijave.tblPrijaveDAT_ODH.AsDateTime:=Datodh;
    TekociPrihod := dmPrijave.tblPrijaveDAT_PRI.value;
    TekociOdhod  := dmPrijave.tblPrijaveDAT_ODH.value;
    gost:=Podatki1.text;
  end
  else
    FKart_ai := 0;
end;

end.
