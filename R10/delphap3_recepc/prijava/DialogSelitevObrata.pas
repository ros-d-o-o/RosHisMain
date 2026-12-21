unit DialogSelitevObrata;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls, wwdbedit, 
  Wwdotdot, Wwdbcomb, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdlgSelitevObrata = class(TForm)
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
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    podatki1: TEdit;
    podatki2: TEdit;
    podatki3: TEdit;
    podatki4: TEdit;
    podatki5: TEdit;
    Panel5: TPanel;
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
    Label26: TLabel;
    DAJATEV1_ID: TEdit;
    DAJATEV1: TEdit;
    CenaDajatve1: TEdit;
    ov2: TLabel;
    Label27: TLabel;
    DAJATEV2_ID: TEdit;
    DAJATEV2: TEdit;
    CenaDajatve2: TEdit;
    ov3: TLabel;
    Label30: TLabel;
    KOLICINA: TEdit;
    Label17: TLabel;
    cbObrat: TComboBox;
    Label33: TLabel;
    cbObroki: TComboBox;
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
    sqlRacunOBRAT_ID: TFloatField;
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
    procedure DAJATEV1_IDExit(Sender: TObject);
    procedure DAJATEV1_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure STORITEV_IDChange(Sender: TObject);
    procedure DAJATEV1_IDChange(Sender: TObject);
    procedure DAJATEV2_IDChange(Sender: TObject);
    procedure DAJATEV2_IDExit(Sender: TObject);
    procedure DAJATEV2_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    FKart_ai : LongInt;
    FNovaPrijava : Boolean;
    FTestiraj : Boolean;
    FNacObrac : integer;
    FDolzinaPaketa : integer;
    Sifrapogodbe : Integer;
    PogodbaRezervacije : Boolean;
    Gost : String;
    OsnovaBivanja:Double;
    Daj1Cena:Double;
    Daj2Cena:Double;
    JezikId : LongInt;
    PopustId : LongInt;
    PopustOds:Double;
    Storitev_ai:LongInt;
    Dajatev1_ai:LongInt;
    Dajatev2_ai:LongInt;
    TekocaValutaTT : Integer;
    PrviObrat,PrvoBivanje,PrvoBivanje_ai,PrvaValuta,PrvaSoba,PrviTipPr,PrviStoritev_ai,PrviStor_ai:Integer;
    VrstaProstor : Integer;
    PrviPrihod,PrviOdhod:TDateTime;
    RezervacijaTipa,RezervacijaSobe : Integer;{stevilka sobe, ki ji zmanjsamo inverte rezervacije}
    Oskupina,Otipgosta,Otipprogram,Orezervacija,Opostavka:integer;
    Odatodh:TDateTime;
    OobrokP,OobrokO,Oalizaseda,OOpomba:string;
    AgPopust : Double;
    Dni,OstaneDni : integer;
    procedure PripraviPodatke;
    procedure DolocisteviloPaketov;
    procedure DolocisteviloPaketovPodaljsanja;
    procedure PotrditevPremestitve;
    procedure DolociPostrezbo;
    procedure PostaviPorociloZaKuhinjo;
    procedure DolociSaldoZaPrenos;
    function PodatkiOK : boolean;
  public
    { Public declarations }
  end;

const skupinskinacinobracuna=0;

var
  dlgSelitevObrata: TdlgSelitevObrata;

implementation

uses
  DataPrijava, Globals, RecpGlob, DataGosti, DataPremestitve, UnitListeREC, DataProstori,
  DataSQL, DataStor_Cenik, DataKronologija, DataKartPrij, Global_params, 
  BazeROS, DataAIOsnovaSeqRCP, AppGlob, DataCheckPTT, DataTecaji, 
  UnitKonvertSQL, UnitPrevod;

{$R *.DFM}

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

procedure TdlgSelitevObrata.PripraviPodatke;
var st_gosta,drzava,cenikai,daj1ai,daj2ai:integer;
    Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol,Dokum,Obroki:string;
    jezId,valutaId,valutaIdTT,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopId,pogodbaId:integer;
    cena,cenad1,cenad2,popods,cenadajatev:double;
begin
  FTestiraj    := False;
  cbObrat.ItemIndex := PozicijaObrata(dmPrijave.tblPrijaveOBRAT_ID.AsInteger);
  PrviObrat :=dmPrijave.tblPrijaveOBRAT_ID.AsInteger;

  DatumCenika  := DatumAktualnegaCenika(TekociObrat);
  DatumObracuna:=Trunc(DatumZadnjegaObracuna(Tekociobrat));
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

  if PodatkiBivanjaPrijave(TekocaPrijava,jezId,valutaId,valutaIdTT,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopId,pogodbaId,cenikai,daj1ai,daj2ai,cena,cenad1,cenad2,popods,AgPopust,Obroki) then begin
    PrvoBivanje:=storitevId;
    PrvoBivanje_ai:=cenikai;
    PrvaValuta:=ValutaId;
    PrvaSoba:=ProstorId;
    PrviTipPr:=TipProstorId;
    VrstaProstor := VrstaProstora(TekociObrat,ProstorId);

    PrviStoritev_ai := cenikai;
    PrviStor_ai := cenikai;
    JezikId:=jezId ;
    valuta_id.text:=inttostr(valutaId);
    TekocaValuta:=ValutaId;
    TekocaValutaTT:=ValutaIdTT;
    ov2.caption:=OznakaValute(TekocaValutaTT);
    ov3.caption:=ov2.caption;
    cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(Obroki);

    {cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(Obroki);}

    {if ValutaDajatveSIT_prm then
      TekocaValutaTT := VodilnaValuta_prm
    else
      TekocaValutaTT := TekocaValuta;}
    tip_prostor_id.text:=inttostr(tipprostorId);
    Prostor_id.text:=inttostr(prostorId);
    storitev_id.text:=inttostr(storitevId);
    if dajatev1Id=0 then begin dajatev1_id.Text:=''; CenaDajatve1.text:=''; end
                    else dajatev1_id.text:=inttostr(dajatev1Id);
    if dajatev2Id=0 then begin dajatev2_id.Text:=''; CenaDajatve2.text:=''; end
                    else dajatev2_id.text:=inttostr(dajatev2id);
    {if popustId=0 then popust_id.text:=''
                  else popust_id.text:=inttostr(popustId);}
    if dmPrijave.TblPrijaveREZERVACIJA_ID.asinteger=0 then PogodbaRezervacije:=False
                                                      else PogodbaRezervacije:=True;
    sifrapogodbe:=pogodbaId;
    Storitev_ai:=cenikai;
    Dajatev1_ai:=daj1ai;Dajatev2_ai:=daj2ai;
    Daj1Cena:=cenad1;Daj2Cena:=cenad2;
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
    JezikId:=1;
    valuta_id.text:='';
    tip_prostor_id.text:='';Prostor_id.text:='';
    storitev_id.text:='';
    dajatev1_id.text:='';dajatev2_id.text:='';
    {popust_id.text:='';}
    sifrapogodbe:=IND_CENIK;PogodbaRezervacije:=False;
    Storitev_ai:=0;OsnovaBivanja:=0;
    Dajatev1_ai:=0;Dajatev2_ai:=0;
    Daj1Cena:=0;Daj2Cena:=0;
    PopustID:=0;
    PopustOds:=0;
    AgPopust := 0;
  end;
end;

procedure TdlgSelitevObrata.DolociPostrezbo;
var
  Z,K,V,SifraZ,SifraK,SifraV:Integer;
begin
  try
    DolociObrokeStoritve(Storitev_ai,Z,K,V,SifraZ,SifraK,SifraV);
    cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(IntToStr(Z)+
                                                        IntToStr(K)+
                                                        IntToStr(V));
  except
  end
end;

Procedure TdlgSelitevObrata.DolocisteviloPaketov;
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

Procedure TdlgSelitevObrata.DolocisteviloPaketovPodaljsanja;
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

