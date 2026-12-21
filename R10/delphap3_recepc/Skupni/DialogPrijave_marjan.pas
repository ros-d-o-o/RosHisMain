unit DialogPrijave_marjan;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls, wwdbedit, Wwdotdot, 
  Wwdbcomb, Db, Wwtable, wwdbdatetimepicker, Wwquery, Wwdatsrc, wwdblook, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdlgPrijave_marjan = class(Tform)
    Panel1: TPanel;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    PRIJAVA_ID: TDBEdit;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Label2: TLabel;
    GOST_ID: TDBEdit;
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
    Label31: TLabel;
    TIP_PROGRAM_ID: TDBEdit;
    tip_program: TEdit;
    lblF4: TLabel;
    Label32: TLabel;
    DBEdit1: TDBEdit;
    cbObroki: TComboBox;
    Label33: TLabel;
    sqlPrijava: TFDQuery;
    sqlPrijavaVRSTA_STORITVE: TFloatField;
    sqlPrijavaPRIJAVLJEN: TStringField;
    sqlPrijavaSTATUS: TStringField;
    sqlPrijavaNAC_OBR_STORITEV: TFloatField;
    sqlPrijavaDAT_ZAC: TDateTimeField;
    sqlPrijavaDAT_KON: TDateTimeField;
    sqlPrijavaCENA_SIT: TFloatField;
    sqlPrijavaKOLICINA: TFloatField;
    sqlPrijavaCENA_VLT: TFloatField;
    sqlPrijavaVALUTA_ID: TFloatField;
    sqlPrijavaOBLIKA_STORITVE: TFloatField;
    Label34: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    pnlIme: TPanel;
    podatki1: TEdit;
    LegaSobe: TLabel;
    lblF5: TLabel;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    cbPogodbaID: TwwDBLookupCombo;
    cbPrijavnina: TComboBox;
    procedure GOST_IDChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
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
    procedure TIP_PROGRAM_IDChange(Sender: TObject);
    procedure TIP_PROGRAM_IDExit(Sender: TObject);
    procedure TIP_PROGRAM_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure POPUST_ODSExit(Sender: TObject);
    procedure btnOK_ohraniClick(Sender: TObject);
    procedure btnOK_vpisClick(Sender: TObject);
    procedure pnlButtonsEnter(Sender: TObject);
    procedure DAT_PRIEnter(Sender: TObject);
    procedure cbPogodbaIDChange(Sender: TObject);
    procedure cbPogodbaIDExit(Sender: TObject);
    procedure Edit1Exit(Sender: TObject);
    procedure Edit2Exit(Sender: TObject);
    procedure pnlImeEnter(Sender: TObject);
    procedure pnlImeExit(Sender: TObject);
    procedure podatki1Exit(Sender: TObject);
  private
    { Private declarations }
    Stop : boolean;
    FKart_ai : LongInt;
    FNovaPrijava : Boolean;
    SpremembaP_TG : boolean;
    FTestiraj : Boolean;
    FNacObrac : integer;
    FDolzinaPaketa : integer;
    Sifrapogodbe : Integer;
    PogodbaRezervacije : Boolean;
    Gost : String;
    OsnovaBivanja:Double;
    Daj1Cena:Double;
    Daj2Cena:Double;
    PopustOds:Double;
    Storitev_ai:LongInt;
    Dajatev1_ai:LongInt;
    Dajatev2_ai:LongInt;
    TekocaValutaTT : Integer;
    PrvoBivanje,PrvoBivanje_ai,PrvaValuta,PrvaSoba,PrviTipPr:Integer;
    PrviObrokP,PrviObrokO : string;
    PrvaValTT,PrvaTT1_ai,PrvaTT2_ai:Integer;
    PrviPrihod,PrviOdhod:TDateTime;
    PrviObroki:string;
    RezervacijaTipa,RezervacijaSobe : Integer;{stevilka sobe, ki ji zmanjsamo inverte rezervacije}
    Oskupina,Otipgosta,Otipprogram,Orezervacija,Opostavka:integer;
    ODatPri,Odatodh:TDateTime;
    OobrokP,OobrokO,Oalizaseda,OOpomba:string;
    AgPopust : Double;
    Dni,OstaneDni : integer;
    PrenesiDS_rez : boolean;
    DodatnoLezisce : boolean;
    Drz_id_rez : integer;
    procedure zacetek;
    procedure PripraviPremestitev;
    function AliJeGostPrijavljen:boolean;
    procedure KontrolaMirovanja;
    procedure PostaviPorociloZaKuhinjo;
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
    procedure Osvezi_AI_IzCenika;
    procedure DolociPostrezbo;
    procedure PostaviOtroskiPopust(brisi : boolean);
    procedure Kontrola_DodLezezisce_PostaviPopust(Tip,Soba : LongInt);
    procedure DolociSaldoZaPopravek;
    procedure DolociSaldoZaPopravekCene;
    function PodatkiOK : boolean;
    procedure PostaviDajatve;
    procedure Postavi_cbPogodbaID;
    procedure PrikazVsebineGosta;
  public
    { Public declarations }
    KasnejsiPrihod : boolean;
    property NovaPrijava: Boolean Read FNovaPrijava Write FNovaPrijava;
    procedure PripraviPodatkeOhranitve;
  end;

const skupinskinacinobracuna=0;

var
  dlgPrijave_marjan: TdlgPrijave_marjan;

implementation

uses
  DataPrijave, DialogGosti, Globals, DataGosti, DataPremestitve, DialogSpoli, 
  DataPrijaveOsnova, UnitListeREC, DataProstori, DataSQL, DataStor_Cenik, 
  DataKronologija, DataKartPrij, Global_params, DataCheckPTT, BazeROS, 
  DataAIOsnovaSeqRCP, AppGlob, FormDodajPartner, FormPrenosNPL, DataTecaji, 
  UnitKonvertSQL, FormPrijavaTipi, DialogDodatneStoritve, FormPrenosREZ;

{$R *.DFM}

procedure TdlgPrijave_marjan.PripraviPodatkeOhranitve;
begin
    Oskupina:=dmPrijave.tblPrijaveSKUPINA_ID.asinteger;
    Otipgosta:=dmPrijave.tblPrijaveTIP_GOST_ID.asinteger;
    Otipprogram:=dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger;
    Orezervacija:=dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger;
    Opostavka:=dmPrijave.tblPrijavePOSTAVKA_ID.asinteger;
    ODatPri:=dmPrijave.tblPrijaveDAT_PRI.value;
    Odatodh:=dmPrijave.tblPrijaveDAT_ODH.value;
    OobrokP:=dmPrijave.tblPrijaveTIP_OBROK_P.asstring;
    OobrokO:=dmPrijave.tblPrijaveTIP_OBROK_O.asstring;
    Oalizaseda:=dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring;
    OOpomba:=dmPrijave.tblPrijaveOpomba.asstring;

    {ohrani gosta}
    {if (Recepcija_prm='KAMP') OR (Recepcija_prm='BLED_GHT')  then}
      dlggosti.OhraniGosta_id := dmPrijave.TblPrijaveGost_Id.AsInteger;
end;

function sifraSpola:integer;
begin
  if dmPrijave.tblPrijaveali_zaseda_lez.asstring='N' then result:=$FF else
    if TekociSpol='M' then result:=0 else result:=1;
end;

procedure TdlgPrijave_marjan.KontrolaMirovanja;
begin
  dmsql.query('select RACUNI.RACUN_ID, GOST.NAZIV as ImeGosta, STR_MESTO.NAZIV as Obrat, RACUNI.DATUM_RACUNA '+
                'from RACUNI, GOST, STR_MESTO '+
               'where RACUNI.STATUS = 4 '+
                ' and RACUNI.GOST_ID = GOST.GOST_ID '+
                ' and RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                ' and RACUNI.GOST_ID = '+IntToStr(dmPrijave.tblPrijaveGost_id.AsInteger),'DBRECEPC');

  if (not dmsql.Prazno) then begin
    MessageDlg('Gost  '+Trim(dmsql.sql.fieldbyname('ImeGosta').AsString)+
               '  ima raèun v mirovanju (št.: '+IntToStr(dmsql.sql.fieldbyname('RACUN_ID').AsInteger)+
               ',  datum: '+DateToStr(dmsql.sql.fieldbyname('DATUM_RACUNA').AsDateTime)+
               ', '+Trim(dmsql.sql.fieldbyname('Obrat').AsString)+') !',mtWarning,[mbOk],0);
  end;
end;

function TdlgPrijave_marjan.AliJeGostPrijavljen:boolean;
var
  Tekst : string;
begin
  dmsql.query('SELECT PRIJAVLJEN FROM PRIJAVA WHERE GOST_ID='+
              IntToStr(dmPrijave.tblPrijaveGost_id.AsInteger)+' AND PRIJAVLJEN=''D''','DBRECEPC');
  if (not dmsql.Prazno) AND
     (dmsql.sql.fieldbyname('PRIJAVLJEN').AsString = 'D') then begin
    if Prevedi_prm then
      Tekst := 'Birani gost je veè prijavljen!'
    else
      Tekst := 'Izbrani gost je že prijavljen!';

    MessageDlg(Tekst,mtError,[mbOk],0);
    result:=true;

    if Priimek__Ime_prm then begin
      ActiveControl := Edit2;
      Edit2.SelectAll;
    end
    else begin
      ActiveControl:=Podatki1;
      Podatki1.SelectAll;
    end;
  end
  else begin
    KontrolaMirovanja;

    result := false;
  end;
end;

Procedure TdlgPrijave_marjan.DolocisteviloPaketov;
var dnevi:integer;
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

Procedure TdlgPrijave_marjan.DolocisteviloPaketovPodaljsanja;
var dnevi:integer;
begin
  Dnevi:=trunc(int(tekociOdhod)-int(PrviOdhod));
  dmsql.query('SELECT KOLICINA FROM CENIK_SEST WHERE (VRSTA_STORITVE<3) AND (CENIK_AI='+
               IntToStr(Storitev_ai)+')','DBRECEPC');
  if dmsql.sql.fieldbyname('KOLICINA').Asinteger=0
    then Dni:=1
    else Dni:=dmsql.sql.fieldbyname('KOLICINA').Asinteger;
  FdolzinaPaketa:=Dni;
{----------koliko paketov-------}

  OstaneDni := dnevi mod Dni;
  if (dnevi mod Dni)=0                                { èe se paket izide veè krat}
    then kolicina.text:=inttostr(dnevi div Dni)
    else if ((dnevi mod Dni) / Dni)>0.75 {0.5}        {  }
      then begin
           kolicina.text:=IntToStr((dnevi div Dni)+1);
           OstaneDni:=0;
      end
      else kolicina.text:=IntToStr(dnevi div Dni);
end;

Procedure IzprazniInverteRezervacije(RezervacijaId,DolociloId,TipPr,ProstorId:LongInt;DatZac,DatKon:TDateTime;M_Z:integer);
var status:string;
    SeSob, modul:double;
    kdaj,potrjena,rezervirana,kolikooseb,kolikosob,koristioseb:integer;

  function PrviVpisSobe : boolean;
  var
    Napaka, Prosto_L : LongInt;
  begin
     Result := Invert_KontrolaProsto(TekociObrat,0,TipPr,ProstorId,
                                     DatZac,DatKon,
                                     1, { operacija zasedanja }
                                     1, { koliko oseb }
                                     $FF,
                                     Napaka, Prosto_L);
  end;

begin
{ izprazni inverte rezervacije }
  if dmprijave.tblprijaverezervacija_id.asinteger>0 then
    if DolociloObstaja(RezervacijaId,DolociloId,status,kolikooseb,kolikosob,koristioseb) then begin
      if not(status='U') then begin    {status U je ponudba, ki ne zasede invertov}
        if status='P' then begin potrjena:=1;rezervirana:=0;end
                      else begin potrjena:=0;rezervirana:=1;end;
        {modul:=kolikooseb/kolikosob;
        if frac(modul)=0 then kdaj:=trunc(modul) else kdaj:=trunc(modul)+1;}

        try
          SeSob := Trunc((kolikooseb-koristioseb) / (kolikooseb/kolikosob));
        except
          SeSob := kolikosob;
        end;

{ tip rezervacije }
        if PrviVpisSobe AND (SeSob<>0) then
          Invert_Zasedi (TekociObrat,0,dlgPrijave.RezervacijaTipa{TipPr},0,DatZac,DatKon,0,rezervirana,potrjena,M_Z);
        PostaviKoristiOsebDolocila(RezervacijaId,DolociloId,koristioseb+1);
{ soba rezervacije }
	if dlgPrijave.RezervacijaSobe>-999999 then begin
          Invert_Zasedi (TekociObrat,0,dlgPrijave.RezervacijaTipa{TipPr},dlgPrijave.RezervacijaSobe{ProstorId},DatZac,DatKon,0,rezervirana,potrjena,M_Z);
          PostaviKoristiOsebProstori(RezervacijaId,DolociloId,dlgPrijave.RezervacijaTipa{TipPr},dlgPrijave.RezervacijaSobe{ProstorId});
        end
        else if status='Z' then begin  { napotnica }
          PostaviProstorRezervacije(RezervacijaId,DolociloId,TipPr,ProstorId);
        end;
      end;
    end;
end;
{!}
Function CenaSPopustom(ZacCena,Procent:Double):Double;
begin
  if Procent<>0 then begin
    Result:=ZacCena-(ZacCena*Procent/100);
  end else Result:=ZacCena;
end;

Function CenaBivSPopustom(ZacCena:Double):Double;
var CenaDajatev:Double;
begin
  if dlgPrijave.PopustOds<>0 then begin
    cenadajatev:=OsnovnaCenaDajatevIzBivanja(dlgPrijave.Storitev_ai,TekocaValuta);
    Result:=ZacCena-((ZacCena-CenaDajatev)*dlgPrijave.PopustOds/100);
  end else Result:=ZacCena;
end;

procedure TdlgPrijave_marjan.GOST_IDChange(Sender: TObject);
begin
  inherited;
  podatki1.text:='';
  podatki2.text:='';
  podatki3.text:='';
  podatki4.text:='';
  podatki5.text:='';
  Edit1.text:='';
  Edit2.text:='';
end;

procedure TdlgPrijave_marjan.PripraviPremestitev;
var st_gosta,drzava,cenikai,daj1ai,daj2ai:integer;
    Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol,Dokum,Obroki:string;
    jezikId,valutaId,valutaIdTT,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,pogodbaId:integer;
    cena,cenad1,cenad2,popods,cenadajatev:double;
begin
  SpremembaP_TG := false;
  FTestiraj    := False;
  DatumCenika  := DatumAktualnegaCenika(TekociObrat);
  DatumObracuna:=Trunc(DatumZadnjegaObracuna(Tekociobrat));
  TekocaPrijava:= dmPrijave.tblPrijavePRIJAVA_ID.asinteger;
  PrviPrihod   := dmPrijave.tblPrijaveDAT_PRI.value;
  PrviOdhod    := dmPrijave.tblPrijaveDAT_ODH.value;
  PrviObrokP   := dmPrijave.tblPrijaveTIP_OBROK_P.asstring;
  PrviObrokO   := dmPrijave.tblPrijaveTIP_OBROK_O.asstring;

  if scrollbox1.enabled then begin
    Activecontrol:= skupina_id;
    dmPrijave.tblPrijaveDAT_PRI.value:=DatumObracuna;
  end;
  TekociPrihod := dmPrijave.tblPrijaveDAT_PRI.value;
  TekociOdhod  := dmPrijave.tblPrijaveDAT_ODH.value;
  if PodatkiGosta(StrToInt(GOST_ID.text),Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drzava,spol,Dokum) then begin
    Podatki1.text:=Naziv;
    Edit1.Text:=Priimek;
    Edit2.Text:=Ime;
    if Recepcija_prm='HIT' then begin
      Podatki2.text:=Naslov + ' - ' +Kraj;
      Podatki3.text:=Dokum;
      Podatki4.text:=Rojen;
    end
    else begin
      Podatki2.text:=Naslov;
      Podatki3.text:=Kraj;
      Podatki4.text:=Rojen;
    end;
    Podatki5.text:=Opomba;
    DrzavaId:=drzava;
    TekociSpol:=spol;
  end else begin
    Podatki1.text:='';
    Podatki2.text:='';
    Podatki3.text:='';
    Podatki4.text:='';
    Podatki5.text:='';
    Edit1.text:='';
    Edit2.text:='';
  end;
  if PodatkiBivanjaPrijave(TekocaPrijava,jezikId,valutaId,valutaIdTT,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,pogodbaId,cenikai,daj1ai,daj2ai,cena,cenad1,cenad2,popods,Obroki) then begin
    PrvoBivanje:=storitevId;
    PrvoBivanje_ai:=cenikai;
    PrvaValuta:=ValutaId;
    PrvaSoba:=ProstorId;
    PrviTipPr:=TipProstorId;
    Jezikovna_skupina.text:=inttostr(jezikId);
    valuta_id.text:=inttostr(valutaId);
    TekocaValuta:=ValutaId;
    TekocaValutaTT:=ValutaIdTT;
    ov2.caption:=OznakaValute(TekocaValutaTT);
    ov3.caption:=ov2.caption;
    PrviObroki := Obroki;
    cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(Obroki);

    {if ValutaDajatveSIT_prm then
      TekocaValutaTT := 705
    else
      TekocaValutaTT := TekocaValuta;}
    tip_prostor_id.text:=inttostr(tipprostorId);
    Prostor_id.text:=inttostr(prostorId);
    storitev_id.text:=inttostr(storitevId);
    if dajatev1Id=0 then begin dajatev1_id.Text:=''; CenaDajatve1.text:=''; end
                    else dajatev1_id.text:=inttostr(dajatev1Id);
    if dajatev2Id=0 then begin dajatev2_id.Text:=''; CenaDajatve2.text:=''; end
                    else dajatev2_id.text:=inttostr(dajatev2id);
    if popustId=0 then popust_id.text:=''
                  else popust_id.text:=inttostr(popustId);
    if dmPrijave.TblPrijaveREZERVACIJA_ID.asinteger=0 then PogodbaRezervacije:=False
                                                      else PogodbaRezervacije:=True;
    sifrapogodbe:=pogodbaId;
    Postavi_cbPogodbaID;
    Storitev_ai:=cenikai;
    PrvaValTT:=ValutaIdTT;
    PrvaTT1_ai:=daj1ai;
    PrvaTT2_ai:=daj2ai;
    Dajatev1_ai:=daj1ai;Dajatev2_ai:=daj2ai;
    Daj1Cena:=cenad1;Daj2Cena:=cenad2;
    PopustOds:=popods;
    cenaDajatev:=OsnovnaCenaDajatevIzBivanja(Storitev_ai,TekocaValuta);
    cena:=cena-CenaDajatev;
    if popods<>100 then
      OsnovaBivanja:=(cena*100)/(100-popods)
    else
      OsnovaBivanja:=0;
    OsnovaBivanja:=OsnovaBivanja+CenaDajatev;
    DolociSteviloPaketov;

    storitev.text:=NazivStoritve(3,storitevId);
    CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnovaBivanja);
    if SkrijPogodbeneCene(SifraPogodbe) then begin
      CenaStoritve_B.Visible := false;
      ov1.Visible := false;
    end
    else begin
      CenaStoritve_B.Visible := true;
      ov1.Visible := true;
    end;

    {OsnCena := CenaStoritveNaDan(sifrapogodbe,TekociObrat,3,Vrednost,TekocaValuta,DatumCenika,Storitev_ai);
    if AgPopust<>0 then
      OsnCena := OsnCena * (100-AgPopust) / 100;
    CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnCena);}

    if dajatev1Id<>0 then begin
                            dajatev1.text:=NazivStoritve(4,dajatev1Id);
                            CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
                          end;
    if dajatev2Id<>0 then begin
                            dajatev2.text:=NazivStoritve(4,dajatev2Id);
                            CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
                          end;
  end else begin
    Jezikovna_skupina.text:='';
    valuta_id.text:='';
    tip_prostor_id.text:='';Prostor_id.text:='';
    storitev_id.text:='';
    dajatev1_id.text:='';dajatev2_id.text:='';
    popust_id.text:='';
    sifrapogodbe:=IND_CENIK;
    Postavi_cbPogodbaID;
    PogodbaRezervacije:=False;
    Storitev_ai:=0;OsnovaBivanja:=0;
    Dajatev1_ai:=0;Dajatev2_ai:=0;
    Daj1Cena:=0;Daj2Cena:=0;
    PopustOds:=0;
    AgPopust := 0;
  end;
end;

procedure TdlgPrijave_marjan.DolociPostrezbo;
var
  Z,K,V,SifraZ,SifraK,SifraV:Integer;
