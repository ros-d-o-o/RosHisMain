unit DialogPrijavaDogodka;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls, wwdbedit, 
  Wwdotdot, Wwdbcomb, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

//{$DEFINE HIT_GOST}

type
  TdlgPrijavaDogodka = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    PRIJAVA_ID: TDBEdit;
    ScrollBox1: TScrollBox;
    StatusBar1: TStatusBar;
    pnlButtons: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    Panel2: TPanel;
    Panel4: TPanel;
    Label2: TLabel;
    GOST_ID: TDBEdit;
    Panel3: TPanel;
    Label3: TLabel;
    podatki1: TEdit;
    Label23: TLabel;
    TIP_PROSTOR_ID: TEdit;
    TIPPROSTORA: TEdit;
    Label24: TLabel;
    PROSTOR_ID: TEdit;
    Label22: TLabel;
    VALUTA_ID: TEdit;
    VALUTA: TEdit;
    Label25: TLabel;
    STORITEV_ID: TEdit;
    STORITEV: TEdit;
    CenaStoritve_B: TEdit;
    ov1: TLabel;
    Label30: TLabel;
    KOLICINA: TEdit;
    sqlRacun: TFDQuery;
    sqlRacunRACUN_ID: TFloatField;
    sqlRacunDATUM_RACUNA: TDateTimeField;
    sqlRacunZNESEK_RACUNA: TFloatField;
    sqlRacunDOLG_RACUNA: TFloatField;
    sqlRacunVR_PROC_POPUST_1: TFloatField;
    sqlRacunVR_PROC_POPUST_2: TFloatField;
    sqlRacunVR_PROC_POPUST_3: TFloatField;
    sqlRacunVR_PROC_POPUST_4: TFloatField;
    sqlRacunZNESEK_POPUST_1: TFloatField;
    sqlRacunZNESEK_POPUST_2: TFloatField;
    sqlRacunZNESEK_POPUST_3: TFloatField;
    sqlRacunZNESEK_POPUST_4: TFloatField;
    sqlRacunHOTEL_PROST: TFloatField;
    sqlRacunPrij: TFDQuery;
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
    sqlRacunPrijRACUN_ID: TFloatField;
    Label8: TLabel;
    REZERVACIJA_ID: TDBEdit;
    Label9: TLabel;
    POSTAVKA_ID: TDBEdit;
    Label10: TLabel;
    SKUPINA_ID: TDBEdit;
    skupina: TEdit;
    Label11: TLabel;
    TIP_GOST_ID: TDBEdit;
    tip_gosta: TEdit;
    Label31: TLabel;
    TIP_PROGRAM_ID: TDBEdit;
    tip_program: TEdit;
    prihodOd: TLabel;
    Label12: TLabel;
    DAT_PRI: TDBEdit;
    Label19: TLabel;
    Label13: TLabel;
    DAT_ODH: TDBEdit;
    Label32: TLabel;
    DBEdit1: TDBEdit;
    CAS_PRI: TEdit;
    CAS_ODH: TwwDBEdit;
    Label38: TLabel;
    edProdajnik: TDBEdit;
    edNazivProdajnik: TEdit;
    btnOpomba: TSpeedButton;
    Label39: TLabel;
    DBEdit3: TDBEdit;
    procedure FormShow(Sender: TObject);
    procedure SKUPINA_IDChange(Sender: TObject);
    procedure TIP_GOST_IDChange(Sender: TObject);
    procedure TIP_PROGRAM_IDChange(Sender: TObject);
    procedure TIP_PROSTOR_IDChange(Sender: TObject);
    procedure VALUTA_IDChange(Sender: TObject);
    procedure PROSTOR_IDExit(Sender: TObject);
    procedure PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure VALUTA_IDExit(Sender: TObject);
    procedure VALUTA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure STORITEV_IDExit(Sender: TObject);
    procedure STORITEV_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure STORITEV_IDChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure TIP_PROSTOR_IDExit(Sender: TObject);
    procedure TIP_PROSTOR_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DAT_ODHExit(Sender: TObject);
    procedure DAT_PRIEnter(Sender: TObject);
    procedure DAT_PRIExit(Sender: TObject);
    procedure SKUPINA_IDExit(Sender: TObject);
    procedure SKUPINA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure REZERVACIJA_IDChange(Sender: TObject);
    procedure podatki1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure podatki1Enter(Sender: TObject);
    procedure podatki1Exit(Sender: TObject);
    procedure REZERVACIJA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure TIP_GOST_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure TIP_GOST_IDExit(Sender: TObject);
    procedure TIP_PROGRAM_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure TIP_PROGRAM_IDExit(Sender: TObject);
    procedure edProdajnikChange(Sender: TObject);
    procedure edProdajnikExit(Sender: TObject);
    procedure edProdajnikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnOpombaClick(Sender: TObject);
    procedure DBEdit3Exit(Sender: TObject);
    procedure DBEdit3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    FKart_ai : LongInt;
    FNovaPrijava : Boolean;
    FTestiraj : Boolean;
    FNacObrac : integer;
    FDolzinaPaketa : integer;
    Pogodba_id, Sifrapogodbe : Integer;
    PogodbaRezervacije : Boolean;
    Gost : String;
    OsnovaBivanja:Double;
    JezikId : LongInt;
    PopustId : LongInt;
    PopustOds:Double;
    Storitev_ai:LongInt;
    TekocaValutaTT : Integer;
    PrvoBivanje,PrvoBivanje_ai,PrvaValuta,PrvaSoba,PrviTipPr,PrviStor_ai:Integer;
    PrviPrihod,PrviOdhod:TDateTime;
    RezervacijaTipa,RezervacijaSobe : Integer;{stevilka sobe, ki ji zmanjsamo inverte rezervacije}
    Oskupina,Otipgosta,Otipprogram,Orezervacija,Opostavka:integer;
    Odatodh:TDateTime;
    OobrokP,OobrokO,Oalizaseda,OOpomba:string;
    AgPopust : Double;
    Dni,OstaneDni : integer;
    PrenesiDS_rez : boolean;
    procedure PripraviPodatke;
    procedure DolocisteviloPaketov;
    procedure DolocisteviloPaketovPodaljsanja;
    procedure PotrditevPrijave;
    procedure PotrditevPremestitve;
    function PodatkiOK : boolean;
    procedure Zacetek;
    function AliJeGostPrijavljen:boolean;
    procedure KontrolaMirovanja;
  public
    { Public declarations }
    KasnejsiPrihod : boolean;
    property NovaPrijava: Boolean Read FNovaPrijava Write FNovaPrijava;
  end;

const skupinskinacinobracuna=0;

var
  dlgPrijavaDogodka: TdlgPrijavaDogodka;

implementation

uses
  DataPrijava, {$IFDEF HIT_GOST}
  HITosebe_API, {$ENDIF}
  DialogSpoli, UnitPrevod, RecpGlob, {DataOpombe, DialogOpombe,} DataPogodbe,
  FormPogodbeniCenik, DataSQL, UnitListeRec, DataPremestitve, DataGosti,
  DataCheckPTT, FormPrenosNPL, FormPrenosREZ, Globals,Global_Params,AppGlob,UnitKonvertSQL,
  DataStor_Cenik,DataProstori,BazeRos,DataAIOsnovaSeqRCP,DataKronologija,FormDodajPartner,DataKartPrij,
  StrFunc, FormStylesRcp;

{$R *.DFM}

procedure TdlgPrijavaDogodka.PripraviPodatke;
var st_gosta,drzava,cenikai,daj1ai,daj2ai:integer;
    Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol,Dokum,Obroki:string;
    jezId,valutaId,valutaIdTT,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopId,pogodbaId:integer;
    cena,cenad1,cenad2,popods,cenadajatev:double;
begin
  FTestiraj    := False;

  DatumCenika  := DatumAktualnegaCenika(Globals.TekociObrat);
  DatumObracuna:=Trunc(DatumZadnjegaObracuna(Globals.TekociObrat));
  TekocaPrijava:= dmPrijave.tblPrijavePRIJAVA_ID.asinteger;
  PrviPrihod    := dmPrijave.tblPrijaveDAT_PRI.value;
  PrviOdhod    := dmPrijave.tblPrijaveDAT_ODH.value;
  {if scrollbox1.enabled then begin
    Activecontrol:= skupina_id;
    dmPrijave.tblPrijaveDAT_PRI.value:=DatumObracuna;
  end;}


  dmPrijave.tblPrijave.Edit;
  dmPrijave.tblPrijaveDAT_PRI.value:=DatumObracuna;

  TekociPrihod := dmPrijave.tblPrijaveDAT_PRI.value;
  TekociOdhod  := dmPrijave.tblPrijaveDAT_ODH.value;

  if PodatkiGosta(StrToFloat(GOST_ID.text),Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drzava,spol,Dokum) then begin
    Podatki1.text:=Naziv;
    DrzavaId:=drzava;
    TekociSpol:=spol;
  end else begin
    Podatki1.text:='';
  end;

  if PodatkiBivanjaPrijave(TekocaPrijava,jezId,valutaId,valutaIdTT,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopId,pogodbaId,cenikai,daj1ai,daj2ai,cena,cenad1,cenad2,popods,AgPopust,Obroki) then begin
    PrvoBivanje:=storitevId;
    PrvoBivanje_ai:=cenikai;
    PrvaValuta:=ValutaId;
    PrvaSoba:=ProstorId;
    PrviTipPr:=TipProstorId;
    PrviStor_ai := cenikai;
    JezikId:=jezId ;
    valuta_id.text:=inttostr(valutaId);
    TekocaValuta:=ValutaId;
    TekocaValutaTT:=ValutaIdTT;

    tip_prostor_id.text:=inttostr(tipprostorId);
    Prostor_id.text:=inttostr(prostorId);
    storitev_id.text:=inttostr(storitevId);
    {if popustId=0 then popust_id.text:=''
                  else popust_id.text:=inttostr(popustId);}
    if dmPrijave.TblPrijaveREZERVACIJA_ID.asinteger=0 then PogodbaRezervacije:=False
                                                      else PogodbaRezervacije:=True;
    sifrapogodbe:=pogodbaId;
    Storitev_ai:=cenikai;
    PopustID:=PopId;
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


    {OsnCena := CenaStoritveNaDan(sifrapogodbe,Globals.TekociObrat,3,Vrednost,TekocaValuta,DatumCenika,Storitev_ai);
    if AgPopust<>0 then
      OsnCena := OsnCena * (100-AgPopust) / 100;
    CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnCena);}

  end else begin
    JezikId:=1;
    valuta_id.text:='';
    tip_prostor_id.text:='';Prostor_id.text:='';
    storitev_id.text:='';
    {popust_id.text:='';}
    sifrapogodbe:=IND_CENIK;PogodbaRezervacije:=False;
    Storitev_ai:=0;OsnovaBivanja:=0;
    PopustID:=0;
    PopustOds:=0;
    AgPopust := 0;
  end;