procedure TdlgSelitevObrata.FormShow(Sender: TObject);
begin
  PripraviPodatke;
  ActiveControl := cbObrat;
end;

procedure TdlgSelitevObrata.SKUPINA_IDChange(Sender: TObject);
begin
  skupina.text:=NazivPartnerja(dmprijave.tblprijaveskupina_id.asinteger);
end;

procedure TdlgSelitevObrata.TIP_GOST_IDChange(Sender: TObject);
var stevilo,err,vrstacenik:integer;
begin
  Val(tip_gost_id.text,stevilo,err);
  if err=0 then tip_gosta.text:=NazivTipaGostaAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DrzavaId, stevilo,FNacObrac,vrstacenik)
           else tip_gosta.text:='';
end;

procedure TdlgSelitevObrata.TIP_PROGRAM_IDChange(Sender: TObject);
var stevilo,err,VrstaCenika:integer;
begin
  Val(tip_program_id.text,stevilo,err);
  if err=0 then tip_program.text:=NazivTipaProgramaAktiv(DmPrijave.TblPrijaveOBRAT_ID.AsInteger,DmPrijave.TblPrijaveTip_gost_id.AsInteger, stevilo,VrstaCenika)
           else tip_program.text:='';
end;

procedure TdlgSelitevObrata.TIP_PROSTOR_IDChange(Sender: TObject);
var stevilo,err:integer;
begin
  Prostor_id.text:='';
  Val(Tip_prostor_id.text,stevilo,err);
  if err=0 then Tipprostora.text:=NazivTipaSobe(stevilo)
           else TipProstora.text:='';
end;

procedure TdlgSelitevObrata.VALUTA_IDChange(Sender: TObject);
var stevilo,err:integer;
    oznaka:string;
begin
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
        TekocaValutaTT := VodilnaValuta_prm;
        ov2.caption:=SIT_str;
        ov3.caption:=SIT_str;
      end
      else
        TekocaValutaTT := TekocaValuta;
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

  if StatusSobe(tekociObrat,0,soba)=1 then
    Result := MessageDlg(PrevedenTekst('Soba ni prazna! Priselitev?'),mtConfirmation,[mbYes,mbNo],0)=mrYes

  else begin
    if StatusSobe(tekociObrat,0,soba)=2 then
      Result := MessageDlg(PrevedenTekst('Soba ni oèišèena! Prijava gosta?'),mtConfirmation,[mbYes,mbNo],0)=mrYes
    else
      Result:=True;

    if Result then   { RezervacijaSobe}
      if Soba <> dlgSelitevObrata.RezervacijaSobe then
        Result := Invert_Prosto(TekociObrat,0,Tip,Soba, 0,
                                TekociPrihod,TekociOdhod,
                                0, { operacija zasedanja }
                                1, { koliko oseb }
                                M_Z,
                                Napaka, Prosto_L);
  end;
  {Result:=True;}
end;

procedure TdlgSelitevObrata.PROSTOR_IDExit(Sender: TObject);
var Soba,err:integer;
    tip,status,nadstropje:integer;
    Lega : string;