begin
  try
    if (Recepcija_prm='PALACE') AND (PopustOds=100) then
      cbObroki.ItemIndex := 0
    else begin
      DolociObrokeStoritve(Storitev_ai,Z,K,V,SifraZ,SifraK,SifraV);
      cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(IntToStr(Z)+
                                                          IntToStr(K)+
                                                          IntToStr(V));
    end;
  except
  end
end;

procedure TdlgPrijave_marjan.PostaviOtroskiPopust(brisi : boolean);
var
  Year : Integer;
  Podan,OK : boolean;
  PopustID : LongInt;

begin
  if dmPrijave.TblPrijaveGost_id.AsInteger<>0 then begin
    DatRojen := Date-20*356;
    dmsql.query('SELECT DAT_ROJSTVA FROM GOST WHERE GOST_ID='+IntToStr(dmPrijave.TblPrijaveGost_id.AsInteger),'DBRECEPC');
    if not dmsql.Prazno then
      DatRojen := dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime;
  end;

  Year := Trunc((Date-DatRojen)/365);

  if brisi then
    Popust_id.text:='';

  OK := false;
  Podan := false;
  PopustID := 0;

  if DodatnoLezisce then
    dmsql.query('SELECT * FROM POPUST WHERE VRSTA='+#39+'P'+#39+
                ' order by DODATNO_L desc,POPUST_ID','DBRECEPC')
  else
    dmsql.query('SELECT * FROM POPUST WHERE VRSTA='+#39+'P'+#39+
                ' AND DODATNO_L='+#39+'N'+#39+
                ' order by POPUST_ID','DBRECEPC');

  while (not dmsql.sql.EOF) AND (not OK) do begin
    if (Year >= dmsql.sql.FieldByName('LETO_OD').asinteger) AND
       (Year < dmsql.sql.FieldByName('LETO_DO').asinteger) then begin

      PopustID := dmsql.sql.FieldByName('POPUST_ID').AsInteger;
      Podan := true;

      if DodatnoLezisce then begin
        if dmsql.sql.FieldByName('DODATNO_L').AsString='D' then
          OK := true;
      end
      else
        OK := true;
    end;

    dmsql.SQL.next;
  end;

  if Podan then
    Popust_id.text:=inttostr(PopustID);
end;

procedure TdlgPrijave_marjan.Kontrola_DodLezezisce_PostaviPopust(Tip,Soba : LongInt);
var
  Napaka, Prosto_L : LongInt;
begin
  if FNovaPrijava then begin
    if Soba<>0 then begin
      Invert_KontrolaProsto(TekociObrat,0,Tip,Soba,
                            TekociPrihod,TekociOdhod,
                            1, { operacija zasedanja }
                            1, { koliko oseb }
                            $FF,
                            Napaka, Prosto_L);

      if Napaka = 2 then
        DodatnoLezisce := true
      else
        DodatnoLezisce := false;
    end
    else
      DodatnoLezisce := false;

    PostaviOtroskiPopust(true);
  end;
end;

procedure TdlgPrijave_marjan.zacetek;
var drzava: integer;
    Naziv,Priimek,Ime, naslov, kraj, opomba, rojen, spol,Dokum : string;
    Tip,status,nadstropje:integer;
    Lega : string;
begin
  SpremembaP_TG := false;
  DodatnoLezisce := false;
  Drz_id_rez := 1;
  FTestiraj := False;
  gost:='---';
  podatki1.Text:='';
  Edit1.text:='';
  Edit2.text:='';
  LegaSobe.Caption := '';

  dmPremestitve.Dieta:=0;
  dmPremestitve.Flambe:=0;

  FKart_ai := 0;
  DatumCenika  := DatumAktualnegaCenika(TekociObrat);
  if izbranasoba=-9999 then begin
    dmPrijave.tblPrijaveSKUPINA_ID.asinteger:=Oskupina;
    dmPrijave.tblPrijaveTIP_GOST_ID.asinteger:=Otipgosta;
    dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger:=Otipprogram;
    dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger:=Orezervacija;
    dmPrijave.tblPrijavePOSTAVKA_ID.asinteger:=Opostavka;
    if KasnejsiPrihod then
      dmPrijave.tblPrijaveDAT_PRI.value:=ODatPri;
    dmPrijave.tblPrijaveDAT_ODH.value:=Odatodh;
    dmPrijave.tblPrijaveTIP_OBROK_P.asstring:=OobrokP;
    dmPrijave.tblPrijaveTIP_OBROK_O.asstring:=OobrokO;
    dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring:=Oalizaseda;
    dmPrijave.tblPrijaveOpomba.asstring:=OOpomba;
    TekociOdhod := dmPrijave.TblPrijavedat_odh.value;
  end
  else if izbranasoba=-9 then begin
    dmPrijave.tblPrijaveSKUPINA_ID.asinteger:=Oskupina;
    dmPrijave.tblPrijaveTIP_GOST_ID.asinteger:=Otipgosta;
    dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger:=Otipprogram;
    dmPrijave.tblPrijavePOSTAVKA_ID.asinteger:=Opostavka;
    dmPrijave.tblPrijaveTIP_OBROK_P.asstring:=OobrokP;
    dmPrijave.tblPrijaveTIP_OBROK_O.asstring:=OobrokO;
    dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring:=Oalizaseda;
    dmPrijave.tblPrijaveOpomba.asstring:=OOpomba;
    TekociOdhod := dmPrijave.TblPrijavedat_odh.value;
    dmPrijave.TblPrijaveGost_Id.AsInteger := dlggosti.OhraniGosta_id;
    if PodatkiGosta(StrToInt(GOST_ID.text),Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drzava,spol,Dokum) then begin
      Podatki1.text:=Naziv;
      Edit1.text:=Priimek;
      Edit2.text:=Ime;
      if Recepcija_prm='HIT' then begin
        Podatki2.text:=Naslov + ' - ' +Kraj;
        Podatki3.text:=Dokum;
        Podatki4.text:=Rojen;
      end
      else begin
        Podatki2.text:=Naslov;
        Podatki3.text:=Kraj;
        Podatki4.text:=Rojen;
      end;
      Podatki5.text:=Opomba;
      DrzavaId:=drzava;
      TekociSpol:=spol;
    end;
  end
  else begin
    TekociSpol := '';
    SifraPogodbe:=IND_CENIK;
    Postavi_cbPogodbaID;
    PogodbaRezervacije:=False;
    kolicina.text:='1';
    valuta_id.text:='';
    storitev.text:='';
    Storitev_ai:=0;
    CenaStoritve_B.Visible := true;
    ov1.Visible := true;
    jezikovna_skupina.text:='';
    storitev_id.text:='';
    dajatev1_id.text:='';
    dajatev2_id.text:='';
    popust_id.text:='';
    cbObroki.ItemIndex := 0;
    tip_prostor_id.text:='';
    if izbranasoba>0 then PROSTOR_ID.text:=inttostr(izbranasoba)
                     else PROSTOR_ID.text:='';
  end;

  if IzbranaRez<>0 then begin
    dmPrijave.tblPrijaveRezervacija_id.asinteger:=IzbranaRez;
    dmPrijave.tblPrijavePostavka_id.asinteger:=IzbranaRez_dol;
    FKart_ai := IzbranKart_ai;
    PrepisRezervacije(IzbranaRez,IzbranaRez_dol);
    podatki1.Text:=IzbraniNazivGosta;
    dmGosti.RazbijPiimekImeGosta(IzbraniNazivGosta, Priimek,Ime);
    Edit1.text:=Priimek;
    Edit2.text:=Ime;
    DrzavaId:=Drz_id_rez;
  end
  else if IzbranKart_ai<>0 then begin
    FKart_ai := IzbranKart_ai;
    podatki1.Text:=IzbraniNazivGosta;
    dmGosti.RazbijPiimekImeGosta(IzbraniNazivGosta, Priimek,Ime);
    Edit1.text:=Priimek;
    Edit2.text:=Ime;

    dmPrijave.tblPrijaveSKUPINA_ID.Asinteger:=dmKartPrij.sqlPripravaKPPLACNIK_ID.AsInteger;
    if SobaObstaja(TekociObrat,izbranasoba,tip,status,nadstropje,Lega) then begin
      Tip_prostor_id.text:=inttostr(tip);
      Tipprostora.text:=NazivTipaSobe(tip);
    end;
    PROSTOR_ID.text:=inttostr(izbranasoba);
    dmPrijave.tblPrijaveDAT_ODH.AsDateTime:=dmKartPrij.sqlPripravaKPDAT_ODH.AsDateTime;
    TekociOdhod  := dmPrijave.tblPrijaveDAT_ODH.value;
  end
  else begin
    IzbraniNazivGosta := '';
  end;

  if izbranasoba=-9 then
    activecontrol:=REZERVACIJA_ID
  else begin
    if Priimek__Ime_prm then
      ActiveControl := Edit1
    else
      ActiveControl:=Podatki1;
  end;
end;

procedure TdlgPrijave_marjan.FormActivate(Sender: TObject);
begin
  inherited;
  FTestiraj := True;
  dlggosti.OhraniGosta_id := 0;
end;

procedure TdlgPrijave_marjan.PomocEditaGosta;
begin
    if dlgGosti.spreminjanje then with dmGosti do begin
      dmPrijave.tblPrijaveGOST_ID.asinteger:=tblGostiGost_id.asinteger;
      podatki1.text:=tblGostiNaziv.asstring;
      Edit1.Text:=tblGostiPriimek.AsString;
      Edit2.Text:=tblGostiIme.AsString;
      if Recepcija_prm='HIT' then begin
        Podatki2.text:=tblGostiNas_ulica.asstring+' - '+tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;;
        Podatki3.text:=tblGostiTIP_OS_DOK.AsString+' '+tblGostiID_OS_DOK.AsString;
        Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
      end
      else begin
        Podatki2.text:=tblGostiNas_ulica.asstring;
        Podatki3.text:=tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;
        Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
      end;
      Podatki5.text:=tblGostiOpomba.asstring;
      DrzavaId:=tblGostiDrzava_Id.asInteger;
      Tekocispol:=tblGostiSPOL.asstring;
      gost:=Podatki1.text;
    end;
    {else
      gost:='---';}

    if Priimek__Ime_prm then begin
      ActiveControl := Edit2;
      Edit2.SelectAll;
    end
    else begin
      ActiveControl:=Podatki1;
      Podatki1.SelectAll;
    end;
end;

procedure TdlgPrijave_marjan.PopravljanjePodatkovGosta;
var Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,Dokum:string;
    st_gosta,drzava:integer;
begin
  if Priimek__Ime_prm then
    Podatki1.text := Trim(Trim(Edit1.Text) + ' ' + Trim(Edit2.Text));

  if not(gost_id.text='0') then begin
    dmGosti.aktivengost:=strtoint(Gost_id.text);
    dmGosti.tblgosti.Close;
    dmGosti.tblgosti.Open;
    PomocEditaGosta;
    if AliJeGostPrijavljen then gost:='---'
    else begin
      gost:=Podatki1.text;
      activecontrol:=REZERVACIJA_ID;
    end;
  end

  else begin
    naziv:=podatki1.text;
    if dmGosti.PrikaziGosta(Naziv,Priimek,Ime,st_gosta,drzava,naslov,kraj,rojen,opomba,spol_g,Dokum) then begin
      dmGosti.aktivengost:=st_gosta;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      PomocEditaGosta;
      if AliJeGostPrijavljen then gost:='---'
      else begin
        gost:=Podatki1.text;
        activecontrol:=REZERVACIJA_ID;
      end;
    end

    else begin
      PomocInsertaGosta;
      if gost='---' then exit;
      if AliJeGostPrijavljen then gost:='---'
      else begin
        gost:=Podatki1.text;
        activecontrol:=REZERVACIJA_ID;
      end;
    end;
  end;
end;

procedure TdlgPrijave_marjan.PomocInsertaGosta;
begin
    dlgGosti.PriimekInImeGosta:=Trim(podatki1.text);
    dlgGosti.PriimekGosta:=Trim(Edit1.text);
    dlgGosti.ImeGosta:=Trim(Edit2.text);

    if (Trim(podatki1.text)='') OR (Trim(podatki4.text)='') then begin
      DatRojen := 0;
      if Recepcija_prm='HIT' then
        DrzavaId := 0;
    end;
      {DatRojen := Date;}

    if dlgGosti.dodajanje then begin
      with dmGosti do begin
        dmPrijave.tblPrijaveGOST_ID.asinteger:=tblGostiGost_id.asinteger;
        podatki1.text:=tblGostiNaziv.asstring;
        Edit1.Text:=tblGostiPriimek.AsString;
        Edit2.Text:=tblGostiIme.AsString;
        if Recepcija_prm='HIT' then begin
          Podatki2.text:=tblGostiNas_ulica.asstring+' - '+tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;;
          Podatki3.text:=tblGostiTIP_OS_DOK.AsString+' '+tblGostiID_OS_DOK.AsString;
          Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
        end
        else begin
          Podatki2.text:=tblGostiNas_ulica.asstring;
          Podatki3.text:=tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;
          Podatki4.text:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
        end;
        Podatki5.text:=tblGostiOpomba.asstring;
        DrzavaId:=tblGostiDrzava_Id.asInteger;
        Tekocispol:=tblGostiSPOL.asstring;
        gost:=Podatki1.text;
      end
    end
    else begin
      gost:='---';

      if Priimek__Ime_prm then begin
        ActiveControl := Edit1;
        Edit1.SelectAll;
      end
      else begin
        ActiveControl:=Podatki1;
        Podatki1.SelectAll;
      end;
    end;
end;

procedure TdlgPrijave_marjan.PrikazVsebineGosta;
var Obrat_save,Obrat,st_gosta:integer;
    CurrPrij,Val_save,Prij_save : LongInt;
begin
  if dmPrijave.tblPrijaveGost_id.asinteger=0 then Exit;
  try
    if DlgDodatneStoritve = nil then begin
       DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
       Prevedi_formo(11, DlgDodatneStoritve);
    end;

    Obrat_save := TekociObrat;
    if Recepcija_prm='HIT' then
      Obrat := TekociObrat
    else
      Obrat := 0;
    st_gosta := dmPrijave.tblPrijaveGost_id.asinteger;

    Val_save  := TekocaValuta;
    Prij_save := TekocaPrijava;

    if ListaPrijavGosta(Obrat,st_gosta,CurrPrij,TekociObrat) then begin
      TekocaPrijava := CurrPrij;
      {dmPrijave.tblPrijave.Locate('Prijava_ID',TekocaPrijava,[]);}
      TekocaValuta:=705;
      DlgDodatneStoritve.IzpisDodatnih:=False;
      DlgDodatneStoritve.Showmodal;
    end;

    TekocaValuta := Val_save;
    TekocaPrijava := Prij_save;
    TekociObrat := Obrat_save;
  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
  end;
end;

procedure TdlgPrijave_marjan.podatki1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Naziv,Priimek,Ime,naslov,kraj,rojen,opomba:string;
    st_gosta,drz_id:integer;
    spo,Dokum:string;
    ok:boolean;

begin
inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehGostov(st_gosta,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then
              if PodatkiGosta(st_gosta,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,spo,Dokum) then begin
                dmPrijave.tblPrijaveGOST_ID.asinteger:=st_gosta;
                podatki1.text:=naziv;
                Edit1.Text:=Priimek;
                Edit2.Text:=Ime;
                if Recepcija_prm='HIT' then begin
                  Podatki2.text:=Naslov + ' - ' +Kraj;
                  Podatki3.text:=Dokum;
                  Podatki4.text:=Rojen;
                end
                else begin
                  Podatki2.text:=Naslov;
                  Podatki3.text:=Kraj;
                  Podatki4.text:=Rojen;
                end;
                Podatki5.text:=opomba;
                DrzavaId:=drz_id;
                TekociSpol:=spo;
                if AliJeGostPrijavljen then gost:='---'
                else begin
                  gost:=Podatki1.text;
                  activecontrol:=REZERVACIJA_ID;
                end;
              end;
              Podatki1.selectall;
            end;
    VK_F4 : begin
              PopravljanjePodatkovGosta;

            end;
    VK_F5 : begin
              PrikazVsebineGosta;

            end;
    VK_F3 : begin
              SpeedButton1Click(self);
            end;
  end;
end;


procedure TdlgPrijave_marjan.pnlImeEnter(Sender: TObject);
begin
  inherited;
  lblF4.Visible := true;
  lblF5.Visible := dmPrijave.tblPrijaveGost_id.asinteger<>0;

  Ftestiraj := True;
  SpeedButton1.enabled:=True;
  {if not(gost='---') then gost:=Podatki1.text;}
  if (gost='---') OR (IzbraniNazivGosta<>'') then begin
    gost:='---';
    {IzbraniNazivGosta := '';}
  end
  else
    gost:=Podatki1.text;
end;

procedure TdlgPrijave_marjan.pnlImeExit(Sender: TObject);
var st_gosta,drzava:LongInt;
    Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,Dokum:string;
    jezik,valuta:integer;

  procedure ObdelajPopust;
  var Soba,err:integer;
      Tip,status,nadstropje:integer;
      Lega : string;
  begin
    Val(Prostor_id.text,Soba,err);
    if err=0 then begin
      if not SobaObstaja(TekociObrat,Soba,Tip,status,nadstropje,Lega) then begin
        Soba := 0; Tip := 0;
      end;
    end
    else begin
      Soba := 0; Tip := 0;
    end;

    {PostaviOtroskiPopust(true);}
    Kontrola_DodLezezisce_PostaviPopust(Tip,Soba);
  end;

begin
  inherited;
  lblF4.Visible := false;
  lblF5.Visible := false;

  if (not FTestiraj)or(activecontrol=btnCancel) then Exit;

  if Trim(podatki1.text)='' then begin
    pomocInsertaGosta;
    if gost='---' then exit;
    if AliJeGostPrijavljen then begin
      gost:='---'; exit;
    end
    else
      gost:=Podatki1.text;
  end
  else if not(podatki1.text=gost) then begin
    Naziv:=Trim(Podatki1.text);
    Priimek:=Trim(Edit1.Text);
    Ime:=Trim(Edit2.Text);
    if dmGosti.PrikaziGosta(Naziv,Priimek,Ime,st_gosta,drzava,naslov,kraj,rojen,opomba,spol_g,Dokum) then begin
      dmPrijave.tblPrijaveGost_id.asinteger:=st_gosta;
      Podatki1.text:=Naziv;
      Edit1.Text:=Priimek;
      Edit2.Text:=Ime;
      if Recepcija_prm='HIT' then begin
        Podatki2.text:=Naslov + ' - ' +Kraj;
        Podatki3.text:=Dokum;
        Podatki4.text:=Rojen;
      end
      else begin
        Podatki2.text:=Naslov;
        Podatki3.text:=Kraj;
        Podatki4.text:=Rojen;
      end;
      Podatki5.text:=Opomba;
      DrzavaId:=drzava;
      TekociSpol:=spol_g;
      if AliJeGostPrijavljen then begin
        gost:='---'; exit;
      end
      else
        gost:=Podatki1.text;

    end
    else if (not HitraPrijava_prm) then begin
      pomocInsertaGosta;
      if gost='---' then exit;
      if AliJeGostPrijavljen then begin
        gost:='---'; exit;
      end
      else
        gost:=Podatki1.text;
    end
    else begin
      dmPrijave.tblPrijaveGost_id.asinteger:=0;
      Podatki1.text:=Naziv;
      Edit1.Text:=Priimek;
      Edit2.Text:=Ime;
      Podatki2.text:='';
      Podatki3.text:='';
      Podatki4.text:='';
      Podatki5.text:='';
      DrzavaId:=Drz_id_rez;
      DlgSpoli.Top := dlgPrijave.Top + Panel1.Height + podatki1.Top + podatki1.Height + 26;
      DlgSpoli.Left := dlgPrijave.Left + Panel4.Width;
      if DlgSpoli.showmodal=mrOK then begin
        gost:=Podatki1.text;
        Podatki4.text:=DateToStr(DatRojen);
      end
      else begin
        gost := '---';
        if Priimek__Ime_prm then begin
          ActiveControl := Edit1;
          Edit1.SelectAll;
        end
        else begin
          ActiveControl:=Podatki1;
          Podatki1.SelectAll;
        end;
        Exit;
      end;
    end;
  end;

  if IzbranaSoba<>-9999 then begin
    NazivDrzave(DrzavaID,jezik,valuta);
    if DefValuta_prm <> 0 then
      TekocaValuta := DefValuta_prm
    else
      TekocaValuta:=valuta;
    if ValutaDajatveSIT_prm then
      TekocaValutaTT := 705
    else
      TekocaValutaTT := TekocaValuta;
    Valuta_id.text:=inttostr(TekocaValuta);
    jezikovna_skupina.text:=inttostr(jezik);
  end;
  SpeedButton1.enabled:=False;

  ObdelajPopust;
end;

procedure TdlgPrijave_marjan.podatki1Exit(Sender: TObject);
var
  Priimek,Ime : string;
begin
  inherited;
  if (not FTestiraj)or(ActiveControl=btnCancel) then Exit;

  dmGosti.RazbijPiimekImeGosta(Podatki1.text, Priimek,Ime);
  Edit1.text:=Priimek;
  Edit2.text:=Ime;

end;

procedure TdlgPrijave_marjan.Edit1Exit(Sender: TObject);
begin
  inherited;
  if (not FTestiraj)or(ActiveControl=btnCancel) then Exit;

  if Edit1.Text = '' then begin
    pomocInsertaGosta; exit;
  end
  else begin
    Podatki1.text := Trim(Trim(Edit1.Text) + ' ' + Trim(Edit2.Text));
  end;

end;

procedure TdlgPrijave_marjan.Edit2Exit(Sender: TObject);
begin
  inherited;
  if (not FTestiraj)or(ActiveControl=btnCancel) then Exit;

  Podatki1.text := Trim(Trim(Edit1.Text) + ' ' + Trim(Edit2.Text));

end;


procedure TdlgPrijave_marjan.SKUPINA_IDExit(Sender: TObject);
var
  Tekst : string;
begin
  inherited;
  if not FTestiraj then Exit;
  skupina.text:=NazivPartnerja(dmprijave.tblprijaveskupina_id.asinteger);
  if(not((skupina_id.text='0')or(skupina_id.text='')))and(skupina.text='')then begin
    if Prevedi_prm then
      Tekst := 'Agencija ili grupa ne postoji!'
    else
      Tekst := 'Vnešena številka skupine ne obstaja!';

    MessageDlg(Tekst,mtError,[mbOk],0);
    ActiveControl:=Skupina_id;
    Skupina_id.SelectAll;
  end;
end;

procedure TdlgPrijave_marjan.SKUPINA_IDChange(Sender: TObject);
begin
  inherited;
  skupina.text:=NazivPartnerja(dmprijave.tblprijaveskupina_id.asinteger);
end;

procedure TdlgPrijave_marjan.SKUPINA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Partner:integer;
    Naziv:string;
    OK : boolean;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPartnerjev(Partner,naziv) then begin
                DmPrijave.TblPrijaveSkupina_id.AsInteger:=Partner;
                Skupina.text:=Naziv;
              end;
            end;
    VK_F4 : if NoviKreditor_prm then begin
              Key:=0;
              try
                if frmDodajPartner = nil then begin
                  frmDodajPartner:=TfrmDodajPartner.create(self);
                  Prevedi_formo(14, frmDodajPartner);
                end;

                Partner := DmPrijave.TblPrijaveSkupina_id.AsInteger;
                if Partner = 0 then
                  OK := frmDodajPartner.VstaviPartnerja(TekociObrat,TekocaOseba, Partner)
                else
                  OK := frmDodajPartner.VsebinaVstaviPartnerja(TekociObrat,TekocaOseba, Partner);

                if OK then
                  DmPrijave.TblPrijaveSkupina_id.AsInteger:=Partner;
              finally
                frmDodajPartner.Free;
                frmDodajPartner:=Nil;
              end;
            end;
  end;
end;

procedure TdlgPrijave_marjan.Osvezi_AI_IzCenika;
var
  Vrednost,err:Integer;
  OsnCena : Double;

  procedure KontrolaBivanja;
  begin
    Val(Storitev_id.text,Vrednost,err);
    if err=0 then begin
      OsnCena := CenaStoritveNaDan(SifraPogodbe,TekociObrat,
                                   3,Vrednost,TekocaValuta,DatumCenika,Storitev_ai);
      if AgPopust<>0 then
        OsnCena := OsnCena * (100-AgPopust) / 100;
      CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnCena);

      OsnovaBivanja:=OsnovnaCenaBivanja(Storitev_ai,TekocaValuta);
      DolocisteviloPaketov;

      if Storitev_ai = 0 then begin
        storitev_id.text := '';
        Storitev.text := '';
      end;
    end;
  end;

  procedure KontrolaDajatve_1;
  begin
    Val(dajatev1_id.text,Vrednost,err);
    if err=0 then begin
      Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,
                                  4,Vrednost,TekocaValutaTT,DatumCenika,Dajatev1_ai);
      CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);

      if Dajatev1_ai = 0 then begin
        dajatev1_id.text := '';
        Dajatev1.text := '';
      end;
    end;
  end;

  procedure KontrolaDajatve_2;
  begin
    Val(dajatev2_id.text,Vrednost,err);
    if err=0 then begin
      Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,
                                  4,Vrednost,TekocaValutaTT,DatumCenika,Dajatev2_ai);
      CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);

      if Dajatev2_ai = 0 then begin
        dajatev2_id.text := '';
        Dajatev2.text := '';
      end;
    end;
  end;