end;

procedure TdlgPrijavaDogodka.KontrolaMirovanja;
var
  Tekst : string;
begin
  Tekst := '';

  dmsql.query('select RACUNI.RACUN_ID, GOST.NAZIV as ImeGosta, STR_MESTO.NAZIV as Obrat, RACUNI.DATUM_RACUNA '+
                'from RACUNI, GOST, STR_MESTO '+
               'where RACUNI.STATUS = 4 '+
                ' and RACUNI.GOST_ID = GOST.GOST_ID '+
                ' and RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                ' and RACUNI.GOST_ID = '+FloatToStr(dmPrijave.tblPrijaveGost_id.Value),'DBRECEPC');

  if (not dmsql.Prazno) then begin
    Tekst :=   PrevedenTekst('Gost  ')+Trim(dmsql.sql.fieldbyname('ImeGosta').AsString)+
               PrevedenTekst('  ima raèun v mirovanju (št.: ')+IntToStr(dmsql.sql.fieldbyname('RACUN_ID').AsInteger)+
               PrevedenTekst(',  datum: ')+DateToStr(dmsql.sql.fieldbyname('DATUM_RACUNA').AsDateTime)+
               ', '+Trim(dmsql.sql.fieldbyname('Obrat').AsString)+') !';
  end;

  if PlaciloDolg_prm <> 0 then begin

    dmsql.query(KonvertSQL.Prevedi_SQL(
                'select RACUNI.RACUN_ID, GOST.NAZIV as ImeGosta, STR_MESTO.NAZIV as Obrat, RACUNI.DATUM_RACUNA '+
                  'from RACUNI, RACUNI_PLACILA, GOST, STR_MESTO '+
                 'where RACUNI.STATUS in (1,2) '+
                  ' and nvl(RACUNI.DAVCNASTEVILKA,0) <> 99 '+
                  ' and RACUNI.GOST_ID = GOST.GOST_ID '+
                  ' and RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                  ' and RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID '+
                  ' and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP '+
                  ' and RACUNI_PLACILA.TIP_PLACILO_ID = '+IntToStr(PlaciloDolg_prm)+
                  ' and RACUNI.GOST_ID = '+FloatToStr(dmPrijave.tblPrijaveGost_id.Value)),'DBRECEPC');

    if (not dmsql.Prazno) then begin
      if Tekst <> '' then
        Tekst := Tekst + #13#13;

      Tekst := Tekst +
                 PrevedenTekst('Gost  ')+Trim(dmsql.sql.fieldbyname('ImeGosta').AsString)+
                 PrevedenTekst('  ima raèun v dolgu (št.: ')+IntToStr(dmsql.sql.fieldbyname('RACUN_ID').AsInteger)+
                 PrevedenTekst(',  datum: ')+DateToStr(dmsql.sql.fieldbyname('DATUM_RACUNA').AsDateTime)+
                 ', '+Trim(dmsql.sql.fieldbyname('Obrat').AsString)+') !';
    end;
  end;

  if Tekst <> '' then
    MessageDlg(Tekst ,mtWarning,[mbOk],0);
end;

function TdlgPrijavaDogodka.AliJeGostPrijavljen:boolean;
var
  Tekst : string;
  Obr_id, Soba : integer;
  Obrat : string;
begin
  dmsql.query('SELECT PRIJAVLJEN, PRIJAVA_ID FROM PRIJAVA WHERE GOST_ID='+
              FloatToStr(dmPrijave.tblPrijaveGost_id.Value)+' AND PRIJAVLJEN=''D''','DBRECEPC');
  if (not dmsql.Prazno) AND
     (dmsql.sql.fieldbyname('PRIJAVLJEN').AsString = 'D') then begin
    if Prevedi_prm then
      Tekst := 'Birani gost je veè prijavljen!'
    else
      Tekst := 'Izbrani gost je že prijavljen!';

    if SobaPrijaveOK(dmsql.sql.fieldbyname('PRIJAVA_ID').AsInteger, Obr_id, Soba, Obrat) then
      Tekst := Tekst + #13#10#13#10+ 'Obrat : ' + Obrat +
                             #13#10+ 'Soba :  ' + IntToStr(Soba);

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    result:=true;

    ActiveControl:=Podatki1;
    Podatki1.SelectAll;
  end
  else begin
    KontrolaMirovanja;

    result := false;
  end;
end;

Procedure TdlgPrijavaDogodka.DolocisteviloPaketov;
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

Procedure TdlgPrijavaDogodka.DolocisteviloPaketovPodaljsanja;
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

procedure TdlgPrijavaDogodka.edProdajnikChange(Sender: TObject);
var stevilo,err:integer;
begin
  Val(edProdajnik.text,stevilo,err);
  if err=0 then edNazivProdajnik.text:=NazivOsebjaFunkcija(ID_Prodajnik_prm, stevilo)
           else edNazivProdajnik.text:='';
end;

procedure TdlgPrijavaDogodka.edProdajnikExit(Sender: TObject);
var
  Tekst : string;
  VrstaCenika,NObr : integer;
begin
  if (not FTestiraj) or(activecontrol=btnCancel) then Exit;

  if ObvezenProdajnik_prm OR (DmPrijave.TblPrijaveNOSILEC_ID.AsInteger>0) then begin
    edNazivProdajnik.text:=NazivOsebjaFunkcija(ID_Prodajnik_prm, DmPrijave.TblPrijaveNOSILEC_ID.AsInteger);
    if(edNazivProdajnik.text='')then begin
      if Prevedi_prm then
        Tekst := 'Šifra prodajnika ne postoji!'
      else
        Tekst := 'Vnešena številka prodajnika ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=edProdajnik;
      edProdajnik.SelectAll;
    end;
  end;
end;

procedure TdlgPrijavaDogodka.edProdajnikKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaOsebja(ID_Prodajnik_prm, sifra,naziv) then begin
                DmPrijave.TblPrijaveNOSILEC_ID.AsInteger:=sifra;
                edNazivProdajnik.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijavaDogodka.Zacetek;
var drzava: integer;
    Naziv,Priimek,Ime, naslov, kraj, opomba, rojen, spol,Dokum : string;
    Tip,status,nadstropje:integer;
    Lega : string;
begin
  dmprijave.tblprijave.Insert;
  FTestiraj := False;
  gost:='---';
  podatki1.Text:='';

  dmPremestitve.Dieta:=0;
  dmPremestitve.Flambe:=0;

  FKart_ai := 0;
  DatumCenika  := DatumAktualnegaCenika(Globals.TekociObrat);

    TekociSpol := '';
    SifraPogodbe:=IND_CENIK;
    PogodbaRezervacije:=False;
    kolicina.text:='1';
    TekocaValuta := VodilnaValuta_prm;
    Valuta_id.text:=inttostr(TekocaValuta);

    if DefTGEvent_prm<>0 then begin
      dmprijave.tblPrijaveTIP_GOST_ID.AsInteger := DefTGEvent_prm;
    end;

    if DefTPEvent_prm<>0 then begin
      dmprijave.tblPrijaveTIP_PROGRAM_ID.AsInteger := DefTPEvent_prm;
    end;

    if DefPKEvent_prm<>0 then begin
      dmprijave.tblPrijaveTIP_PK_ID.AsInteger := DefPKEvent_prm;
    end;

    if DefStorEvent_prm<>0 then begin
      storitev_id.text:=inttostr(DefStorEvent_prm);
      storitev.text:=NazivStoritve(3,DefStorEvent_prm);

      OsnovaBivanja := CenaStoritveNaDan(sifrapogodbe,Globals.TekociObrat,3,DefStorEvent_prm,TekocaValuta,DatumCenika,Storitev_ai);

      CenaStoritve_B.text:=FormatFloat('##,###,##0.00',OsnovaBivanja);
    end
    else begin
      storitev.text:='';
      Storitev_ai:=0;
      storitev_id.text:='';
    end;


    CenaStoritve_B.Visible := true;
    ov1.Visible := true;


    tip_prostor_id.text:='';
    if izbranasoba>0 then PROSTOR_ID.text:=inttostr(izbranasoba)
                     else PROSTOR_ID.text:='';

  if IzbranaRez<>0 then begin
    dmPrijave.tblPrijaveRezervacija_id.asinteger:=IzbranaRez;
    dmPrijave.tblPrijavePostavka_id.asinteger:=IzbranaRez_dol;
    FKart_ai := IzbranKart_ai;
    {PrepisRezervacije(IzbranaRez,IzbranaRez_dol);}
    podatki1.Text:=IzbraniNazivGosta;
    dmGosti.RazbijPiimekImeGosta(IzbraniNazivGosta, Priimek,Ime);
  end
  else begin
    IzbraniNazivGosta := '';
  end;

end;

procedure TdlgPrijavaDogodka.FormShow(Sender: TObject);
begin
  if FNovaPrijava then begin
    Panel3.enabled:=True;
    Rezervacija_id.enabled:=True;
    Dat_pri.enabled:=False;
    prihodOd.Caption:='Prihod :';

    zacetek;
    ActiveControl := podatki1;
  end else begin
    Panel3.enabled:=False;
 //   Rezervacija_id.enabled:=false;
    Dat_pri.enabled:=True;
    prihodOd.Caption:='Selitev :';

    PripraviPodatke;

    ActiveControl := SKUPINA_ID;
  end;

  {if HIT_GOST_prm then begin
    PODATKI1.ReadOnly := true;
  end;}
//  dlgPrijavaDogodka.WindowState:=wsMaximized;
  dlgPrijavaDogodka.BorderIcons:=dlgPrijavaDogodka.BorderIcons- [biMinimize];
end;

procedure TdlgPrijavaDogodka.SKUPINA_IDChange(Sender: TObject);
begin
  skupina.text:=NazivPartnerja(dmprijave.tblprijaveskupina_id.asinteger);
end;

procedure TdlgPrijavaDogodka.TIP_GOST_IDChange(Sender: TObject);
var stevilo,err,vrstacenik:integer;
begin
  Val(tip_gost_id.text,stevilo,err);
  if err=0 then tip_gosta.text:=NazivTipaGostaAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DrzavaId, stevilo,FNacObrac,vrstacenik)
           else tip_gosta.text:='';