begin
  {if not FTestiraj then Exit;}
  if ActiveControl=TIP_PROSTOR_ID then Exit;
  Val(Prostor_id.text,Soba,err);
  if err=0 then begin
    if SobaObstaja(TekociObrat,VrstaProstor,Soba,tip,status,nadstropje,Lega) then begin
      if Tip_prostor_id.text='' then begin
        Tip_prostor_id.text:=inttostr(tip);
        Tipprostora.text:=NazivTipaSobe(tip);
        Prostor_id.text:=inttostr(soba);
        if not Priselitev(tip,soba) then begin
          ActiveControl:=Prostor_id;
          Prostor_id.SelectAll;
        end;
      end else begin
        if not(Tip_prostor_id.text=inttostr(tip)) then begin
          if MessageDlg(PrevedenTekst('Tip prostora ni ustrezen! Ali doloèim ustrezen tip?'),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
            Tip_prostor_id.text:=inttostr(tip);
            Tipprostora.text:=NazivTipaSobe(tip);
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

procedure TdlgSelitevObrata.PROSTOR_IDKeyDown(Sender: TObject;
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
                if ListaVsehSob(tekociobrat,VrstaProstor,Soba,Tip,status) then Prostor_id.text:=inttostr(Soba);
              end else begin
                val(tip_prostor_id.text,tip,err);
                if ListaSobTipa(Tekociobrat,VrstaProstor,tip,Soba,status) then Prostor_id.text:=inttostr(Soba);
               end;
            end;
    VK_F3 : begin
              Key:=0;
              if ListaVsehSob(tekociobrat,VrstaProstor,Soba,Tip,status) then Prostor_id.text:=inttostr(Soba);
            end;
    VK_F4 : begin
              if dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger>0 then
                if ListaRezerviranihSob(dmPrijave.tblPrijaveREZERVACIJA_ID.asinteger,dmPrijave.tblPrijavePOSTAVKA_ID.asinteger,soba,tip) then
                  Prostor_id.text:=inttostr(Soba);
            end;
    VK_F5 : begin
              val(prostor_id.text,soba,err);
              if err=0 then ListaGostovVSobi(Tekociobrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,prijavaID);
            end;
  end;
end;

procedure TdlgSelitevObrata.VALUTA_IDExit(Sender: TObject);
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
    {  ov2.caption:=oznaka;
      ov3.caption:=oznaka;
      if ValutaDajatveSIT_prm then begin
        TekocaValutaTT := VodilnaValuta_prm;
        ov2.caption:=SIT_str;
        ov3.caption:=SIT_str;
      end
      else
        TekocaValutaTT := TekocaValuta;  !!!!!!}
    end;
  end else begin
      MessageDlg(PrevedenTekst('Vnešeni znaki niso številke!'),mtError,[mbOk],0);
      ActiveControl:=Valuta_id;
      Valuta_id.SelectAll;
  end;
end;

procedure TdlgSelitevObrata.VALUTA_IDKeyDown(Sender: TObject;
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
                ov2.caption:=oznaka;
                ov3.caption:=oznaka;
                TekocaValuta:=sifra;
                if ValutaDajatveSIT_prm then begin
                  TekocaValutaTT := VodilnaValuta_prm;
                  ov2.caption:=SIT_str;
                  ov3.caption:=SIT_str;
                end
                else
                  TekocaValutaTT := TekocaValuta;
              end;
            end;
  end;
end;

procedure TdlgSelitevObrata.STORITEV_IDExit(Sender: TObject);
var Vrednost,err:Integer;
    OsnCena : Double;

  procedure PostaviDajatve;
  begin
    {!!! fiksno postavi 1 in 2; kontroliraj ustrezno valuto !!!}

    if ZahtevaDajatve_prm AND (Dajatev1_id.text='') then begin
      dajatev1_id.text:=IntToStr(SifraDajatve1_prm);
      Dajatev1.text:=NazivStoritve(4,SifraDajatve1_prm);
      Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,
                                  4,SifraDajatve1_prm,TekocaValutaTT,DatumCenika,Dajatev1_ai);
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

begin
  if not FTestiraj then Exit;
  if ActiveControl=VALUTA_ID then Exit;
  Val(Storitev_id.text,Vrednost,err);
  if err=0 then begin
    Storitev.text:=NazivStoritve(3,Vrednost);
    if(Storitev.text='')then begin
      MessageDlg(PrevedenTekst('Vnešena številka bivanja ne obstaja!'),mtError,[mbOk],0);
      ActiveControl:=Storitev_Id;
      Storitev_Id.SelectAll;
    end else begin
      if (PrviStor_ai=Storitev_ai) then begin
        if (MessageDlg(PrevedenTekst('Ali obdržim isto ceno iz prejšnjega obrata?'),mtConfirmation,[mbYes,mbNo],0)=mrYes) then
          PrviStor_ai := 0
        else
          Storitev_ai := 0;
      end;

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
        MessageDlg(PrevedenTekst('Izbrano bivanja ne obstaja v ceniku!'),mtError,[mbOk],0);
        ActiveControl:=Storitev_Id;
        Storitev_Id.SelectAll;
      end
      else begin
        OsnovaBivanja:=OsnovnaCenaBivanja(Storitev_ai,TekocaValuta);
        DolocisteviloPaketov;

        if OsnovaBivanja=0 then begin
          if MessageDlg(PrevedenTekst('Osnovna cena bivanja je 0,00! Nadajujem?'),mtConfirmation,[mbYes,mbNo],0)=mrNo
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
    MessageDlg(PrevedenTekst('Vnešeni znaki niso številke!'),mtError,[mbOk],0);
    ActiveControl:=Storitev_Id;
    Storitev_Id.SelectAll;
  end;
end;

procedure TdlgSelitevObrata.STORITEV_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var vrstastor,stor,ceni_ai,Valuta,TipPr:Longint;
    cena:Double;
begin
  vrstastor := 0; stor := 0;
  try
    TipPr:=strtoint(tip_prostor_id.text);
  except
    TipPr:=0;
  end;

  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(3,         { 3 - BIVANJE }
                          SifraPogodbe,
                          TekociObrat,
                          TekocaValuta,
                          TipPr,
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

procedure TdlgSelitevObrata.DAJATEV1_IDExit(Sender: TObject);
var Vrednost,err,cen_ai:Integer;
begin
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
      MessageDlg(PrevedenTekst('Vnešena številka dajatve ne obstaja!'),mtError,[mbOk],0);
      ActiveControl:=Dajatev1_Id;
      Dajatev1_Id.SelectAll;
    end else begin
      Daj1Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,4,vrednost,TekocaValutaTT,DatumCenika,cen_ai);
      if Cen_ai=0 then begin
        MessageDlg(PrevedenTekst('Izbrana dajatev ne obstaja v ceniku!'),mtError,[mbOk],0);
        ActiveControl:=Dajatev1_Id;
        Dajatev1_Id.SelectAll;
      end
      else begin
        Dajatev1_ai:=cen_ai;
        CenaDajatve1.text:=FormatFloat('##,###,##0.00',Daj1Cena);
      end;
    end;
  end else begin
    MessageDlg(PrevedenTekst('Vnešeni znaki niso številke!'),mtError,[mbOk],0);
    ActiveControl:=Dajatev1_Id;
    Dajatev1_Id.SelectAll;
  end;
end;

procedure TdlgSelitevObrata.DAJATEV1_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var vrstastor,stor,ceni_ai,Valuta:Longint;
    cena:Double;
begin
  vrstastor := 0; stor := 0;
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(4,         { 4 - DAJATVE }
                          IND_CENIK{SifraPogodbe},
                          TekociObrat,
                          TekocaValutaTT, 0,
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

procedure TdlgSelitevObrata.STORITEV_IDChange(Sender: TObject);
begin
  storitev.text:='';
  cenastoritve_b.text:='0,00';
end;

procedure TdlgSelitevObrata.DAJATEV1_IDChange(Sender: TObject);
begin
  dajatev1.text:='';
  cenadajatve1.text:='0,00';
end;

procedure TdlgSelitevObrata.DAJATEV2_IDChange(Sender: TObject);
begin
  dajatev2.text:='';
  cenadajatve2.text:='0,00';
end;

procedure TdlgSelitevObrata.DAJATEV2_IDExit(Sender: TObject);
var Vrednost,err,cen_ai:Integer;
begin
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
      MessageDlg(PrevedenTekst('Vnešena številka dajatve ne obstaja!'),mtError,[mbOk],0);
      ActiveControl:=Dajatev2_Id;
      Dajatev2_Id.SelectAll;
    end else begin
      if Dajatev1_id.text=Dajatev2_id.text then begin
        MessageDlg(PrevedenTekst('Vnešena številka dajatve se ponavlja!'),mtError,[mbOk],0);
        ActiveControl:=Dajatev2_Id;
        Dajatev2_Id.SelectAll;
      end else begin
        Daj2Cena:=CenaStoritveNaDan(IND_CENIK{SifraPogodbe},TekociObrat,4,vrednost,TekocaValutaTT,DatumCenika,cen_ai);
        if Cen_ai=0 then begin
          MessageDlg(PrevedenTekst('Izbrana dajatev ne obstaja v ceniku!'),mtError,[mbOk],0);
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
    MessageDlg(PrevedenTekst('Vnešeni znaki niso številke!'),mtError,[mbOk],0);
    ActiveControl:=Dajatev2_Id;
    Dajatev2_Id.SelectAll;
  end;
end;

procedure TdlgSelitevObrata.DAJATEV2_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var vrstastor,stor,ceni_ai,Valuta:Longint;
    cena:Double;
begin
  vrstastor := 0; stor := 0;
  case key of
    VK_F2 : begin
              Key:=0;
              if IzberiStoritevCenika(4,         { 4 - DAJATVE }
                          IND_CENIK{SifraPogodbe},
                          TekociObrat,
                          TekocaValutaTT, 0,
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

procedure TdlgSelitevObrata.FormActivate(Sender: TObject);
begin
  FTestiraj := True;
end;

procedure TdlgSelitevObrata.FormCreate(Sender: TObject);
begin
  with cbObrat do
    begin
      Items.Assign(SeznamObratov);
      ItemIndex := PozicijaObrata(TekociObrat);
    end;

  if not TipPrograma_prm then begin
    Label31.Visible := false;
    TIP_PROGRAM_ID.Visible := false;
    tip_program.Visible := false;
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

  ov1.Caption := SIT_str;
  ov2.Caption := SIT_str;
  ov3.Caption := SIT_str;
end;

procedure TdlgSelitevObrata.cbObratChange(Sender: TObject);
begin
  try
    Globals.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

Function CenaSPopustom(ZacCena:Double):Double;
begin
  {if dlgSelitevObrata.PopustOds>0 then begin
    Result:=ZacCena-(ZacCena*dlgPrijave.PopustOds/100);
  end else} Result:=ZacCena;
end;

Function CenaBivAllPopusti(ZacCena:Double):Double;
var CenaDajatev:Double;
begin
  Result:=ZacCena;

  {if dlgPrijave.AgPopust<>0 then
    Result := Result - (Result*dlgPrijave.AgPopust/100);

  if dlgPrijave.PopustOds<>0 then begin
    cenadajatev:=OsnovnaCenaDajatevIzBivanja(dlgPrijave.Storitev_ai,TekocaValuta);
    Result := Result - ((Result-CenaDajatev)*dlgPrijave.PopustOds/100);
  end; }
end;

Function CenaBivSPopustom(ZacCena:Double):Double;
var CenaDajatev:Double;
begin
  {if dlgSelitevObrata.PopustOds>0 then begin
    cenadajatev:=OsnovnaCenaDajatevIzBivanja(dlgPrijave.Storitev_ai,TekocaValuta);
    Result:=ZacCena-((ZacCena-CenaDajatev)*dlgPrijave.PopustOds/100);
  end else} Result:=ZacCena;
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

procedure TdlgSelitevObrata.PostaviPorociloZaKuhinjo;
var
  Z,K,V, ZZ,KK,VV,
  SifraZ,SifraK,SifraV:Integer;
begin
  DolociObrokeStoritve(Storitev_ai,Z,K,V,SifraZ,SifraK,SifraV);
  ZZ := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),1,1));
  KK := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),2,1));
  VV := StrToInt(copy(dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),3,1));

  Z := ZZ; K := KK; V := VV;

  dmSQL.Query('select STS_AKT from STORITEV where VRSTA_STORITVE=2 '+
                ' and STORITEV_ID='+IntToStr(SifraZ),'dbRecepc');

  if not dmSQL.Prazno then
    dmPremestitve.Flambe := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;

  if not FNovaPrijava then begin
    dmSql.query('SELECT DIETA,DIETA_ID FROM PRIJAVA_OBROKI '+
                'WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                 ' AND DATUM='+FormatSQLDate(dmprijave.tblPrijaveDAT_PRI.value)+
                 ' AND PRIJAVA_ID='+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger), 'DBRECEPC');

    if not dmSQL.Prazno then begin
      dmPremestitve.Dieta := dmSQL.SQL.FieldByName('DIETA').AsInteger;
      dmPremestitve.DietaID := dmSQL.SQL.FieldByName('DIETA_ID').AsInteger;
    end;
  end;

  PobrisiPorociloKuhinji(PrviObrat,dmprijave.tblPrijaveDAT_PRI.value,dmprijave.tblPrijavePRIJAVA_ID.asinteger);

  if FNovaPrijava OR (Int(PrviPrihod)=Int(dmPrijave.tblPrijaveDAT_PRI.value)) then
    PrirediDanPrihoda(DmPrijave.TblPrijaveTIP_OBROK_P.asstring,Z,K,V);

  if Int(dmprijave.tblPrijaveDAT_ODH.value) > Int(dmprijave.tblPrijaveDAT_PRI.value) then
    ZapisiPorociloKuhinji(Tekociobrat,
                          Int(dmprijave.tblPrijaveDAT_PRI.value),
                          Int(dmprijave.tblPrijaveDAT_PRI.value),
                          dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                          StrToInt(prostor_id.text),Z,K,V,SifraZ,SifraK,SifraV,
                          dmPremestitve.Dieta,dmPremestitve.Flambe,dmPremestitve.DietaID, 0,0);

  if (Int(dmprijave.tblPrijaveDAT_ODH.value) - Int(dmprijave.tblPrijaveDAT_PRI.value)) > 1 then
    ZapisiPorociloKuhinji(Tekociobrat,
                          Int(dmprijave.tblPrijaveDAT_PRI.value)+1,
                          Int(dmprijave.tblPrijaveDAT_ODH.value)-1,
                          dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                          StrToInt(prostor_id.text),ZZ,KK,VV,SifraZ,SifraK,SifraV,
                          dmPremestitve.Dieta,dmPremestitve.Flambe,dmPremestitve.DietaID, 0,0);

  Z := ZZ; K := KK; V := VV;
  PrirediDanOdhoda(DmPrijave.TblPrijaveTIP_OBROK_O.asstring,Z,K,V);
  ZapisiPorociloKuhinji(Tekociobrat,
                        Int(dmprijave.tblPrijaveDAT_ODH.value),
                        Int(dmprijave.tblPrijaveDAT_ODH.value),
                        dmprijave.tblPrijavePRIJAVA_ID.asinteger,
                        StrToInt(prostor_id.text),Z,K,V,SifraZ,SifraK,SifraV,
                        dmPremestitve.Dieta,dmPremestitve.Flambe,dmPremestitve.DietaID, 0,0);