begin
  if storitev_id.text <> '' then
    KontrolaBivanja;

  if dajatev1_id.text <> '' then
    KontrolaDajatve_1;

  if dajatev2_id.text <> '' then
    KontrolaDajatve_2;
end;

procedure TdlgPrijave_marjan.TIP_GOST_IDExit(Sender: TObject);
var vrstacenik:integer;
    Tekst : string;
begin
  inherited;
  if not FTestiraj then Exit;
  tip_gosta.text:=NazivTipaGosta(DmPrijave.TblPrijaveTip_gost_id.AsInteger,FNacObrac,vrstacenik);
  if(tip_gosta.text='')then begin
    if Prevedi_prm then
      Tekst := 'Tip gosta ne postoji!'
    else
      Tekst := 'Vnešena številka tipa gosta ne obstaja!';

    MessageDlg(Tekst,mtError,[mbOk],0);
    ActiveControl:=Tip_gost_id;
    Tip_gost_id.SelectAll;
  end
  else if PogodbaRezervacije=False then begin
    if FNovaPrijava then begin
      SifraPogodbe:=IND_CENIK-vrstacenik;
      Postavi_cbPogodbaID;
    end;
    Osvezi_AI_IzCenika;

    if Recepcija_prm='KRKA_ZDR' then
      SpremembaP_TG :=  frmPrijavaTipi.ObdelajTipeGostov(DmPrijave.TblPrijaveTip_gost_id.AsInteger,
                                                         tip_gosta.text, FNovaPrijava);

  end;
end;

procedure TdlgPrijave_marjan.TIP_GOST_IDChange(Sender: TObject);
var stevilo,err,vrstacenik:integer;
begin
  inherited;
  Val(tip_gost_id.text,stevilo,err);
  if err=0 then tip_gosta.text:=NazivTipaGosta(stevilo,FNacObrac,vrstacenik)
           else tip_gosta.text:='';
end;

procedure TdlgPrijave_marjan.TIP_GOST_IDKeyDown(Sender: TObject; var Key: Word;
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

procedure TdlgPrijave_marjan.TIP_PROGRAM_IDChange(Sender: TObject);
var stevilo,err:integer;
begin
  inherited;
  Val(tip_program_id.text,stevilo,err);
  if err=0 then tip_program.text:=NazivTipaPrograma(stevilo)
           else tip_program.text:='';
end;

procedure TdlgPrijave_marjan.TIP_PROGRAM_IDExit(Sender: TObject);
var
  Tekst : string;
begin
  inherited;
  if not FTestiraj then Exit;
  tip_program.text:=NazivTipaPrograma(DmPrijave.TblPrijaveTip_program_id.AsInteger);
  if(tip_program.text='')then begin
    if Prevedi_prm then
      Tekst := 'Tip programa ne postoji!'
    else
      Tekst := 'Vnešena številka tipa programa ne obstaja!';

    MessageDlg(Tekst,mtError,[mbOk],0);
    ActiveControl:=Tip_program_id;
    Tip_program_id.SelectAll;
  end;
end;

procedure TdlgPrijave_marjan.TIP_PROGRAM_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovProgramov(sifra,naziv) then begin
                DmPrijave.TblPrijaveTip_program_id.AsInteger:=sifra;
                Tip_program.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave_marjan.JEZIKOVNA_SKUPINAKeyDown(Sender: TObject;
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

procedure TdlgPrijave_marjan.JEZIKOVNA_SKUPINAChange(Sender: TObject);
var stevilo,err:integer;
begin
  inherited;
  Val(jezikovna_skupina.text,stevilo,err);
  if err=0 then JezikovnaSkupina.text:=NazivJezikovneSkupine(stevilo)
           else JezikovnaSkupina.text:='';
end;

procedure TdlgPrijave_marjan.JEZIKOVNA_SKUPINAExit(Sender: TObject);
var stevilo,err:integer;
    Tekst : string;
begin
  inherited;
  if not FTestiraj then Exit;
  Val(jezikovna_skupina.text,stevilo,err);
  if err=0 then begin
    JezikovnaSkupina.text:=NazivJezikovneSkupine(stevilo);
    if(JezikovnaSkupina.text='')then begin
      if Prevedi_prm then
        Tekst := 'Birani unos ne postoji!'
      else
        Tekst := 'Vnešena številka jezikovne skupine ne obstaja!';

      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=Jezikovna_Skupina;
      Jezikovna_Skupina.SelectAll;
    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=Jezikovna_Skupina;
      Jezikovna_Skupina.SelectAll;
  end;
end;

procedure TdlgPrijave_marjan.VALUTA_IDKeyDown(Sender: TObject; var Key: Word;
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
                if ValutaDajatveSIT_prm then begin
                  TekocaValutaTT := 705;
                  ov2.caption:='SIT';
                  ov3.caption:='SIT';
                end
                else
                  TekocaValutaTT := TekocaValuta;
              end;
            end;
  end;
end;

procedure TdlgPrijave_marjan.VALUTA_IDExit(Sender: TObject);
var stevilo,err:integer;
    Tekst,oznaka:string;
begin
  inherited;
  if not FTestiraj then Exit;
  Val(Valuta_id.text,stevilo,err);
  if err=0 then begin
    Valuta.text:=NazivValute(stevilo,oznaka);
    if(Valuta.text='')then begin
      if Prevedi_prm then
        Tekst := 'Birani unos ne postoji!'
      else
        Tekst := 'Vnešena številka valute ne obstaja!';

      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=Valuta_id;
      Valuta_id.SelectAll;
    end else begin
      TekocaValuta:=stevilo;
      ov1.caption:=oznaka;
    {  ov2.caption:=oznaka;
      ov3.caption:=oznaka;
      if ValutaDajatveSIT_prm then begin
        TekocaValutaTT := 705;
        ov2.caption:='SIT';
        ov3.caption:='SIT';
      end
      else
        TekocaValutaTT := TekocaValuta;  !!!!!!}
    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=Valuta_id;
      Valuta_id.SelectAll;
  end;
end;

procedure TdlgPrijave_marjan.VALUTA_IDChange(Sender: TObject);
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
      if ValutaDajatveSIT_prm then begin
        TekocaValutaTT := 705;
        ov2.caption:='SIT';
        ov3.caption:='SIT';
      end
      else
        TekocaValutaTT := TekocaValuta;
    end;
  end else Valuta.text:='';
end;

procedure TdlgPrijave_marjan.TIP_PROSTOR_IDChange(Sender: TObject);
var stevilo,err:integer;
begin
  inherited;
  Prostor_id.text:='';
  Val(Tip_prostor_id.text,stevilo,err);
  if err=0 then Tipprostora.text:=NazivTipaSobe(stevilo)
           else TipProstora.text:='';
end;

procedure TdlgPrijave_marjan.TIP_PROSTOR_IDExit(Sender: TObject);
var stevilo,err:integer;
    Tekst : string;
begin
  inherited;
  if not FTestiraj then Exit;
  if not(Tip_prostor_id.text='') then begin
    Val(Tip_prostor_id.text,stevilo,err);
    if err=0 then begin
      Tipprostora.text:=NazivTipaSobe(stevilo);
      if(Tipprostora.text='')then begin
        if Prevedi_prm then
          Tekst := 'Tip soba ne postoji!'
        else
          Tekst := 'Vnešena številka tipa prostora ne obstaja!';

        MessageDlg(Tekst,mtError,[mbOk],0);
        ActiveControl:=Tip_prostor_id;
        Tip_prostor_id.SelectAll;
      end;
    end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=Tip_prostor_id;
      Tip_prostor_id.SelectAll;
    end;
  end;
end;

procedure TdlgPrijave_marjan.TIP_PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovSob(tekociobrat,sifra,naziv) then begin
                Tip_Prostor_id.text:=inttostr(sifra);
                Tipprostora.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijave_marjan.PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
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

function Priselitev(tip,soba:integer):boolean;
var
  Napaka, Prosto_L,KolikoR,KolikoP : LongInt;
  StatusS, M_Z : integer;
  Tekst : string;
begin
  M_Z:=SifraSpola;
  StatusS := StatusSobe(tekociObrat,soba);

  if StatusS = 1 then begin
    Result:=True;
    if dlgPrijave.FNovaPrijava OR (dlgPrijave.PrvaSoba<>soba) then begin
      dmsql.query('select GOST.NAZIV from PREMESTITEV,PRIJAVA,GOST '+
                  'where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                   ' and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID '+
                   ' and PRIJAVA.GOST_ID = GOST.GOST_ID '+
                   ' and PREMESTITEV.OBRAT_ID = '+IntToStr(TekociObrat) +
                   ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                   ' and PREMESTITEV.PRIJAVLJEN = '+#39+'D'+#39+
                   ' and PREMESTITEV.STATUS = '+#39+'A'+#39+
                   ' and PREMESTITEV.PROSTOR_ID = '+IntToStr(Soba) +
                   ' order by PREMESTITEV.PRIJAVA_ID','DBRECEPC');
      if (not dmsql.Prazno) AND
         (dmsql.sql.fieldbyname('NAZIV').AsString <> '') then begin
        if Prevedi_prm then
          Tekst := 'U sobi je gost  " '+dmsql.sql.fieldbyname('NAZIV').AsString+' " !  Dali dodam gosta?'
        else
          Tekst := 'V sobi je gost  " '+dmsql.sql.fieldbyname('NAZIV').AsString+' " !  Priselitev?';
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Soba nije slobodna!  Dali dodam gosta?'
        else
          Tekst := 'Soba ni prazna!  Priselitev?';
      end;

      if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then
        Result:=True
      else
        Result:=False;
    end;
  end

  else if StatusS = 3 then begin
    if Prevedi_prm then
      Tekst := 'Soba je neupotrebljiva! '
    else
      Tekst := 'Soba je neuporabna! ';

    MessageDlg(Tekst,mtError,[mbOk],0);
    Result:=False;
  end

  else begin
    Result:=True;

    if StatusS = 2 then begin
      if Prevedi_prm then
        Tekst := 'Soba nije oèišèena! Prijava gosta?'
      else
        Tekst := 'Soba ni oèišèena! Prijava gosta?';

      if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then
        Result:=True
      else
        Result:=False;
    end;

    if Result then   { RezervacijaSobe}
      if Soba <> dlgPrijave.RezervacijaSobe then
        Result := Invert_Prosto(TekociObrat,0,Tip,Soba,
                                TekociPrihod,TekociOdhod,
                                1, { operacija zasedanja }
                                1, { koliko oseb }
                                M_Z,
                                Napaka, Prosto_L);
  end;

  if Result then
    dlgPrijave.Kontrola_DodLezezisce_PostaviPopust(Tip,Soba);

end;

procedure TdlgPrijave_marjan.PROSTOR_IDExit(Sender: TObject);
var Soba,err:integer;
    tip,status,nadstropje:integer;
    Tekst,Lega : string;
begin
  inherited;
  if not FTestiraj then Exit;
  if ActiveControl=TIP_PROSTOR_ID then Exit;

  Val(Prostor_id.text,Soba,err);
  if err=0 then begin
    if SobaObstaja(TekociObrat,Soba,tip,status,nadstropje,Lega) then begin
      LegaSobe.Caption := Lega;
      if Tip_prostor_id.text='' then begin
        Tip_prostor_id.text:=inttostr(tip);
        Tipprostora.text:=NazivTipaSobe(tip);
        Prostor_id.text:=inttostr(soba);
        if not Priselitev(tip,soba) then begin
          ActiveControl:=dlgPrijave.Prostor_id;
          Prostor_id.SelectAll;
        end;
      end else begin
        if not(Tip_prostor_id.text=inttostr(tip)) then begin
          if Prevedi_prm then
            Tekst := 'Tip sobe ne odgovara! Dali odabrem drugi tip sobe?'
          else
            Tekst := 'Tip prostora ni ustrezen! Ali doloèim ustrezen tip?';

          if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
            Tip_prostor_id.text:=inttostr(tip);
            Tipprostora.text:=NazivTipaSobe(tip);
            Prostor_id.text:=inttostr(soba);
            if not Priselitev(tip,soba) then begin
              ActiveControl:=dlgPrijave.Prostor_id;
              Prostor_id.SelectAll;
            end;
          end else begin
            ActiveControl:=Prostor_id;
            Prostor_id.SelectAll;
          end;
        end else if not Priselitev(tip,soba) then begin
                          ActiveControl:=dlgPrijave.Prostor_id;
                          Prostor_id.SelectAll;
                        end;
      end;
     end else begin
       if Prevedi_prm then
         Tekst := 'Broj sobe ne postoji!'
       else
         Tekst := 'Vnešena številka prostora ne obstaja!';

       MessageDlg(Tekst,mtError,[mbOk],0);
       ActiveControl:=Prostor_id;
       Prostor_id.SelectAll;
     end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=Prostor_id;
      Prostor_id.SelectAll;
  end;
end;

procedure TdlgPrijave_marjan.FormShow(Sender: TObject);
begin
  inherited;

  if (not ZahtevaDajatve2_prm) AND (SifPrijavnina_prm<>0) then begin
    Label27.Visible := false;
    cbPrijavnina.Visible := false;
  end;

  sqlCeniki.Close;
  sqlCeniki.Open;

  FKart_ai := 0;
  StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;
  StatusBar.Panels[1].text:='Receptor: '+TekociNazivOsebe;
  if FNovaPrijava then begin
                    Panel3.enabled:=True;
                    Rezervacija_id.enabled:=True;
                    Dat_pri.enabled:=False;
                    if KasnejsiPrihod then
                      Dat_pri.enabled:=true;
                    prihodOd.Caption:='Prihod :';
                    SpeedButton1.enabled:=True;
                    btnOk.Visible := false;
                    btnOK_vpis.Visible := true;
                    btnOK_ohrani.Visible := true;

                    if (not ZahtevaDajatve2_prm) AND (SifPrijavnina_prm<>0) then begin
                      Label27.Visible := true;
                      Label27.Caption := 'Prijavnina :';
                      cbPrijavnina.Visible := true;
                      cbPrijavnina.ItemIndex := 0;
                    end;

                    zacetek;
                  end else begin
                    Panel3.enabled:=False;
                    Rezervacija_id.enabled:=False;
                    Dat_pri.enabled:=True;
                    prihodOd.Caption:='Selitev :';
                    SpeedButton1.enabled:=False;
                    btnOk.Visible := true;
                    btnOK_vpis.Visible := false;
                    btnOK_ohrani.Visible := false;

                    Pripravipremestitev;

                    if izbranasoba=-9 then begin
                      {dlgPrijave.Refresh;}
                      PripraviPodatkeOhranitve;
                      NovaPrijava:=true;

                      if dmprijave.tblprijave.State <> dsBrowse then
                        dmprijave.tblprijave.Cancel;
                      dmprijave.tblprijave.insert;

                      Panel3.enabled:=True;
                      Rezervacija_id.enabled:=True;
                      Dat_pri.enabled:=False;
                      prihodOd.Caption:='Prihod :';
                      SpeedButton1.enabled:=True;
                      btnOk.Visible := false;
                      btnOK_vpis.Visible := true;
                      btnOK_ohrani.Visible := true;

                      zacetek;
                    end;
                  end;

end;

procedure TdlgPrijave_marjan.STORITEV_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var vrstastor,stor,ceni_ai,Valuta:Longint;
    cena:Double;
begin
  inherited;
  vrstastor := 0; stor := 0;
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(3,         { 3 - BIVANJE }
                          SifraPogodbe,
                          TekociObrat,
                          TekocaValuta,
                          DatumCenika,true,
                          vrstastor,stor,Valuta,ceni_ai,cena) then begin
                if TekocaValuta<>Valuta then begin
                  TekocaValuta:=Valuta;
                  Valuta_id.text := IntToStr(TekocaValuta);
                end;
                storitev_id.text:=inttostr(stor);
                storitev.text:=NazivStoritve(3,stor);
                CenaStoritve_B.text:=FormatFloat('##,###,##0.00',CenaStoritve(ceni_ai,TekocaValuta));
                if SkrijPogodbeneCene(SifraPogodbe) then begin
                  CenaStoritve_B.Visible := false;
                  ov1.Visible := false;
                end
                else begin
                  CenaStoritve_B.Visible := true;
                  ov1.Visible := true;
                end;
                Storitev_ai:=ceni_ai;
                OsnovaBivanja:=OsnovnaCenaBivanja(Storitev_ai,TekocaValuta);
                DolociPostrezbo;
              end;
            end;
  end;
end;

procedure TdlgPrijave_marjan.DAJATEV1_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var vrstastor,stor,ceni_ai,Valuta:Longint;
    cena:Double;
begin
  inherited;
  vrstastor := 0; stor := 0;
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(4,         { 4 - DAJATVE }
                          IND_CENIK{SifraPogodbe},
                          TekociObrat,
                          TekocaValutaTT,
                          DatumCenika,false,
                          vrstastor,stor,Valuta,ceni_ai,cena) then begin
                if TekocaValutaTT<>Valuta then begin
                  TekocaValutaTT:=Valuta;
                  ov2.caption:=OznakaValute(TekocaValutaTT);
                  ov3.caption:=ov2.caption;
                  if not ValutaDajatveSIT_prm then
                    Valuta_id.text := IntToStr(TekocaValutaTT);
                end;
                dajatev1_id.text:=inttostr(stor);
                dajatev1.text:=NazivStoritve(4,stor);
                Daj1Cena:=CenaStoritve(ceni_ai,TekocaValutaTT);
                CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
                Dajatev1_ai:=ceni_ai;
              end;
            end;
  end;
end;

procedure TdlgPrijave_marjan.DAJATEV2_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var vrstastor,stor,ceni_ai,Valuta:Longint;
    cena:Double;
begin
  inherited;
  vrstastor := 0; stor := 0;
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(4,         { 4 - DAJATVE }
                          IND_CENIK{SifraPogodbe},
                          TekociObrat,
                          TekocaValutaTT,
                          DatumCenika,false,
                          vrstastor,stor,Valuta,ceni_ai,cena) then begin
                if TekocaValutaTT<>Valuta then begin
                  TekocaValutaTT:=Valuta;
                  ov2.caption:=OznakaValute(TekocaValutaTT);
                  ov3.caption:=ov2.caption;
                  if not ValutaDajatveSIT_prm then
                    Valuta_id.text := IntToStr(TekocaValuta);
                end;
                dajatev2_id.text:=inttostr(stor);
                dajatev2.text:=NazivStoritve(4,stor);
                Daj2Cena:=CenaStoritve(ceni_ai,TekocaValutaTT);
                CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
                Dajatev2_ai:=ceni_ai;
              end;
            end;
  end;
end;

Procedure PrirediDanPrihoda(zacetek:string ;var Z,K,V:integer);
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

Procedure PrirediDanOdhoda(konec:string ;var Z,K,V:integer);
var Zajtrk,Kosilo,Vecerja:Integer;
begin
  Zajtrk:=0;Kosilo:=0;Vecerja:=0;
   if konec ='Z' then begin
      Inc(Zajtrk, Z);
    end
    else if konec ='K' then begin
      Inc(Zajtrk, Z);
      Inc(Kosilo, K);
    end
    else if konec ='V' then begin
      Inc(Zajtrk, Z);
      Inc(Kosilo, K);
      Inc(Vecerja, V);
    end;
    Z:=Zajtrk;K:=Kosilo;V:=Vecerja;
end;

function NovaPozicija(P_ID : LongInt)  : Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
              ' where PRIJAVA_ID='+IntToStr(P_ID), 'DBRECEPC');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

function NacinObracunaStoritve(TG_ID : LongInt) : LongInt;
begin
  Result := 0;
  dmSQL.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST'+
              ' where TIP_GOST.TIP_GOST_ID = '+IntToStr(TG_ID), 'DBRECEPC');

  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
end;

function VpisStoritveGostuOK(PrijavaID,ObratID,ObracStor,Vrsta,Storitev,CenikAI : LongInt;
                             Kolicina : LongInt; CenaStor : Double;
                             Racun,Izvor : LongInt) : boolean;
var
  Pozicija : LongInt;
  Sedaj : TDateTime;
  CenaStor_str : string;
begin
  Result := false;

  try
    Sedaj := Now;
    str(CenaStor:13:2,CenaStor_str);
    Pozicija := NovaPozicija(PrijavaID);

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

procedure PrenesiTelefoneGostu(Soba : LongInt);
var
  Telefon,Cenik_ai,ObracStor : LongInt;
  I : Integer;


begin
  if (Recepcija_prm<>'ZDR_DOM') OR (dmprijave.tblPrijaveALI_ZASEDA_LEZ.AsString<>'D') then begin
    Telefon := dmCheckPTT.TelefonVSobi(Soba);

    if Telefon <> 0 then begin

      with dmPremestitve do begin
        dsPrenosNPL.DataSet := sqlPTT_Sobe;

        sqlPTT_Sobe.Close;
        {sqlPTT_Sobe.SQL.Clear;
        sqlPTT_Sobe.SQL.ADD('select * from IMPULZI where TELEFON_ID='+IntToStr(Telefon)+
                            ' and STATUS=0'+
                            ' and DATUM_KLICA>='+FormatSQLDate(Date));}
        sqlPTT_Sobe.paramByName('Stor').AsInteger := SifraPTT_prm;
        sqlPTT_Sobe.paramByName('Tele').AsInteger := Telefon;
        sqlPTT_Sobe.paramByName('Date').AsDateTime := Date;
        sqlPTT_Sobe.Open;

        if not sqlPTT_Sobe.EOF then begin

          frmPrenos.grdPrenos.Columns[1].width := 88;
          frmPrenos.grdPrenos.Columns[2].Width := 0;
          frmPrenos.grdPrenos.Columns[7].Width := 0;
          if frmPrenos.PotrdiPrenos(2) then begin
            CenaStoritveNaDan(IND_CENIK,TekociObrat,Dodatne,SifraPTT_prm,SifraTolar,DatumCenika, Cenik_ai);
            ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

            with frmPrenos.grdPrenos, frmPrenos.grdPrenos.datasource.dataset do begin
              if SelectedRows.Count > 0 then begin
                for I:= 0 to SelectedRows.Count-1 do begin
                  GotoBookmark(TBookmark(SelectedRows.items[i]));

                  VpisStoritveGostuOK(dmprijave.tblPrijavePRIJAVA_ID.AsInteger,TekociObrat,ObracStor,
                                      Dodatne,SifraPTT_prm,Cenik_ai,
                                      sqlPTT_Sobe.FieldByName('KOLICINA').AsInteger,
                                      sqlPTT_Sobe.FieldByName('CENA').AsFloat,
                                      IND_CENIK,0);

                  dmCheckPTT.OznaciStatusImpulza(sqlPTT_Sobe.FieldByName('CENIK_AI').AsInteger,
                                                 dmprijave.tblPrijavePRIJAVA_ID.AsInteger);
                end;
              end
              else begin
                sqlPTT_Sobe.First;
                while not sqlPTT_Sobe.EOF do begin
                  VpisStoritveGostuOK(dmprijave.tblPrijavePRIJAVA_ID.AsInteger,TekociObrat,ObracStor,
                                      Dodatne,SifraPTT_prm,Cenik_ai,
                                      sqlPTT_Sobe.FieldByName('KOLICINA').AsInteger,
                                      sqlPTT_Sobe.FieldByName('CENA').AsFloat,
                                      IND_CENIK,0);

                  dmCheckPTT.OznaciStatusImpulza(sqlPTT_Sobe.FieldByName('CENIK_AI').AsInteger,
                                                 dmprijave.tblPrijavePRIJAVA_ID.AsInteger);

                  sqlPTT_Sobe.Next;
                end;
              end;
            end;

          end;
          frmPrenos.grdPrenos.Columns[1].width := 60;
          frmPrenos.grdPrenos.Columns[2].Width := 60;
          frmPrenos.grdPrenos.Columns[7].Width := 70;
        end;
        sqlPTT_Sobe.Close;



       { sqlPTT_Sobe.Close;
        sqlPTT_Sobe.SQL.Clear;
        sqlPTT_Sobe.SQL.ADD('select * from IMPULZI where TELEFON_ID='+IntToStr(Telefon)+
                            ' and STATUS=0'+
                            ' and DATUM_KLICA>='+FormatSQLDate(Date));
        sqlPTT_Sobe.Open;

        if not sqlPTT_Sobe.EOF then begin
          CenaStoritveNaDan(IND_CENIK,TekociObrat,Dodatne,SifraPTT_prm,SifraTolar,DatumCenika, Cenik_ai);
          ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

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
        end;  }


      end;

    end;
  end;
end;

procedure PrenesiNeplacaneStorGosta;
var
  Pozicija,ObracStor : LongInt;
  I : Integer;
begin
  with dmPremestitve do begin
    dsPrenosNPL.DataSet := sqlPrenosNPL;
    sqlPrenosNPL.Close;
    sqlPrenosNPL.paramByName('Gost').AsInteger := dmprijave.tblPrijaveGOST_ID.AsInteger;
    sqlPrenosNPL.paramByName('Obrat').AsInteger := TekociObrat;
    sqlPrenosNPL.Open;

    if not sqlPrenosNPL.EOF then begin

     // with frmPrenos.grdPrenos, frmPrenos.grdPrenos.datasource.dataset do begin
     //   DisableControls;	{Disable hitrejše izvajanje}
     //   SelectAll;	        { Oznaèimo vse }
     //   EnableControls;	{ Re-enable grid }
     // end;

      frmPrenos.grdPrenos.Columns[1].width := 88;
      if frmPrenos.PotrdiPrenos(1) then begin
        ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

        with frmPrenos.grdPrenos, frmPrenos.grdPrenos.datasource.dataset do begin
          if SelectedRows.Count > 0 then begin
            for I:= 0 to SelectedRows.Count-1 do begin
              GotoBookmark(TBookmark(SelectedRows.items[i]));
              Pozicija := NovaPozicija(dmprijave.tblPrijavePRIJAVA_ID.AsInteger);

              dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.AsInteger)+
                                              ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                              ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                                              ', STATUS='+#39+'N'+#39+
                          ' WHERE PRIJAVA_ID='+IntToStr(sqlPrenosNPLPRIJAVA_ID.AsInteger)+
                            ' AND PREMESTITEV_ID='+IntToStr(sqlPrenosNPLPREMESTITEV_ID.AsInteger),'DBRECEPC');
            end;
          end
          else begin
            sqlPrenosNPL.First;
            while not sqlPrenosNPL.EOF do begin

              {VpisStoritveGostuOK(dmprijave.tblPrijavePRIJAVA_ID.AsInteger,TekociObrat,
                                  sqlPrenosNPLVRSTA_STORITVE.AsInteger,
                                  sqlPrenosNPLSTORITEV_ID.AsInteger,
                                  sqlPrenosNPLCENIK_AI.AsInteger,
                                  sqlPrenosNPLKOLICINA.AsInteger,
                                  sqlPTT_Sobe.FieldByName('CENA').AsFloat,
                                  IND_CENIK,0);}
              Pozicija := NovaPozicija(dmprijave.tblPrijavePRIJAVA_ID.AsInteger);

              dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.AsInteger)+
                                              ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                              ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                                              ', STATUS='+#39+'N'+#39+
                          ' WHERE PRIJAVA_ID='+IntToStr(sqlPrenosNPLPRIJAVA_ID.AsInteger)+
                            ' AND PREMESTITEV_ID='+IntToStr(sqlPrenosNPLPREMESTITEV_ID.AsInteger),'DBRECEPC');

              sqlPrenosNPL.Next;
            end;
          end;
        end;

      end;
      frmPrenos.grdPrenos.Columns[1].width := 60;
    end;
    sqlPrenosNPL.Close;
  end;