end;

procedure TdlgPrijavaDogodka.TIP_PROGRAM_IDChange(Sender: TObject);
var stevilo,err,VrstaCenika:integer;
begin
  Val(tip_program_id.text,stevilo,err);
  if err=0 then tip_program.text:=NazivTipaProgramaAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DmPrijave.TblPrijaveTip_gost_id.AsInteger, stevilo,VrstaCenika)
           else tip_program.text:='';
end;

procedure TdlgPrijavaDogodka.TIP_PROSTOR_IDChange(Sender: TObject);
var stevilo,err:integer;
begin
  Prostor_id.text:='';
  Val(Tip_prostor_id.text,stevilo,err);
  if err=0 then Tipprostora.text:=NazivTipaProstora(Globals.TekociObrat,1,stevilo)
           else TipProstora.text:='';
end;

procedure TdlgPrijavaDogodka.VALUTA_IDChange(Sender: TObject);
var stevilo,err:integer;
    oznaka:string;
begin
  Storitev_id.text:='';
  Val(Valuta_id.text,stevilo,err);
  if err=0 then begin
    Valuta.text:=NazivValute(stevilo,oznaka);
    if not(Valuta.text='')then begin
      ov1.caption:=oznaka;
      TekocaValuta:=stevilo;
    end;
  end else Valuta.text:='';
end;

function sifraSpola:integer;
begin
  if dmPrijave.tblPrijaveali_zaseda_lez.asstring='N' then result:=$FF else
    if TekociSpol='M' then result:=0 else result:=1;
end;

function Priselitev(tip,soba:integer):boolean;
var
  Napaka, Prosto_L,KolikoR,KolikoP : LongInt;
  M_Z : integer;
begin
  M_Z:=SifraSpola;

  if StatusSobe(Globals.TekociObrat,1,soba)=1 then
    Result := MessageDlg(PrevedenTekst('Prostor ni prazna! Priselitev?'),mtConfirmation,[mbYes,mbNo],0)=mrYes
  else if StatusSobe(Globals.TekociObrat,1,soba)=2 then
    Result := MessageDlg(PrevedenTekst('Prostor ni oèišèen! Prijava dogodka?'),mtConfirmation,[mbYes,mbNo],0)=mrYes
  else
    Result:=True;
end;

procedure TdlgPrijavaDogodka.PROSTOR_IDExit(Sender: TObject);
var Soba,err:integer;
    tip,status,nadstropje:integer;
    Lega : string;