end;

procedure TdlgSelitevObrata.DolociSaldoZaPrenos;
var
  SaldoVred,KoristiVred : Double;
  PlacaVred,PopustVred : Double;

  function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;
  begin
    Result := Cena_SIT;

    if (Cena_SIT = 0) AND (Cena_VLT <> 0) then begin
      try
        if EuroAktiven_prm then   { euro - teèajnica }
          Result := Cena_VLT / dmTecaji.VrniTec(Datum,1, Valuta)
        else
          Result := Cena_VLT * dmTecaji.VrniTec(Datum,1, Valuta);
      except
      end;
    end;
  end;

  function PrijavaJeNosilec(Prijava : LongInt) : boolean;
  begin
    sqlRacun.Close;
    sqlRacun.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacun.Open;

    Result := not (sqlRacun.Eof AND sqlRacun.Bof);
    {sqlRacun.Close;}
  end;

{  function PrijavaJePovezana(Prijava : LongInt) : boolean;
  begin
    sqlRacunPrij.Close;
    sqlRacunPrij.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacunPrij.Open;

    Result := not (sqlRacunPrij.Eof AND sqlRacunPrij.Bof);

    sqlRacunPrij.Close;
  end;  }

  procedure DolociKoriscenoVrednost(Prijava : LongInt);

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
      DatumPrijDo := Int(sqlPrijava['DAT_KON']);

      if DatumPrijOd < Int(TekociPrihod) then
        DatStorOd := DatumPrijOd
      else
        DatStorOd := Int(TekociPrihod);

      if (sqlPrijava['STATUS'] = 'A') AND (sqlPrijava['PRIJAVLJEN'] = 'D') then
        DatStorDo := Int(TekociPrihod)
      else begin
        if DatumPrijDo < Int(TekociPrihod) then
          DatStorDo := DatumPrijDo
        else
          DatStorDo := Int(TekociPrihod);
      end;

      Result := DatStorDo - DatStorOd;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,Cena : Double;
    begin
      Koliko := KolicinaStoritve;

      Cena := Tolarska_Cena(sqlPrijavaCENA_SIT.AsFloat,
                            sqlPrijavaCENA_VLT.AsFloat,
                            sqlPrijavaVALUTA_ID.AsInteger,
                            Date);

      if Koliko<>0 then
        KoristiVred := KoristiVred + (Koliko * Cena);

    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;                           {DatumZadnjegaObracuna(PrviObrat)}
    begin
      if (sqlPrijava['DAT_ZAC'] < (Int(TekociPrihod)+1)) then begin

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
    sqlPrijava.Close;

  end;

  procedure DolociPlacanoVrednost(Prijava : LongInt);
  begin
    PlacaVred := 0;
    PopustVred := 0;


    sqlRacun.First;

    while not sqlRacun.EOF do begin

      {if (tblRacuni['DATUM_RACUNA'] < DatumDo) then begin}

        PlacaVred := PlacaVred + (sqlRacunZNESEK_RACUNA.AsFloat -
                                  sqlRacunDOLG_RACUNA.AsFloat);
        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
           (not Je_v_EvroObdobju(sqlRacunOBRAT_ID.AsInteger,sqlRacunDATUM_RACUNA.Value)) then
          PlacaVred := PlacaVred / 239.64;

        PopustVred := PopustVred + (sqlRacunVR_PROC_POPUST_1.AsFloat +
                                    sqlRacunZNESEK_POPUST_1.AsFloat +
                                    sqlRacunVR_PROC_POPUST_2.AsFloat +
                                    sqlRacunZNESEK_POPUST_2.AsFloat +
                                    sqlRacunVR_PROC_POPUST_3.AsFloat +
                                    sqlRacunZNESEK_POPUST_3.AsFloat +
                                    sqlRacunVR_PROC_POPUST_4.AsFloat +
                                    sqlRacunZNESEK_POPUST_4.AsFloat);
        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
           (not Je_v_EvroObdobju(sqlRacunOBRAT_ID.AsInteger,sqlRacunDATUM_RACUNA.Value)) then
          PopustVred := PopustVred / 239.64;


      {end;}

      sqlRacun.Next;
    end;
  end;

  function NovaPozicija_plac(Racun,Zapored:Integer):Integer;
  begin
    Result := 1;
    dmSQL.Query('select Max(POZICIJA) as POZICIJA from RACUNI_PLACILA'+
                ' where RACUN_ID='+IntToStr(Racun)+
                  ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
      Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
  end;

  procedure VpisiSaldoZaPrenos(Obrat : Integer; Saldo : Double);
  var
    Pozicija : Integer;
    Saldo_str : string;
  begin
    try
      str(Saldo:16:5,Saldo_str);
      Pozicija := NovaPozicija_plac(0,0);

      dmSQL.Exec('insert into RACUNI_PLACILA '+
                 '(RACUN_ID,RACUN_ZAP,POZICIJA,TIP_PLACILO_ID,'+
                  'ZNESEK,NETO_ZNESEK,DEVIZNI_ZNESEK,DEVIZNI_NETO_ZNESEK,VALUTA_ID,'+
                  'PROVIZIJA,STATUS,DATUM_PLAC,OBRAT_ID,OSEBA_ID) '+
                 'values ('+IntToStr(0)+','+
                            IntToStr(0)+','+
                            IntToStr(Pozicija)+','+
                            IntToStr(PlaciloPrenos_prm)+','+
                            Saldo_str+','+
                            Saldo_str+','+
                            Saldo_str+','+
                            Saldo_str+','+
                            IntToStr(VodilnaValuta_prm)+','+
                            IntToStr(0)+','+
                            IntToStr(1)+','+
                            FormatSQLDateTime(Now)+','+
                            IntToStr(Obrat)+','+
                            IntToStr(TekocaOseba)+')', 'dbRecepc');
    except
    end;
  end;

begin         { DolociSaldoZaPrenos }
  KoristiVred := 0;
  PlacaVred := 0;
  PopustVred := 0;

  DolociKoriscenoVrednost(TekocaPrijava);

  if PrijavaJeNosilec(TekocaPrijava) then
    DolociPlacanoVrednost(TekocaPrijava);

  sqlPrijava.Close;
  sqlRacun.Close;

  SaldoVred := KoristiVred - PlacaVred - PopustVred;

  VpisiSaldoZaPrenos(PrviObrat,SaldoVred);
  VpisiSaldoZaPrenos(TekociObrat,-SaldoVred);

end;

function NacinObracunaStoritve(TG_ID : LongInt) : LongInt;
begin
  Result := 0;
  dmSQL.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST'+
              ' where TIP_GOST.TIP_GOST_ID = '+IntToStr(TG_ID), 'DBRECEPC');

  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