end;

procedure PodajPrenosRezerviraneStorGostu;
begin
  with dmPremestitve do begin
    dlgPrijave.PrenesiDS_rez := true;

  {  dsPrenosNPL.DataSet := sqlPrenosREZ;}
    sqlPrenosREZ_osn.Close;
    sqlPrenosREZ_osn.paramByName('Rez').AsInteger := dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger;
    sqlPrenosREZ_osn.paramByName('Dol').AsInteger := dmPrijave.tblPrijavePOSTAVKA_ID.asinteger;
    if Recepcija_prm = 'PALACE' then
      sqlPrenosREZ_osn.paramByName('Samoplacnik').AsString := IntToStr(SifPlacSam_prm)
    else        
      sqlPrenosREZ_osn.paramByName('Samoplacnik').AsString := '999';
    sqlPrenosREZ_osn.Open;
    DmPremestitve.PolniRez;

    if not sqlPrenosREZ.EOF then begin

      {frmPrenos.grdPrenos.Columns[1].Width := 0;
      frmPrenos.grdPrenos.Columns[2].Width := 0;
      frmPrenos.grdPrenos.Columns[5].Width := 0;
      {sqlPrenosREZZNESEK.Visible := false;}

      if frmPrenosREZ.PotrdiPrenosREZ(3) then
        dlgPrijave.PrenesiDS_rez := true
      else
        dlgPrijave.PrenesiDS_rez := false;
      {frmPrenos.grdPrenos.Columns[1].width := 60;
      frmPrenos.grdPrenos.Columns[2].Width := 60;
      frmPrenos.grdPrenos.Columns[5].Width := 64;}
    end
    else begin
      sqlPrenosREZ_osn.Close;
      sqlPrenosREZ.Close;
    end;
  end;
end;

procedure PrenesiRezerviraneStorGostu;
var
  Pozicija,ObracStor,Obracun : LongInt;
  I : Integer;
  OK : boolean;

  procedure VpisStoritveGostu;
  begin
    with dmPremestitve do begin

      if (sqlPrenosREZPREMESTITEV_ID.AsInteger <> 0) OR {storitev vedno hotelska : CAS_NORM=1}
         (sqlPrenosREZVRSTA_STORITVE.AsInteger = Zdr_stor) OR
         (sqlPrenosREZVRSTA_STORITVE.AsInteger = Zdravstvo) then
        Obracun := 0
      else
        Obracun := ObracStor;

      if sqlPrenosREZOBLIKA_STORITVE.AsInteger=1 then begin
        TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
        DmPremestitve.ZapisiVPremestitve(0,0,0,0,sqlPrenosREZPOGODBA_ID.AsInteger,
                                         sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                         sqlPrenosREZSTORITEV_ID.AsInteger,
                                         sqlPrenosREZCENIK_AI.AsInteger,
                                         sqlPrenosREZCENA.AsFloat,
                                         0,0,
                                         'A',TekociPrihod,TekociOdhod,Obracun,
                                         1,0,0,sqlPrenosREZVALUTA_ID.AsInteger,'');
      end
      else begin
        if sqlPrenosREZKOLIKO.AsInteger <> 0 then begin
          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
          DmPremestitve.ZapisiVPremestitve(-1,0,0,0,sqlPrenosREZPOGODBA_ID.AsInteger,
                                           sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                           sqlPrenosREZSTORITEV_ID.AsInteger,
                                           sqlPrenosREZCENIK_AI.AsInteger,
                                           sqlPrenosREZCENA.AsFloat,
                                           sqlPrenosREZKOLIKO.AsInteger,0,
                                           'N',Now,Now,Obracun,
                                           0,0,0,sqlPrenosREZVALUTA_ID.AsInteger,'');
        end;
      end;
    end;
  end;

begin
  with dmPremestitve do begin
    OK := false;

    if sqlPrenosREZ.Active then
      OK := dlgPrijave.PrenesiDS_rez
    else begin
      {dsPrenosNPL.DataSet := sqlPrenosREZ;}
      sqlPrenosREZ_osn.Close;
      sqlPrenosREZ_osn.paramByName('Rez').AsInteger := dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger;
      sqlPrenosREZ_osn.paramByName('Dol').AsInteger := dmPrijave.tblPrijavePOSTAVKA_ID.asinteger;
      sqlPrenosREZ_osn.Open;
      DmPremestitve.PolniRez;

      if not sqlPrenosREZ.EOF then begin

       // with frmPrenos.grdPrenos, frmPrenos.grdPrenos.datasource.dataset do begin
       //   DisableControls;	{Disable hitrejše izvajanje}
       //   SelectAll;	        { Oznaèimo vse }
       //   EnableControls;	{ Re-enable grid }
       // end;

        frmPrenos.grdPrenos.Columns[1].width := 0;
        frmPrenos.grdPrenos.Columns[2].Width := 0;
        frmPrenos.grdPrenos.Columns[5].Width := 0;
        if frmPrenos.PotrdiPrenos(3) then
          OK := true;
       end;
    end;

    if OK then begin
      ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

      with frmPrenosREZ.grdPrenos, frmPrenosREZ.grdPrenos.datasource.dataset do begin
        if SelectedRows.Count > 0 then begin
          for I:= 0 to SelectedRows.Count-1 do begin
            GotoBookmark(TBookmark(SelectedRows.items[i]));

            VpisStoritveGostu;

          end;
        end
        else begin
          sqlPrenosREZ.First;
          while not sqlPrenosREZ.EOF do begin

            VpisStoritveGostu;

            sqlPrenosREZ.Next;
          end;
        end;
      end;
    end;
    frmPrenos.grdPrenos.Columns[1].width := 60;
    frmPrenos.grdPrenos.Columns[2].Width := 60;
    frmPrenos.grdPrenos.Columns[5].Width := 64;
    sqlPrenosREZ_osn.Close;
    sqlPrenosREZ.Close;
  end;
end;

procedure PrenesiZdravstvoTipPrograma;
var
  SifraZ_paketa, Cenik_ai, ObracStor, Valuta : LongInt;
  Cena : Double;
begin
  SifraZ_paketa := 0;
  dmSQL.Query('select STORITEV_ID_ZDR from TIP_PROGRAM '+
              ' where TIP_PROGRAM_ID = '+IntToStr(dmPrijave.tblPrijaveTIP_PROGRAM_ID.AsInteger), 'DBRECEPC');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('STORITEV_ID_ZDR').AsInteger <> 0) then
    SifraZ_paketa := dmSQL.SQL.FieldByName('STORITEV_ID_ZDR').AsInteger;

  if SifraZ_paketa <> 0 then begin

    dmSQL.Query('select PREMESTITEV_ID from PREMESTITEV '+
                'where VRSTA_STORITVE = '+IntToStr(Zdr_stor)+
                 ' and STORITEV_ID = '+IntToStr(SifraZ_paketa)+
                 ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');

    if (dmSQL.Prazno) {OR (dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger <> 0)} then begin

      if TekocaValuta = SifraTolar then begin
        Valuta := SifraTolar;
        Cena := CenaStoritveNaDan(IND_CENIK,TekociObrat,Zdr_stor,SifraZ_paketa,Valuta,DatumCenika, Cenik_ai);
      end
      else begin
        Valuta := TekocaValuta;
        Cena := CenaStoritveNaDan(IND_CENIK,TekociObrat,Zdr_stor,SifraZ_paketa,Valuta,DatumCenika, Cenik_ai);
        if Cena = 0 then begin
          Valuta := SifraTolar;
          Cena := CenaStoritveNaDan(IND_CENIK,TekociObrat,Zdr_stor,SifraZ_paketa,Valuta,DatumCenika, Cenik_ai);
        end;
      end;


      {ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);}
      ObracStor := 0;

      TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
      DmPremestitve.ZapisiVPremestitve(3,0,0,0,IND_CENIK,
                                       Zdr_stor, SifraZ_paketa, Cenik_ai,
                                       Cena, 1,0,'N',
                                       TekociPrihod,TekociOdhod,ObracStor,
                                       0,0,0,Valuta,'');
    end;
  end;
end;

procedure PrenesiPrijavnino;
var
  Cenik_ai, ObracStor, Valuta : LongInt;
  Cena : Double;
begin
  dmSQL.Query('select PREMESTITEV_ID from PREMESTITEV '+
              'where VRSTA_STORITVE = '+IntToStr(Dodatne)+
               ' and STORITEV_ID = '+IntToStr(SifPrijavnina_prm)+
               ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'DBRECEPC');

  if (dmSQL.Prazno) then begin

    {if TekocaValuta = SifraTolar then begin}
      Valuta := SifraTolar;
      Cena := CenaStoritveNaDan(IND_CENIK,TekociObrat,Dodatne,SifPrijavnina_prm,Valuta,DatumCenika, Cenik_ai);
    {end
    else begin
      Valuta := TekocaValuta;
      Cena := CenaStoritveNaDan(IND_CENIK,TekociObrat,Zdr_stor,SifraZ_paketa,Valuta,DatumCenika, Cenik_ai);
      if Cena = 0 then begin
        Valuta := SifraTolar;
        Cena := CenaStoritveNaDan(IND_CENIK,TekociObrat,Zdr_stor,SifraZ_paketa,Valuta,DatumCenika, Cenik_ai);
      end;
    end;}


    ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);
    {ObracStor := 0;}

    TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
    DmPremestitve.ZapisiVPremestitve(-1,0,0,0,IND_CENIK,
                                     Dodatne, SifPrijavnina_prm, Cenik_ai,
                                     Cena, 1,0,'N',
                                     Now,Now,ObracStor,
                                     0,0,0,Valuta,'');
  end;