begin
  {if not FTestiraj then Exit;}
  if ActiveControl=TIP_PROSTOR_ID then Exit;
  Val(Prostor_id.text,Soba,err);
  if err=0 then begin
    if SobaObstaja(Globals.TekociObrat,1,Soba,tip,status,nadstropje,Lega) then begin
      if Tip_prostor_id.text='' then begin
        Tip_prostor_id.text:=inttostr(tip);
        Tipprostora.text:=NazivTipaProstora(Globals.TekociObrat,1,tip);
        Prostor_id.text:=inttostr(soba);
        if not Priselitev(tip,soba) then begin
          ActiveControl:=Prostor_id;
          Prostor_id.SelectAll;
        end;
      end else begin
        if not(Tip_prostor_id.text=inttostr(tip)) then begin
          if MessageDlg(PrevedenTekst('Tip prostora ni ustrezen! Ali doloèim ustrezen tip?'),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
            Tip_prostor_id.text:=inttostr(tip);
            Tipprostora.text:=NazivTipaProstora(Globals.TekociObrat,1,tip);
            Prostor_id.text:=inttostr(soba);
            if not Priselitev(tip,soba) then begin
              ActiveControl:=Prostor_id;
              Prostor_id.SelectAll;
            end;
          end else begin
            ActiveControl:=Prostor_id;
            Prostor_id.SelectAll;
          end;
        end else if not Priselitev(tip,soba) then begin
                          ActiveControl:=Prostor_id;
                          Prostor_id.SelectAll;
                        end;
      end;
     end else begin
      MessageDlg(PrevedenTekst('Vnešena številka prostora ne obstaja!'),mtError,[mbOk],0);
      ActiveControl:=Prostor_id;
      Prostor_id.SelectAll;
    end;
  end else begin
      MessageDlg(PrevedenTekst('Vnešeni znaki niso številke!'),mtError,[mbOk],0);
      ActiveControl:=Prostor_id;
      Prostor_id.SelectAll;
  end;
end;

procedure TdlgPrijavaDogodka.PROSTOR_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Soba,Tip,status,err:integer;
    st_gosta : double;
    prijavaId:integer;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if tip_prostor_id.text='' then begin
                if ListaVsehSob(Globals.TekociObrat,1,Soba,Tip,status) then Prostor_id.text:=inttostr(Soba);
              end else begin
                val(tip_prostor_id.text,tip,err);
                if ListaSobTipa(Globals.TekociObrat,1,tip,Soba,status) then Prostor_id.text:=inttostr(Soba);
               end;
            end;
    VK_F3 : begin
              Key:=0;
              if ListaVsehSob(Globals.TekociObrat,1,Soba,Tip,status) then Prostor_id.text:=inttostr(Soba);
            end;
    VK_F4 : begin
              if dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger>0 then
                if ListaRezerviranihSob(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger,dmPrijave.tblPrijavePOSTAVKA_ID.asinteger,soba,tip) then Prostor_id.text:=inttostr(Soba);
            end;
    VK_F5 : begin
              val(prostor_id.text,soba,err);
              if err=0 then ListaGostovVSobi(Globals.TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaID);
            end;
  end;
end;

procedure TdlgPrijavaDogodka.VALUTA_IDExit(Sender: TObject);
var stevilo,err:integer;
    oznaka:string;
begin
  if not FTestiraj then Exit;
  Val(Valuta_id.text,stevilo,err);
  if err=0 then begin
    Valuta.text:=NazivValute(stevilo,oznaka);
    if(Valuta.text='')then begin
      MessageDlg(PrevedenTekst('Vnešena številka valute ne obstaja!'),mtError,[mbOk],0);
      ActiveControl:=Valuta_id;
      Valuta_id.SelectAll;
    end else begin
      TekocaValuta:=stevilo;
      ov1.caption:=oznaka;
    end;
  end else begin
      MessageDlg(PrevedenTekst('Vnešeni znaki niso številke!'),mtError,[mbOk],0);
      ActiveControl:=Valuta_id;
      Valuta_id.SelectAll;
  end;
end;

procedure TdlgPrijavaDogodka.VALUTA_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var sifra:integer;
    naziv,oznaka:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaValut(sifra,naziv,oznaka) then begin
                Valuta_id.text:=inttostr(sifra);
                Valuta.text:=naziv;
                ov1.caption:=oznaka;
                TekocaValuta:=sifra;
              end;
            end;
  end;
end;

procedure TdlgPrijavaDogodka.STORITEV_IDExit(Sender: TObject);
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

        if MessageDlg(PrevedenTekst(Tekst),mtError,[mbYes,mbNo],0)=mrYes then begin
          Vrednost := PrvoBivanje;
          Storitev_id.text := IntToStr(PrvoBivanje);
          Storitev.text:=NazivStoritve(3,PrvoBivanje);
          Storitev_ai := PrvoBivanje_ai;
        end;
      end;
    end;
  end;

begin
  if not FTestiraj then Exit;
  if (ActiveControl=VALUTA_ID) then Exit;
  Val(Storitev_id.text,Vrednost,err);
  if err=0 then begin
    Storitev.text:=NazivStoritve(3,Vrednost);
    if(Storitev.text='')then begin
      if Prevedi_prm then
        Tekst := 'Usluga ne postoji!'
      else
        Tekst := 'Vnešena številka bivanja ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Storitev_Id;
      Storitev_Id.SelectAll;
    end else begin
      KontrolaPlacaneStoritve;

      if Storitev_ai <> 0 then
        OsnCena := CenaStoritve(Storitev_ai,TekocaValuta)
      else
        OsnCena := CenaStoritveNaDan(sifrapogodbe,Globals.TekociObrat,3,Vrednost,TekocaValuta,DatumCenika,Storitev_ai);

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

        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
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

          if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrNo
            then begin
              ActiveControl:=Storitev_Id; Storitev_Id.SelectAll;
            end
          else
        end
        else

      end;
    end;
  end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Storitev_Id;
    Storitev_Id.SelectAll;
  end;
end;

procedure TdlgPrijavaDogodka.STORITEV_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var vrstastor,stor,ceni_ai,Valuta:Longint;
    cena:Double;
begin
  vrstastor := 0; stor := 0;
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(3,         { 3 - BIVANJE }
                          SifraPogodbe,
                          Globals.TekociObrat,
                          TekocaValuta,0,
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
              end;
            end;
  end;
end;


procedure TdlgPrijavaDogodka.STORITEV_IDChange(Sender: TObject);
begin
  storitev.text:='';
  cenastoritve_b.text:='0,00';
end;

procedure TdlgPrijavaDogodka.FormActivate(Sender: TObject);
begin
  FTestiraj := True;
end;

procedure TdlgPrijavaDogodka.FormCreate(Sender: TObject);
begin
  if not TipPrograma_prm then begin
    Label31.Visible := false;
    TIP_PROGRAM_ID.Visible := false;
    tip_program.Visible := false;
  end;

  Label38.Visible := false;
  edProdajnik.Visible := false;
  edNazivProdajnik.Visible := false;

  if ObvezenProdajnik_prm then begin
    Label38.Visible := true;
    edProdajnik.Visible := true;
    edNazivProdajnik.Visible := true;
  end;

  ov1.Caption := SIT_str;

  btnOpomba.Visible := g_ModulOpombe;
end;

Function CenaSPopustom(ZacCena:Double):Double;
begin
  {if dlgPrijavaDogodka.PopustOds>0 then begin
    Result:=ZacCena-(ZacCena*dlgPrijave.PopustOds/100);
  end else} Result:=ZacCena;
end;

Function CenaBivAllPopusti(ZacCena:Double):Double;
var CenaDajatev:Double;
begin
  Result:=ZacCena;
end;

Function CenaBivSPopustom(ZacCena:Double):Double;
var CenaDajatev:Double;
begin
  {if dlgPrijavaDogodka.PopustOds>0 then begin
    cenadajatev:=OsnovnaCenaDajatevIzBivanja(dlgPrijave.Storitev_ai,TekocaValuta);
    Result:=ZacCena-((ZacCena-CenaDajatev)*dlgPrijave.PopustOds/100);
  end else} Result:=ZacCena;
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
                             Kolicina, ValutaId : LongInt; CenaStor : Double;
                             Racun,Izvor : LongInt) : boolean;
var
  Pozicija : LongInt;
  Sedaj : TDateTime;
  CenaStorSIT_str,CenaStorVLT_str : string;
begin
  Result := false;

  try
    Sedaj := Now;
    if ValutaId=VodilnaValuta_prm then begin
      str(CenaStor:16:5,CenaStorSIT_str);
      str(0,CenaStorVLT_str);
    end
    else begin
      str(0,CenaStorSIT_str);
      str(CenaStor:16:5,CenaStorVLT_str);
    end;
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
                          IntToStr(ValutaId)+','+
                          CenaStorSIT_str+','+
                          CenaStorVLT_str+','+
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
    Telefon := dmCheckPTT.TelefonVSobi(Soba,Globals.TekociObrat);

    if Telefon <> 0 then begin

      with dmPremestitve do begin
        dsPrenosNPL.DataSet := sqlPTT_Sobe;

        sqlPTT_Sobe.Close;
        sqlPTT_Sobe.paramByName('Stor').AsInteger := SifraPTT_prm;
        sqlPTT_Sobe.paramByName('Tele').AsInteger := Telefon;
        sqlPTT_Sobe.paramByName('Datum').AsDateTime := Date;
        sqlPTT_Sobe.ParamByName('VValuta').AsInteger := VodilnaValuta_prm;
        sqlPTT_Sobe.ParamByName('Firma').AsInteger := RecpGlob.FirmaObrat;
        sqlPTT_Sobe.Open;

        if not sqlPTT_Sobe.EOF then begin

          frmPrenos.grdPrenos.Columns[1].width := 88;
          frmPrenos.grdPrenos.Columns[2].Width := 0;
          frmPrenos.grdPrenos.Columns[7].Width := 0;
          if frmPrenos.PotrdiPrenos(2) then begin
            CenaStoritveNaDan(IND_CENIK,Globals.TekociObrat,Dodatne,SifraPTT_prm,VodilnaValuta_prm,DatumCenika, Cenik_ai);
            ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

            with frmPrenos.grdPrenos, frmPrenos.grdPrenos.datasource.dataset do begin
              if SelectedRows.Count > 0 then begin
                for I:= 0 to SelectedRows.Count-1 do begin
                  GotoBookmark(TBookmark(SelectedRows.items[i]));

                  VpisStoritveGostuOK(dmprijave.tblPrijavePRIJAVA_ID.AsInteger,Globals.TekociObrat,ObracStor,
                                      Dodatne,SifraPTT_prm,Cenik_ai,
                                      sqlPTT_Sobe.FieldByName('KOLICINA').AsInteger,
                                      sqlPTT_Sobe.FieldByName('VALUTA_ID').AsInteger,
                                      sqlPTT_Sobe.FieldByName('CENA').AsFloat,
                                      IND_CENIK,0);

                  dmCheckPTT.OznaciStatusImpulza(sqlPTT_Sobe.FieldByName('CENIK_AI').AsInteger,
                                                 dmprijave.tblPrijavePRIJAVA_ID.AsInteger);
                end;
              end
              else begin
                sqlPTT_Sobe.First;
                while not sqlPTT_Sobe.EOF do begin
                  VpisStoritveGostuOK(dmprijave.tblPrijavePRIJAVA_ID.AsInteger,Globals.TekociObrat,ObracStor,
                                      Dodatne,SifraPTT_prm,Cenik_ai,
                                      sqlPTT_Sobe.FieldByName('KOLICINA').AsInteger,
                                      sqlPTT_Sobe.FieldByName('VALUTA_ID').AsInteger,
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
    sqlPrenosNPL.paramByName('Gost').AsFloat := dmprijave.tblPrijaveGOST_ID.Value;
    sqlPrenosNPL.paramByName('Obrat').AsInteger := Globals.TekociObrat;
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
    dlgPrijavaDogodka.PrenesiDS_rez := true;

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
        dlgPrijavaDogodka.PrenesiDS_rez := true
      else
        dlgPrijavaDogodka.PrenesiDS_rez := false;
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
  I, SM : Integer;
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

      PostaviStrMestoStoritve(Globals.TekociObrat,sqlPrenosREZVRSTA_STORITVE.AsInteger,sqlPrenosREZSTORITEV_ID.AsInteger, SM);
      if SM=0 then
        SM := Globals.TekociObrat;

      if sqlPrenosREZOBLIKA_STORITVE.AsInteger=1 then begin
        TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
        DmPremestitve.ZapisiVPremestitve(0,0,0,0,0,sqlPrenosREZPOGODBA_ID.AsInteger,
                                         sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                         sqlPrenosREZSTORITEV_ID.AsInteger,
                                         sqlPrenosREZCENIK_AI.AsInteger,
                                         sqlPrenosREZCENA.AsFloat,
                                         0,0,
                                         'A',TekociPrihod,TekociOdhod,Obracun,
                                         1,0,0,0,0,sqlPrenosREZVALUTA_ID.AsInteger,'','D', 0, SM,0,0,0, 0,0,0);
      end
      else begin
        if sqlPrenosREZKOLIKO.AsInteger <> 0 then begin
          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
          DmPremestitve.ZapisiVPremestitve(-1,0,0,0,0,sqlPrenosREZPOGODBA_ID.AsInteger,
                                           sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                           sqlPrenosREZSTORITEV_ID.AsInteger,
                                           sqlPrenosREZCENIK_AI.AsInteger,
                                           sqlPrenosREZCENA.AsFloat,
                                           sqlPrenosREZKOLIKO.AsInteger,0,
                                           'N',Now,Now,Obracun,
                                           0,0,0,0,0,sqlPrenosREZVALUTA_ID.AsInteger,'','D', 0, SM,0,0,0, 0,0,0);
        end;
      end;
    end;
  end;

begin
  with dmPremestitve do begin
    OK := false;

    if sqlPrenosREZ.Active then
      OK := dlgPrijavaDogodka.PrenesiDS_rez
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

function TdlgPrijavaDogodka.PodatkiOK : boolean;
var
  TipPr,Prostorid:LongInt;
  tip,status,nadstropje:integer;
  OK : boolean;
  Lega : string;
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
  else if ObvezenProdajnik_prm AND (dmPrijave.tblprijaveNOSILEC_ID.asinteger=0) then begin
    Result := false;
    ActiveControl:=edProdajnik;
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


  if Result then begin
    TipPr:=strtoint(tip_prostor_id.text);
    ProstorId:=strtoint(prostor_id.text);

    Result := SobaObstaja(Globals.TekociObrat,1,ProstorId,tip,status,nadstropje,Lega);
    if Result then
      Result := TipPr=tip;

    if not Result then
      ActiveControl := PROSTOR_ID;
  end;
end;

procedure TdlgPrijavaDogodka.PotrditevPrijave;
var Sql1:TFDQuery;
    Pop_Id,TipPr,Prostorid:LongInt;
    Procent:Double;
    CenaDajatve,CenaDodStor:Double;
    M_Z,stevecKolicine:integer;
    DomTuj,Opis,PriimekInIme,Priimek,Ime,Titula:string;
    VpisOK, ok,ChipOK:boolean;
    Status, Stat_id,Tekst : string;
var
  K1, K2 : boolean;
begin
{  DmPremestitve.ZapisiVPremestitve
  (Èez_koliko_dni,Tip_Prostora,ProstorId,Jezik,PogodbaId,VrstaStoritve,StoritevId,CenikAi,
  CenaZaVnos,Kolicina,status,Datum_zacetka,Datum_konca,PopustId,Procent_popusta); }

  VpisOK := true;
  if not PodatkiOK then begin
    Exit;
  end;

  try
    if Oracle AND Transaction_prm then begin
      dmSQL.Exec('COMMIT', 'dbRecepc');
      dmBazeROS.dbRecepcija.Commit;

      if dmBazeRos.DBRECEPCIJA.InTransaction then
        dmBazeRos.DBRECEPCIJA.Commit;
    end;
  except
  end;

  if Oracle AND Transaction_prm then
    dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  PriimekInIme := Trim(Podatki1.text);
  dmGosti.RazbijPiimekImeGosta(PriimekInIme, Priimek,Ime);
  M_Z:=SifraSpola;

  TipPr:=strtoint(tip_prostor_id.text);
  ProstorId:=strtoint(prostor_id.text);
  PopustId:=0;
{  Zapis Bivanja }
  if DnevneCene_prm then
    VpisOK := DmPremestitve.ZapisiVPremestitvePoDnevih(1,TipPr,ProstorId,JezikId,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                       CenaBivAllPopusti(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                       '','D', 0,Globals.TekociObrat,0,0,0,
                                       0, 0, 'N', 0, 0)
  else
    DmPremestitve.ZapisiVPremestitve(0,1,TipPr,ProstorId,JezikId,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                   CenaBivAllPopusti(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                   '','D', 0,Globals.TekociObrat,0,0,0, 0,0,0);


  if VpisOK then begin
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
            then DmPremestitve.ZapisiVPremestitve(3,1,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,Globals.TekociObrat,0,0,0, 0,0,0)
            else DmPremestitve.ZapisiVPremestitve(0,1,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,Pop_Id,Procent,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,Globals.TekociObrat,0,0,0, 0,0,0);
        stevecKolicine:=StevecKolicine+1;
      end;
      sql1.next;
    end;
    sql1.free;
  end;

{  Zapis Gosta èe še ni! }
  If VpisOK AND (dmPrijave.TblPrijaveGost_id.Value=0) then begin
    TekociGost := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');
    if (DrzavaId=DrzavaDomaci_prm) OR
       ((not Prevedi_prm) AND (not PrevediAll_prm) AND (DrzavaId=705)) then
      DomTuj := 'D'
    else
      DomTuj := 'T';

    Titula := '';  //TilulaIzDrzave(DrzavaId,TekociSpol);

    if (Date - Int(DatRojen)) < (Status_otrok_prm * 365) then begin
      if VrniStatus_id('OTROK', stat_id) then
        Status := stat_id
      else
        Status := '1';
    end
    else
      Status := '1';

    Priimek := Copy(Priimek,1,40);
    Ime := Copy(Ime,1,40);

// Igor 23.01.2013 >> ok
    DmSql.exec('INSERT INTO GOST (GOST_ID,TIP_GOST,STALNOST,NAZIV,PRIIMEK,IME,SPOL,DRZAVA_ID,SPOROCILA,DAT_ROJSTVA,KRAJ_ROJSTVA,TITULA,DATUM_SPREMEMBE,OSEBA_ID_SPREMEMBE)'+
               ' VALUES ('+FloatToStr(TekociGost)+','+#39+DomTuj+#39+','+#39+Status+#39+','+
                         #39+DvaApostrofa(PriimekInIme)+#39+','+#39+DvaApostrofa(Priimek)+#39+','+#39+DvaApostrofa(Ime)+#39+','+#39+TekociSpol+#39+','+
                         IntToStr(DrzavaId)+','+#39+'N'+#39+','+FormatSQLDate(DatRojen)+','+#39+''+#39+','+#39+Titula+#39+','+
                         FormatSQLDateTime(Now)+','+IntToStr(TekocaOseba)+')','DBRECEPC');


// Igor 23.01.2013 <<
    dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,'HITRI VPIS GOSTA-D   -G:'+FloatToStr(TekociGost)+' -'+PriimekInIme);

    DmPrijave.TblPrijaveGost_Id.Value:=TekociGost;
  end;

  if VpisOK then begin
{  Sprememba statusa prostora! }
    PostaviStatusSobe(Globals.TekociObrat,1,ProstorId,1, false);

    opis:='VPIS PRIJAVE DOGODKA  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV_ID.text;
    dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,Opis);

    {PrenesiRezerviraneStorGostu;}

    PrenesiTelefoneGostu(ProstorId);
    PrenesiNeplacaneStorGosta;

    dmPrijave.tblPrijaveDATUM_ODHODA.Value := dmPrijave.tblprijaveDAT_ODH.value + StrToTime('11:00:00');

    dmprijave.tblprijave.post;

    dmCheckPTT.SprostiTelefon(ProstorId,Globals.TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger);

    dmGosti.PostaviSteviloBivanj(DmPrijave.TblPrijaveGost_Id.Value, 1);

    if Oracle AND Transaction_prm then
      dmBazeRos.DBRECEPCIJA.Commit;


    if FKart_ai = 0 then
      ChipOK := VpisGostaKartPrijOK(Globals.TekociObrat,TekocaPrijava,
                                    dmPrijave.TblPrijaveGost_Id.Value,
                                    dmprijave.tblPrijaveSKUPINA_ID.asInteger,
                                    ProstorId,Storitev_Ai,
                                    PriimekInIme,Storitev.Text,
                                    TekociPrihod,TekociOdhod,
                                    dmPrijave.tblPrijaveTIP_GOST_ID.asinteger,
                                    {dmPrijave.tblPrijavePLACILO_ID.AsInteger} 1, K1, K2)
    else
      ChipOK := VpisGostaIzPredpripraveKartPrijOK(FKart_ai,Globals.TekociObrat,TekocaPrijava,
                                                  dmPrijave.TblPrijaveGost_Id.Value,
                                                  dmprijave.tblPrijaveSKUPINA_ID.asInteger,
                                                  ProstorId,Storitev_Ai,
                                                  PriimekInIme,Storitev.Text,
                                                  TekociPrihod,TekociOdhod,
                                                  dmPrijave.tblPrijaveTIP_GOST_ID.asinteger,
                                                  {dmPrijave.tblPrijavePLACILO_ID.AsInteger} 1);


    ok:=True;
    VpisOK := True;
  end
  else begin
    VpisOK := False;
    if Oracle AND Transaction_prm then
      dmBazeRos.DBRECEPCIJA.RollBack;
  end;
EXCEPT
  ok:=False;
  VpisOK := False;
  if Oracle AND Transaction_prm then
    dmBazeRos.DBRECEPCIJA.RollBack;

  if Prevedi_prm then
    Tekst := 'Upis prijave nije uspeo! Ponovi radnjo.'
  else
    Tekst := 'Zapis prijave ni uspel! Ponovi prijavo.';

  MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
END;

  if not VpisOK then begin
    try
      if dmprijave.tblPrijavePRIJAVA_ID.AsInteger = TekocaPrijava then begin
        dmSQL.Exec('delete from PRIJAVA where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from PREMESTITEV where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from PRIJAVA_OBROKI where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from KARTPRIJ where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
        dmSQL.Exec('delete from TELPRIJ where PRIJAVA_ID='+IntToStr(TekocaPrijava), 'dbRecepc');
      end;
    except
    end;

    if Prevedi_prm then
      Tekst := '!!!  UPIS PRIJAVE GOSTA NIJE USPEO! PONOVI RADNJO.  !!!'
    else
      Tekst := '!!!  ZAPIS PRIJAVE GOSTA NI USPEL! PONOVI PRIJAVO.  !!!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    try
      dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,'NAPAKA PRIJAVE GOSTA -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -Soba:'+PROSTOR_ID.text+' -Odhod:'+FormatDateTime('dd.mm.yyyy',Int(TekociOdhod)));
    except
    end;
  end;



//  if ok then
    close;
end;


procedure TdlgPrijavaDogodka.PotrditevPremestitve;
var Sql1:TFDQuery;
    TipPr,Prostorid:LongInt;
    CenaDajatve,CenaDodStor:Double;
    M_Z,StevecKolicine:integer;
    Opis,PriimekInIme:string;
    Z,K,V,SifraZ,SifraK,SifraV:Integer;
    ZakleniPTT : boolean;
    K1, K2 : boolean;
begin
{  DmPremestitve.ZapisiVPremestitve
  (Èez_koliko_dni,Tip_Prostora,ProstorId,Jezik,PogodbaId,VrstaStoritve,StoritevId,CenikAi,
  CenaZaVnos,Kolicina,status,Datum_zacetka,Datum_konca,PopustId,Procent_popusta); }

  if not PodatkiOK then begin
    {btnOk.ModalResult := mrNone;}
    Exit;
  end;

  try
    if Oracle AND Transaction_prm then begin
      dmSQL.Exec('COMMIT', 'dbRecepc');
      dmBazeROS.dbRecepcija.Commit;

      if dmBazeRos.DBRECEPCIJA.InTransaction then
        dmBazeRos.DBRECEPCIJA.Commit;
    end;
  except
  end;

  if Oracle AND Transaction_prm then
    dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  {dodloèimo tekoèo premestitev}
  TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
  PriimekInIme:=Podatki1.text;

  {Odstranimo premestitve planirane naprej}
  BrisiStatusB(TekocaPrijava);

  {èe se je spremenilo bivanje ali valuta potem briši dodatne in zdr storitve}
  if not((PrvoBivanje=StrToInt(Storitev_id.text))and(PrvaValuta=StrToInt(Valuta_id.text)))then
    BrisiDodatneStoritve(TekocaPrijava,PrvoBivanje_ai,trunc(TekociPrihod)+1);
  {èe se je skrajšalo bivanje potem briši presežene dodatne in zdr storitve}
  if (PrvoBivanje=StrToInt(Storitev_id.text))and(PrvaValuta=StrToInt(Valuta_id.text))and
     (trunc(TekociOdhod)<trunc(PrviOdhod))then
    BrisiDodatneStoritve(TekocaPrijava,PrvoBivanje_ai,trunc(TekociOdhod)+1);

  {Premestitve z statusom A priredimo Dat_kon in status èe je potrebno}
  if trunc(TekociPrihod)=DatumObracuna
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

  {  Zapis Bivanja }
  if DnevneCene_prm then
    {VpisOK :=} DmPremestitve.ZapisiVPremestitvePoDnevih(1,TipPr,ProstorId,JezikId,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                       CenaBivAllPopusti(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                       '','D', 0,Globals.TekociObrat,0,0,0,
                                       0, 0, 'N', 0, 0)
  else begin
    if trunc(TekociPrihod)=DatumObracuna
      then DmPremestitve.ZapisiVPremestitve(0,1,TipPr,ProstorId,JezikId,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                            CenaBivAllPopusti(OsnovaBivanja),0,0,'A',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                            '','D', 0,Globals.TekociObrat,0,0,0, 0,0,0)
      else DmPremestitve.ZapisiVPremestitve(0,1,TipPr,ProstorId,JezikId,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                            CenaBivAllPopusti(OsnovaBivanja),0,0,'B',TekociPrihod,TekociOdhod,skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                            '','D', 0,Globals.TekociObrat,0,0,0, 0,0,0);
  end;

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
        if (sql1.fieldbyname('KOLICINA').asinteger=1)and (Dni>1) and
           (sql1.fieldbyname('VRSTA_STORITVE').asinteger=6)  {èe je ena zdravstvena}
            then DmPremestitve.ZapisiVPremestitve(3,1,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,Globals.TekociObrat,0,0,0, 0,0,0)
            else DmPremestitve.ZapisiVPremestitve(0,1,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,Globals.TekociObrat,0,0,0, 0,0,0);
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
         if (sql1.fieldbyname('KOLICINA').asinteger=1)and (Dni>1) and
            (sql1.fieldbyname('VRSTA_STORITVE').asinteger=6)  {èe je ena zdravstvena}
            then DmPremestitve.ZapisiVPremestitve(3,1,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,Globals.TekociObrat,0,0,0, 0,0,0)
             else DmPremestitve.ZapisiVPremestitve(0,1,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,Globals.TekociObrat,0,0,0, 0,0,0);
        stevecKolicine:=StevecKolicine+1;
       end;

       if (OstaneDni>0) AND (sql1.fieldbyname('KOLICINA').asinteger=Dni) then begin
         DmPremestitve.ZapisiVPremestitve(0,1,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            OstaneDni,
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,Globals.TekociObrat,0,0,0, 0,0,0);
       end;

       sql1.next;
     end;
     sql1.free;
  end;

{ Sprememba datumna in obrata trajajoèim dodatnim storitvam }
  dmsql.exec(KonvertSQL.Prevedi_SQL(
             'UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociOdhod)+
                  ', OBRAT_ID='+IntToStr(Globals.TekociObrat)+
             ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
             ' AND (VRSTA_STORITVE = ' + IntToStr(Dodatne) +
               ' OR VRSTA_STORITVE = ' + IntToStr(Zdr_stor) + ')' +
             ' and NVL(OBLIKA_STORITVE,0) = 1 ' +
             ' AND STATUS='+#39+'A'+#39),'DBRECEPC');

  dmsql.exec(KonvertSQL.Prevedi_SQL(
             'UPDATE PREMESTITEV SET OBRAT_ID='+IntToStr(Globals.TekociObrat)+
             ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
             ' AND (VRSTA_STORITVE = ' + IntToStr(Dodatne) +
               ' OR VRSTA_STORITVE = ' + IntToStr(Zdr_stor) + ')' +
             ' and NVL(OBLIKA_STORITVE,0) = 1 ' +
             ' and DAT_KON>'+FormatSQLDate(DatumObracuna)+
             ' AND STATUS='+#39+'N'+#39),'DBRECEPC');



{  Sprememba statusa prostora! èe se je prostor spremenil}
  ZakleniPTT := false;
  if not(PrvaSoba=ProstorId) then begin
    if AliJeSobaPrazna(Globals.TekociObrat,PrvaSoba) then begin
      PostaviStatusSobe(Globals.TekociObrat,1,Prvasoba,StatusSobeOdjava_prm, false);
      ZakleniPTT := true;
    end;
    PostaviStatusSobe(Globals.TekociObrat,1,ProstorId,1, false);
  end;

{  kronologija }
  opis:='VPIS SELITVE DOGODKA  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV_ID.text;
  dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,Opis);

                     {Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                      ImeGosta,ImeStor : string;
                      DatumOd,DatumDo : TDateTime;}
  SpremeniGostaKartPrijOK(Globals.TekociObrat,TekocaPrijava,
                          dmPrijave.TblPrijaveGost_Id.Value,
                          dmprijave.tblPrijaveSKUPINA_ID.asInteger,
                          PrvaSoba, ProstorId,Storitev_Ai,
                          PriimekInIme,Storitev.Text,
                          TekociPrihod,TekociOdhod,
                          dmPrijave.tblPrijaveTIP_GOST_ID.asInteger,
                          {dmPrijave.tblPrijavePLACILO_ID.AsInteger} 1, K1, K2);

  if ZakleniPTT then
    dmCheckPTT.ZakleniTelefon(PrvaSoba,Globals.TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger, true)
  else if PyTV_ChOutVsiGosti_prm then
    dmCheckPTT.ZakleniTelefon(PrvaSoba,Globals.TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger, false);

  if PrvaSoba<>ProstorId then
    dmCheckPTT.SprostiTelefon(ProstorId,Globals.TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger);

  dmPrijave.tblPrijaveDAT_PRI.value := PrviPrihod;
  dmPrijave.tblPrijaveDATUM_ODHODA.Value := dmPrijave.tblprijaveDAT_ODH.value + StrToTime('11:00:00');

  {dmPrijave.tblPrijave.Edit;}
  dmPrijave.tblPrijaveOBRAT_ID.value := Globals.TekociObrat;
  dmPrijave.tblPrijave.post;

  if Oracle AND Transaction_prm then
    dmBazeRos.DBRECEPCIJA.Commit;


EXCEPT
  if Oracle AND Transaction_prm then
    dmBazeRos.DBRECEPCIJA.RollBack;
  MessageDlg(PrevedenTekst('Zapis premestitve ni uspel! Ponovi premestitev.'),mtError,[mbOk],0);
END;

  close;
end;


procedure TdlgPrijavaDogodka.btnOkClick(Sender: TObject);
begin
  if FNovaPrijava then
    PotrditevPrijave
  else
    PotrditevPremestitve;
end;

procedure TdlgPrijavaDogodka.btnOpombaClick(Sender: TObject);
//var
//  Izvor : TIzvor;
begin
//  with Izvor do begin
//    Cenik := SifraPogodbe;
//    Pogodba := dmPrijave.tblPrijavePOGODBA_ID.AsInteger;
//    Rezervac := dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger;
//    Dolocilo := dmPrijave.tblPrijavePOSTAVKA_ID.AsInteger;
//    Prijava := dmPrijave.tblPrijavePRIJAVA_ID.AsInteger;
//    Gost := dmPrijave.tblPrijaveGOST_ID.AsFloat;
//    Racun := 0;
//  end;
//
//  dmOpombe.OpombaInit := true;
//  dlgOpombe.SetZapisIzvor(Izvor);
//  dlgOpombe.SetIzvor(5);  //prijava
//  dlgOpombe.SetTip(4);    //prijaba
//  dlgOpombe.SetID(dmPrijave.tblPrijavePRIJAVA_ID.AsInteger,0);
//  dmOpombe.OpombaInit := false;
//
//  if dlgOpombe.Visible then
//    dlgOpombe.RefreshOpombe();
//  dlgOpombe.Show;
end;

procedure TdlgPrijavaDogodka.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Tekst : string;
begin
  if (ModalResult=mrCancel) AND (dmPrijave.tblPrijave.State <> dsBrowse) then begin
    if Prevedi_prm then
      Tekst := 'POTVRDI PREKID UPISA?'
    else
      Tekst := 'POTRDI PREKINITEV VPISA DOGODKA?';

    CanClose := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
  end;

  if (dmPrijave.tblPrijave.State <> dsBrowse) AND CanClose then
    dmPrijave.tblPrijave.Cancel;
end;

procedure TdlgPrijavaDogodka.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TdlgPrijavaDogodka.TIP_PROSTOR_IDExit(Sender: TObject);
var stevilo,err:integer;
    Tekst : string;
begin
  if not FTestiraj then Exit;
  if not(Tip_prostor_id.text='') then begin
    Val(Tip_prostor_id.text,stevilo,err);
    if err=0 then begin
      Tipprostora.text:=NazivTipaSobeVrste(1,stevilo);
      if(Tipprostora.text='')then begin
        if Prevedi_prm then
          Tekst := 'Tip soba ne postoji!'
        else
          Tekst := 'Vnešena številka tipa prostora ne obstaja!';

        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        ActiveControl:=Tip_prostor_id;
        Tip_prostor_id.SelectAll;
      end;
    end else begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Tip_prostor_id;
      Tip_prostor_id.SelectAll;
    end;
  end;
end;

procedure TdlgPrijavaDogodka.TIP_PROSTOR_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovSob(Globals.TekociObrat,0,sifra,naziv) then begin
                Tip_Prostor_id.text:=inttostr(sifra);
                Tipprostora.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijavaDogodka.DAT_ODHExit(Sender: TObject);
var
  Tekst : string;
begin
  if not FTestiraj then Exit;

 { DatumObracuna:=Trunc(DatumZadnjegaObracuna(Globals.TekociObrat));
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

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DAT_ODH;
    DAT_ODH.SelectAll;
  end else begin
    TekociPrihod:=dmPrijave.TblPrijaveDat_Pri.value;
    TekociOdhod :=dmPrijave.TblPrijaveDat_Odh.value;
    if not(storitev_id.Text='')then DolocisteviloPaketov;
  end;
end;

procedure TdlgPrijavaDogodka.DAT_PRIEnter(Sender: TObject);
begin
  if dmPrijave.tblPrijave['DAT_PRI'] <> null then begin
    CAS_PRI.text:=timeToStr(dmPrijave.tblPrijaveDAT_PRI.Value);
    dmPrijave.tblPrijaveDAT_PRI.Value := Int(dmPrijave.tblPrijaveDAT_PRI.Value);
  end
  else
    CAS_PRI.text:=timeToStr(Now);
end;

procedure TdlgPrijavaDogodka.DAT_PRIExit(Sender: TObject);
var
  Tekst : string;
  OK : boolean;
begin
  if not FTestiraj then Exit;
  DatumObracuna:=Trunc(DatumZadnjegaObracuna(Globals.TekociObrat));

  if FNovaPrijava then begin
    if (dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna) AND (dmPrijave.TblPrijaveDat_Pri.AsString<>'') AND
                                                             (dmPrijave.TblPrijaveDat_Pri.AsString<>'30.12.1899') then begin
      if Prevedi_prm then
        Tekst := 'POTVRDI KASNIJI DOLAZAK GOSTA!'
      else
        Tekst := 'POTRDI KASNEJŠI PRIHOD GOSTA!';

      if KasnejsiPrihod AND (MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

        OK := true;
        if (DatumObracuna-dmPrijave.TblPrijaveDat_Pri.value) > 20 then begin
          if Prevedi_prm then
            Tekst := 'Upisan je dolazak gosta za '+IntToStr(Trunc(DatumObracuna)-Trunc(dmPrijave.TblPrijaveDat_Pri.value))+' dana natrag.  Promjena datuma? '
          else
            Tekst := 'Podan je prihod gosta za '+IntToStr(Trunc(DatumObracuna)-Trunc(dmPrijave.TblPrijaveDat_Pri.value))+' dni nazaj.  Spremeni datum? ';
          OK := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrNo;
        end;

        if OK then begin
          dmPrijave.tblPrijaveDAT_PRI.Value := dmPrijave.tblPrijaveDAT_PRI.Value + StrToTime('23:59:59'{CAS_PRI.text});
          TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
          DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
        end
        else begin
          ActiveControl:=DAT_PRI;
          DAT_PRI.SelectAll;
        end;
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Birani datum ne odgovara!'
        else
          Tekst := 'Vnešen datum ni ustrezen!';
        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        ActiveControl:=DAT_PRI;
        DAT_PRI.SelectAll;
      end;
    end
    else if (dmPrijave.TblPrijaveDat_Pri.value>DatumObracuna) OR (dmPrijave.TblPrijaveDat_Pri.AsString='') OR
                                                                 (dmPrijave.TblPrijaveDat_Pri.AsString='30.12.1899') then begin
      if Prevedi_prm then
        Tekst := 'Birani datum ne odgovara!'
      else
        Tekst := 'Vnešen datum ni ustrezen!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DAT_PRI;
      DAT_PRI.SelectAll;
    end
    else begin

      OK := true;
      if KasnejsiPrihod then begin
        if Prevedi_prm then
          Tekst := 'Datum dolazka nije promjenjen. Promjena datuma? '
        else
          Tekst := 'Datum prihoda kljub kasnejšemu prihodu ni spremenjen.  Spremeni datum? ';
        OK := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrNo;
      end;

      if OK then begin
        dmPrijave.tblPrijaveDAT_PRI.Value := dmPrijave.tblPrijaveDAT_PRI.Value + StrToTime(CAS_PRI.text);
        TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
        DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
      end
      else begin
        ActiveControl:=DAT_PRI;
        DAT_PRI.SelectAll;
      end;
    end;
  end

  else begin
    if dmPrijave.TblPrijaveDat_Pri.value<DatumObracuna then begin
      if Prevedi_prm then
        Tekst := PrevedenTekst('Potvrdi promenu od  ')+FormatDateTime('dd.mm.yyyy',Int(dmPrijave.TblPrijaveDat_Pri.value))+PrevedenTekst('  UNAPRED!')
      else
        Tekst := PrevedenTekst('Potrdi spremembo od  ')+FormatDateTime('dd.mm.yyyy',Int(dmPrijave.TblPrijaveDat_Pri.value))+PrevedenTekst('  NAPREJ!');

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
        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
        ActiveControl:=DAT_PRI;
        DAT_PRI.SelectAll;
      end;
    end
    else begin
      OK := true;
      if KasnejsiPrihod then begin
        if Prevedi_prm then
          Tekst := 'Datum nije promjenjen. Promjena datuma? '
        else
          Tekst := 'Datum ni spremenjen.  Spremeni datum? ';
        OK := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrNo;
      end;

      if OK then begin
        TekociPrihod:=dmPrijave.tblPrijaveDAT_PRI.value;
        DatumCenika :=dmPrijave.tblPrijaveDAT_PRI.value;
      end
      else begin
        ActiveControl:=DAT_PRI;
        DAT_PRI.SelectAll;
      end;
    end;
  end;
end;

procedure TdlgPrijavaDogodka.DBEdit3Exit(Sender: TObject);
var
  Stop : boolean;

  {function DatumskaOmejitev_OK : boolean;
  begin
    Result := true;

    if dmPogodbe.tblPogodbeDAT_VELJ_DO.AsDateTime <= Date then
      Result := false

    else if (dmPogodbe.tblPogodbe['DAT_MAX_VPIS'] <> null) and
       (dmPogodbe.tblPogodbeDAT_MAX_VPIS.AsDateTime < dmPrijave.tblPrijaveDAT_PRI.AsDateTime) then begin
      Result := false;
      Stop := true;
    end;
  end;}

begin
  Stop := false;

  if (dmPrijave.tblPrijave['POGODBA_ID']<>Null) then begin

    if dmPogodbe.LocatePogodba(dmPrijave.tblPrijavePOGODBA_ID.AsInteger){ and DatumskaOmejitev_OK} then begin
      if (dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger=0) or (dmPrijave.tblPrijaveSKUPINA_ID.AsInteger=0) then
        dmPrijave.tblPrijaveSKUPINA_ID.AsInteger := dmPogodbe.tblPogodbe['POG_PARTNER_ID'];
      Pogodba_id := dmPrijave.tblPrijavePOGODBA_ID.AsInteger;

      if dmPrijave.tblPrijaveREZERVACIJA_ID.AsInteger=0 then begin
        if dmPogodbe.tblPogodbeTIP_GOST_ID.AsInteger <> 0 then
          dmPrijave.tblPrijaveTIP_GOST_ID.asinteger := dmPogodbe.tblPogodbeTIP_GOST_ID.AsInteger;
        if dmPogodbe.tblPogodbeTIP_PROGRAM_ID.AsInteger <> 0 then
          dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger := dmPogodbe.tblPogodbeTIP_PROGRAM_ID.AsInteger;
        if dmPogodbe.tblPogodbeTIP_PK_ID.AsInteger <> 0 then
          dmPrijave.tblPrijaveTIP_PK_ID.asinteger := dmPogodbe.tblPogodbeTIP_PK_ID.AsInteger;

        if dmPogodbe.tblPogodbeOSEBA_ID.AsInteger <> 0 then
          dmPrijave.tblPrijaveNOSILEC_ID.AsInteger :=  dmPogodbe.tblPogodbeOSEBA_ID.AsInteger;
      end;

    end

    else begin
      if Stop then
        SplosnaNapaka(PrevedenTekst('Izbira pogodbe ni dovoljeno. Datum vpisa nove rezervacije na pogodbi je poteklo!'))
      else begin
        if Prevedi_prm then
          SplosnaNapaka('Pogrešan broj ugovora !')
        else
          SplosnaNapaka('Napaèna številka pogodbe !');
      end;
      dmPrijave.tblPrijavePOGODBA_ID.FocusControl;
    end;
  end;

end;

procedure TdlgPrijavaDogodka.DBEdit3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Pogodba : integer;
begin
  if Key = VK_F2 then begin
    Key := 0;
    if frmPogodbeniCenik.Izbira(Globals.TekociObrat, Pogodba) then begin
      dmPrijave.tblPrijavePOGODBA_ID.asinteger:=Pogodba;
      if dmPogodbe.LocatePogodba(dmPrijave.tblPrijavePOGODBA_ID.AsInteger) then
        dmPrijave.tblPrijaveSKUPINA_ID.AsInteger := dmPogodbe.tblPogodbe['POG_PARTNER_ID'];
    end;
  end;
end;

procedure TdlgPrijavaDogodka.SKUPINA_IDExit(Sender: TObject);
var
  Tekst : string;
begin
  if not FTestiraj then Exit;
  skupina.text:=NazivPartnerja(dmprijave.tblprijaveskupina_id.asinteger);
  if(not((skupina_id.text='0')or(skupina_id.text='')))and(skupina.text='')then begin
    if Prevedi_prm then
      Tekst := 'Agencija ili grupa ne postoji!'
    else
      Tekst := 'Vnešena številka skupine ne obstaja!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Skupina_id;
    Skupina_id.SelectAll;
  end;
end;

procedure TdlgPrijavaDogodka.SKUPINA_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Partner:integer;
    Naziv:string;
    OK : boolean;
begin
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
                  OK := Glob_Partner_insert AND frmDodajPartner.VstaviPartnerja(Globals.TekociObrat,TekocaOseba, Partner)
                else
                  OK := Glob_Partner_update AND frmDodajPartner.VsebinaVstaviPartnerja(Globals.TekociObrat,TekocaOseba, Partner);

                if OK then
                  DmPrijave.TblPrijaveSkupina_id.AsInteger:=Partner;
              finally
                frmDodajPartner.Free;
                frmDodajPartner:=Nil;
              end;
            end;
  end;
end;

procedure TdlgPrijavaDogodka.REZERVACIJA_IDChange(Sender: TObject);
begin
  if (Dmprijave.tblPrijave.state in [dsEdit, dsInsert]) then
     Dmprijave.tblPrijavePostavka_id.AsInteger:=0;
end;

procedure TdlgPrijavaDogodka.podatki1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Naziv,Priimek,Ime,naslov,kraj,rojen,opomba:string;
    st_gosta : double;
    drz_id:integer;
    spo,Dokum:string;
    ok:boolean;

begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehGostov(st_gosta,Naziv,naslov,kraj,rojen,opomba,drz_id,spo) then
              if PodatkiGosta(st_gosta,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drz_id,spo,Dokum) then begin
                dmPrijave.tblPrijaveGOST_ID.Value:=st_gosta;
                podatki1.text:=naziv;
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
  end;
end;

procedure TdlgPrijavaDogodka.podatki1Enter(Sender: TObject);
begin
  Ftestiraj := True;
  {if not(gost='---') then gost:=Podatki1.text;}
  if (gost='---') OR (IzbraniNazivGosta<>'') then begin
    gost:='---';
    {IzbraniNazivGosta := '';}
  end
  else
    gost:=Podatki1.text;
end;

procedure TdlgPrijavaDogodka.podatki1Exit(Sender: TObject);
var st_gosta : double;
    drzava,JS:LongInt;
    Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok:string;
    jezik,valuta:integer;
    DatRoj:TDateTime;
begin
  if (not FTestiraj)or(activecontrol=btnCancel) then Exit;


  if (Trim(podatki1.text)='') AND false {HIT_GOST_prm} then begin
{$IFDEF HIT_GOST}
    if HIT_GOST_OK(0, '',0) then begin
      dmPrijave.tblPrijaveGost_id.Value := dmGosti.aktivengost;
      if PodatkiGosta(dmPrijave.tblPrijaveGost_id.Value,
                      Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,
                      drzava,spol_g,Dokum) then begin
        dmPrijave.tblPrijaveGost_id.Value:=st_gosta;
        Podatki1.text:=Naziv;
        DrzavaId:=drzava;
        TekociSpol:=spol_g;
        if AliJeGostPrijavljen then begin
          gost:='---'; exit;
        end
        else
          gost:=Podatki1.text;
      end
      else begin
        gost:='---';
        ActiveControl:=Podatki1;
        Podatki1.SelectAll;
      end;
    end
    else begin
      gost:='---';
      ActiveControl:=Podatki1;
      Podatki1.SelectAll;
    end;
{$ENDIF}
  end

  else if (Trim(podatki1.text)='') OR
          ((OmejitevIskanja_prm <> 0) AND (Length(Trim(podatki1.text)) < OmejitevIskanja_prm)) then begin
    ActiveControl:=Podatki1;
    Podatki1.SelectAll;
  end
  else if not(podatki1.text=gost) then begin
    Naziv:=Trim(Podatki1.text);
    {Priimek:=Trim(Edit1.Text);
    Ime:=Trim(Edit2.Text);}
    if dmGosti.PrikaziGosta(Naziv,Priimek,Ime,st_gosta,drzava,JS,naslov,kraj,rojen,opomba,spol_g,Dokum,TipDok,IdDok,DatRoj) then begin
      dmPrijave.tblPrijaveGost_id.Value:=st_gosta;
      Podatki1.text:=Naziv;
      DrzavaId:=drzava;
      TekociSpol:=spol_g;
      if AliJeGostPrijavljen then begin
        gost:='---'; exit;
      end
      else
        gost:=Podatki1.text;

    end
    else begin
      {dmPrijave.tblPrijaveGost_id.Value:=0;
      Podatki1.text:=Naziv;
      DrzavaId:=1;
      gost:=Podatki1.text;}
      dmPrijave.tblPrijaveGost_id.Value:=0;
      Podatki1.text:=Naziv;
      DrzavaId:=DrzavaDomaci_prm;
      DlgSpoli.Top := dlgPrijavaDogodka.Top + Panel1.Height + podatki1.Top + podatki1.Height + 30;
      DlgSpoli.Left := dlgPrijavaDogodka.Left + Panel4.Width;
      DlgSpoli.Oblika := 1;
      if DlgSpoli.showmodal=mrOK then begin
        gost:=Podatki1.text;
      end
      else begin
        gost := '---';
        ActiveControl:=Podatki1;
        Podatki1.SelectAll;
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
      TekocaValutaTT := VodilnaValuta_prm
    else
      TekocaValutaTT := TekocaValuta;
    Valuta_id.text:=inttostr(TekocaValuta);
  end;
end;

procedure TdlgPrijavaDogodka.REZERVACIJA_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Rezerv,Doloc,Partner,Tip,Prostor, TG,TP,PK, Pogodba,Nosilec : integer;
    Dat_od,Dat_do : TDateTime;
    NazPartner,Opomba,status : string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehRezervacij(Globals.TekociObrat, Rezerv, Partner,Pogodba,Nosilec, NazPartner) then begin
                dmPrijave.tblPrijaveRezervacija_id.asinteger:=Rezerv;
                dmPrijave.tblPrijavePostavka_id.asinteger:=0;
                dmPrijave.tblPrijaveSKUPINA_ID.asinteger := Partner;

                if Nosilec <> 0 then
                  dmPrijave.tblPrijaveNOSILEC_ID.asinteger := Nosilec;

                if (Pogodba>0) AND (Pogodba<MAX_POG_CENIK) then
                  dmPrijave.tblPrijavePOGODBA_ID.AsInteger := Pogodba;


                dmsql.query(KonvertSQL.Prevedi_SQL(
                            'select distinct TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID from REZERV_DOLOCILA '+
                             'where nvl(STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+
                              ' and DATUM_KON >= '+FormatSQLDate(date)+
                              ' and REZERVACIJA_ID = '+IntToStr(Rezerv)),'DBRECEPC');
                if (not dmsql.Prazno) then begin
                  TG := dmsql.sql.fieldbyname('TIP_GOST_ID').AsInteger;
                  TP := dmsql.sql.fieldbyname('TIP_PROGRAM_ID').AsInteger;
                  PK := dmsql.sql.fieldbyname('TIP_PK_ID').AsInteger;
                  if TG <> 0 then
                    dmPrijave.tblPrijaveTIP_GOST_ID.asinteger := TG;
                  if TP <> 0 then
                    dmPrijave.tblPrijaveTIP_PROGRAM_ID.asinteger := TP;
                  if PK <> 0 then
                    dmPrijave.tblPrijaveTIP_PK_ID.asinteger := PK;

                end;
              end;
            end;
    VK_F3 : begin
              Key:=0;
              if ListaEVENT(Globals.TekociObrat, Rezerv, Doloc, Partner, Tip,Prostor, Dat_od, Dat_do, NazPartner,Opomba) then begin
                dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger := Rezerv;
                dmPrijave.tblPrijavePOSTAVKA_ID.asinteger := Doloc;
                dmPrijave.tblPrijaveSKUPINA_ID.asinteger := Partner;
                if Partner <> 0 then
                  skupina.Text := NazPartner;
                if Int(Dat_do) > dmPrijave.TblPrijaveDAT_ODH.value then
                  dmPrijave.TblPrijaveDAT_ODH.value := Int(Dat_do);
                Tip_Prostor_id.text := IntToStr(Tip);
                PROSTOR_ID.text := IntToStr(Prostor);
                dmPrijave.tblprijaveOPOMBA.AsString := Opomba;
              end;
            end;
  end;
end;

procedure TdlgPrijavaDogodka.TIP_GOST_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovGosta(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DrzavaId, sifra,naziv) then begin
                DmPrijave.TblPrijaveTip_gost_id.AsInteger:=sifra;
                Tip_gosta.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijavaDogodka.TIP_GOST_IDExit(Sender: TObject);
var vrstacenik:integer;
    Tekst : string;
begin
  if not FTestiraj then Exit;
  tip_gosta.text:=NazivTipaGostaAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DrzavaId, DmPrijave.TblPrijaveTip_gost_id.AsInteger,FNacObrac,vrstacenik);
  if(tip_gosta.text='')then begin
    if Prevedi_prm then
      Tekst := 'Tip gosta ne postoji!'
    else
      Tekst := 'Vnešena številka tipa gosta ne obstaja!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Tip_gost_id;
    Tip_gost_id.SelectAll;
  end;
end;

procedure TdlgPrijavaDogodka.TIP_PROGRAM_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovProgramov(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DmPrijave.TblPrijaveTip_gost_id.AsInteger, sifra,naziv) then begin
                DmPrijave.TblPrijaveTip_program_id.AsInteger:=sifra;
                Tip_program.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgPrijavaDogodka.TIP_PROGRAM_IDExit(Sender: TObject);
var
  Tekst : string;
  VrstaCenika,NObr : integer;
begin
  if not FTestiraj then Exit;
  tip_program.text:=NazivTipaProgramaAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DmPrijave.TblPrijaveTip_gost_id.AsInteger, DmPrijave.TblPrijaveTip_program_id.AsInteger,VrstaCenika);
  if(tip_program.text='')then begin
    if Prevedi_prm then
      Tekst := 'Tip programa ne postoji!'
    else
      Tekst := 'Vnešena številka tipa programa ne obstaja!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Tip_program_id;
    Tip_program_id.SelectAll;
  end;
end;

end.