end;


procedure PrenesiChipKarticoGostu(Vpisi : boolean; ID, Sifra : integer);
var
  Cenik_ai, ObracStor, Valuta : LongInt;
  Cena : Double;
  Tekst : string;
begin
  if PisiVingCard_prm OR PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
     PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm then begin

    if not Vpisi then begin
      if ID = 1 then begin
        if Prevedi_prm then
          Tekst := 'Potvrdi upis dodatne usluge "Chip kartica" gostu!'
        else
          Tekst := 'Potrdi vpis dodatne storitve "Chip kartica" gostu?';
      end
      else begin
        if Prevedi_prm then
          Tekst := 'Potvrdi upis dodatne usluge "Chip kartica 2" gostu!'
        else
          Tekst := 'Potrdi vpis dodatne storitve "Chip kartica 2" gostu?';
      end;

      Vpisi := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
    end;

    if not Vpisi then Exit;

    Valuta := VodilnaValuta_prm;
    Cena := CenaStoritveNaDan(IND_CENIK,TekociObrat,Dodatne,Sifra,Valuta,DatumCenika, Cenik_ai);

    ObracStor := NacinObracunaStoritve(dmprijave.tblPrijaveTIP_GOST_ID.AsInteger);

    TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
    DmPremestitve.ZapisiVPremestitve(-1,0,0,0,0,IND_CENIK,
                                     Dodatne, Sifra, Cenik_ai,
                                     Cena, 1,0,'N',
                                     Now,Now,ObracStor,
                                     0,0,0,0,0,Valuta,'','D', 0,TekociObrat,0,0,0, 0,0,0);
  end;
end;

function TdlgSelitevObrata.PodatkiOK : boolean;
var
  TipPr,Prostorid:LongInt;
  tip,status,nadstropje:integer;
  OK : boolean;
  Lega : string;
begin
  Result := true;

  if TekociObrat = PrviObrat then begin
    MessageDlg(PrevedenTekst('OBRAT NI SPREMENJEN!'),mtError,[mbOk],0);
    ActiveControl := cbObrat;
    Result := false;
  end;

  if Result then begin
    TipPr:=strtoint(tip_prostor_id.text);
    ProstorId:=strtoint(prostor_id.text);

    Result := SobaObstaja(TekociObrat,VrstaProstor,ProstorId,tip,status,nadstropje,Lega);
    if Result then
      Result := TipPr=tip;

    if not Result then
      ActiveControl := PROSTOR_ID;

  end;

  if Result then
    if (PrviStor_ai=Storitev_ai) AND (MessageDlg(PrevedenTekst('Ali obdržim isto ceno iz prejšnjega obrata?'),mtConfirmation,[mbYes,mbNo],0)<>mrYes) then begin
      ActiveControl := STORITEV_ID;
      Result := false;
    end;


end;