end;

procedure TdlgPrijave_marjan.PostaviPorociloZaKuhinjo;
var
  Z,K,V, ZZ,KK,VV,
  SifraZ,SifraK,SifraV:Integer;
  Prvi_Z,Prvi_K,Prvi_V:Integer;
  PrviFlambe : integer;
  PrihOK,OdhOK : boolean;
begin
  DolociObrokeStoritve(Storitev_ai,Z,K,V,SifraZ,SifraK,SifraV);
  ZZ := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),1,1));
  KK := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),2,1));
  VV := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),3,1));

  Z := ZZ; K := KK; V := VV;

  PrihOK := false;
  OdhOK  := false;

  if not FNovaPrijava then begin
    dmSql.query('SELECT DIETA,FLAMBE,STORITEV_ID_Z,STORITEV_ID_K,STORITEV_ID_V  FROM PRIJAVA_OBROKI '+
                'WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                 ' AND DATUM='+FormatSQLDate(dmprijave.tblPrijaveDAT_PRI.value)+
                 ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger), 'DBRECEPC');

    if not dmSQL.Prazno then begin
      dmPremestitve.Dieta := dmSQL.SQL.FieldByName('DIETA').AsInteger;
      PrviFlambe := dmSQL.SQL.FieldByName('FLAMBE').AsInteger;
      Prvi_Z := dmSQL.SQL.FieldByName('STORITEV_ID_Z').AsInteger;
      Prvi_K := dmSQL.SQL.FieldByName('STORITEV_ID_K').AsInteger;
      Prvi_V := dmSQL.SQL.FieldByName('STORITEV_ID_V').AsInteger;
    end;
  end;

  dmSQL.Query('select STS_AKT from STORITEV where VRSTA_STORITVE=2 '+
                ' and STORITEV_ID='+IntToStr(SifraZ),'dbRecepc');
  if not dmSQL.Prazno then
    dmPremestitve.Flambe := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;



  if (not FNovaPrijava) AND (PrviObroki = dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex)) then begin

    if PrviOdhod > Int(dmprijave.tblPrijaveDAT_ODH.value) then begin
      PobrisiPorociloKuhinji(Tekociobrat,dmprijave.tblPrijaveDAT_ODH.value+1,dmprijave.tblPrijavePRIJAVA_ID.asinteger);
      PrirediDanOdhoda(DmPrijave.TblPrijaveTIP_OBROK_O.asstring,Z,K,V);
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(Z)+
                                         ', KOLICINA_K='+IntToStr(K)+
                                         ', KOLICINA_V='+IntToStr(V)+
                 ' WHERE OBRAT_ID='+IntToStr(Tekociobrat)+
                   ' AND DATUM='+FormatSQLDate(dmprijave.tblPrijaveDAT_ODH.value)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');
      OdhOK := true;
    end
    else if PrviOdhod < Int(dmprijave.tblPrijaveDAT_ODH.value) then begin
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(ZZ)+
                                         ', KOLICINA_K='+IntToStr(KK)+
                                         ', KOLICINA_V='+IntToStr(VV)+
                 ' WHERE OBRAT_ID='+IntToStr(Tekociobrat)+
                   ' AND DATUM='+FormatSQLDate(PrviOdhod)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');

      ZapisiPorociloKuhinji(Tekociobrat, PrviOdhod+1,
                            Int(dmprijave.tblPrijaveDAT_ODH.value)-1,
                            dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                            StrToInt(prostor_id.text),ZZ,KK,VV,SifraZ,SifraK,SifraV,
                            dmPremestitve.Dieta,PrviFlambe{dmPremestitve.Flambe});

      PrirediDanOdhoda(DmPrijave.TblPrijaveTIP_OBROK_O.asstring,Z,K,V);
      ZapisiPorociloKuhinji(Tekociobrat,
                           Int(dmprijave.tblPrijaveDAT_ODH.value),
                           Int(dmprijave.tblPrijaveDAT_ODH.value),
                           dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                           StrToInt(prostor_id.text),Z,K,V,SifraZ,SifraK,SifraV,
                           dmPremestitve.Dieta,PrviFlambe{dmPremestitve.Flambe});
      OdhOK := true;
    end;

    if (PrvaSoba <> StrToInt(prostor_id.text)) then
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET PROSTOR_ID='+prostor_id.text+
                 ' WHERE OBRAT_ID='+IntToStr(Tekociobrat)+
                   ' AND DATUM>='+FormatSQLDate(dmprijave.tblPrijaveDAT_PRI.value)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');

    if (PrvoBivanje<>StrToInt(Storitev_id.text)) AND ((PrviFlambe <> dmPremestitve.Flambe) OR
                                                      (Prvi_Z <> SifraZ) OR (Prvi_K <> SifraK) OR (Prvi_V <> SifraV)) then
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET FLAMBE='+IntToStr(dmPremestitve.Flambe)+
                                         ', STORITEV_ID_Z='+IntToStr(SifraZ)+
                                         ', STORITEV_ID_K='+IntToStr(SifraK)+
                                         ', STORITEV_ID_V='+IntToStr(SifraV)+
                 ' WHERE OBRAT_ID='+IntToStr(Tekociobrat)+
                   ' AND DATUM>='+FormatSQLDate(dmprijave.tblPrijaveDAT_PRI.value)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');


    if (not OdhOK) AND (PrviObrokO <> dmprijave.tblPrijaveTIP_OBROK_O.asstring) then begin
      Z := ZZ; K := KK; V := VV;
      PrirediDanOdhoda(DmPrijave.TblPrijaveTIP_OBROK_O.asstring,Z,K,V);
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(Z)+
                                         ', KOLICINA_K='+IntToStr(K)+
                                         ', KOLICINA_V='+IntToStr(V)+
                 ' WHERE OBRAT_ID='+IntToStr(Tekociobrat)+
                   ' AND DATUM='+FormatSQLDate(dmprijave.tblPrijaveDAT_ODH.value)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');
    end;

    if (not PrihOK) AND (PrviObrokP <> dmprijave.tblPrijaveTIP_OBROK_P.asstring) AND
                        (Int(PrviPrihod)=Int(dmPrijave.tblPrijaveDAT_PRI.value)) then begin
      Z := ZZ; K := KK; V := VV;
      PrirediDanPrihoda(DmPrijave.TblPrijaveTIP_OBROK_P.asstring,Z,K,V);
      dmsql.Exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+IntToStr(Z)+
                                         ', KOLICINA_K='+IntToStr(K)+
                                         ', KOLICINA_V='+IntToStr(V)+
                 ' WHERE OBRAT_ID='+IntToStr(Tekociobrat)+
                   ' AND DATUM='+FormatSQLDate(dmprijave.tblPrijaveDAT_PRI.value)+
                   ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger),'dbRecepc');
    end;
  end


  else begin   { FNovaPrijava = true  ali sprememba postržbe }


    PobrisiPorociloKuhinji(Tekociobrat,dmprijave.tblPrijaveDAT_PRI.value,dmprijave.tblPrijavePRIJAVA_ID.asinteger);

    if FNovaPrijava OR (Int(PrviPrihod)=Int(dmPrijave.tblPrijaveDAT_PRI.value)) then
      PrirediDanPrihoda(DmPrijave.TblPrijaveTIP_OBROK_P.asstring,Z,K,V);

    if Int(dmprijave.tblPrijaveDAT_ODH.value) > Int(dmprijave.tblPrijaveDAT_PRI.value) then
      ZapisiPorociloKuhinji(Tekociobrat,
                            Int(dmprijave.tblPrijaveDAT_PRI.value),
                            Int(dmprijave.tblPrijaveDAT_PRI.value),
                            dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                            StrToInt(prostor_id.text),Z,K,V,SifraZ,SifraK,SifraV,
                            dmPremestitve.Dieta,dmPremestitve.Flambe);

    if (Int(dmprijave.tblPrijaveDAT_ODH.value) - Int(dmprijave.tblPrijaveDAT_PRI.value)) > 1 then
      ZapisiPorociloKuhinji(Tekociobrat,
                            Int(dmprijave.tblPrijaveDAT_PRI.value)+1,
                            Int(dmprijave.tblPrijaveDAT_ODH.value)-1,
                            dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                            StrToInt(prostor_id.text),ZZ,KK,VV,SifraZ,SifraK,SifraV,
                            dmPremestitve.Dieta,dmPremestitve.Flambe);

    Z := ZZ; K := KK; V := VV;
    PrirediDanOdhoda(DmPrijave.TblPrijaveTIP_OBROK_O.asstring,Z,K,V);
    ZapisiPorociloKuhinji(Tekociobrat,
                          Int(dmprijave.tblPrijaveDAT_ODH.value),
                          Int(dmprijave.tblPrijaveDAT_ODH.value),
                          dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                          StrToInt(prostor_id.text),Z,K,V,SifraZ,SifraK,SifraV,
                          dmPremestitve.Dieta,dmPremestitve.Flambe);
  end;
end;

procedure TdlgPrijave_marjan.DolociSaldoZaPopravek;
var
  KoristiVred : Double;
  Nocitev : Integer;

  function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;
  begin
    Result := Cena_SIT;

    if (Cena_SIT = 0) AND (Cena_VLT <> 0) then begin
      try
        Result := Cena_VLT * dmTecaji.VrniTec(Datum,1, Valuta);
      except
      end;
    end;
  end;

  procedure DolociKoriscenoVrednost(Prijava : LongInt);

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
      DatumPrijDo := Int(sqlPrijava['DAT_KON']);

      if DatumPrijOd < Int(DatumObracuna) then
        DatStorOd := DatumPrijOd
      else
        DatStorOd := Int(DatumObracuna);

      if (sqlPrijava['STATUS'] = 'A') AND (sqlPrijava['PRIJAVLJEN'] = 'D') then
        DatStorDo := Int(DatumObracuna)
      else begin
        if DatumPrijDo < Int(DatumObracuna) then
          DatStorDo := DatumPrijDo
        else
          DatStorDo := Int(DatumObracuna);
      end;

      Result := DatStorDo - DatStorOd;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,Cena : Double;
    begin
      Koliko := KolicinaStoritve;

      if sqlPrijava['VRSTA_STORITVE'] = Bivanje then
        Nocitev := Nocitev + Trunc(Koliko);

      Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                            sqlPrijavaCENA_VLT.AsFloat,
                            sqlPrijavaVALUTA_ID.AsInteger,
                            Date);

      if Koliko<>0 then
        KoristiVred := KoristiVred + (Koliko * Cena);

    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;
    begin
      if (sqlPrijava['DAT_ZAC'] <= DatumObracuna) then begin

        if (sqlPrijavaCENA_SIT.AsFloat = 0) AND (sqlPrijavaCENA_VLT.AsFloat <> 0) then
          Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                                sqlPrijavaCENA_VLT.AsFloat,
                                sqlPrijavaVALUTA_ID.AsInteger,
                                Date)
        else
          Cena := sqlPrijavaCENA_SIT.AsFloat;

        KoristiVred := KoristiVred + (sqlPrijavaKOLICINA.value * Cena);

      end;
    end;

  begin
    KoristiVred := 0;
    Nocitev := 0;

    sqlPrijava.Close;
    sqlPrijava.paramByName('Prijava').AsInteger:=Prijava;
    sqlPrijava.Open;

    while not sqlPrijava.Eof do begin

      if (sqlPrijava['VRSTA_STORITVE'] = Bivanje) OR
         (sqlPrijava['VRSTA_STORITVE'] = Dajatve) then
        ObdelajHotelskeStoritve
      else begin
        if sqlPrijavaOBLIKA_STORITVE.AsInteger = 1 then
          ObdelajHotelskeStoritve
        else
          ObdelajDodatneStoritve;
      end;

      sqlPrijava.Next;
    end;
  end;

  procedure VpisiStatistiko(Nocitev : integer);
  begin
  end;

begin         { DolociSaldoZaPopravek }

  DolociKoriscenoVrednost(TekocaPrijava);

  sqlPrijava.Close;

  if KoristiVred <> 0 then begin

    VpisStoritveGostuOK(0, TekociObrat, 0, Dodatne, SifraPopravek_prm, 0,
                        1, KoristiVred, IND_CENIK, 0);

    VpisiStatistiko(Nocitev);

  end;
end;

procedure TdlgPrijave_marjan.DolociSaldoZaPopravekCene;
var
  RazlikaVred,Cena1,Cena2 : Double;

  function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;
  begin
    Result := Cena_SIT;

    if (Cena_SIT = 0) AND (Cena_VLT <> 0) then begin
      try
        Result := Cena_VLT * dmTecaji.VrniTec(Datum,1, Valuta);
      except
      end;
    end;
  end;

begin         { DolociSaldoZaPopravekCene }
  RazlikaVred := 0;

  Cena1 := CenaCelegaBivanjaNaDan(PrvoBivanje_ai,PrvaValuta);
  if PrvaValuta <> SifraTolar then
    Cena1 := Tolarska_Cena(0, Cena1, PrvaValuta, Date);

  Cena2 := CenaCelegaBivanjaNaDan(Storitev_ai,TekocaValuta);
  if PrvaValuta <> SifraTolar then
    Cena2 := Tolarska_Cena(0, Cena2, TekocaValuta, Date);

  if (PrvoBivanje_ai <> Storitev_ai) OR (Cena1 <> Cena2) then begin
    RazlikaVred := (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod));
  end;


  Cena1 := CenaStoritve(PrvaTT1_ai,PrvaValTT);
  if PrvaValTT <> SifraTolar then
    Cena1 := Tolarska_Cena(0, Cena1, PrvaValTT, Date);

  Cena2 := CenaStoritve(Dajatev1_ai,TekocaValutaTT);
  if TekocaValutaTT <> SifraTolar then
    Cena2 := Tolarska_Cena(0, Cena2, TekocaValutaTT, Date);

  if (PrvaTT1_ai <> Dajatev1_ai) OR (Cena1 <> Cena2) then begin
    RazlikaVred := RazlikaVred + ( (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod)) );
  end;


  Cena1 := CenaStoritve(PrvaTT2_ai,PrvaValTT);
  if PrvaValTT <> SifraTolar then
    Cena1 := Tolarska_Cena(0, Cena1, PrvaValTT, Date);

  Cena2 := CenaStoritve(Dajatev2_ai,TekocaValutaTT);
  if TekocaValutaTT <> SifraTolar then
    Cena2 := Tolarska_Cena(0, Cena2, TekocaValutaTT, Date);

  if (PrvaTT2_ai <> Dajatev2_ai) OR (Cena1 <> Cena2) then begin
    RazlikaVred := RazlikaVred + ( (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod)) );
  end;


{  if PrvoBivanje_ai <> Storitev_ai then begin
    Cena1 := CenaCelegaBivanjaNaDan(PrvoBivanje_ai,PrvaValuta);
    if PrvaValuta <> SifraTolar then
      Cena1 := Tolarska_Cena(0, Cena1, PrvaValuta, Date);

    Cena2 := CenaCelegaBivanjaNaDan(Storitev_ai,TekocaValuta);
    if PrvaValuta <> SifraTolar then
      Cena2 := Tolarska_Cena(0, Cena2, TekocaValuta, Date);

    RazlikaVred := (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod));
  end;

  if PrvaTT1_ai <> Dajatev1_ai then begin
    Cena1 := CenaStoritve(PrvaTT1_ai,PrvaValTT);
    if PrvaValTT <> SifraTolar then
      Cena1 := Tolarska_Cena(0, Cena1, PrvaValTT, Date);

    Cena2 := CenaStoritve(Dajatev1_ai,TekocaValutaTT);
    if TekocaValutaTT <> SifraTolar then
      Cena2 := Tolarska_Cena(0, Cena2, TekocaValutaTT, Date);

    RazlikaVred := RazlikaVred + ( (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod)) );
  end;

  if PrvaTT2_ai <> Dajatev2_ai then begin
    Cena1 := CenaStoritve(PrvaTT2_ai,PrvaValTT);
    if PrvaValTT <> SifraTolar then
      Cena1 := Tolarska_Cena(0, Cena1, PrvaValTT, Date);

    Cena2 := CenaStoritve(Dajatev2_ai,TekocaValutaTT);
    if TekocaValutaTT <> SifraTolar then
      Cena2 := Tolarska_Cena(0, Cena2, TekocaValutaTT, Date);

    RazlikaVred := RazlikaVred + ( (Cena2 - Cena1) * (Int(DatumObracuna) - Int(TekociPrihod)) );
  end;  }


  if RazlikaVred <> 0 then begin

    VpisStoritveGostuOK(0, TekociObrat, 0, Dodatne, SifraPopravek_prm, 0,
                        1, RazlikaVred, IND_CENIK, 0);

  end;
end;



function TdlgPrijave_marjan.PodatkiOK : boolean;
begin
  Result := true;

  if dmPrijave.tblprijaveTIP_GOST_ID.asinteger=0 then begin
    Result := false;
    ActiveControl:=TIP_GOST_ID;
  end
  else if TipPrograma_prm AND (dmPrijave.tblprijaveTIP_PROGRAM_ID.asinteger=0) then begin
    Result := false;
    ActiveControl:=TIP_PROGRAM_ID;
  end
  else if tip_prostor_id.text='' then begin
    Result := false;
    ActiveControl:=TIP_PROSTOR_ID;
  end
  else if prostor_id.text='' then begin
    Result := false;
    ActiveControl:=PROSTOR_ID;
  end
  else if Storitev_Id.text='' then begin
    Result := false;
    ActiveControl:=STORITEV_ID;
  end;
end;

procedure TdlgPrijave_marjan.PotrditevPrijave;
var Sql1:TFDQuery;
    Pop_Id,PopustId,TipPr,Prostorid,Jezik:LongInt;
    Procent:Double;
    CenaDajatve,CenaDodStor:Double;
    M_Z,stevecKolicine:integer;
    DomTuj,Opis,PriimekInIme,Priimek,Ime,Titula:string;
    ok:boolean;
    Tekst : string;
begin
{  DmPremestitve.ZapisiVPremestitve
  (Èez_koliko_dni,Tip_Prostora,ProstorId,Jezik,PogodbaId,VrstaStoritve,StoritevId,CenikAi,
  CenaZaVnos,Kolicina,status,Datum_zacetka,Datum_konca,PopustId,Procent_popusta); }

  Stop := false;
  if not PodatkiOK then begin
    Stop := true;
    Exit;
  end;

  if dmBazeRos.DBRECEPCIJA.InTransaction then
    dmBazeRos.DBRECEPCIJA.Commit;

  if Oracle then
    dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  PriimekInIme := Trim(Podatki1.text);
  Priimek      := Trim(Edit1.Text);
  Ime          := Trim(Edit2.Text);
  M_Z:=SifraSpola;

  TipPr:=strtoint(tip_prostor_id.text);
  ProstorId:=strtoint(prostor_id.text);
  Jezik:=strtoint(jezikovna_skupina.text);
  if popust_id.text='' then PopustId:=0
                       else PopustId:=StrToInt(Popust_id.text);
{  Zapis Bivanja }
  DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                   CenaBivSPopustom(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,TekocaValuta,
                                   dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex));
{  Zapis Dajatev 1 }
  if not((Dajatev1_Id.text='')or(Dajatev1_Id.text='0'))then
    DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,Daj1Cena,0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0,0,TekocaValutaTT,'');
{  Zapis Dajatev 2 }
  if not((Dajatev2_Id.text='')or(Dajatev2_Id.text='0'))then
    DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,Daj2Cena,0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0,0,TekocaValutaTT,'');
{  Zapis Dodatnih in zdravstvenih storitev }
  Sql1:=TFDQuery.create(self);
  Sql1.Sql.clear;
  Sql1.sql.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,DOVOLJEN_POPUST FROM CENIK_SEST WHERE (CENIK_AI='+
                IntToStr(Storitev_Ai)+') AND (VRSTA_STORITVE>4)');
  sql1.ConnectionName:='DBRECEPC';
  sql1.Open;
  while not(sql1.EOF) do begin
    CenaDodStor:=CenaSestavine(sql1.fieldbyname('SES_CENIK_AI').AsInteger,TekocaValuta);
    stevecKolicine:=0;

//    if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) OR     {ni dovoljen popust}
//       (sql1.fieldbyname('IZPIS_DANE').AsInteger = 0) then begin  {izpis na racunu}
    if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) then begin     {ni dovoljen popust}
      Pop_Id := 0;
      Procent := 0;
    end
    else begin
      Pop_Id := PopustId;
      Procent := PopustOds;
    end;

    while not(stevecKolicine=strtoint(kolicina.text))do begin
      if (sql1.fieldbyname('KOLICINA').asinteger=1)and (Dni>1) and
         (sql1.fieldbyname('VRSTA_STORITVE').asinteger=6)  {èe je ena zdravstvena}
          then DmPremestitve.ZapisiVPremestitve(3,TipPr,ProstorId,Jezik,SifraPogodbe,
                          sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                          sql1.fieldbyname('STORITEV_ID').asinteger,
                          sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                          CenaSPopustom(CenaDodStor,Procent),
                          (sql1.fieldbyname('KOLICINA').asinteger),
                          sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                          {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                          TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                          TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                          skupinskinacinobracuna,0,Pop_Id,Procent,TekocaValuta,'')
          else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,
                          sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                          sql1.fieldbyname('STORITEV_ID').asinteger,
                          sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                          CenaSPopustom(CenaDodStor,Procent),
                          (sql1.fieldbyname('KOLICINA').asinteger),
                          sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                          TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                          TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                          skupinskinacinobracuna,0,Pop_Id,Procent,TekocaValuta,'');
      stevecKolicine:=StevecKolicine+1;
    end;
    sql1.next;
  end;
  sql1.free;

{  Zapis Gosta èe še ni! }
  If dmPrijave.TblPrijaveGost_id.AsInteger=0 then begin
    TekociGost := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');
    if (DrzavaId=1) OR (DrzavaId=705) then
      DomTuj := 'D'
    else
      DomTuj := 'T';

    Titula := TilulaIzDrzave(DrzavaId,TekociSpol);


    DmSql.exec('INSERT INTO GOST (GOST_ID,TIP_GOST,STALNOST,NAZIV,PRIIMEK,IME,SPOL,DRZAVA_ID,SPOROCILA,DAT_ROJSTVA,TITULA)'+
               ' VALUES ('+IntToStr(TekociGost)+','+#39+DomTuj+#39+','+#39+'1'+#39+','+
                         #39+PriimekInIme+#39+','+#39+Priimek+#39+','+#39+Ime+#39+','+#39+TekociSpol+#39+','+
                         IntToStr(DrzavaId)+','+#39+'N'+#39+','+FormatSQLDate(DatRojen)+','+#39+Titula+#39+')','DBRECEPC');
    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'HITRI VPIS GOSTA    -G:'+IntToStr(TekociGost)+' -'+PriimekInIme);

    DmPrijave.TblPrijaveGost_Id.AsInteger:=TekociGost;
  end;

{  Sprememba statusa prostora! }
  PostaviStatusSobe(TekociObrat,0,ProstorId,1);
{  Inverti }
  IzprazniInverteRezervacije(StrToInt(Rezervacija_Id.text),StrToInt(Postavka_Id.text),TipPr,ProstorId,TekociPrihod,TekociOdhod,M_Z);
  Invert_Zasedi_ST ( TekociObrat,0,TipPr,ProstorId,TekociPrihod,TekociOdhod,1,1,M_Z);
{  Poroèilo kuhinji }
  PostaviPorociloZaKuhinjo;

{  kronologija }
  if KasnejsiPrihod AND (dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna) then
    opis:='VPIS PRIJAVE NAZAJ  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV_ID.text
  else
    opis:='VPIS PRIJAVE GOSTA  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV_ID.text;
  dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,Opis);

  PrenesiRezerviraneStorGostu;
  if (Recepcija_prm='KRKA_ZDR') then
    PrenesiZdravstvoTipPrograma;

  if (SifPrijavnina_prm<>0) AND cbPrijavnina.Visible AND (cbPrijavnina.ItemIndex=1) then
    PrenesiPrijavnino;

  dmCheckPTT.SprostiTelefon(ProstorId,PriimekInIme);
  PrenesiTelefoneGostu(ProstorId);
  PrenesiNeplacaneStorGosta;

  if (Recepcija_prm='KRKA_ZDR') AND SpremembaP_TG then
    frmPrijavaTipi.ZapisiPrijaviTipeGostov(FNovaPrijava);

  dlggosti.OhraniGosta_id := 0;

  if (izbranasoba=-9999)or(izbranasoba=-99999) then begin
    izbranasoba:=-9999;
    Oskupina:=dmPrijave.tblPrijaveSKUPINA_ID.asinteger;
    Otipgosta:=dmPrijave.tblPrijaveTIP_GOST_ID.asinteger;
    Otipprogram:=dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger;
    Orezervacija:=dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger;
    Opostavka:=dmPrijave.tblPrijavePOSTAVKA_ID.asinteger;
    ODatPri:=dmPrijave.tblPrijaveDAT_PRI.value;
    Odatodh:=dmPrijave.tblPrijaveDAT_ODH.value;
    OobrokP:=dmPrijave.tblPrijaveTIP_OBROK_P.asstring;
    OobrokO:=dmPrijave.tblPrijaveTIP_OBROK_O.asstring;
    Oalizaseda:=dmPrijave.tblPrijaveALI_ZASEDA_LEZ.asstring;
    OOpomba:=dmPrijave.tblPrijaveOpomba.asstring;

    {ohrani gosta}
    if OhraniGosta_prm OR (Recepcija_prm='KAMP') OR (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='PALACE') OR
                          (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='OLIMJE') then begin
      dlggosti.OhraniGosta_id := dmPrijave.TblPrijaveGost_Id.AsInteger;
    end;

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

  if dmBazeRos.DBRECEPCIJA.InTransaction then
    dmBazeRos.DBRECEPCIJA.Commit;

  {if KasnejsiPrihod AND (dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna) then
    DolociSaldoZaPopravek;}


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

  ok:=True;
EXCEPT
  ok:=False;
  if dmBazeRos.DBRECEPCIJA.InTransaction then
    dmBazeRos.DBRECEPCIJA.RollBack;

  if Prevedi_prm then
    Tekst := 'Upis prijave gosta nije uspeo! Ponovi radnjo.'
  else
    Tekst := 'Zapis prijave ni uspel! Ponovi prijavo.';

  MessageDlg(Tekst,mtError,[mbOk],0);
END;

  if ok then begin
    if (IzbranaSoba=-9999) OR ((izbranaSoba<0) AND (IzbranaRez=0)) then begin
    {if (izbranaSoba<0) AND (IzbranaRez=0) then begin}
      dmprijave.tblprijave.insert;
      zacetek;
    end;
  end
  else
    close;
end;

procedure TdlgPrijave_marjan.PotrditevPremestitve;
var Sql1:TFDQuery;
    Pop_Id,PopustId,TipPr,Prostorid,Jezik:LongInt;
    Procent:Double;
    CenaDajatve,CenaDodStor:Double;
    M_Z,StevecKolicine:integer;
    Opis,PriimekInIme:string;
    Z,K,V,SifraZ,SifraK,SifraV:Integer;
    ZakleniPTT : boolean;
    Tekst : string;
begin
{  DmPremestitve.ZapisiVPremestitve
  (Èez_koliko_dni,Tip_Prostora,ProstorId,Jezik,PogodbaId,VrstaStoritve,StoritevId,CenikAi,
  CenaZaVnos,Kolicina,status,Datum_zacetka,Datum_konca,PopustId,Procent_popusta); }

  if dmBazeRos.DBRECEPCIJA.InTransaction then
    dmBazeRos.DBRECEPCIJA.Commit;

  if Oracle then
    dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  {dodloèimo tekoèo premestitev}
  TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
  PriimekInIme:=Trim(Podatki1.text);
  {Odstranimo premestitve planirane naprej}
  BrisiStatusB(TekocaPrijava);

  {èe se je spremenilo bivanje ali valuta potem briši dodatne in zdr storitve}
  {if not((PrvoBivanje=StrToInt(Storitev_id.text))and(PrvaValuta=StrToInt(Valuta_id.text)))then}
  if not((PrvoBivanje_ai=Storitev_Ai)and(PrvaValuta=StrToInt(Valuta_id.text)))then
    BrisiDodatneStoritve(TekocaPrijava,PrvoBivanje_ai,trunc(TekociPrihod)+1);

  {èe se je skrajšalo bivanje potem briši presežene dodatne in zdr storitve}
  if (PrvoBivanje_ai=Storitev_Ai)and(PrvaValuta=StrToInt(Valuta_id.text))and
     (trunc(TekociOdhod)<trunc(PrviOdhod))then
    BrisiDodatneStoritve(TekocaPrijava,PrvoBivanje_ai,trunc(TekociOdhod)+1);

  {Premestitve z statusom A priredimo Dat_kon in status èe je potrebno}
  if trunc(TekociPrihod)<=DatumObracuna
    then dmsql.exec('UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociPrihod)+
                         ', STATUS='+#39+'N'+#39+
                    ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                      ' AND VRSTA_STORITVE < 5 ' +
                      ' AND STATUS='+#39+'A'+#39,'DBRECEPC')
    else dmsql.exec('UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociPrihod)+
                    ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                      ' AND VRSTA_STORITVE < 5 ' +
                      ' AND STATUS='+#39+'A'+#39,'DBRECEPC');

  M_Z:=SifraSpola;
  TipPr:=strtoint(tip_prostor_id.text);
  ProstorId:=strtoint(prostor_id.text);
  Jezik:=strtoint(jezikovna_skupina.text);
  if popust_id.text='' then PopustId:=0
                       else PopustId:=StrToInt(Popust_id.text);
{  Zapis Bivanja }
  if trunc(TekociPrihod)<=DatumObracuna
    then DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                          CenaBivSPopustom(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,TekocaValuta,
                                          dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex))
    else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                          CenaBivSPopustom(OsnovaBivanja),0,0,'B',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,TekocaValuta,
                                          dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex));
{  Zapis Dajatev 1 }
  if not((Dajatev1_Id.text='')or(Dajatev1_Id.text='0'))then
   if trunc(TekociPrihod)<=DatumObracuna
    then DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,Daj1Cena,0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0,0,TekocaValutaTT,'')
    else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,Daj1Cena,0,0,'B',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0,0,TekocaValutaTT,'');

{  Zapis Dajatev 2 }
  if not((Dajatev2_Id.text='')or(Dajatev2_Id.text='0'))then
   if trunc(TekociPrihod)<=DatumObracuna
    then DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,Daj2Cena,0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0,0,TekocaValutaTT,'')
    else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,Daj2Cena,0,0,'B',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,0,0,TekocaValutaTT,'');

{  Zapis Dodatnih in zdravstvenih storitev èe se je storitev ali valuta spremenila}
  if not((PrvoBivanje_ai=Storitev_Ai)and(PrvaValuta=StrToInt(Valuta_id.text)))then begin
    Sql1:=TFDQuery.create(self);
    Sql1.Sql.clear;
    Sql1.sql.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,DOVOLJEN_POPUST FROM CENIK_SEST WHERE (CENIK_AI='+
                  IntToStr(Storitev_Ai)+') AND (VRSTA_STORITVE>4)');
    sql1.ConnectionName:='DBRECEPC';
    sql1.Open;
    while not(sql1.EOF) do begin
      CenaDodStor:=CenaSestavine(sql1.fieldbyname('SES_CENIK_AI').AsInteger,TekocaValuta);
      stevecKolicine:=0;

//      if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) OR     {ni dovoljen popust}
//         (sql1.fieldbyname('IZPIS_DANE').AsInteger = 0) then begin  {izpis na racunu}
      if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) then begin     {ni dovoljen popust}
        Pop_Id := 0;
        Procent := 0;
      end
      else begin
        Pop_Id := PopustId;
        Procent := PopustOds;
      end;

      while not(stevecKolicine=strtoint(kolicina.text))do begin
        if (sql1.fieldbyname('KOLICINA').asinteger=1)and (Dni>1) and
           (sql1.fieldbyname('VRSTA_STORITVE').asinteger=6)  {èe je ena zdravstvena}
            then DmPremestitve.ZapisiVPremestitve(3,TipPr,ProstorId,Jezik,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor,Procent),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,Pop_Id,Procent,TekocaValuta,'')
            else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor,Procent),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,Pop_Id,Procent,TekocaValuta,'');
        stevecKolicine:=StevecKolicine+1;
      end;
      sql1.next;
    end;
    sql1.free;
  end;

{  Zapis Dodatnih in zdravstvenih storitev èe se je podaljšalo bivanje}
  if (PrvoBivanje_ai=Storitev_Ai)and(PrvaValuta=StrToInt(Valuta_id.text))and
     (trunc(PrviOdhod)<trunc(TekociOdhod))then begin
     {ali je podaljšanje za paket}
     DolocisteviloPaketovPodaljsanja;
     Sql1:=TFDQuery.create(self);
     Sql1.Sql.clear;
     Sql1.sql.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,DOVOLJEN_POPUST FROM CENIK_SEST WHERE (CENIK_AI='+
                   IntToStr(Storitev_Ai)+') AND (VRSTA_STORITVE>4)');
     sql1.ConnectionName:='DBRECEPC';
     sql1.Open;
     while not(sql1.EOF) do begin
       CenaDodStor:=CenaSestavine(sql1.fieldbyname('SES_CENIK_AI').AsInteger,TekocaValuta);
       stevecKolicine:=0;

//       if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) OR     {ni dovoljen popust}
//          (sql1.fieldbyname('IZPIS_DANE').AsInteger = 0) then begin  {izpis na racunu}
       if (sql1.fieldbyname('DOVOLJEN_POPUST').AsInteger = 1) then begin     {ni dovoljen popust}
         Pop_Id := 0;
         Procent := 0;
       end
       else begin
         Pop_Id := PopustId;
         Procent := PopustOds;
       end;

       while not(stevecKolicine=strtoint(kolicina.text))do begin
         if (sql1.fieldbyname('KOLICINA').asinteger=1)and (Dni>1) and
            (sql1.fieldbyname('VRSTA_STORITVE').asinteger=6)  {èe je ena zdravstvena}
            then DmPremestitve.ZapisiVPremestitve(3,TipPr,ProstorId,Jezik,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor,Procent),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,Pop_Id,Procent,TekocaValuta,'')
             else DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor,Procent),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,Pop_Id,Procent,TekocaValuta,'');
        stevecKolicine:=StevecKolicine+1;
       end;

       if (OstaneDni>0) AND (sql1.fieldbyname('KOLICINA').asinteger>=Dni) then begin
         DmPremestitve.ZapisiVPremestitve(0,TipPr,ProstorId,Jezik,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor,Procent),
                            OstaneDni,
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,Pop_Id,Procent,TekocaValuta,'');
       end;

       sql1.next;
     end;
     sql1.free;
  end;

{ Sprememba datumna trajajoèim dodatnim storitvam }
  dmsql.exec(KonvertSQL.Prevedi_SQL(
             'UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociOdhod)+
             ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
             ' AND (VRSTA_STORITVE = ' + IntToStr(Dodatne) +
               ' OR VRSTA_STORITVE = ' + IntToStr(Zdr_stor) + ')' +
             ' and NVL(OBLIKA_STORITVE,0) = 1 ' +
             ' AND STATUS='+#39+'A'+#39),'DBRECEPC');


{  Sprememba statusa prostora! èe se je prostor spremenil}
  ZakleniPTT := false;
  if (PrvaSoba<>ProstorId) AND   {soba je spremenjena}
     (trunc(TekociPrihod)<=DatumObracuna) {ni sprememba v naprej}   then begin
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
  PostaviPorociloZaKuhinjo;

{  kronologija }
  if KasnejsiPrihod AND (trunc(TekociPrihod)<DatumObracuna) then
    opis:='VPIS PREMESTITVE NAZAJ  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV_ID.text
  else if trunc(TekociPrihod)>DatumObracuna then
    opis:='VPIS PREMESTITVE NAPREJ -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV_ID.text
  else
    opis:='VPIS PREMESTITVE GOSTA  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV_ID.text;
  dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,Opis);

  if ZakleniPTT then
    dmCheckPTT.ZakleniTelefon(PrvaSoba,PriimekInIme);
  dmCheckPTT.SprostiTelefon(ProstorId,PriimekInIme);

  dmPrijave.tblPrijaveDAT_PRI.value := PrviPrihod;
  dmPrijave.tblPrijave.post;

  if (Recepcija_prm='KRKA_ZDR') AND SpremembaP_TG then
    frmPrijavaTipi.ZapisiPrijaviTipeGostov(FNovaPrijava);

  if dmBazeRos.DBRECEPCIJA.InTransaction then
    dmBazeRos.DBRECEPCIJA.Commit;

  if KasnejsiPrihod AND (trunc(TekociPrihod)<DatumObracuna) then
    DolociSaldoZaPopravekCene;

                     {Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                      ImeGosta,ImeStor : string;
                      DatumOd,DatumDo : TDateTime;}
  SpremeniGostaKartPrijOK(TekociObrat,TekocaPrijava,dmprijave.tblPrijaveSKUPINA_ID.asInteger,
                          PrvaSoba, ProstorId,Storitev_Ai,
                          PriimekInIme,Storitev.Text,
                          TekociPrihod,TekociOdhod);

EXCEPT
  if dmBazeRos.DBRECEPCIJA.InTransaction then
    dmBazeRos.DBRECEPCIJA.RollBack;

  if Prevedi_prm then
    Tekst := 'Upis premeštanja gosta nije uspelo! Ponovi radnjo.'
  else
    Tekst := 'Zapis premestitve ni uspel! Ponovi premestitev.';

  MessageDlg(Tekst,mtError,[mbOk],0);
END;

  close;
{  inherited;  }
end;

procedure TdlgPrijave_marjan.PotrditevStorno;
var TipPr,Prostorid,Jezik:LongInt;
    M_Z:integer;
    Opis,PriimekInIme:string;
    Z,K,V,SifraZ,SifraK,SifraV:Integer;
    ok:boolean;
    ZakleniPTT : boolean;
    Tekst : string;
begin
  if dmBazeRos.DBRECEPCIJA.InTransaction then
    dmBazeRos.DBRECEPCIJA.Commit;
    
  if Oracle then
    dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  ok:=false;
//  if LahkoStorniramPrijavo(TekociObrat,TekocaPrijava) then begin
  if dmPrijave.TblPrijaveDATUM_PRIHODA.value>DatumZadnjegaObracuna(Tekociobrat) then begin
    if AliObstajaKaksenRacun(TekocaPrijava) then begin
      if Prevedi_prm then
        Tekst := 'Gost veè ima raèun!  Storno nije moguè!'
      else
        Tekst := 'Gost že ima raèun!  Storniranje ni možno!';
      MessageDlg(Tekst,mtError,[mbOk],0);
    end
    else begin
      if AliObstajoNeplacaneDS(TekocaPrijava) then begin
        if Prevedi_prm then
          Tekst := 'Gost veè ima dodatne usluge!  Storno nije moguè!'
        else
          Tekst := 'Gost ima neporavnane dodatne stroške!  Storniranje ni možno!';
        MessageDlg(Tekst,mtError,[mbOk],0);
      end
      else begin
        if AliObstajoOdjavePrijave(TekocaPrijava) then begin
          if Prevedi_prm then
            Tekst := 'Gost ima vezane odjavljene goste!  Storno nije moguè!'
          else
            Tekst := 'Gost ima povezane odjavljene goste!  Storniranje ni možno!';
          MessageDlg(Tekst,mtError,[mbOk],0);
        end
        else begin
          if MessageDlg('Storniram prijavo?',mtconfirmation,[mbYes,mbNo],0)=mrYes then begin
            dmsql.exec('UPDATE PRIJAVA SET PRIJAVLJEN=''S'' WHERE PRIJAVA_ID='+
                        IntToStr(TekocaPrijava),'DBRECEPC');
            dmsql.exec('UPDATE PREMESTITEV SET PRIJAVLJEN=''S'' WHERE NAC_OBR_STORITEV=0 AND PRIJAVA_ID='+
                        IntToStr(TekocaPrijava),'DBRECEPC');
            ok:=True;
          end;
        end;
      end;
    end;
  end else begin
    if Prevedi_prm then
      Tekst := 'Napravljen je veè dnevni obracun!  Storno nije moguè!'
    else
      Tekst := 'Storitve gosta že zajema obraèun!  Storniranje ni možno!';

    MessageDlg(Tekst, mtError,[mbOk],0);
  end;

  if ok then begin
    PriimekInIme:=Trim(Podatki1.text);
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
      PobrisiPorociloKuhinji(Tekociobrat,dmprijave.tblPrijaveDAT_PRI.value,dmprijave.tblPrijavePRIJAVA_ID.asinteger);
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

  if dmBazeRos.DBRECEPCIJA.InTransaction then
    dmBazeRos.DBRECEPCIJA.Commit;
EXCEPT
  if dmBazeRos.DBRECEPCIJA.InTransaction then
    dmBazeRos.DBRECEPCIJA.RollBack;

  if Prevedi_prm then
    Tekst := 'Storno prijave gosta nije uspelo! Ponovi radnjo.'
  else
    Tekst := 'Storno prijave ni uspelo! Ponovi prijavo.';

  MessageDlg(Tekst,mtError,[mbOk],0);
END;

  close;
{  inherited;  }
end;

procedure TdlgPrijave_marjan.btnOkClick(Sender: TObject);
begin
  if scrollbox1.enabled
    then if FNovaPrijava then PotrditevPrijave
                         else PotrditevPremestitve
    else PotrditevStorno;
end;

procedure TdlgPrijave_marjan.btnOK_ohraniClick(Sender: TObject);
begin
  IzbranaSoba:=-99999;
  if scrollbox1.enabled
    then if FNovaPrijava then PotrditevPrijave
                         else PotrditevPremestitve
    else PotrditevStorno;
end;

procedure TdlgPrijave_marjan.btnOK_vpisClick(Sender: TObject);
begin
  if IzbranaSoba<0 then
    IzbranaSoba:=-10000;
  if scrollbox1.enabled
    then if FNovaPrijava then PotrditevPrijave
                         else PotrditevPremestitve
    else PotrditevStorno;
end;

procedure TdlgPrijave_marjan.PostaviDajatve;
var
  Year : Integer;
  OK,Oproscen : boolean;
  SifraTT : LongInt;

  procedure PoisciOproscen;
  begin
    try
      if OproscenJeTG_TP_prm = 0 then
        dmsql.query('SELECT OPROSCEN FROM TIP_GOST WHERE TIP_GOST_ID='+IntToStr(DmPrijave.TblPrijaveTIP_GOST_ID.AsInteger),'DBRECEPC')
      else
        dmsql.query('SELECT OPROSCEN FROM TIP_PROGRAM WHERE TIP_PROGRAM_ID='+IntToStr(DmPrijave.TblPrijaveTIP_PROGRAM_ID.AsInteger),'DBRECEPC');

      if not dmsql.Prazno then
        Oproscen := dmsql.sql.fieldbyname('OPROSCEN').AsString = '1';
    except
    end;
  end;


begin
  if ZahtevaDajatve_prm AND (Dajatev1_id.text='') then begin
    with dmPremestitve do begin
      SifraTT := 1;

      OK := false;
      Year := Trunc((Date-DatRojen)/365);

      Oproscen := false;
      PoisciOproscen;

      sqlTaksa.Close;
      sqlTaksa.paramByName('Valuta').AsInteger:=TekocaValutaTT;
      sqlTaksa.paramByName('Obr').AsInteger:=TekociObrat;
      sqlTaksa.paramByName('Pog').AsInteger:=IND_CENIK;
      sqlTaksa.paramByName('Vrsta').AsInteger:=Dajatve;
      sqlTaksa.paramByName('Danes').AsDateTime:=Date;
      sqlTaksa.Open;

      sqlTaksa.First;
      while (not sqlTaksa.EOF) AND (not OK) do begin
        if (Oproscen AND ((sqlTaksaOPROSCEN.AsInteger=1)OR(sqlTaksaLETO_OD.AsInteger=999))) OR
           ((Year >= sqlTaksaLETO_OD.AsInteger) AND
            (Year <  sqlTaksaLETO_DO.AsInteger)) then begin

          SifraTT := sqlTaksaSTORITEV_ID.AsInteger;

          if Oproscen then begin
            if (sqlTaksaOPROSCEN.AsInteger=1) OR
               (sqlTaksaLETO_OD.AsInteger=999) then
              OK := true;
          end
          else
            OK := true;

        end;

        sqlTaksa.next;
      end;
    end;

    dajatev1_id.text:=IntToStr(SifraTT);
    Dajatev1.text:=NazivStoritve(4,SifraTT);
    Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,
                                4,SifraTT,TekocaValutaTT,DatumCenika,Dajatev1_ai);
    CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
  end;


  if ZahtevaDajatve2_prm AND (Dajatev2_id.text='') then begin
    dajatev2_id.text:=IntToStr(SifraDajatve2_prm);
    Dajatev2.text:=NazivStoritve(4,SifraDajatve2_prm);
    Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,
                                4,SifraDajatve2_prm,TekocaValutaTT,DatumCenika,Dajatev2_ai);
    CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
  end;