procedure TdlgSelitevObrata.PotrditevPremestitve;
var Sql1:TFDQuery;
    TipPr,Prostorid:LongInt;
    CenaDajatve,CenaDodStor:Double;
    NaDan,M_Z,StevecKolicine:integer;
    Opis,PriimekInIme:string;
    Z,K,V,SifraZ,SifraK,SifraV:Integer;
    SM_Z,SM_K,SM_V : integer;
    ZakleniPTT : boolean;
    K1, K2 : boolean;
    DatumOd : TDateTime;

  function PodajDatumDo(VS:integer) : TdateTime;
  begin
    dmSQL.Query('select Max(DAT_ZAC) as DAT_ZAC from PREMESTITEV '+
                ' where PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                      ' AND VRSTA_STORITVE='+IntToStr(VS)+
                      ' AND STATUS='+#39+'B'+#39,'DBRECEPC');
                      //dat_zac>='28dec17'

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DAT_ZAC').AsDateTime <> 0) AND
       (dmSQL.SQL.FieldByName('DAT_ZAC').AsDateTime<TekociOdhod) then
      Result := dmSQL.SQL.FieldByName('DAT_ZAC').AsDateTime
    else
      Result := TekociOdhod;
  end;

  procedure RazbijPrijavoNaDneve;
  begin
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select PREMESTITEV_ID from PREMESTITEV '+
                ' where PRIJAVA_ID = '+IntToStr(TekocaPrijava)+
                      ' and VRSTA_STORITVE in (3,4)'+
                      ' and DAT_KON - trunc(DAT_ZAC) > 1 '+
                      ' and STATUS = '+#39+'A'+#39),'DBRECEPC');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PREMESTITEV_ID').AsInteger <> 0) then begin

      dmStor_Cenik.sqlRazbijPrijDnevi.Close;
      dmStor_Cenik.sqlRazbijPrijDnevi.ParamByName('P_Id').AsInteger := TekocaPrijava;
      dmStor_Cenik.sqlRazbijPrijDnevi.ParamByName('Zap_Id').AsInteger := TekocaPremestitev;
      dmStor_Cenik.sqlRazbijPrijDnevi.ParamByName('DatObr').AsDateTime := DatumObracuna;

      dmStor_Cenik.sqlRazbijPrijDnevi.ExecSQL;

      if dmStor_Cenik.sqlRazbijPrijDnevi.RowsAffected > 0 then begin
        dmsql.exec(KonvertSQL.Prevedi_SQL(
                   'delete from PREMESTITEV '+
                    ' where PRIJAVA_ID = '+IntToStr(TekocaPrijava)+
                      ' and VRSTA_STORITVE in (3,4)'+
                      ' and DAT_KON - trunc(DAT_ZAC) > 1 '+
                      ' and STATUS = '+#39+'A'+#39),'DBRECEPC');

        if TekociOdhod = DatumObracuna then
          dmsql.exec(KonvertSQL.Prevedi_SQL(
                     'UPDATE PREMESTITEV SET STATUS = '+#39+'A'+#39+
                     ' WHERE DAT_KON='+FormatSQLDate(TekociOdhod) +
                       ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava)),'DBRECEPC');

      end;

      TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
    end;
  end;


  procedure PodajObroke_SM(S_Ai : Integer);
  begin
    SM_Z := 0;
    SM_K := 0;
    SM_V := 0;
//    if VrstaStor=3 then begin
      dmStor_cenik.sqlObroki_SM.Close;
      dmStor_cenik.sqlObroki_SM.ParamByName('Cenik_ai').AsInteger := S_ai;
      dmStor_cenik.sqlObroki_SM.Open;
      if not (dmStor_cenik.sqlObroki_SM.Eof AND dmStor_cenik.sqlObroki_SM.Bof) then begin
        SM_Z := dmStor_cenik.sqlObroki_SMKUHINJA_ID.AsInteger;
        SM_K := dmStor_cenik.sqlObroki_SMKUHINJA_ID_K.AsInteger;
        SM_V := dmStor_cenik.sqlObroki_SMKUHINJA_ID_V.AsInteger;
      end;
      dmStor_cenik.sqlObroki_SM.Close;
//    end;
  end;

  function PodajObroke_SM_drugiObrat : boolean;
  begin
    Result := false;
    dmSql.query('select C.CENIK_AI '+
                 ' from PREMESTITEV P '+
                      ' left outer join CENIK C on C.OBRAT_ID = '+inttostr(Tekociobrat)+
                                             ' and C.POGODBA_ID = P.POGODBA_ID '+
                                             ' and C.STORITEV_ID = P.STORITEV_ID '+
                                             ' and C.VRSTA_STORITVE = P.VRSTA_STORITVE '+
                                             ' and P.DAT_ZAC between C.DAT_VELJ_OD and C.DAT_VELJ_DO '+
                ' where P.PRIJAVA_ID = '+IntToStr(dmprijave.tblPrijavePRIJAVA_ID.asinteger) +
                  ' and P.VRSTA_STORITVE = 3 '+
                  ' and P.STATUS = ''A''', 'DBRECEPC');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CENIK_AI').AsInteger<>0) then begin
      PodajObroke_SM(dmSQL.SQL.FieldByName('CENIK_AI').AsInteger);
      Result := true;
    end;

  end;


//  procedure PodajObroke_SM;
//  begin
//    dmsql.query('select OBROKI from STORITEV where vrsta_storitve=5 and STORITEV_ID='+IntToStr(FstoritevId),'DBRECEPC');
//    if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('OBROKI').AsString <> '') then begin
//      Curr_Obroki := dmsql.sql.fieldbyname('OBROKI').AsString;
//
//      PostaviStrMestoStoritve(TekociObrat,FVrstaStoritve,FstoritevId, SM);
//      if SM<>0 then begin
//        if (Copy(Curr_Obroki,1,1)='1') then begin
//          Curr_Kol_Z := FKolicina;
//          Curr_SM_Z := SM;
//        end
//        else begin
//          Curr_Kol_Z:= 0;
//          Curr_SM_Z := 0;
//        end;
//
//        if (Copy(Curr_Obroki,2,1)='1') then begin
//          Curr_Kol_K := FKolicina;
//          Curr_SM_K := SM;
//        end
//        else begin
//          Curr_Kol_K:= 0;
//          Curr_SM_K := 0;
//        end;
//
//        if (Copy(Curr_Obroki,3,1)='1') then begin
//          Curr_Kol_V := FKolicina;
//          Curr_SM_V := SM;
//        end
//        else begin
//          Curr_Kol_V:= 0;
//          Curr_SM_V := 0;
//        end;
//      end;
//    end;
//  end;



var
  Korekcija_cene_VR :double;
  VrstaPr : integer;
begin
{  DmPremestitve.ZapisiVPremestitve
  (Èez_koliko_dni,Tip_Prostora,ProstorId,Jezik,PogodbaId,VrstaStoritve,StoritevId,CenikAi,
  CenaZaVnos,Kolicina,status,Datum_zacetka,Datum_konca,PopustId,Procent_popusta); }

  if not PodatkiOK then begin
    {btnOk.ModalResult := mrNone;}
    Exit;
  end;


  try
    if Oracle AND (Transaction_prm OR TransactionSelitev_prm) then begin
      dmSQL.Exec('COMMIT', 'dbRecepc');
      dmBazeROS.dbRecepcija.Commit;

      if dmBazeRos.DBRECEPCIJA.InTransaction then
        dmBazeRos.DBRECEPCIJA.Commit;
    end;
  except
  end;

  if Oracle AND TransactionSelitev_prm then
    dmBazeRos.DBRECEPCIJA.StartTransaction;
TRY
  {dodloèimo tekoèo premestitev}
  TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
  PriimekInIme:=Podatki1.text;
  {Odstranimo premestitve planirane naprej}
  {BrisiStatusB(TekocaPrijava);}
  {èe se je spremenilo bivanje ali valuta potem briši dodatne in zdr storitve}
  if not((PrvoBivanje=StrToInt(Storitev_id.text))and(PrvaValuta=StrToInt(Valuta_id.text)))then
    BrisiDodatneStoritve(TekocaPrijava,PrvoBivanje_ai,trunc(TekociPrihod)+1);
  {èe se je skrajšalo bivanje potem briši presežene dodatne in zdr storitve}
  if (PrvoBivanje=StrToInt(Storitev_id.text))and(PrvaValuta=StrToInt(Valuta_id.text))and
     (trunc(TekociOdhod)<trunc(PrviOdhod))then
    BrisiDodatneStoritve(TekocaPrijava,PrvoBivanje_ai,trunc(TekociOdhod)+1);


  M_Z:=SifraSpola;
  TipPr:=strtoint(tip_prostor_id.text);
  ProstorId:=strtoint(prostor_id.text);


  if DnevneCene_prm then begin
    RazbijPrijavoNaDneve;

    if TekociOdhod = DatumObracuna then  // današnji odhod
      DatumOd := DatumObracuna
    else
      DatumOd := DatumObracuna+1;


    if (TekociOdhod = DatumObracuna) OR
       ( (PrvoBivanje = StrToInt(Storitev_id.text)) and
         (PrvaValuta = StrToInt(Valuta_id.text)) and
         (PrviStoritev_ai = Storitev_ai) )  then begin          // sprememba samo prostora

      if PodajObroke_SM_drugiObrat then begin
        dmsql.exec('UPDATE PREMESTITEV SET OBRAT_ID = '+IntToStr(TekociObrat)+
                                        ', TIP_PROSTOR_ID = '+IntToStr(TipPr)+
                                        ', PROSTOR_ID = '+IntToStr(ProstorId)+
                                        ', OSEBA_ID = case when OSEBA_ID = OBRAT_ID then '+IntToStr(TekociObrat)+' else OSEBA_ID end '+
                                        ', KUHINJA_ID = '+IntToStr(SM_Z)+
                                        ', KUHINJA_ID_K = '+IntToStr(SM_K)+
                                        ', KUHINJA_ID_V = '+IntToStr(SM_V)+
                   ' WHERE DAT_KON >= '+FormatSQLDate(DatumOd) +
                     ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
      end
      else
        dmsql.exec('UPDATE PREMESTITEV SET OBRAT_ID = '+IntToStr(TekociObrat)+
                                        ', TIP_PROSTOR_ID = '+IntToStr(TipPr)+
                                        ', PROSTOR_ID = '+IntToStr(ProstorId)+
                                        ', OSEBA_ID = case when OSEBA_ID = OBRAT_ID then '+IntToStr(TekociObrat)+' else OSEBA_ID end '+
                   ' WHERE DAT_KON >= '+FormatSQLDate(DatumOd) +
                     ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
    end
    else begin

      with dmStor_Cenik do begin
        // Bivanje
        PodajObroke_SM(Storitev_ai);
        Korekcija_cene_VR := Vrednost_TT_V_CENI(TekocaPrijava);

        sqlUpdatePRIJ_Dnevni.Close;
        sqlUpdatePRIJ_Dnevni.ParamByName('P_Id').AsInteger := TekocaPrijava;
        sqlUpdatePRIJ_Dnevni.ParamByName('DatOd').AsDateTime := Trunc(DatumOd);

        sqlUpdatePRIJ_Dnevni.ParamByName('ObrId').AsInteger := TekociObrat;
        sqlUpdatePRIJ_Dnevni.ParamByName('TP_Id').AsInteger := TipPr;
        sqlUpdatePRIJ_Dnevni.ParamByName('Prostor_Id').AsInteger := ProstorId;

        sqlUpdatePRIJ_Dnevni.ParamByName('PogId').AsInteger := SifraPogodbe;
        sqlUpdatePRIJ_Dnevni.ParamByName('VS').AsInteger := 3;
        sqlUpdatePRIJ_Dnevni.ParamByName('Sid').AsInteger := StrToInt(Storitev_Id.text);
        sqlUpdatePRIJ_Dnevni.ParamByName('ValId').AsInteger := TekocaValuta;

        sqlUpdatePRIJ_Dnevni.ParamByName('Pop_Id').AsInteger := PopustId;
        sqlUpdatePRIJ_Dnevni.ParamByName('Pop_ods').AsFloat := PopustOds;
        sqlUpdatePRIJ_Dnevni.ParamByName('PopAg_ods').AsFloat := AgPopust;
        sqlUpdatePRIJ_Dnevni.ParamByName('Korekcija_cene').AsFloat := Korekcija_cene_VR;

        sqlUpdatePRIJ_Dnevni.ParamByName('Obroki').AsString := dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex);
        sqlUpdatePRIJ_Dnevni.ParamByName('SM_Z').AsInteger := SM_Z;
        sqlUpdatePRIJ_Dnevni.ParamByName('SM_K').AsInteger := SM_K;
        sqlUpdatePRIJ_Dnevni.ParamByName('SM_V').AsInteger := SM_V;


        sqlUpdatePRIJ_Dnevni.ExecSQL;

        // TT   !!!!!! deluje samo za 1 TT
        sqlUpdatePRIJ_Dnevni.Close;
        sqlUpdatePRIJ_Dnevni.ParamByName('P_Id').AsInteger := TekocaPrijava;
        sqlUpdatePRIJ_Dnevni.ParamByName('DatOd').AsDateTime := Trunc(DatumOd);

        sqlUpdatePRIJ_Dnevni.ParamByName('ObrId').AsInteger := TekociObrat;
        sqlUpdatePRIJ_Dnevni.ParamByName('TP_Id').AsInteger := TipPr;
        sqlUpdatePRIJ_Dnevni.ParamByName('Prostor_Id').AsInteger := ProstorId;

        sqlUpdatePRIJ_Dnevni.ParamByName('PogId').AsInteger := IND_CENIK;
        sqlUpdatePRIJ_Dnevni.ParamByName('VS').AsInteger := 4;
        sqlUpdatePRIJ_Dnevni.ParamByName('Sid').AsInteger := StrToInt(Dajatev1_Id.text);
        sqlUpdatePRIJ_Dnevni.ParamByName('ValId').AsInteger := TekocaValuta;

        sqlUpdatePRIJ_Dnevni.ParamByName('Pop_Id').AsInteger := 0;
        sqlUpdatePRIJ_Dnevni.ParamByName('Pop_ods').AsFloat := 0;
        sqlUpdatePRIJ_Dnevni.ParamByName('PopAg_ods').AsFloat := 0;
        sqlUpdatePRIJ_Dnevni.ParamByName('Korekcija_cene').AsFloat := 0;

        sqlUpdatePRIJ_Dnevni.ParamByName('Obroki').AsString := '';
        sqlUpdatePRIJ_Dnevni.ParamByName('SM_Z').AsInteger := 0;
        sqlUpdatePRIJ_Dnevni.ParamByName('SM_K').AsInteger := 0;
        sqlUpdatePRIJ_Dnevni.ParamByName('SM_V').AsInteger := 0;

        sqlUpdatePRIJ_Dnevni.ExecSQL;
      end;

    end;
  end
  else begin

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


  //          dmsql.exec('UPDATE PREMESTITEV SET PROSTOR_ID = '+IntToStr(Soba)+
  //                     ' WHERE PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger)+
  //                       ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');


    {  Zapis Bivanja }
    if trunc(TekociPrihod)=DatumObracuna
      then DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,JezikId,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                            CenaBivAllPopusti(OsnovaBivanja),0,0,'A',TekociPrihod,PodajDatumDo(3),skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                            dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),'D', 0,TekociObrat,0,0,0, 0,0,0)
      else DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,JezikId,SifraPogodbe,3,StrToInt(Storitev_Id.text),Storitev_Ai,
                                            CenaBivAllPopusti(OsnovaBivanja),0,0,'B',TekociPrihod,PodajDatumDo(3),skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,
                                            dmPremestitve.ObrokiOdIndeksa(cbObroki.ItemIndex),'D', 0,TekociObrat,0,0,0, 0,0,0);
  {  Zapis Dajatev 1 }
    if not((Dajatev1_Id.text='')or(Dajatev1_Id.text='0'))then
     if trunc(TekociPrihod)=DatumObracuna
      then DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,JezikId,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,Daj1Cena,0,0,'A',TekociPrihod,PodajDatumDo(4),skupinskinacinobracuna,0,0,0,0,0,TekocaValutaTT,'','D', 0,TekociObrat,0,0,0, 0,0,0)
      else DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,JezikId,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev1_Id.text),Dajatev1_Ai,Daj1Cena,0,0,'B',TekociPrihod,PodajDatumDo(4),skupinskinacinobracuna,0,0,0,0,0,TekocaValutaTT,'','D', 0,TekociObrat,0,0,0, 0,0,0);
  {  Zapis Dajatev 2 }
    if not((Dajatev2_Id.text='')or(Dajatev2_Id.text='0'))then
     if trunc(TekociPrihod)=DatumObracuna
      then DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,JezikId,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,Daj2Cena,0,0,'A',TekociPrihod,PodajDatumDo(4),skupinskinacinobracuna,0,0,0,0,0,TekocaValutaTT,'','D', 0,TekociObrat,0,0,0, 0,0,0)
      else DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,JezikId,IND_CENIK{SifraPogodbe},4,StrToInt(Dajatev2_Id.text),Dajatev2_Ai,Daj2Cena,0,0,'B',TekociPrihod,PodajDatumDo(4),skupinskinacinobracuna,0,0,0,0,0,TekocaValutaTT,'','D', 0,TekociObrat,0,0,0, 0,0,0);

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
           ( (sql1.fieldbyname('VRSTA_STORITVE').asinteger=6) OR {èe je ena zdravstvena}
             ((sql1.fieldbyname('VRSTA_STORITVE').asinteger=5)AND(CenaDodStor=0)) )
            then begin
              if sql1.fieldbyname('VRSTA_STORITVE').asinteger=6 then
                NaDan := DmPremestitve.NaTretjiDan(Fdolzinapaketa)
              else
                NaDan := Fdolzinapaketa;
              DmPremestitve.ZapisiVPremestitve(NaDan,0,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,TekociObrat,0,0,0, 0,0,0);
            end
            else DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {TekociPrihod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            TekociPrihod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,TekociObrat,0,0,0, 0,0,0);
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
            ( (sql1.fieldbyname('VRSTA_STORITVE').asinteger=6) OR {èe je ena zdravstvena}
              ((sql1.fieldbyname('VRSTA_STORITVE').asinteger=5)AND(CenaDodStor=0)) )
             then begin
               if sql1.fieldbyname('VRSTA_STORITVE').asinteger=6 then
                 NaDan := DmPremestitve.NaTretjiDan(Fdolzinapaketa)
               else
                 NaDan := Fdolzinapaketa;
               DmPremestitve.ZapisiVPremestitve(NaDan,0,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,TekociObrat,0,0,0, 0,0,0);
             end
             else DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            (sql1.fieldbyname('KOLICINA').asinteger),
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,TekociObrat,0,0,0, 0,0,0);
        stevecKolicine:=StevecKolicine+1;
       end;

       if (OstaneDni>0) AND (sql1.fieldbyname('KOLICINA').asinteger=Dni) then begin
         DmPremestitve.ZapisiVPremestitve(0,0,TipPr,ProstorId,JezikId,SifraPogodbe,
                            sql1.fieldbyname('VRSTA_STORITVE').asinteger,
                            sql1.fieldbyname('STORITEV_ID').asinteger,
                            sql1.fieldbyname('SES_CENIK_AI').AsInteger,
                            CenaSPopustom(CenaDodStor),
                            OstaneDni,
                            sql1.fieldbyname('IZPIS_DANE').AsInteger,'N',
                            {PrviOdhod+((steveckolicine)*FdolzinaPaketa),TekociOdhod,}
                            PrviOdhod+((steveckolicine)*Fdolzinapaketa),
                            TekociOdhod-((strtoint(kolicina.text)-steveckolicine-1)*Fdolzinapaketa),
                            skupinskinacinobracuna,0,PopustId,PopustOds,0,AgPopust,TekocaValuta,'','D', Storitev_Ai,TekociObrat,0,0,0, 0,0,0);
       end;

       sql1.next;
     end;
     sql1.free;
  end;