end;

procedure TdlgPrijave_marjan.STORITEV_IDExit(Sender: TObject);
var Vrednost,err:Integer;
    OsnCena : Double;
    Tekst : string;

  function PlacanVnaprej : boolean;
  begin
    Result := false;
    dmsql.query('select PREMESTITEV.STORITEV_ID,PREMESTITEV.CENIK_AI,RACUNI.DATUM_DO '+
                'from PREMESTITEV, RACUNI '+
                'where PREMESTITEV.RACUN_ID_PLACILO = RACUNI.RACUN_ID '+
                 ' and PREMESTITEV.RACUN_ZAP_PLACILO = RACUNI.RACUN_ZAP '+
                 ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                 ' and PREMESTITEV.STATUS = ''A''' +
                 ' and PREMESTITEV.RACUN_ID_PLACILO is not NULL ' +
                 ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(TekocaPrijava),'DBRECEPC');

    if (not dmsql.Prazno) AND
       (dmsql.sql.fieldbyname('DATUM_DO').AsDateTime > TekociPrihod) then
      Result := true; 
  end;

  procedure KontrolaPlacaneStoritve;
  begin
    if not FNovaPrijava then begin
      if (Vrednost <> PrvoBivanje) AND PlacanVnaprej then begin

        if Prevedi_prm then
          Tekst := 'Usluga je plaèane unapred! Dali održim prvo uslugu?'
        else
          Tekst := 'Storitev je plaèane vnaprej! V primeru spremembe bo '+#13+
                   'prišlo do razhajanja na raèunu. Ali obdržim prvotno storitev?';

        if MessageDlg(Tekst,mtError,[mbYes,mbNo],0)=mrYes then begin
          Vrednost := PrvoBivanje;
          Storitev_id.text := IntToStr(PrvoBivanje);
          Storitev.text:=NazivStoritve(3,PrvoBivanje);
          Storitev_ai := PrvoBivanje_ai;
        end;
      end;
    end;
  end;

begin
  inherited;
  if not FTestiraj then Exit;
  if (ActiveControl=VALUTA_ID) OR (ActiveControl=cbPogodbaID) then Exit;
  Val(Storitev_id.text,Vrednost,err);
  if err=0 then begin
    Storitev.text:=NazivStoritve(3,Vrednost);
    if(Storitev.text='')then begin
      if Prevedi_prm then
        Tekst := 'Usluga ne postoji!'
      else
        Tekst := 'Vnešena številka bivanja ne obstaja!';

      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=Storitev_Id;
      Storitev_Id.SelectAll;
    end else begin
      KontrolaPlacaneStoritve;

      if Storitev_ai <> 0 then
        OsnCena := CenaStoritve(Storitev_ai,TekocaValuta)
      else
        OsnCena := CenaStoritveNaDan(sifrapogodbe,TekociObrat,3,Vrednost,TekocaValuta,DatumCenika,Storitev_ai);

      if AgPopust<>0 then
        OsnCena := OsnCena * (100-AgPopust) / 100;
      CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnCena);
      if SkrijPogodbeneCene(SifraPogodbe) then begin
        CenaStoritve_B.Visible := false;
        ov1.Visible := false;
      end
      else begin
        CenaStoritve_B.Visible := true;
        ov1.Visible := true;
      end;

      if Storitev_ai=0 then begin
        if Prevedi_prm then
          Tekst := 'Usluga ne postoji u cijenovniku!'
        else
          Tekst := 'Izbrano bivanja ne obstaja v ceniku!';

        MessageDlg(Tekst,mtError,[mbOk],0);
        ActiveControl:=Storitev_Id;
        Storitev_Id.SelectAll;
      end
      else begin
        OsnovaBivanja:=OsnovnaCenaBivanja(Storitev_ai,TekocaValuta);
        DolocisteviloPaketov;

        if OsnovaBivanja=0 then begin
          if Prevedi_prm then
            Tekst := 'Cijena usluge je 0,00! Dali nastavim?'
          else
            Tekst := 'Osnovna cena bivanja je 0,00! Nadajujem?';

          if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrNo
            then begin
              ActiveControl:=Storitev_Id; Storitev_Id.SelectAll;
            end
          else
            PostaviDajatve;
        end
        else
          PostaviDajatve;

        if Storitev_id.Modified then
          DolociPostrezbo;
      end;
    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(Tekst,mtError,[mbOk],0);
    ActiveControl:=Storitev_Id;
    Storitev_Id.SelectAll;
  end;
end;

procedure TdlgPrijave_marjan.DAT_ODHExit(Sender: TObject);
var
  Tekst : string;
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
    if Prevedi_prm then
      Tekst := 'Birani datum ne odgovara!'
    else
      Tekst := 'Vnešen datum ni ustrezen!';

    MessageDlg(Tekst,mtError,[mbOk],0);
    ActiveControl:=DAT_ODH;
    DAT_ODH.SelectAll;
  end else begin
    TekociPrihod:=dmPrijave.TblPrijaveDat_Pri.value;
    TekociOdhod :=dmPrijave.TblPrijaveDat_Odh.value;
    if not(storitev_id.Text='')then DolocisteviloPaketov;
  end;
end;

procedure TdlgPrijave_marjan.DAJATEV1_IDExit(Sender: TObject);
var Vrednost,err,cen_ai:Integer;
    Tekst : string;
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
      if Prevedi_prm then
        Tekst := 'Dažbina ne postoji!'
      else
        Tekst := 'Vnešena številka dajatve ne obstaja!';

      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=Dajatev1_Id;
      Dajatev1_Id.SelectAll;
    end else begin
      Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,4,vrednost,TekocaValutaTT,DatumCenika,cen_ai);
      if Cen_ai=0 then begin
        if Prevedi_prm then
          Tekst := 'Dažbina ne postoji u cijenovniku!'
        else
          Tekst := 'Izbrana dajatev ne obstaja v ceniku!';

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
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(Tekst,mtError,[mbOk],0);
    ActiveControl:=Dajatev1_Id;
    Dajatev1_Id.SelectAll;
  end;
end;

procedure TdlgPrijave_marjan.DAJATEV2_IDExit(Sender: TObject);
var Vrednost,err,cen_ai:Integer;
    Tekst : string;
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
      if Prevedi_prm then
        Tekst := 'Dažbina ne postoji!'
      else
        Tekst := 'Vnešena številka dajatve ne obstaja!';

      MessageDlg('Vnešena številka dajatve ne obstaja!',mtError,[mbOk],0);
      ActiveControl:=Dajatev2_Id;
      Dajatev2_Id.SelectAll;
    end else begin
      if Dajatev1_id.text=Dajatev2_id.text then begin
        MessageDlg('Vnešena številka dajatve se ponavlja!',mtError,[mbOk],0);
        ActiveControl:=Dajatev2_Id;
        Dajatev2_Id.SelectAll;
      end else begin
        Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,4,vrednost,TekocaValutaTT,DatumCenika,cen_ai);
        if Cen_ai=0 then begin
          if Prevedi_prm then
            Tekst := 'Dažbina ne postoji u cijenovniku!'
          else
            Tekst := 'Izbrana dajatev ne obstaja v ceniku!';

          MessageDlg(Tekst,mtError,[mbOk],0);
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
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(Tekst,mtError,[mbOk],0);
    ActiveControl:=Dajatev2_Id;
    Dajatev2_Id.SelectAll;
  end;
end;

procedure TdlgPrijave_marjan.DAJATEV2_IDChange(Sender: TObject);
begin
  inherited;
  dajatev2.text:='';
  cenadajatve2.text:='0,00';
end;

procedure TdlgPrijave_marjan.POPUST_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odstotek:double;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPopustov('P',sifra,naziv,odstotek) then begin
                Popust_id.text:=inttostr(sifra);
                Popust.text:=naziv;
                Popust_ods.text:=FormatFloat('##,###,##0.00',odstotek);
                PopustOds:=odstotek;
              end;
            end;
  end;
end;

procedure TdlgPrijave_marjan.POPUST_IDExit(Sender: TObject);
var stevilo,err:integer;
    procent:double;
    Tekst : string;
begin
  inherited;
  if not FTestiraj then Exit;
  if (Popust_id.text='')or(Popust_id.text='0')then begin
    PopustOds:=0;
    {Popust_ods.Enabled := false;}
    exit;
  end;

  Val(Popust_id.text,stevilo,err);
  if err=0 then begin
    Popust.text:=NazivPopusta(stevilo,procent);
    if(Popust.text='')then begin
      if Prevedi_prm then
        Tekst := 'Popust ne postoji!'
      else
        Tekst := 'Vnešena številka popusta ne obstaja!';
      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=Popust_id;
      Popust_id.SelectAll;
      {Popust_ods.Enabled := false;}
    end else begin
      Popust_ods.text:=FormatFloat('##,###,##0.00',procent);
      PopustOds:=procent;
      {Popust_ods.Enabled := true;}
    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=Popust_id;
      Popust_id.SelectAll;
      {Popust_ods.Enabled := false;}
  end;
end;

procedure TdlgPrijave_marjan.POPUST_IDChange(Sender: TObject);
var stevilo,err:integer;
    procent:double;
begin
  inherited;
  Val(Popust_id.text,stevilo,err);
  if err=0 then begin
    Popust.text:=NazivPopusta(stevilo,procent);
    Popust_ods.text:=FormatFloat('##,###,##0.00',procent);
    PopustOds:=procent;
    if (Recepcija_prm='PALACE') AND (PopustOds=100) then
      cbObroki.ItemIndex := 0;
  end else begin
    Popust.text:='';
    Popust_ods.text:='0.00';
    PopustOds:=0;
  end;
end;

Function TdlgPrijave_marjan.prepisRezervacije(RezervacijaId,DolociloId:LongInt):boolean;
var Sql2:TFDQuery;
    Soba,SteviloSob,Obrat_id_stor:Integer;
    OsnCena : Double;
    Biv_OK,TT1_OK,TT2_OK : boolean;
    Obroki:string;
begin
  Biv_OK := false;
  TT1_OK := false;
  TT2_OK := false;

  Sql2:=TFDQuery.create(self);
  Sql2.Sql.clear;
  sql2.sql.add('SELECT Partner_id,Tip_gost_id,Tip_program_id,datum_kon,Tip_obrok_p,Tip_obrok_o,Obroki,Dieta,Flambe,pogodba_id,Tip_prostora,ali_zaseda_lez,STATUS,DRZAVA_ID '+
               'FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID='+IntToStr(RezervacijaId)+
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
  cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(sql2.FieldByName('Obroki').asstring);
  Obroki := sql2.FieldByName('Obroki').asstring;
  dmPremestitve.Dieta := sql2.FieldByName('DIETA').asinteger;
  dmPremestitve.Flambe := sql2.FieldByName('FLAMBE').asinteger;
  dmPrijave.tblprijaveALI_ZASEDA_LEZ.asstring:=sql2.FieldByName('ali_zaseda_lez').asstring;
  Drz_id_rez:=sql2.FieldByName('DRZAVA_ID').asinteger;
  if sql2.FieldByName('Pogodba_id').asinteger>0
     then begin
       SifraPogodbe:=sql2.FieldByName('Pogodba_id').asinteger;
       Postavi_cbPogodbaID;
       PogodbaRezervacije:=True;
     end else begin
       SifraPogodbe:=IND_CENIK;
       Postavi_cbPogodbaID;
       PogodbaRezervacije:=False;
     end;
  Tip_Prostor_id.text:=sql2.FieldByName('Tip_prostora').asstring;
  RezervacijaTipa := sql2.FieldByName('Tip_prostora').asInteger;

  if izbranasoba>0 then begin
    PROSTOR_ID.text:=inttostr(izbranasoba);
    RezervacijaSobe := izbranasoba;
  end;

  SteviloSob:=SteviloRezerviranihSob(RezervacijaId,DolociloId);
  if SteviloSob=1 then
    Prostor_id.text:=IntToStr(KateraSobaRezervirana(RezervacijaId,DolociloId,RezervacijaSobe))
  else if (SteviloSob>1) AND (izbranasoba<=0) then begin  {POTREBNO JE IZBRAT REZERVIRANO SOBO ÈE JE !!!}
    repeat
      Soba:=IzbiraRezerviraneSobe(RezervacijaId,DolociloId,RezervacijaSobe,IzbraniNazivGosta);
      if Soba>-999999 then begin
        Prostor_id.text:=IntToStr(Soba);
        izbranasoba := Soba;
      end;
    until Soba>-999999;
  end
  else if (SteviloSob<1) then
    RezervacijaSobe:=-999999;

  if RezervacijaSobe>-999999 then
    Kontrola_DodLezezisce_PostaviPopust(RezervacijaTipa,RezervacijaSobe);

  {prepisemo se rezervirane storitve}
  sql2.Close;
  Sql2.Sql.clear;
  sql2.SQL.add('SELECT VRSTA_STORITVE,STORITEV_ID,POGODBA_ID,VALUTA_ID,AG_POPUST_ODS,CENA,CENIK_AI,OBRAT_ID FROM REZERV_STORITVE '+
               'WHERE VRSTA_STORITVE <= 4 AND REZERVACIJA_ID='+
               IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+IntToStr(DolociloId));
  sql2.Open;
  Dajatev1_id.text:='';Dajatev2_id.text:='';
  While not sql2.EOF do begin
    if sql2.fieldbyname('VRSTA_STORITVE').asinteger=3 then begin
      if sql2.fieldbyname('VALUTA_ID').asInteger<>0 then begin
        TekocaValuta  := sql2.fieldbyname('VALUTA_ID').asInteger;
        if ValutaDajatveSIT_prm then
          TekocaValutaTT := 705
        else
          TekocaValutaTT := TekocaValuta;
        Valuta_id.text:=inttostr(TekocaValuta);
      end;

      storitev_id.text:=sql2.fieldbyname('STORITEV_ID').asstring;
      Storitev.text:=NazivStoritve(3,sql2.fieldbyname('STORITEV_ID').asInteger);

      AgPopust := sql2.fieldbyname('AG_POPUST_ODS').asFloat;

      if sql2.fieldbyname('POGODBA_ID').asInteger<>0 then begin
        SifraPogodbe := sql2.fieldbyname('POGODBA_ID').asInteger;
        Postavi_cbPogodbaID;
        PogodbaRezervacije:=True;
      end;

      if sql2.fieldbyname('CENIK_AI').AsInteger <> 0 then begin
        Obrat_id_stor := sql2.fieldbyname('OBRAT_ID').AsInteger;
        OsnCena := CenaStoritveNaDan(SifraPogodbe,Obrat_id_stor,
                                     3,sql2.fieldbyname('STORITEV_ID').asInteger,TekocaValuta,DatumCenika,Storitev_ai);
        {Storitev_ai := sql2.fieldbyname('CENIK_AI').AsInteger;
        OsnCena := CenaStoritve(Storitev_ai,TekocaValuta);}
      end
      else begin
        OsnCena := CenaStoritveNaDan(SifraPogodbe,TekociObrat,
                                     3,sql2.fieldbyname('STORITEV_ID').asInteger,TekocaValuta,DatumCenika,Storitev_ai);
      end;

      if AgPopust<>0 then
        OsnCena := OsnCena * (100-AgPopust) / 100;
      CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnCena);
      if SkrijPogodbeneCene(SifraPogodbe) then begin
        CenaStoritve_B.Visible := false;
        ov1.Visible := false;
      end
      else begin
        CenaStoritve_B.Visible := true;
        ov1.Visible := true;
      end;

      OsnovaBivanja:=OsnovnaCenaBivanja(Storitev_ai,TekocaValuta);
      DolocisteviloPaketov;

      if Obroki = '' then
        DolociPostrezbo;  { iz doloèila rezervacije je prazno }
      Biv_OK := true;
    end
    else if dajatev1_id.text='' then begin
      if sql2.fieldbyname('VALUTA_ID').asInteger<>0 then begin
        TekocaValutaTT  := sql2.fieldbyname('VALUTA_ID').asInteger;
        ov2.caption:=OznakaValute(TekocaValutaTT);
        ov3.caption:=ov2.caption;
      end;
      dajatev1_id.text:=sql2.fieldbyname('STORITEV_ID').asstring;
      Dajatev1.text:=NazivStoritve(4,sql2.fieldbyname('STORITEV_ID').asInteger);
      Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,
                                  4,sql2.fieldbyname('STORITEV_ID').asInteger,TekocaValutaTT,DatumCenika,Dajatev1_ai);
      CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
      TT1_OK := true;
    end
    else begin
      dajatev2_id.text:=sql2.fieldbyname('STORITEV_ID').asstring;
      Dajatev2.text:=NazivStoritve(4,sql2.fieldbyname('STORITEV_ID').asInteger);
      Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,
                                  4,sql2.fieldbyname('STORITEV_ID').asInteger,TekocaValutaTT,DatumCenika,Dajatev2_ai);
      CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
      TT2_OK := true;
    end;

    sql2.next;
  end;
  sql2.free;

  if Biv_OK then
    PostaviDajatve;

 (* if Biv_OK AND ZahtevaDajatve_prm AND (not TT1_OK) then begin
    dajatev1_id.text:=IntToStr(1);
    Dajatev1.text:=NazivStoritve(4,1);
    Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,
                                4,1,TekocaValutaTT,DatumCenika,Dajatev1_ai);
    CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
    TT1_OK := true;
  end;

  if Biv_OK AND TT1_OK AND ZahtevaDajatve2_prm AND (not TT2_OK) then begin
    dajatev2_id.text:=IntToStr(2);
    Dajatev2.text:=NazivStoritve(4,2);
    Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,
                                4,2,TekocaValutaTT,DatumCenika,Dajatev2_ai);
    CenaDajatve2.text:=FormatFloat('##,###,##0.00',Daj2Cena);
    TT2_OK := true;
  end; *)
end;

procedure TdlgPrijave_marjan.REZERVACIJA_IDKeyDown(Sender: TObject; var Key: Word;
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
                  MessageDlg('Rezervacija je STORNIRANA!',mtError,[mbOk],0);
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

procedure TdlgPrijave_marjan.REZERVACIJA_IDExit(Sender: TObject);
var dolociloId,stevdolocil,RezervacijaId:integer;
    Tekst,status:string;
begin
  inherited;
  if (ActiveControl=podatki1) OR (ActiveControl=Edit1) OR (ActiveControl=Edit2) then Exit;

  if dmPrijave.tblPrijave['REZERVACIJA_ID'] = Null then
    dmPrijave.tblPrijave['REZERVACIJA_ID'] := 0;
  RezervacijaId:=dmPrijave.tblPrijaveRezervacija_id.asinteger;
  if (not FTestiraj)or(RezervacijaId=0) then begin
    RezervacijaSobe:=0;
    sifrapogodbe:=IND_CENIK;
    Postavi_cbPogodbaID;
    PogodbaRezervacije:=False;
    Exit;
  end;

  if (RezervacijaId>0)and(dmPrijave.tblPrijavePostavka_id.asinteger=0) then begin
    stevdolocil:=SteviloDolocilRezervacije(RezervacijaId);
    if stevdolocil>0 then begin
      if stevdolocil>1 then begin
        if ListaDolocilRezervacije(TekociObrat,RezervacijaId,dolociloId,status) then begin
          if status='S' then begin
            MessageDlg('Rezervacija je STORNIRANA!',mtError,[mbOk],0);
            ActiveControl:=Rezervacija_id;
            Rezervacija_id.SelectAll;
          end else begin
            dmPrijave.tblPrijavePostavka_id.asinteger:=dolociloId;
            PrepisRezervacije(RezervacijaId,DolociloId);
            PodajPrenosRezerviraneStorGostu;
          end;
        end else begin
          activecontrol:=rezervacija_id;
          rezervacija_id.selectall;
        end;
      end else begin
        DolociloId:=NajvecjeDolociloRezervacije(RezervacijaId);
        dmPrijave.tblPrijavePostavka_id.asinteger:=DolociloId;
        PrepisRezervacije(RezervacijaId,DolociloId);
        PodajPrenosRezerviraneStorGostu;
      end;
    end else begin
      if Prevedi_prm then
        Tekst := 'Rezervacije ne postoji!'
      else
        Tekst := 'Vnešena številka rezervacije ne obstaja!';

      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=Rezervacija_id;
      Rezervacija_id.SelectAll;
    end;
  end else begin
    PrepisRezervacije(dmPrijave.tblPrijaveRezervacija_id.asinteger,dmPrijave.tblPrijavePostavka_id.asinteger);
    PodajPrenosRezerviraneStorGostu;
  end;
end;

procedure TdlgPrijave_marjan.REZERVACIJA_IDChange(Sender: TObject);
begin
  inherited;
  If (Dmprijave.tblPrijave.state in [dsEdit, dsInsert]) then
     Dmprijave.tblPrijavePostavka_id.AsInteger:=0;
end;

procedure TdlgPrijave_marjan.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
{ contol + enter ne dela !!}
end;

procedure TdlgPrijave_marjan.STORITEV_IDChange(Sender: TObject);
begin
  inherited;
  storitev.text:='';
  Storitev_ai:=0;
  cenastoritve_b.text:='0,00';
end;

procedure TdlgPrijave_marjan.DAJATEV1_IDChange(Sender: TObject);
begin
  inherited;
  dajatev1.text:='';
  cenadajatve1.text:='0,00';
end;

procedure TdlgPrijave_marjan.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Tekst : string;
begin
  if (ModalResult=mrCancel) AND (FDataModule.Tabela.State <> dsBrowse) then begin
    if Prevedi_prm then
      Tekst := 'POTVRDI PREKID UPISA GOSTA?'
    else
      Tekst := 'POTRDI PREKINITEV VPISA GOSTA?';

    CanClose := MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes;
    if CanClose then
      FDataModule.Tabela.Cancel;
  end

  else if FNovaPrijava AND Stop then
    CanClose := false

  else begin
    if (IzbranaSoba=-9999) OR ((izbranaSoba<0) AND (IzbranaRez=0)) then begin
      CanClose := True;
      if ModalResult=mrOk then
        CanClose := False
      else
        if FDataModule.Tabela.State <> dsBrowse then
          FDataModule.Tabela.Cancel;
    end else inherited;
  end;
end;

procedure TdlgPrijave_marjan.DAT_PRIChange(Sender: TObject);
begin
  inherited;
  {CAS_PRI.text:=timeToStr(dmPrijave.tblPrijaveDAT_PRI.Value);}
end;

procedure TdlgPrijave_marjan.DAT_PRIEnter(Sender: TObject);
begin
  inherited;
  CAS_PRI.text:=timeToStr(dmPrijave.tblPrijaveDAT_PRI.Value);
  dmPrijave.tblPrijaveDAT_PRI.Value := Int(dmPrijave.tblPrijaveDAT_PRI.Value);
end;

procedure TdlgPrijave_marjan.DAT_PRIExit(Sender: TObject);
var
  Tekst : string;
begin
  inherited;
  if not FTestiraj then Exit;
  DatumObracuna:=Trunc(DatumZadnjegaObracuna(Tekociobrat));

  if FNovaPrijava then begin
    if dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna then begin
      if Prevedi_prm then
        Tekst := 'POTVRDI KASNIJI DOLAZAK GOSTA!'
      else
        Tekst := 'POTRDI KASNEJŠI PRIHOD GOSTA!';

      if KasnejsiPrihod AND (MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin
        dmPrijave.tblPrijaveDAT_PRI.Value := dmPrijave.tblPrijaveDAT_PRI.Value + StrToTime('23:59:59'{CAS_PRI.text});
        TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
        DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Birani datum ne odgovara!'
        else
          Tekst := 'Vnešen datum ni ustrezen!';
        MessageDlg(Tekst,mtError,[mbOk],0);
        ActiveControl:=DAT_PRI;
        DAT_PRI.SelectAll;
      end;
    end
    else if dmPrijave.TblPrijaveDat_Pri.value>DatumObracuna then begin
      if Prevedi_prm then
        Tekst := 'Birani datum ne odgovara!'
      else
        Tekst := 'Vnešen datum ni ustrezen!';
      MessageDlg(Tekst,mtError,[mbOk],0);
      ActiveControl:=DAT_PRI;
      DAT_PRI.SelectAll;
    end
    else begin
      dmPrijave.tblPrijaveDAT_PRI.Value := dmPrijave.tblPrijaveDAT_PRI.Value + StrToTime(CAS_PRI.text);
      TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
      DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
    end;
  end
  else begin
    if dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna then begin
      if Prevedi_prm then
        Tekst := 'Potvrdi promenu od  '+FormatDateTime('dd.mm.yyyy',Int(dmPrijave.TblPrijaveDat_Pri.value))+'  UNAPRED!'
      else
        Tekst := 'Potrdi spremembo od  '+FormatDateTime('dd.mm.yyyy',Int(dmPrijave.TblPrijaveDat_Pri.value))+'  NAPREJ!';

      if KasnejsiPrihod AND (Int(dmPrijave.TblPrijaveDat_Pri.value)>=Int(PrviPrihod)) AND
        (MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin
        {dmPrijave.tblPrijaveDAT_PRI.Value := dmPrijave.tblPrijaveDAT_PRI.Value + StrToTime(CAS_PRI.text);}
        TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
        DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Birani datum ne odgovara!'
        else
          Tekst := 'Vnešen datum ni ustrezen!';
        MessageDlg(Tekst,mtError,[mbOk],0);
        ActiveControl:=DAT_PRI;
        DAT_PRI.SelectAll;
      end;
    end
    else begin
      TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
      DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
    end;
  end;
end;

procedure TdlgPrijave_marjan.KeyDown(var Key: Word; Shift: TShiftState);
begin
   if (ssCtrl in Shift) and (Key=VK_RETURN) then
     begin
       Key := 0;
     end
   else
     inherited;
end;

procedure TdlgPrijave_marjan.SpeedButton1Click(Sender: TObject);
var Skupina_id,Prostorid, RezId,DolId : LongInt;
    Datpri,Datodh : TDateTime;
    st_gosta, drz_id: integer;
    Naziv,Priimek,Ime, naslov, kraj, opomba, rojen, spo,Dokum, Lega : string;
    tip,status,nadstropje:integer;
begin
//  inherited;
  if IzbiraPredPripravePrekoGosta(FKart_ai,st_gosta,Naziv,Skupina_id,Prostorid,Datpri,Datodh,RezId,DolId) then begin
    if st_gosta = 0 then begin
      dmPrijave.tblPrijaveGOST_ID.asinteger:=st_gosta;
      podatki1.text:=Naziv;
      dmGosti.RazbijPiimekImeGosta(Naziv, Priimek,Ime);
      Edit1.text:=Priimek;
      Edit2.text:=Ime;

      if dmGosti.PrikaziGosta(Naziv,Priimek,Ime,st_gosta,drz_id,naslov,kraj,rojen,opomba,spo,Dokum) then begin
        dmPrijave.tblPrijaveGost_id.asinteger:=st_gosta;
        Podatki1.text:=Naziv;
        Edit1.Text:=Priimek;
        Edit2.Text:=Ime;
        if Recepcija_prm='HIT' then begin
          Podatki2.text:=Naslov + ' - ' +Kraj;
          Podatki3.text:=Dokum;
          Podatki4.text:=Rojen;
        end
        else begin
          Podatki2.text:=Naslov;
          Podatki3.text:=Kraj;
          Podatki4.text:=Rojen;
        end;
        Podatki5.text:=Opomba;
        DrzavaId:=drz_id;
        TekociSpol:=spo;
        if AliJeGostPrijavljen then begin
          gost:='---'; exit;
        end
        else begin
          gost:=Podatki1.text;
          activecontrol:=REZERVACIJA_ID;
        end;
      end
      else if (not HitraPrijava_prm) then begin
        pomocInsertaGosta;
        if gost='---' then exit;
        if AliJeGostPrijavljen then begin
          gost:='---'; exit;
        end
        else begin
          gost:=Podatki1.text;
          activecontrol:=REZERVACIJA_ID;
        end;
      end
      else begin
        DlgSpoli.Top := dlgPrijave.Top + Panel1.Height + podatki1.Top + podatki1.Height + 26;
        DlgSpoli.Left := dlgPrijave.Left + Panel4.Width;
        if DlgSpoli.showmodal=mrOK then begin
          gost:=Podatki1.text;
          Podatki4.text:=DateToStr(DatRojen);
          activecontrol:=REZERVACIJA_ID;
        end
        else begin
          gost := '---';
          if Priimek__Ime_prm then begin
            ActiveControl := Edit1;
            Edit1.SelectAll;
          end
          else begin
            ActiveControl:=Podatki1;
            Podatki1.SelectAll;
          end;
          Exit;
        end;
      end;
      {repeat until DlgSpoli.showmodal=mrOK;}

    end else begin
      dmPrijave.tblPrijaveGOST_ID.asinteger:=st_gosta;
      if PodatkiGosta(st_gosta,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,spo,Dokum) then begin
        Podatki1.text:=Naziv;
        Edit1.text:=Priimek;
        Edit2.text:=Ime;
        if Recepcija_prm='HIT' then begin
          Podatki2.text:=Naslov + ' - ' +Kraj;
          Podatki3.text:=Dokum;
          Podatki4.text:=Rojen;
        end
        else begin
          Podatki2.text:=Naslov;
          Podatki3.text:=Kraj;
          Podatki4.text:=Rojen;
        end;
        Podatki5.text:=Opomba;
        DrzavaId:=drz_id;
        TekociSpol:=spo;
        if AliJeGostPrijavljen then begin
          gost:='---';  Exit;
        end
        else begin
          gost:=Podatki1.text;
          activecontrol:=REZERVACIJA_ID;
        end;
      end else begin
        Podatki1.text:='';
        Podatki2.text:='';
        Podatki3.text:='';
        Podatki4.text:='';
        Podatki5.text:='';
        Edit1.text:='';
        Edit2.text:='';
      end;
    end;

    dmPrijave.tblPrijaveSKUPINA_ID.Asinteger:=Skupina_id;
    if SobaObstaja(TekociObrat,Prostorid,tip,status,nadstropje,Lega) then begin
      Tip_prostor_id.text:=inttostr(tip);
      Tipprostora.text:=NazivTipaSobe(tip);
    end;
    PROSTOR_ID.text:=inttostr(Prostorid);
    dmPrijave.tblPrijaveDAT_PRI.AsDateTime:=Datpri;
    dmPrijave.tblPrijaveDAT_ODH.AsDateTime:=Datodh;
    TekociPrihod := dmPrijave.tblPrijaveDAT_PRI.value;
    TekociOdhod  := dmPrijave.tblPrijaveDAT_ODH.value;
    dmPrijave.tblPrijaveRezervacija_id.asinteger := RezId;
    dmPrijave.tblPrijavePOSTAVKA_ID.asinteger := DolId;
  end
  else
    FKart_ai := 0;
end;

procedure TdlgPrijave_marjan.FormCreate(Sender: TObject);
begin
  inherited;

  if not JezikovnaSkupina_prm then begin
    Label29.Visible := false;
    JEZIKOVNA_SKUPINA.Visible := false;
    JEZIKOVNASKUPINA.Visible := false;
  end;

  if not TipPrograma_prm then begin
    Label31.Visible := false;
    TIP_PROGRAM_ID.Visible := false;
    tip_program.Visible := false;
  end;

  if DefaultZaseda_prm = '' then begin
    Label20.Visible := false;
    ALI_ZASEDA_LEZ.Visible := false;
  end;

  if not ZahtevaDajatve2_prm then begin
    Label27.Visible := false;
    DAJATEV2_ID.Visible := false;
    DAJATEV2.Visible := false;
    CenaDajatve2.Visible := false;
    ov3.Visible := false;
  end;

  if Recepcija_prm='ZDR_DOM' then
    cbObroki.Items.Add('BOD');

  if (Recepcija_prm='PALACE') OR (Recepcija_prm='OLIMJE') then begin
    Label34.Visible := true;
    Label34.Enabled := true;
    cbPogodbaID.Visible := true;
    cbPogodbaID.Enabled := true;
    VALUTA.Width := 165;
  end
  else begin
    Label34.Visible := false;
    Label34.Enabled := false;
    cbPogodbaID.Visible := false;
    cbPogodbaID.Enabled := false;
    VALUTA.Width := 363;
  end;

  if (Recepcija_prm='HIT') then
    Label24.Caption := 'Soba :'
  else if (Recepcija_prm='BLED_GHT') then
    Label24.Caption := 'Soba / prostor :'
  else
    Label24.Caption := 'Prostor :';

  if (Recepcija_prm='HIT') then
    Label5.Caption := 'Dokument :';

  if Priimek__Ime_prm then begin
    Edit1.Enabled := true;
    Edit1.Visible := true;
    Edit2.Enabled := true;
    Edit2.Visible := true;
    podatki1.Enabled := false;
    podatki1.Visible := false;
  end
  else begin
    Edit1.Enabled := false;
    Edit1.Visible := false;
    Edit2.Enabled := false;
    Edit2.Visible := false;
    podatki1.Enabled := true;
    podatki1.Visible := true;
  end;

  if Prevedi_prm then begin
    TIP_OBROK_P.Items.Strings[0] := 'Noèenje'+#9+'N';
    TIP_OBROK_P.Items.Strings[1] := 'Doruèak'+#9+'Z';
    TIP_OBROK_P.Items.Strings[2] := 'Ruèak'+#9+'K';
    TIP_OBROK_P.Items.Strings[3] := 'Veèera'+#9+'V';

    TIP_OBROK_O.Items.Strings[0] := 'Noèenje'+#9+'N';
    TIP_OBROK_O.Items.Strings[1] := 'Doruèak'+#9+'Z';
    TIP_OBROK_O.Items.Strings[2] := 'Ruèak'+#9+'K';
    TIP_OBROK_O.Items.Strings[3] := 'Veèera'+#9+'V';

    cmbFiksnaCena.Items.Strings[0] := 'Promjena cijene'+#9+'N';
    cmbFiksnaCena.Items.Strings[1] := 'Fiksna cijena'+#9+'D';

    cbObroki.Items.Strings[2] := 'HB - R';

  end;

  if PisiMetra_prm then
    SpeedButton1.Visible := true
  else
    SpeedButton1.Visible := false;
end;

procedure TdlgPrijave_marjan.POPUST_ODSExit(Sender: TObject);
var err:integer;
    procent:double;
begin
  inherited;
  Val(vvPiko(Popust_ODS.text),procent,err);
  if err=0 then begin
    Popust_ods.text:=FormatFloat('##,###,##0.00',procent);
    PopustOds:=procent;
  end else begin
    Popust_ods.text:='0.00';
    PopustOds:=0;
  end;
end;

procedure TdlgPrijave_marjan.pnlButtonsEnter(Sender: TObject);
begin
  inherited;
  if FNovaPrijava then begin
   { if (ActiveControl=btnOK_ohrani) OR (ActiveControl=btnOK_vpis) OR (ActiveControl=btnCancel) then
      Exit;  }

    if (izbranasoba=-9999)or(izbranasoba=-99999) then
      ActiveControl:=btnOK_ohrani
    else
      ActiveControl:=btnOK_vpis;
  end;
end;

procedure TdlgPrijave_marjan.cbPogodbaIDChange(Sender: TObject);
var
  S : string;
begin
  inherited;

{  cbPogodbaID.ItemIndex := cbPogodbaID.Items.IndexOf('SKUPINSKI'+#9+'999998');}
{  cbPogodbaID.ItemIndex := cbPogodbaID.Items.IndexOf(cbPogodbaID.GetComboDisplay(IntToStr(sifrapogodbe))+#9+IntToStr(sifrapogodbe));}

  {cbPogodbaID. Field. Items.}

  {S := Copy(cbPogodbaID.Items[cbPogodbaID.ItemIndex],1, Pos(#9,cbPogodbaID.Items[cbPogodbaID.ItemIndex])-1 );}
  if (Recepcija_prm='PALACE') OR (Recepcija_prm='OLIMJE') then
    {sifrapogodbe:= StrToInt(cbPogodbaID.GetComboValue(S));}
    SifraPogodbe := sqlCenikiCENIK_ID.AsInteger;
end;

procedure TdlgPrijave_marjan.cbPogodbaIDExit(Sender: TObject);
begin
  inherited;
  if cbPogodbaID.Modified then
    Storitev_id.text:='';
end;

procedure TdlgPrijave_marjan.Postavi_cbPogodbaID;

  function CenikJeIndividualni(sif : LongInt) : boolean;
  begin
    Result := false;
    if (sif<=MAX_POG_CENIK) then
      Result := false
    else begin
      dmsql.query('SELECT * FROM VRSTA_CENIKA WHERE CENIK_ID='+IntToStr(sif),'DBRECEPC');
      if (not dmsql.Prazno) AND
         (dmsql.sql.fieldbyname('CENIK_ID').AsInteger = sif) then
        Result := dmsql.sql.fieldbyname('VRSTA').AsInteger = 0;
    end;
  end;

begin
  if (Recepcija_prm='PALACE') OR (Recepcija_prm='OLIMJE') then begin
    if not CenikJeIndividualni(sifrapogodbe) then begin
    {if (sifrapogodbe<>999995) AND (sifrapogodbe<>999994) AND (sifrapogodbe<=SKU_CENIK) then begin}
      Label34.Visible := false;
      cbPogodbaID.Visible := false;
    end
    else begin
      Label34.Visible := true;
      cbPogodbaID.Visible := true;

      sqlCeniki.Locate('CENIK_ID',SifraPogodbe,[]);
      cbPogodbaID.LookupValue :=  sqlCenikiNAZIV.AsString;
      {cbPogodbaID.ItemIndex := cbPogodbaID.Items.IndexOf(cbPogodbaID.GetComboDisplay(IntToStr(sifrapogodbe))+#9+IntToStr(sifrapogodbe));}
    end;
  end;
end;

end.