{ Sprememba datumna in obrata trajajoèim dodatnim storitvam }
  dmsql.exec(KonvertSQL.Prevedi_SQL(
             'UPDATE PREMESTITEV SET DAT_KON='+FormatSQLDate(TekociOdhod)+
                  ', OBRAT_ID='+IntToStr(TekociObrat)+
                  ', OSEBA_ID=decode(OSEBA_ID,OBRAT_ID,'+IntToStr(TekociObrat)+',OSEBA_ID) '+
             ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
             ' AND (VRSTA_STORITVE = ' + IntToStr(Dodatne) +
               ' OR VRSTA_STORITVE = ' + IntToStr(Zdr_stor) + ')' +
             ' and NVL(OBLIKA_STORITVE,0) = 1 ' +
             ' AND STATUS='+#39+'A'+#39),'DBRECEPC');

  dmsql.exec(KonvertSQL.Prevedi_SQL(
             'UPDATE PREMESTITEV SET OBRAT_ID='+IntToStr(TekociObrat)+
                                  ', OSEBA_ID=decode(OSEBA_ID,OBRAT_ID,'+IntToStr(TekociObrat)+',OSEBA_ID) '+
             ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
             ' AND (VRSTA_STORITVE = ' + IntToStr(Dodatne) +
               ' OR VRSTA_STORITVE = ' + IntToStr(Zdr_stor) + ')' +
             ' and NVL(OBLIKA_STORITVE,0) = 1 ' +
             ' and DAT_KON>'+FormatSQLDate(DatumObracuna)+
             ' AND STATUS='+#39+'N'+#39),'DBRECEPC');


{ Sprememba obrata današnjim dodatnim storitvam }
  dmsql.exec(KonvertSQL.Prevedi_SQL(
             'UPDATE PREMESTITEV SET OBRAT_ID='+IntToStr(TekociObrat)+
                                  ', OSEBA_ID=decode(OSEBA_ID,OBRAT_ID,'+IntToStr(TekociObrat)+',OSEBA_ID) '+
             ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
             ' and VRSTA_STORITVE >= ' + IntToStr(Dodatne) +
             ' and DAT_ZAC >= ' + FormatSQLDateTime(Date+1) +
             ' and NVL(OBLIKA_STORITVE,0) = 0 '),'DBRECEPC');


{  Sprememba statusa prostora! èe se je prostor spremenil}
  ZakleniPTT := false;
  if not(PrvaSoba=ProstorId) then begin

    if AliJeSobaPrazna(PrviObrat,PrvaSoba) then begin
      VrstaPr := VrstaProstora(PrviObrat,Prvasoba);
      PostaviStatusSobe(PrviObrat,VrstaPr,Prvasoba,StatusSobeOdjava_prm, false);
      ZakleniPTT := true;
    end;
    VrstaPr := VrstaProstora(TekociObrat,ProstorId);
    PostaviStatusSobe(TekociObrat,VrstaPr,ProstorId,1, false);
  end;
{  Inverti èe se je prostor spremenil oz. datumska sprememba}
  {if not(PrvaSoba=ProstorId) then begin}
  VrstaPr := VrstaProstora(TekociObrat,ProstorId);
  if VrstaPr = 0 then begin
    Invert_Zasedi_ST ( PrviObrat,0,PrviTipPr,PrvaSoba,TekociPrihod,PrviOdhod,0,1,M_Z);
    Invert_Zasedi_ST ( TekociObrat,0,TipPr,ProstorId,TekociPrihod,TekociOdhod,1,1,M_Z);
  end;
  {end else begin
    if TekociOdhod<PrviOdhod then
      Invert_Zasedi_ST ( TekociObrat,0,PrviTipPr,PrvaSoba,TekociOdhod,PrviOdhod,0,1,M_Z);
    if TekociOdhod>PrviOdhod then
      Invert_Zasedi_ST ( TekociObrat,0,PrviTipPr,PrvaSoba,PrviOdhod,TekociOdhod,1,1,M_Z);
  end;}
{  Poroèilo kuhinji }
  PostaviPorociloZaKuhinjo;

{  kronologija }
  opis:='VPIS SELITVE GOSTA  -P:'+dmprijave.tblPrijavePRIJAVA_ID.asstring+' -'+PriimekInIme+' -S:'+STORITEV_ID.text;
  dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,Opis);

                     {Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                      ImeGosta,ImeStor : string;
                      DatumOd,DatumDo : TDateTime;}
  if SpremeniGostaKartPrijOK(TekociObrat,TekocaPrijava,
                            dmPrijave.TblPrijaveGost_Id.Value,
                            dmPrijave.tblPrijaveSKUPINA_ID.asInteger,
                            PrvaSoba, ProstorId,Storitev_Ai,
                            PriimekInIme,Storitev.Text,
                            TekociPrihod,TekociOdhod,
                            dmPrijave.tblPrijaveTIP_GOST_ID.asInteger,
                            dmPrijave.tblPrijavePLACILO_ID.AsInteger, K1, K2) then begin
    if SifChipKart_prm<>0 then
      PrenesiChipKarticoGostu(false, 1, SifChipKart_prm);
    if K2 AND (SifChipKart2_prm<>0) then
      PrenesiChipKarticoGostu(false, 2, SifChipKart2_prm);
  end;


  if ZakleniPTT then
    dmCheckPTT.ZakleniTelefon(PrvaSoba,PrviObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger, true)
  else if PyTV_ChOutVsiGosti_prm then
    dmCheckPTT.ZakleniTelefon(PrvaSoba,PrviObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger, false);

  dmCheckPTT.SprostiTelefon(ProstorId,TekociObrat,dmprijave.tblPrijavePRIJAVA_ID.AsInteger);

  dmPrijave.tblPrijaveDAT_PRI.value := PrviPrihod;
  {dmPrijave.tblPrijave.Edit;}
  dmPrijave.tblPrijaveOBRAT_ID.value := TekociObrat;
//  dmPrijave.tblPrijaveDATUM_SPREMEMBE.Value := now;
  dmPrijave.tblPrijave.post;

  if Oracle AND TransactionSelitev_prm then
    dmBazeRos.DBRECEPCIJA.Commit;

  if Facility then
    dmCheckPTT.ZapisiFacility(1, dmprijave.tblPrijavePRIJAVA_ID.AsInteger,0, ProstorId,ProstorId);


  DolociSaldoZaPrenos;


  if eTurizem_prm then
    dmGosti.Obdelaj_eTurizem_podatke(2, dmprijave.tblPrijavePRIJAVA_ID.AsInteger, DmPrijave.TblPrijaveGost_Id.Value, 0);


  TekociObrat := PrviObrat;

EXCEPT
  if Oracle AND TransactionSelitev_prm then
    dmBazeRos.DBRECEPCIJA.RollBack;
  MessageDlg(PrevedenTekst('Zapis premestitve ni uspel! Ponovi premestitev.'),mtError,[mbOk],0);
END;

  close;
{  inherited;  }
end;


procedure TdlgSelitevObrata.btnOkClick(Sender: TObject);
begin
  PotrditevPremestitve;
end;

procedure TdlgSelitevObrata.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if dmPrijave.tblPrijave.State <> dsBrowse then
    dmPrijave.tblPrijave.Cancel;

  TekociObrat := PrviObrat;
end;

procedure TdlgSelitevObrata.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

end.
