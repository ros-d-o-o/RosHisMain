unit FormDodaj_Placilo;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, wwdblook, Mask, DB, DBCtrls, Math, ExtCtrls;

type
  TfrmDodaj_Placilo = class(TForm)
    pnlZnesek: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    lblCrta: TLabel;
    DBEditZnesek: TDBEdit;
    DBLCombVrstaPlac: TwwDBLookupCombo;
    DBEditValuta: TDBEdit;
    DBEditZnes: TDBEdit;
    EditValuta: TEdit;
    pnlPartner: TPanel;
    Label4: TLabel;
    DBEditPartner: TDBEdit;
    DBNazivPartnerja: TDBEdit;
    pnlStevilka: TPanel;
    Label5: TLabel;
    DBEditStevilka: TDBEdit;
    ed_VK: TEdit;
    pnlDatum: TPanel;
    Label3: TLabel;
    btnRazdeli: TSpeedButton;
    lblRazdeli: TLabel;
    DBEdit1: TDBEdit;
    pnlRezervacija: TPanel;
    Label9: TLabel;
    Label10: TLabel;
    DBEdit2: TDBEdit;
    pnlHit: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label11: TLabel;
    DBEditSM: TDBEdit;
    DBEdit3: TDBEdit;
    DBEditLikv: TDBEdit;
    DBEdit5: TDBEdit;
    DBEditSN: TDBEdit;
    DBEdit7: TDBEdit;
    DBEditVR: TDBEdit;
    DBEdit6: TDBEdit;
    pnlDN: TPanel;
    Label12: TLabel;
    DBEditDN: TDBEdit;
    DBEdit8: TDBEdit;
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    pnlKoponi: TPanel;
    Label13: TLabel;
    DBEditKupon: TDBEdit;
    DBEdit9: TDBEdit;
    btnCirajKartico: TSpeedButton;
    btnPrintQMBills: TSpeedButton;
    btnCheckStatusMBills: TSpeedButton;
    { Private declarations }
    procedure FormActivate(Sender: TObject);
    procedure DBLCombVrstaPlacExit(Sender: TObject);
    procedure DBEditZnesekKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BtnOKClick(Sender: TObject);
    procedure BtnCancelClick(Sender: TObject);
    procedure btnCheckStatusMBillsClick(Sender: TObject);
    procedure DBEditPartnerExit(Sender: TObject);
    procedure DBEditZnesekExit(Sender: TObject);
    function KontrolaZneseka_OK(Sender: TObject) : boolean;
    function KontrolaPartner_OK(Sender: TObject) : boolean;
    function KontrolaRezervacija_OK(Sender: TObject) : boolean;
    function KontrolaRacun_Avans_OK(Sender: TObject) : boolean;
    function KontrolaStavilka_OK(Sender: TObject) : boolean;
    function KontrolaStavilkaBona_OK(Sender: TObject) : boolean;
    function KontrolaAkcija_OK(Sender: TObject) : boolean;
    function KontrolaVR_OK(Sender: TObject) : boolean;
    function KontrolaSM_OK(Sender: TObject) : boolean;
    function KontrolaLikv_OK(Sender: TObject) : boolean;
    function KontrolaSN_OK(Sender: TObject) : boolean;
    function KontrolaDN_OK(Sender: TObject; pozor : boolean) : boolean;
    procedure PodajKreditorja(Sender: TObject);
    procedure PodajRezervacijo(Sender: TObject);
    procedure PodajVrstoReklame(Sender: TObject);
    procedure PodajStrMesto(Sender: TObject);
    procedure PodajLikvidator(Sender: TObject);
    procedure PodajStatNalog(Sender: TObject);
    procedure PodajDelovniNalog(Sender: TObject);
    procedure PodajKupon(Sender: TObject);
    procedure PodajDobroimetje(Sender: TObject);
    procedure VstaviKreditorja(Sender: TObject);
    procedure PodajSQLKreditorja(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBLCombVrstaPlacChange(Sender: TObject);
    procedure DBLCombVrstaPlacEnter(Sender: TObject);
    procedure btnRazdeliClick(Sender: TObject);
    procedure DBEditStevilkaExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEditPartnerEnter(Sender: TObject);
    procedure DBEditVRExit(Sender: TObject);
    procedure DBEditSMExit(Sender: TObject);
    procedure DBEditLikvExit(Sender: TObject);
    procedure DBEditSNExit(Sender: TObject);
    procedure DBEditDNExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBEditStevilkaKeyPress(Sender: TObject; var Key: Char);
    procedure ed_VKKeyPress(Sender: TObject; var Key: Char);
    procedure DBEditZnesekEnter(Sender: TObject);
    procedure DBEditKuponExit(Sender: TObject);
    procedure btnCirajKarticoClick(Sender: TObject);
    procedure btnPrintQMBillsClick(Sender: TObject);
  private
    mBillsTransactionId: String;
    mBillsCacheId:Integer;
    Metoda,TipPart,Curr_Plac_id,Curr_Pop_id,KuponCheck : Integer;
    EMA_kartica : boolean;
    ValutaOznaka : string;
    RezId,PozicId,RezPart_id : LongInt;
    RezOseba : string;
//    TecajValute : Double;
    procedure ObdelajDeviznoPlacilo(direkt : boolean);
    procedure PostaviZnesek;
    procedure Obdelaj_EMA;
    procedure Obdelaj_ICE;
    function Partner_OK(Tip, Stevilka : LongInt; var Procent : Double; var RP, UJP : Integer) : boolean;
    procedure RazbijNiz(Niz : string);
    function PrivilegePopust_OK : boolean;
  public
    { Public declarations }
    AutoCeki,AutoAvans,AutoAvansDelni : boolean;
    AutoAvansPozic : integer;
  end;

var
  frmDodaj_Placilo: TfrmDodaj_Placilo;

implementation

uses DataOdjava, FrmPartnerOracle, DataSQL, OdjavaGlob, Global_params,
  FormDodajPartner, DataTecaji, DataStor_Cenik, DataPartner, AppGlob,
  EmaConst, FormOdjava, FormObroki, UnitListeREC,
  UnitKonvertSQL, UnitPrevod, FormNosilec, FormBallyGost, DataKronologija,
  DataKartPrij, UmBills, FormQR_mBill, FormStylesRcp, ICE5500EcrMain;

{$R *.dfm}

procedure PostaviVidnostMenjav;
begin
  with frmDodaj_Placilo,dmOdjava do begin
    if (not DeviznaPlacila_prm) OR
       (tblRacuni_placVALUTA_ID.AsInteger = 0) OR
       (tblRacuni_placVALUTA_ID.AsInteger = VodilnaValuta_prm) then begin
      lblCrta.Visible := false;
      DBEditZnes.Visible := false;
      EditValuta.Visible := false;
    end
    else begin
      lblCrta.Visible := true;
      DBEditZnes.Visible := true;
      EditValuta.Visible := true;
    end;
  end;
end;

function PlaciloJeZaAvans(Sif : integer) : boolean;
var
  Sif_S,Avansi_S : string;
begin
  result := false;

  Sif_S := ','+IntToStr(Sif)+',';
  Avansi_S := ','+PlacilaZaAvans_prm+',';

  Result := Pos(Sif_S, Avansi_S) <> 0;
end;

procedure KontrolirajUJP(UJP : integer);
begin
  with frmDodaj_Placilo,dmOdjava do begin
    if (TipPart <> TipKreditor_prm) AND (NarocilnicaUJP_prm <> 0) then begin
      if (UJP = 1) AND (tblRacuni_placTIP_PLACILO_ID.AsInteger <> NarocilnicaUJP_prm) then begin
        MessageDlg('Partner UJP se ne ujema z izbrano vrsto plaèila!',mtError,[mbOk],0);
        tblRacuni_placTIP_PLACILO_ID.AsInteger := NarocilnicaUJP_prm;
      end;
      {else if (UJP <> 1) AND (tblRacuni_placTIP_PLACILO_ID.AsInteger = NarocilnicaUJP_prm) then begin
        MessageDlg('Plaèilo Naroèilnica UJP ni skaldna s tipom partnerja!',mtError,[mbOk],0);
      end;}
    end;
  end;
end;

procedure PostaviVidnostPanel;
var
  Procent : Double;
  RP, UJP : Integer;
begin
  with frmDodaj_Placilo,dmOdjava do begin
    Metoda := 1;
    TipPart := 0;
    EMA_kartica := false;
    ValutaOznaka := '';

    try
      dmSQL.Query('select TIP_PLACILO_ID,KNJ_SIFRA,METODA,TIP_PARTNER,ZAVEZANEC from PLACILO where TIP_PLACILO_ID='+
                  IntToStr(tblRacuni_placTIP_PLACILO_ID.AsInteger), 'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('TIP_PLACILO_ID').AsInteger=tblRacuni_placTIP_PLACILO_ID.AsInteger) then begin
        Metoda := dmSQL.SQL.FieldByName('METODA').AsInteger;
        TipPart := dmSQL.SQL.FieldByName('TIP_PARTNER').AsInteger;
        EMA_kartica := (TipPart = TipKreditor_prm) AND (dmSQL.SQL.FieldByName('KNJ_SIFRA').AsString = 'A');

        if (dmSQL.SQL.FieldByName('KNJ_SIFRA').AsString <> 'A') AND
           (dmSQL.SQL.FieldByName('KNJ_SIFRA').AsString <> '0') then
          ValutaOznaka := dmSQL.SQL.FieldByName('KNJ_SIFRA').AsString;
      end;

      {if (CurrZavezanec <> 99) AND
         (CurrZavezanec <> dmSQL.SQL.FieldByName('ZAVEZANEC').AsInteger) then begin}
      if (tblRacuni['TIP_PLACILO_ID'] <> Null) AND
         (tblRacuni['TIP_PLACILO_ID'] <> dmSQL.SQL.FieldByName('ZAVEZANEC').AsInteger) then begin
        if Prevedi_prm then
          SplosnaNapaka('NAPLATU NIJE MOGUÈE PODJELITE MEÐU RAÈUNOM I DOSTAVNICU!')
        else
          SplosnaNapaka('PLAÈILO NI MOŽNO DELITI MED DAVÈNIM ZAVEZANCEM IN NEZAVEZANCEM!');
        DBLCombVrstaPlac.SetFocus;
        DBLCombVrstaPlac.DropDown;
        Exit;
      end;

    except
    end;


    frmDodaj_Placilo.Height := 241;
    pnlStevilka.Height := 33;
    DBEditStevilka.ReadOnly := false;
    btnRazdeli.Enabled := false;
    btnRazdeli.Visible := false;
    lblRazdeli.Visible := false;

    case Metoda of
      1    : begin
               pnlDatum.Visible := false;
               pnlStevilka.Visible := false;
               pnlKoponi.Visible := false;
               pnlPartner.Visible := false;
               pnlRezervacija.Visible := false;
               pnlHit.Visible := false;
               pnlDN.Visible := false;
               if (dmOdjava.tblRacuni_plac.State = dsInsert) AND (tblRacuni_placPARTNER_ID.AsInteger <> 0) then begin
                 tblRacuni_plac['PARTNER_ID'] := 0;
                 tblRacuni_plac['STEVILKA'] := '';
               end;
             end;
      2,5,9,14,15,16: begin
               pnlKoponi.Visible := false;
               pnlPartner.Visible := false;
               pnlStevilka.Visible := true;
               ed_VK.Visible := DarilniBonDLL_prm and DBonVarnostnaKoda_prm and (Metoda = 5);
               btnCirajKartico.Visible := (Metoda=15) AND Dobroimetje_prm;
               btnCirajKartico.Left := 344;

               if (Metoda=16) AND mBillsAktiven_prm then begin
                 btnPrintQMBills.Visible := true;
                 btnCheckStatusMBills.Visible := true;
                 pnlStevilka.Height := 70;
                 DBEditStevilka.ReadOnly := true;
               end
               else begin
                 btnPrintQMBills.Visible := false;
                 btnCheckStatusMBills.Visible := false;
                 pnlStevilka.Height := 33;
                 DBEditStevilka.ReadOnly := false;
               end;

               pnlDatum.Visible := false;
               pnlRezervacija.Visible := false;
               pnlHit.Visible := false;
               pnlDN.Visible := false;
               if (dmOdjava.tblRacuni_plac.State = dsInsert) AND (tblRacuni_placPARTNER_ID.AsInteger <> 0) then begin
                 tblRacuni_plac['PARTNER_ID'] := 0;
                 tblRacuni_plac['STEVILKA'] := '';
               end;
             end;
      10: begin
               pnlKoponi.Top := 73;
               pnlKoponi.Visible := true;
               pnlPartner.Top := 106;
               pnlPartner.Visible := true;
               pnlPartner.Top := 139;
               pnlStevilka.Visible := true;
               ed_VK.Visible := DarilniBonDLL_prm and DBonVarnostnaKoda_prm and (Metoda = 5);
               pnlDatum.Visible := false;
               pnlRezervacija.Visible := false;
               pnlHit.Visible := false;
               pnlDN.Visible := false;
               if (dmOdjava.tblRacuni_plac.State = dsInsert) AND (tblRacuni_placPARTNER_ID.AsInteger <> 0) then begin
                 tblRacuni_plac['PARTNER_ID'] := 0;
                 tblRacuni_plac['STEVILKA'] := '';
               end;
               frmDodaj_Placilo.Height := 274;
             end;
      8,11,12 : begin
               pnlDatum.Visible := false;
               pnlStevilka.Visible := false;
               pnlKoponi.Visible := false;
               pnlPartner.Visible := false;
               pnlRezervacija.Visible := false;
               pnlHit.Visible := true;
               pnlDN.Visible := false;
               frmDodaj_Placilo.Height := 280;
             end;
      else   begin
               pnlKoponi.Visible := false;
               pnlPartner.Visible := true;
               pnlPartner.Top := 73;
               pnlStevilka.Visible := true;
               pnlRezervacija.Visible := false;
               pnlHit.Visible := false;
               pnlDatum.Visible := Metoda = 4;
               if pnlDatum.Visible then
                 frmDodaj_Placilo.Height := 274;

               pnlDN.Visible := Metoda = 7;

               if dmOdjava.tblRacuni_plac.State = dsInsert then begin
                 if pnlDatum.Visible then begin
                   Label3.Caption := 'Zapadlost';
                   tblRacuni_plac['DATUM_UPDATE'] := Date;
                   btnRazdeli.Enabled := true;
                   btnRazdeli.Visible := true;
                   lblRazdeli.Visible := true;
                 end;

                 if (TipPart = 1) {(TipPart <> TipKreditor_prm)} AND (tblRacuniPARTNER_ID.AsInteger<>0) then begin
                   tblRacuni_plac['PARTNER_ID'] := tblRacuniPARTNER_ID.AsInteger {StSkupine};
                   tblRacuni_plac['STEVILKA'] := PodajStevDokumentaIzRezervacije;
                   if Partner_OK(TipPart, tblRacuni_placPARTNER_ID.AsInteger, Procent, RP, UJP) then begin
                     if {(Recepcija_prm='CATEZ') and} (ProvizijaPog<>-1) AND (TipPart<>TipKreditor_prm) then
                       tblRacuni_placPROVIZIJA.AsFloat := ProvizijaPog
                     else
                       tblRacuni_placPROVIZIJA.AsFloat := Procent;

                     if tblRacuni['ROK_PLACILA'] = null then
                       tblRacuni['ROK_PLACILA'] := RP;

                     KontrolirajUJP(UJP);
                   end;
                 end
                 else if tblRacuni_placPARTNER_ID.AsInteger <> 0 then begin
                   tblRacuni_plac['PARTNER_ID'] := 0;
                   tblRacuni_plac['STEVILKA'] := '';
                 end;
               end;
             end;
    end;

    if not pnlDN.Visible then
      pnlDN.Visible := DelovniNalogVsaPlacila_prm;

// Igor 13.12.2013 >>
    if pnlDN.Visible AND (not (Metoda in [1,2,5,9,14,15,16])) then
// Igor 13.12.2013 <<
      frmDodaj_Placilo.Height := frmDodaj_Placilo.Height + 35;


    if PlacRezPanel_prm AND
      ( (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDZ_prm) OR
        (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDNZ_prm) OR
        (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDB_prm) OR
        PlaciloJeZaAvans(tblRacuni_placTIP_PLACILO_ID.AsInteger) ) then begin
      frmDodaj_Placilo.Height := frmDodaj_Placilo.Height + pnlRezervacija.Height;
      pnlRezervacija.Visible := true;
      pnlRezervacija.Top := 250;
    end;

    if (Recepcija_prm = 'KRKA_ZDR') AND
       ( (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDZ_prm) OR
         (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDNZ_prm) OR
         (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDB_prm) OR
         PlaciloJeZaAvans(tblRacuni_placTIP_PLACILO_ID.AsInteger) ) then begin

      pnlDatum.Visible := true;
      if pnlDatum.Visible then begin
        frmDodaj_Placilo.Height := frmDodaj_Placilo.Height + pnlDatum.Height;;

        Label3.Caption := 'Datum plaè.';
        if dmOdjava.tblRacuni_plac.State = dsInsert then
          tblRacuni_plac['DATUM_UPDATE'] := Date;
        btnRazdeli.Enabled := false;
        btnRazdeli.Visible := false;
        lblRazdeli.Visible := false;
      end;
    end;


    PostaviVidnostMenjav;
  end;
end;

procedure TfrmDodaj_Placilo.FormShow(Sender: TObject);
begin
  if dmOdjava.tblRacuni['TIP_PLACILO_ID'] = Null then
    dmOdjava.OdpriTabeloPlacil('0,1')
  else
    dmOdjava.OdpriTabeloPlacil(IntToStr(dmOdjava.tblRacuniTIP_PLACILO_ID.AsInteger));

  pnlZnesek.Enabled := true;
  pnlKoponi.Enabled := true;
  pnlPartner.Enabled := true;
  pnlStevilka.Enabled := true;
  BtnCancel.Enabled := true;
  ed_VK.Text := '';

  Curr_Plac_id := 0;
  Curr_Pop_id := 0;

// prenos iz FormActivate

  AutoCeki := false;
  AutoAvans := false;
  DBEditZnesek.ReadOnly := false;
  DBEditPartner.ReadOnly := false;

  if dmOdjava.tblRacuni_plac.State = dsInsert then begin
    pnlDatum.Visible := false;
    pnlStevilka.Visible := false;
    pnlKoponi.Visible := false;
    pnlPartner.Visible := false;
    pnlRezervacija.Visible := false;
    pnlHit.Visible := false;
    pnlDN.Visible := false;
    btnRazdeli.Enabled := false;
    btnRazdeli.Visible := false;
    lblRazdeli.Visible := false;
    frmDodaj_Placilo.Height := 241;
    pnlStevilka.Height := 33;
    DBEditStevilka.ReadOnly := false;

    DBLCombVrstaPlac.Enabled := true;
    DBLCombVrstaPlac.SetFocus;
    DBLCombVrstaPlac.DropDown;
//    TecajValute := 1;
    dmOdjava.tblRacuni_placTECAJ.AsFloat := 1;
    ValutaOznaka := '';
    PostaviVidnostMenjav;
  end
  else begin
    PostaviVidnostPanel;
    DBEditZnesek.SetFocus;
    DBLCombVrstaPlac.Enabled := false;
    DBEditZnesek.SelectAll;
  end;

end;

procedure TfrmDodaj_Placilo.FormActivate(Sender: TObject);
//var
//  ID_tip : integer;
begin
//  AutoCeki := false;
//  AutoAvans := false;
//  DBEditZnesek.ReadOnly := false;
//  DBEditPartner.ReadOnly := false;
//
//  if dmOdjava.tblRacuni_plac.State = dsInsert then begin
//    pnlDatum.Visible := false;
//    pnlStevilka.Visible := false;
//    pnlKoponi.Visible := false;
//    pnlPartner.Visible := false;
//    pnlRezervacija.Visible := false;
//    pnlHit.Visible := false;
//    pnlDN.Visible := false;
//    btnRazdeli.Enabled := false;
//    btnRazdeli.Visible := false;
//    lblRazdeli.Visible := false;
//    frmDodaj_Placilo.Height := 241;
//    pnlStevilka.Height := 33;
//    DBEditStevilka.ReadOnly := false;
//
//    DBLCombVrstaPlac.Enabled := true;
//    DBLCombVrstaPlac.SetFocus;
//    DBLCombVrstaPlac.DropDown;
////    TecajValute := 1;
//    dmOdjava.tblRacuni_placTECAJ.AsFloat := 1;
//    ValutaOznaka := '';
//    PostaviVidnostMenjav;
//  end
//  else begin
//    PostaviVidnostPanel;
//    DBEditZnesek.SetFocus;
//    DBLCombVrstaPlac.Enabled := false;
//    DBEditZnesek.SelectAll;
//
//   { with dmOdjava do
//      if (tblRacuni_placVALUTA_ID.AsInteger = 0) OR
//         (tblRacuni_placVALUTA_ID.AsInteger = VodilnaValuta_prm) then
//        TecajValute := 1
//      else begin
//        if DeviznaCena then
//          ID_tip := 1
//        else
//          ID_tip := 2;
//
//        TecajValute := dmTecaji.VrniTec(Date,ID_tip, tblRacuni_placVALUTA_ID.AsInteger);
//      end;  }
//  end;
end;

procedure TfrmDodaj_Placilo.DBLCombVrstaPlacEnter(Sender: TObject);
begin
  Curr_Plac_id := dmOdjava.tblRacuni_placTIP_PLACILO_ID.AsInteger;
  if Curr_Pop_id=-1 then
    Curr_Pop_id := 0
  else
    Curr_Pop_id := dmOdjava.tblRacuni_placPopust_id.AsInteger;
end;

procedure TfrmDodaj_Placilo.DBLCombVrstaPlacChange(Sender: TObject);
begin
{  if dmOdjava.tblRacuni_plac.State in [dsInsert,dsEdit] then
  if Popust_placila_prm AND (Curr_Pop_id>0) AND (Curr_Plac_id<>dmOdjava.wtblTip_placil['TIP_PLACILO_ID']) then begin
    frmOdjava.PobrisiPlacilo_Popust(Curr_Pop_id);
    with dmOdjava do
      if tblRacuni_plac.State = dsInsert then begin
        tblRacuni_plac['ZNESEK'] := tblRacuni['DOLG_RACUNA'];
        tblRacuni_plac['DEVIZNI_ZNESEK'] := tblRacuni['DOLG_RACUNA'];
      end;
    Curr_Pop_id := 0;
  end;  }
end;

function PrivilegijOK : boolean;
begin
  Result := not Prioriteta_prm;

  if (not Result) AND (AppGlob.Privilegiji <> '') then
    Result := (AppGlob.Privilegiji[1] = 'X') AND (AppGlob.Privilegiji[2] = 'X') AND (AppGlob.Privilegiji[3] = 'L');
   {Result := (AppGlob.Privilegiji[1] = 'X');{ OR
              (AppGlob.Privilegiji[1] = 'L');}
end;

function TfrmDodaj_Placilo.PrivilegePopust_OK : boolean;

  function VecGostovNaRacunu : boolean;
  begin
    Result := true;
    try
      dmSQL.Query('select count(prijava_id) as gostov from RACUN_PRIJAVE ' +
                  'where RACUN_ID = ' + IntToStr(dmOdjava.tblRacuni['RACUN_ID']) +
                  ' and STATUS<>3', 'dbRecepc');

      if (not dmSQL.SQL.Eof) AND
         (dmSQL.SQL.FieldByName('GOSTOV').AsInteger <> 0) then
        Result := true
      else
        Result := false;
    except
    end;
  end;

begin
  Result := false;

  with dmOdjava do begin

    if Bally_PP_ok_prm AND (tblRacuniTIP_PLACILO_ID.AsInteger = 0) AND (dmOdjava.wtblTip_placil['ZAVEZANEC']=0) AND
                           (tblRacuniPOPUST_ID_1.AsInteger=0) AND
                           (tblRacuniPOPUST_ID_2.AsInteger=0) AND
                           (tblRacuniPOPUST_ID_3.AsInteger=0) AND
                           (tblRacuniPOPUST_ID_4.AsInteger=0) then begin

      dmSQL.Query('select Count(RP.RACUN_ID) as CNT from RACUNI_PLACILA RP, PLACILO P '+
                  ' where RP.TIP_PLACILO_ID = P.TIP_PLACILO_ID '+
                    ' and P.METODA in (8,11,12) '+
                    ' and RP.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger) +
                    ' and RP.RACUN_ZAP= '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

      Result := not ( (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0) );

      if Result then begin
        if (BallyGost_id<>0) then begin
          if (dmOdjava.tblRacuni['CRM_ID'] = null) AND VecGostovNaRacunu then begin
            frmBallyGost.Panel1.Caption := 'Izbira gosta za dodelitev Privilege popust';
            frmBallyGost.Operac_PPop := true;
            Result := (frmBallyGost.ShowModal = mrOK) AND (dmOdjava.BallyGost_id <> 0);
          end
          else
            Result := true;
        end
        else begin
          if MessageDlg(PrevedenTekst('Èlani Privilege kluba so upravièeni do popustov. Ali gost ima Privilege kartico?'),
                      mtWarning,[mbYes,mbNo],0)=mrYes then begin
            frmBallyGost.Panel1.Caption := 'Izbira gosta za dodalitev Privilege popusta';
            frmBallyGost.Operac_PPop := true;
            Result := (frmBallyGost.ShowModal = mrOK) AND (dmOdjava.BallyGost_id <> 0);
          end
          else
            Result := false;
        end;
      end;
    end;

  end;
end;

function PopustId_od_NivoKlub : integer;
begin
  Result := 0;
  dmSQL.Query('select POPUST_ID from POPUST where Upper(PRIV_POP_ID) like '''+UpperCase(dmOdjava.BallyGost_Klub)+'''', 'dbRecepc');

  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;

  if Result=0 then
    MessageDlg(PrevedenTekst('Gost nima aktivnega Klubskega èlanstva! Uveljavljanje Privilege popustov ni možno!'),mtError,[mbOk],0);

{  if      UpperCase(dmOdjava.BallyGost_Klub) = 'SILVER' then Result := 35
  else if UpperCase(dmOdjava.BallyGost_Klub) = 'GOLD'   then Result := 36
  else if UpperCase(dmOdjava.BallyGost_Klub) = 'BLACK'  then Result := 37
  else    Result := 0; }
end;


procedure TfrmDodaj_Placilo.DBLCombVrstaPlacExit(Sender: TObject);
begin
  if ActiveControl = BtnCancel then
    Exit;

  with dmOdjava do begin
    if (tblRacuni_plac.State = dsInsert) AND (Recepcija_prm='CATEZ') then begin
      if ((tblRacuni_plac['TIP_PLACILO_ID'] = AvansDZ_prm) OR
          (tblRacuni_plac['TIP_PLACILO_ID'] = AvansDB_prm) OR
          (tblRacuni_plac['TIP_PLACILO_ID'] = AvansDNZ_prm)) AND (not PrivilegijOK) then begin
        DBLCombVrstaPlac.SetFocus;
        Exit;
      end;
    end;


    if Popust_placila_prm AND (Curr_Pop_id>0) AND (Curr_Plac_id<>dmOdjava.wtblTip_placil['TIP_PLACILO_ID']) then begin
      frmOdjava.PobrisiPlacilo_Popust(Curr_Pop_id);
      with dmOdjava do
        if tblRacuni_plac.State = dsInsert then begin
          tblRacuni_plac['ZNESEK'] := tblRacuni['DOLG_RACUNA'];
          tblRacuni_plac['DEVIZNI_ZNESEK'] := tblRacuni['DOLG_RACUNA'];
        end;
      Curr_Pop_id := 0;
    end;


    if (tblRacuni_plac.State = dsInsert) AND (PlaciloIntV_prm <> 0) AND
       (tblRacuni_placTIP_PLACILO_ID.AsInteger=PlaciloIntV_prm) then begin

      if JePlaciloRacuna(tblRacuni_placRACUN_ID.AsInteger,tblRacuni_placRACUN_ZAP.AsInteger, PlaciloIntV_prm) then begin
        if Prevedi_prm then
          SplosnaNapaka('NAPLATA JE VEÈ ODABRANA!')
        else
          SplosnaNapaka('PLAÈILO JE ŽE IZBRANO!');
        Curr_Pop_id := -1;
        tblRacuni_plac['TIP_PLACILO_ID'] := Defolt_placilo_prm;
        DBLCombVrstaPlac.SetFocus;
        DBLCombVrstaPlac.DropDown;
        Exit;
      end
      else if ((dmOdjava.tblRacuniPOPUST_ID_1.AsInteger <> 0) AND (dmOdjava.tblRacuniStatusPopusta_1.AsInteger < 98)) OR
              ((dmOdjava.tblRacuniPOPUST_ID_2.AsInteger <> 0) AND (dmOdjava.tblRacuniStatusPopusta_2.AsInteger < 98)) OR
              ((dmOdjava.tblRacuniPOPUST_ID_3.AsInteger <> 0) AND (dmOdjava.tblRacuniStatusPopusta_3.AsInteger < 98)) OR
              ((dmOdjava.tblRacuniPOPUST_ID_4.AsInteger <> 0) AND (dmOdjava.tblRacuniStatusPopusta_4.AsInteger < 98)) then begin
        if Prevedi_prm then
          SplosnaNapaka('Na raèunu je veè stavljen popust. OVA NAPLATA NIJE DOZVOLJA!')
        else
          SplosnaNapaka('Na raèunu je že podan popust. TO PLAÈILO NI DOVOLJENO!');
        Curr_Pop_id := -1;
        tblRacuni_plac['TIP_PLACILO_ID'] := Defolt_placilo_prm;
        DBLCombVrstaPlac.SetFocus;
        DBLCombVrstaPlac.DropDown;
        Exit;
      end;
    end;
  end;

  PostaviVidnostPanel;

  {if Popust_placila_prm AND (Curr_Pop_id<>0) AND (Curr_Plac_id<>dmOdjava.wtblTip_placil['TIP_PLACILO_ID']) then begin
    frmOdjava.PobrisiPlacilo_Popust(Curr_Pop_id);
    with dmOdjava do
      if tblRacuni_plac.State = dsInsert then begin
        tblRacuni_plac['ZNESEK'] := tblRacuni['DOLG_RACUNA'];
        tblRacuni_plac['DEVIZNI_ZNESEK'] := tblRacuni['DOLG_RACUNA'];
      end;
    Curr_Pop_id := 0;
  end;}


  if Popust_placila_prm AND (dmOdjava.tblRacuni_placPopust_id.AsInteger <> 0) AND (not dmOdjava.PlacBrezPop) then
    frmOdjava.ObdelajPlacilo_Popust(dmOdjava.tblRacuni_placPopust_id.AsInteger, 0)

  else if Bally_prm AND (dmOdjava.tblRacuni_placPopust_id.AsInteger = 0) AND PrivilegePopust_OK then begin
    dmOdjava.BallyGost_id_Old := dmOdjava.BallyGost_id;
    dmOdjava.tblRacuni['CRM_ID'] := dmOdjava.BallyGost_id;
    frmOdjava.ObdelajPlacilo_Popust(PopustId_od_NivoKlub, 0);
  end;


  if ValutaOznaka <> '' then
    ObdelajDeviznoPlacilo(true);

end;

procedure TfrmDodaj_Placilo.PodajKreditorja(Sender: TObject);
var Partner : LongInt;
begin
  with dmOdjava do
    if dmPartner.IzberiPartnerja(TipPart, Partner) then
      tblRacuni_plac['PARTNER_ID'] := Partner;
end;

procedure TfrmDodaj_Placilo.PodajRezervacijo(Sender: TObject);
var
  OK : boolean;
  RezZnesek : Double;

  function PotrdiPrenos : boolean;
  var
    Tekst : string;
  begin
    if Prevedi_prm then
      Tekst := 'Na rezervaciji je nekorišèana akontacija. Potvrdi prenos akontacije u raèun!'
    else
      Tekst := 'Na rezervaciji je neizkorišèana akontacija. Potrdi prenos akontacije v raèun!';
    Result := Application.MessageBox(PChar(PrevedenTekst(Tekst)), PChar(PrevedenTekst('Potrdi')),
                              MB_ICONINFORMATION+MB_YESNO) = IDYES;
  end;

  function PotrdiRezervacijo : boolean;
  var
    Tekst : string;
  begin
    if Prevedi_prm then
      Tekst := PrevedenTekst('Gost je prijavljen prema rezervacije. Potvdi izbiro!          ')+#13#13+
                   PrevedenTekst('  Rezervacija : ')    +IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger)+#13+
                   PrevedenTekst('  Ime gosta    : ')   +dmSQL.SQL.FieldByName('OSEBA').AsString+#13#13+
                   PrevedenTekst('  Od datuma   : ')    +DateToStr(dmSQL.SQL.FieldByName('OD').AsDateTime)+#13+
                   PrevedenTekst('  Do datuma   : ')    +DateToStr(dmSQL.SQL.FieldByName('DO').AsDateTime)+#13#13+
                   PrevedenTekst('  Avans           : ')+dmSQL.SQL.FieldByName('TIP_PLACILO').AsString +' '+
                                          FormatFloat('##,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat) + ' ' +
                                          dmSQL.SQL.FieldByName('OZNAKA').AsString+#13#13
    else
      Tekst := PrevedenTekst('Gost je prijavljen prek rezervacije. Potrdi izbiro!          ')+#13#13#13+
                   PrevedenTekst('  Rezervacija : ')    +IntToStr(dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger)+#13+
                   PrevedenTekst('  Ime gosta    : ')   +dmSQL.SQL.FieldByName('OSEBA').AsString+#13#13+
                   PrevedenTekst('  Od datuma   : ')    +DateToStr(dmSQL.SQL.FieldByName('OD').AsDateTime)+#13+
                   PrevedenTekst('  Do datuma   : ')    +DateToStr(dmSQL.SQL.FieldByName('DO').AsDateTime)+#13#13+
                   PrevedenTekst('  Avans           : ')+dmSQL.SQL.FieldByName('TIP_PLACILO').AsString +' '+
                                          FormatFloat('##,###,##0.00',dmSQL.SQL.FieldByName('ZNESEK').AsFloat) + ' ' +
                                          dmSQL.SQL.FieldByName('OZNAKA').AsString+#13#13;

    Result := Application.MessageBox(PChar(Tekst), PChar(PrevedenTekst('Potrdi')),
                              MB_ICONINFORMATION+MB_YESNO) = IDYES;
  end;

  function PotrdiDelniAvans : boolean;
  var
    Tekst : string;
  begin
    Tekst := 'Avans je v vrednosti '+FormatFloat('##,###,##0.00',RezZnesek)+#13#13#13+
             'Potrdi delno plaèilo?';
    
    Result := Application.MessageBox(PChar(Tekst), PChar(PrevedenTekst('Potrdi')),
                              MB_ICONINFORMATION+MB_YESNO) = IDYES;
  end;

begin
  with dmOdjava do begin
    OK := false;

    if StRezerv <> 0 then begin
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'SELECT R.REZERVACIJA_ID, R.OSEBA, R.SKUPINA, R.OD, R.DO, '+
                         'P.TIP_PLACILO, P.ZNESEK, P.OZNAKA, P.POZICIJA '+
                  'FROM ( '+
                    'SELECT distinct REZERVACIJA.REZERVACIJA_ID, '+
                                    'decode(nvl(REZERVACIJA.NAZIV_OSEBA,''''),'''',SUBSTR(REZERV_DOLOCILA.NAZIV_OSEBA,1,30),SUBSTR(REZERVACIJA.NAZIV_OSEBA,1,30)) Oseba, '+
                                    'PARTNER.NAZIV Skupina,REZERV_DOLOCILA.DATUM_ZAC Od, REZERV_DOLOCILA.DATUM_KON Do '+
                   ' FROM REZERV_DOLOCILA '+
                        ' join REZERVACIJA on REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                        ' left outer join PARTNER on PARTNER.PARTNER_ID = REZERVACIJA.PARTNER_ID '+
                   ' WHERE REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(StRezerv)+
                   ' ) R, '+
                   '(select RACUNI_PLACILA.REZERVACIJA_ID, RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.POZICIJA, '+
                           'PLACILO.TIP_PLACILO, RACUNI_PLACILA.DEVIZNI_ZNESEK as ZNESEK, VALUTA.OZNAKA '+
                     ' from RACUNI_PLACILA, PLACILO, VALUTA '+
                    ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                      ' and RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID '+
                      ' and nvl(RACUNI_PLACILA.STATUS,0) <> 3 '+
                      ' and nvl(RACUNI_PLACILA.RACUN_ID,0) = 0 '+
                      ' and nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) <> 0) P '+
                  ' where R.REZERVACIJA_ID = P.REZERVACIJA_ID'), 'dbRecepc');
//                  ' where R.REZERVACIJA_ID = P.REZERVACIJA_ID(+)'), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger=StRezerv) then begin

        if PotrdiRezervacijo then begin
          PozicId := dmSQL.SQL.FieldByName('POZICIJA').AsInteger;
          RezZnesek := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
          tblRacuni_plac['REZERVACIJA_ID'] := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
//          tblRacuni_placDATUM_UPDATE.AsDateTime := Date;
          OK := true;
        end;
      end;
    end;

    if not OK then begin
      if ListaRezervacij_Avans(-1,TekociObrat, RezId,PozicId,RezPart_id,RezOseba,RezZnesek) then begin
        tblRacuni_plac['REZERVACIJA_ID'] := RezId;
//        tblRacuni_placDATUM_UPDATE.AsDateTime := Date;
        OK := true;
      end;
    end;

    if OK AND (PozicId <> 0) AND PotrdiPrenos then begin
      tblRacuni_placDATUM_UPDATE.AsDateTime := Date;
      AutoAvans := true;
      AutoAvansPozic := PozicId;
      AutoAvansDelni := false;

      if (tblRacuni_placDEVIZNI_ZNESEK.AsFloat > 0) and (tblRacuni_placDEVIZNI_ZNESEK.AsFloat < RezZnesek) and PotrdiDelniAvans then
        AutoAvansDelni := true; 
      

      BtnCancelClick(Self);
    end
    else begin
      tblRacuni_plac['REZERVACIJA_ID'] := null;
    end;
  end;
end;

procedure TfrmDodaj_Placilo.PodajVrstoReklame(Sender: TObject);
var ID : LongInt;
    Naziv : string;
begin
  with dmOdjava do
    if ListaVrstaReklame(ID, Naziv) then
      tblRacuni_plac['VRSTA_REKLAME'] := ID;
end;

procedure TfrmDodaj_Placilo.PodajStrMesto(Sender: TObject);
var ID : LongInt;
    Naziv : string;
begin
  with dmOdjava do
    if ListaSTR_MEST_all(ID, Naziv) then
      tblRacuni_plac['STR_MESTO'] := ID;
end;

procedure TfrmDodaj_Placilo.PodajLikvidator(Sender: TObject);
var ID : LongInt;
    Naziv : string;
begin
  with dmOdjava do
    if ListaOsebja(ID_Nosilec_prm, ID, Naziv) then
      tblRacuni_plac['LIKVIDATOR'] := ID;
end;

procedure TfrmDodaj_Placilo.PodajStatNalog(Sender: TObject);
var ID : LongInt;
    Naziv : string;
begin
  with dmOdjava do
    if ListaStatisticniNalog(ID, Naziv) then
      tblRacuni_plac['STAT_NALOG'] := ID;
end;

procedure TfrmDodaj_Placilo.PodajDelovniNalog(Sender: TObject);
var ID,P_id : LongInt;
    Naziv : string;
begin
  with dmOdjava do begin
    if TipPart <> TipKreditor_prm then
      P_id := tblRacuni_placPARTNER_ID.AsInteger
    else
      P_id := 0;

    if ListaDelovniNalog(1, P_id, 0,0, ID, P_id, Naziv) then begin
      tblRacuni_plac['STAT_NALOG'] := ID;

//      if (TipPart <> TipKreditor_prm) {(tblRacuni_placPARTNER_ID.AsInteger=0)} and (P_id<>0) then
//        tblRacuni_placPARTNER_ID.AsInteger := P_id;
    end;
  end;
end;

procedure TfrmDodaj_Placilo.PodajKupon(Sender: TObject);
var ID,P_id,K_check : LongInt;
    Vred : Double;
    Naziv : string;
begin
  with dmOdjava do begin
    if TipPart <> TipKreditor_prm then
      P_id := tblRacuni_placPARTNER_ID.AsInteger
    else
      P_id := 0;

    if ListaKuponov(tblRacuni_placOBRAT_ID.AsInteger, P_id, ID, P_id, K_check, Vred) then begin
      tblRacuni_plac['VRSTA_REKLAME'] := ID;
      tblRacuni_placPARTNER_ID.AsInteger := P_id;
      DBEditPartner.ReadOnly := true;
      KuponCheck := K_check;
      if Vred <> 0 then begin
        tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Min(Vred, tblRacuni_placDEVIZNI_ZNESEK.AsFloat);
        DBEditZnesek.ReadOnly := true;
        PostaviZnesek;
      end
      else begin
        DBEditZnesek.ReadOnly := false;
      end;
      DBEditStevilka.SetFocus;
    end;
  end;
end;

procedure TfrmDodaj_Placilo.PodajDobroimetje(Sender: TObject);
var Vred : Double;
    Naziv, St_Kart : string;
begin
  with dmOdjava do begin
    if ListaDobroimetje(Naziv,St_Kart, Vred) then begin
      tblRacuni_plac['STEVILKA'] := Naziv;
      tblRacuni_plac['M_REF'] := St_Kart;
      if Vred <> 0 then begin
        tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Min(Vred, tblRacuni_placDEVIZNI_ZNESEK.AsFloat);
        DBEditZnesek.ReadOnly := true;
        PostaviZnesek;
      end
      else begin
        DBEditZnesek.ReadOnly := false;
      end;
      DBEditStevilka.SetFocus;
    end;
  end;
end;


procedure TfrmDodaj_Placilo.VstaviKreditorja(Sender: TObject);
var Partner : LongInt;
    OK : boolean;
begin
  with dmOdjava do
    if TipPart <> TipKreditor_prm then begin
      try
        if frmDodajPartner = nil then begin
          frmDodajPartner:=TfrmDodajPartner.create(self);
          Prevedi_formo(14, frmDodajPartner);
        end;

        Partner := tblRacuni_placPARTNER_ID.AsInteger;
        if Partner = 0 then
          OK := Glob_Partner_insert AND frmDodajPartner.VstaviPartnerja(TekociObrat,TekocaOseba, Partner)
        else
          OK := Glob_Partner_update AND frmDodajPartner.VsebinaVstaviPartnerja(TekociObrat,TekocaOseba, Partner);

        if OK then
          tblRacuni_plac['PARTNER_ID'] := Partner;
      finally
        frmDodajPartner.Free;
        frmDodajPartner:=Nil;
      end;
    end;
end;

procedure TfrmDodaj_Placilo.PodajSQLKreditorja(Sender: TObject);
var Partner : Integer;
begin
  with dmOdjava do
    try
      if FrmPartnerSQL = nil then begin
        FrmPartnerSQL:=TFrmPartnerSQL.create(self);
        Prevedi_formo(18, FrmPartnerSQL);
      end;

      if FrmPartnerSQL.IzbiraPartnerja(Partner) then
        tblRacuni_plac['PARTNER_ID'] := Partner;
    finally
      FrmPartnerSQL.Free;
      FrmPartnerSQL:=Nil;
    end;
end;

procedure TfrmDodaj_Placilo.ObdelajDeviznoPlacilo(direkt : boolean);
var
  Valuta,ID_tip : integer;
  Oznaka : string;
  Tec : Double;
  OK : boolean;
begin
  if DeviznaPlacila_prm then begin
    if dmOdjava.DeviznaCena then
      ID_tip := 1
    else
      ID_tip := 2;

    OK := false;
    if direkt then begin
      Valuta := dmTecaji.VrniValuta_ID(ValutaOznaka);
      Tec := dmTecaji.VrniTec(Date,ID_tip, Valuta);
      OK := Tec <> 0;
    end
    else
      OK := dmTecaji.IsciTec(Date,ID_tip,false, Tec,Valuta,Oznaka);

    if OK then begin
      dmOdjava.tblRacuni_placTECAJ.AsFloat := Tec;

      if EuroAktiven_prm then   { euro - teèajnica }
        dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsFloat := dmOdjava.tblRacuniDOLG_RACUNA.AsFloat * dmOdjava.tblRacuni_placTECAJ.AsFloat
      else
        dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsFloat := dmOdjava.tblRacuniDOLG_RACUNA.AsFloat / dmOdjava.tblRacuni_placTECAJ.AsFloat;

      dmOdjava.tblRacuni_placVALUTA_ID.AsInteger := Valuta;
      PostaviZnesek;
      DBEditZnesek.SelectAll;
    end;

    PostaviVidnostMenjav;
  end;
end;

procedure TfrmDodaj_Placilo.DBEditZnesekKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_F2     : if ActiveControl = DBEditPartner then
                  PodajKreditorja(Self)

                else if ActiveControl = DBEditZnesek then begin
                  if (Recepcija_prm <> 'CATEZ') then
                    ObdelajDeviznoPlacilo(false);
                end

                else if btnRazdeli.Enabled AND ((ActiveControl = DBEditStevilka) OR (ActiveControl = DBEdit1)) then
                  btnRazdeliClick(Self)

                else if ActiveControl = DBEditVR then
                  PodajVrstoReklame(Self)
                else if ActiveControl = DBEditSM then
                  PodajStrMesto(Self)
                else if ActiveControl = DBEditLikv then
                  PodajLikvidator(Self)
                else if ActiveControl = DBEditSN then
                  PodajStatNalog(Self)
                else if ActiveControl = DBEditDN then
                  PodajDelovniNalog(Self)
                else if (ActiveControl = DBEdit2) AND (dmOdjava.tblRacuni_plac.State = dsInsert) then
                  PodajRezervacijo(Self)
                else if (ActiveControl = DBEditKupon) then
                  PodajKupon(Self)
                else if (ActiveControl = DBEditStevilka) AND Dobroimetje_prm AND (Metoda=15) then
                  PodajDobroimetje(Self);

    VK_F4     : if NoviKreditor_prm AND (ActiveControl = DBEditPartner) then
                  VstaviKreditorja(Self);

    VK_F12    : if ActiveControl = DBEditPartner then
                  PodajSQLKreditorja(Self);

    VK_Escape : if BtnCancel.Enabled then begin
                  BtnCancelClick(Self);
                end;
  {  VK_RETURN : if (ActiveControl <> DBLCombVrstaPlac) then begin
                  BtnOKClick(Self);
                end;  }
  end;
end;

procedure TfrmDodaj_Placilo.btnCirajKarticoClick(Sender: TObject);
var
  St_kartice : string;
  Vred : double;
  Obstaja : boolean;
  Tekst, Naziv : string;
begin
  St_kartice := GetMetraKartica;
  with dmOdjava do
    if St_kartice<>'' then begin
      if PoisciDobroimetje(St_kartice,
                           dmOdjava.tblRacuni_placZNESEK.Value,
                           Vred, Obstaja, Naziv) then begin

        tblRacuni_plac['STEVILKA'] := Naziv;
        tblRacuni_plac['M_REF'] := St_kartice;
        if Vred <> 0 then begin
          tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Min(Vred, tblRacuni_placDEVIZNI_ZNESEK.AsFloat);
          DBEditZnesek.ReadOnly := true;
          PostaviZnesek;
        end
        else begin
          DBEditZnesek.ReadOnly := false;
        end;
        DBEditStevilka.SetFocus;
      end;
    end
    else
      MessageDlg(PrevedenTekst('Napaka pri branju kartice!'),mtError,[mbOk],0);

end;

procedure TfrmDodaj_Placilo.BtnOKClick(Sender: TObject);

  function Podatki_OK : boolean;
  begin
    Result := KontrolaZneseka_OK(Self) AND
              KontrolaAkcija_OK(Self) AND
              KontrolaPartner_OK(Self) AND
              KontrolaRezervacija_OK(Self) AND
              KontrolaRacun_Avans_OK(Self) AND
              KontrolaStavilka_OK(Self) AND
              KontrolaVR_OK(Self) AND
              KontrolaSM_OK(Self) AND
              KontrolaLikv_OK(Self) AND
              KontrolaSN_OK(Self) AND
              KontrolaDN_OK(Self, true) AND
              KontrolaStavilkaBona_OK(Self);
  end;

begin
  BtnOk.SetFocus;
  if Podatki_OK then begin
    Close;
    ModalResult := mrOK;
  end;
end;

procedure TfrmDodaj_Placilo.BtnCancelClick(Sender: TObject);
begin
  Close;
  ModalResult := mrCancel;
end;

procedure TfrmDodaj_Placilo.btnCheckStatusMBillsClick(Sender: TObject);
var
 Status:string;
begin
  if mBillsCacheId<>0 then begin
    status:=mBillsPreveriPlacilo(mBillsCacheId);
    if status='OK' then Begin
      dmOdjava.tblRacuni_placSTEVILKA.AsString:=mBillsTransactionId;
      dmOdjava.tblRacuni_placM_REF.AsString:=mBillsTransactionId;
      ShowMessage('Placano !');
      BtnOKClick(Self);
    End
    else
      ShowMessage('Napaka mBills '+status);
  end
  else
     ShowMessage('Napaka mBills - ni transakcije !');
end;
(* mBills todo
Pri izpisu/kreiranju ZOI
Function mBillsNaFurs(const mBillsRacunId:Integer; podrocje:string):string;
pri brisanju plaèila , pri storno raèuna (èe je 1 izmed plaèil mBills ==> se klièe storno
Function mBillsStorno(const mBillsRacunId:Integer;pZnesek:Currency;pM_ref:string;Podrocje:string):String;
*)
procedure TfrmDodaj_Placilo.btnPrintQMBillsClick(Sender: TObject);
Var
 Status:string;
begin
// Marjan-Igor kreiraj tblRacuniDOKUMENT_ID !!
  mBillsCacheId:=0;
  mBillsTransactionId:='';
  Status:=mBillsPripravi(dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsCurrency,
                         dmOdjava.tblRacuniRACUN_ID.AsInteger*100+dmOdjava.tblRacuniRACUN_ZAP.AsInteger,
                         'H',mBillsTransactionId,mBillsCacheId);
  if (status='') and (mBillsQrInit<>'') then begin
  // Marjan-Igor printQR
    try
      if frmQR_mBill = nil then begin
        frmQR_mBill:=TfrmQR_mBill.create(nil);
      end;
//     mBillsQrInit vsebina qr kode
      frmQR_mBill.Tiskaj_mBill(mBillsQrInit);

    finally
      frmQR_mBill.Free;
      frmQR_mBill:=Nil;
    end;

  end
  else
    ShowMessage('Napaka mBills '+status);
end;

function TfrmDodaj_Placilo.Partner_OK(Tip, Stevilka : LongInt; var Procent : Double; var RP, UJP : Integer) : boolean;
begin
  Result := false;
  Procent := 0;
  RP := 0;
  UJP := 0;

  try
    if Tip = TipKreditor_prm then begin

      if EMA_kartica then begin
        if KredKartica_KupecID_prm<>0 then
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select PARTNER_ID,PROVIZIJA,DOB_ROK_PLA,VRSTA_ERACUNA from PARTNER where PARTNER_ID='+IntToStr(Stevilka)), 'dbRecepc')
        else
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select PARTNER_ID,PROVIZIJA,DOB_ROK_PLA,VRSTA_ERACUNA from PARTNER where TIP_PARTNER='+IntToStr(Tip)+
                      ' AND PARTNER_ID='+IntToStr(Stevilka)), 'dbRecepc')
      end

      else if OmejitevKK_prm <> '' then
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select PARTNER_ID,PROVIZIJA,DOB_ROK_PLA,VRSTA_ERACUNA from PARTNER where NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+
                    ' AND PARTNER_ID in (' + OmejitevKK_prm + ') '+
                    ' AND PARTNER_ID='+IntToStr(Stevilka)), 'dbRecepc')
      else
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select PARTNER_ID,PROVIZIJA,DOB_ROK_PLA,VRSTA_ERACUNA from PARTNER where NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+
                    ' AND PARTNER_ID='+IntToStr(Stevilka)), 'dbRecepc');
    end
    else if (Tip in [5,8]) and KontrolaReprezentac_prm then
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select P.PARTNER_ID,P.PROVIZIJA,P.DOB_ROK_PLA,P.VRSTA_ERACUNA '+
                    'from PARTNER P, STR_MESTO A, STR_MESTO B '+
                   'where A.STR_MESTO_ID = '+IntToStr(dmOdjava.TekociObrat) +
                    ' and A.FIRMA = B.FIRMA '+
                    ' and P.OCE_PARTNER_ID = B.STR_MESTO_ID '+
                    ' and NVL(P.V_UPORABI,0)<>2 AND P.PARTNER_ID='+IntToStr(Stevilka)), 'dbRecepc')
    else
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select PARTNER_ID,PROVIZIJA,DOB_ROK_PLA,VRSTA_ERACUNA from PARTNER where NVL(V_UPORABI,0)<>2 AND PARTNER_ID='+IntToStr(Stevilka)), 'dbRecepc');

    Result := (not dmSQL.Prazno) AND
              (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger=Stevilka);

    if Result then begin
      Procent := dmSQL.SQL.FieldByName('PROVIZIJA').AsFloat;
      if dmSQL.SQL.FieldByName('DOB_ROK_PLA').AsInteger<>0 then
        RP := dmSQL.SQL.FieldByName('DOB_ROK_PLA').AsInteger
      else
        RP := 8;

      UJP := dmSQL.SQL.FieldByName('VRSTA_ERACUNA').AsInteger;
    end;

  except
  end;
end;

procedure TfrmDodaj_Placilo.DBEditPartnerExit(Sender: TObject);
var
  Procent : Double;
  RP, UJP : Integer;
begin
  if ActiveControl = DBEditZnesek then Exit;

  with dmOdjava do
    if pnlPartner.Visible {!!!AND (Metoda <> 4)???? v komentar 16.10.2000} then
      if Partner_OK(TipPart, tblRacuni_placPARTNER_ID.AsInteger, Procent, RP, UJP) then begin
        if {(Recepcija_prm='CATEZ') and} (ProvizijaPog<>-1) AND (TipPart<>TipKreditor_prm) then
          tblRacuni_placPROVIZIJA.AsFloat := ProvizijaPog
        else
          tblRacuni_placPROVIZIJA.AsFloat := Procent;

        if (TipPart = 1) {(TipPart <> TipKreditor_prm)} AND
           ( (tblRacuniPARTNER_ID.AsInteger <> tblRacuni_placPARTNER_ID.AsInteger) OR
             (tblRacuni['ROK_PLACILA'] = null) ) then begin
          tblRacuni['PARTNER_ID'] := tblRacuni_placPARTNER_ID.AsInteger;
          tblRacuni['ROK_PLACILA'] := RP;
        end;

        KontrolirajUJP(UJP);
      end

      else begin
        if pnlPartner.Enabled then
          DBEditPartner.SetFocus;
        PodajKreditorja(Self);
        {DBLCombPartner.DropDown;}
      end;

end;

procedure TfrmDodaj_Placilo.PostaviZnesek;
begin
  with dmOdjava do begin
    if (tblRacuni_placVALUTA_ID.AsInteger = 0) OR
       (tblRacuni_placVALUTA_ID.AsInteger = VodilnaValuta_prm) then
      tblRacuni_placZNESEK.AsFloat := tblRacuni_placDEVIZNI_ZNESEK.AsFloat
    else begin
      if EuroAktiven_prm then   { euro - teèajnica }
        tblRacuni_placZNESEK.AsFloat := ZaokroziSIT(tblRacuni_placDEVIZNI_ZNESEK.AsFloat / dmOdjava.tblRacuni_placTECAJ.AsFloat)
      else
        tblRacuni_placZNESEK.AsFloat := ZaokroziSIT(tblRacuni_placDEVIZNI_ZNESEK.AsFloat * dmOdjava.tblRacuni_placTECAJ.AsFloat);
    end;
  end;
end;

function TfrmDodaj_Placilo.KontrolaZneseka_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmOdjava do
{    if (tblRacuni_placZNESEK.Value = 0) OR
       (tblRacuni_placDEVIZNI_ZNESEK.Value = 0) then begin}
    if (tblRacuni['DOLG_RACUNA'] <> 0) AND
       ((tblRacuni_placZNESEK.Value = 0) OR
        (tblRacuni_placDEVIZNI_ZNESEK.Value = 0)) then begin
      tblRacuni_plac['ZNESEK'] := tblRacuni['DOLG_RACUNA'];
      tblRacuni_plac['DEVIZNI_ZNESEK'] := tblRacuni['DOLG_RACUNA'];
      DBEditZnesek.SetFocus;
      Result := false;
    end
    else if (MaxVr_Gotovina_prm<>0) AND
            (tblRacuni_placF_PLAC.AsString='G') AND
            (tblRacuni_placDEVIZNI_ZNESEK.AsFloat > MaxVr_Gotovina_prm) then begin
      MessageDlg(PrevedenTekst('Prekoraèena je dovoljene vrednost gotovinskega plaèila!'),mtError,[mbOk],0);
      DBEditZnesek.SetFocus;
      Result := false;
    end
    else if (((Metoda = 5) AND DarilniBonDLL_prm) OR
             ((Metoda = 10) AND Kuponi_prm) OR
             ((Metoda = 14) AND Bon_kartica_prm) OR
             ((Metoda = 15) AND Dobroimetje_prm)
            ) AND (tblRacuni_placDEVIZNI_ZNESEK.AsFloat <= 0) then begin

      MessageDlg(PrevedenTekst('Pozor napaka! Napaèen znesek!'),mtError,[mbOk],0);
      DBEditZnesek.SetFocus;
      Result := false;
    end;
end;

function TfrmDodaj_Placilo.KontrolaPartner_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmOdjava do
    if pnlPartner.Visible AND (tblRacuni_placPARTNER_ID.AsInteger = 0) then begin
      if pnlPartner.Enabled then
        DBEditPartner.SetFocus
      else
        PodajKreditorja(Self);
      Result := false;
    end;
end;

function TfrmDodaj_Placilo.KontrolaRezervacija_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmOdjava do
    if pnlRezervacija.Visible {AND (Recepcija_prm<>'BLED_GHT')} AND (Recepcija_prm<>'ADRIA') AND (Recepcija_prm<>'HIT') AND
       ( (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDZ_prm) OR
         (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDNZ_prm) OR
         (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDB_prm) OR
         PlaciloJeZaAvans(tblRacuni_placTIP_PLACILO_ID.AsInteger) ) AND
       (dmOdjava.tblRacuni_placREZERVACIJA_ID.AsString = '') AND
       (dmOdjava.tblRacuni_placPOGODBA_ID.AsString = '') then begin
      DBEdit2.SetFocus;
      Result := false;
    end;
end;

function TfrmDodaj_Placilo.KontrolaRacun_Avans_OK(Sender: TObject) : boolean;
var Av_id : LongInt;
    Saldo : double;
begin
  Result := true;

  with dmOdjava do
  if Racun_Avansi_prm AND (dmOdjava.tblRacuni_plac['TIP_PLACILO_ID'] = AvansREC_prm) AND (dmOdjava.tblRacuni_plac.State = dsInsert) AND
     (dmOdjava.tblRacuni_placRACUN_AVANSI_ID.AsInteger=0) then begin

    if ListaRacun_Avansi(dmOdjava.TekociObrat, Av_id,Saldo) then begin
      dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Saldo;
      dmOdjava.tblRacuni_placStevilka.AsString := IntToStr(Av_id);
      dmOdjava.tblRacuni_placRACUN_AVANSI_ID.AsInteger := Av_id;
      if pnlStevilka.Visible then
        ActiveControl := DBEditStevilka
      else
        ActiveControl := btnOK;
    end
    else begin
      ActiveControl := DBLCombVrstaPlac;
      Result := false;
    end;
  end;
end;

function TfrmDodaj_Placilo.KontrolaStavilka_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmOdjava do
// Igor 13.12.2013 >>
    if pnlStevilka.Visible AND (Metoda in [5,9,10,14,15,16]) AND (Trim(dmOdjava.tblRacuni_placSTEVILKA.AsString) = '') then begin
// Igor 13.12.2013 <<
      DBEditStevilka.SetFocus;
      Result := false;
    end
// Igor 13.12.2013 >>
    else if pnlStevilka.Visible AND (Metoda = 5) AND DarilniBonDLL_prm AND DBonVarnostnaKoda_prm AND (DBonVarnostnaKodaModel_prm=0) AND (Trim(ed_VK.Text) = '') then begin
      ed_VK.SetFocus;
      Result := false;
    end
// Igor 13.12.2013 <<
    else if pnlStevilka.Visible AND (Metoda in [9]) AND (Recepcija_prm='KRKA_ZDR') AND (dmOdjava.tblRacuni_placTIP_PLACILO_ID.AsInteger=4) AND
            ( (Length(dmOdjava.tblRacuni_placSTEVILKA.AsString) > 8) OR
              (IsNumeric(dmOdjava.tblRacuni_placSTEVILKA.AsString) AND (dmOdjava.tblRacuni_placSTEVILKA.AsInteger >= 200000) ) ) then begin

      SplosnaNapaka('Važno opozorilo !'+#13+#13+
                    'Možne napake so :'+#13+
                    '  -  izbrana napaèna vrsta plaèila'+#13+
                    '      (Ali stranka plaèuje z navadnim bonom ali z darilnim bonom TKC?)'+#13+
                    '  -  napaèen vnos številke bona'+#13+#13+
                    'Preverite in naredite ustrezen popravek !'+#13+#13);
      DBEditStevilka.SetFocus;
      Result := false;
    end;

{
      Result := Application.MessageBox(PChar(PrevedenTekst('Opozorilo!  Najverjetneje gre za napaèno izbiro plaèila!'+#13+
                                                           'Popravek vrste plaèila?')),
                                       PChar(PrevedenTekst('Potrdi')), MB_ICONINFORMATION+MB_YESNO) <> IDYES;
      if not Result then begin
        DBLCombVrstaPlac.SetFocus;
        DBLCombVrstaPlac.DropDown;
      end;
    end;   }

end;

function TfrmDodaj_Placilo.KontrolaStavilkaBona_OK(Sender: TObject) : boolean;
var
  Z_bona, K_bona : double;
  Ok : boolean;
begin
  Result := true;

  with dmOdjava do
    if pnlStevilka.Visible AND (Metoda = 5) AND DarilniBonDLL_prm then begin

      if not DarilniBonBrezDLL_prm then begin

        if not BonDLL_aktiv then
          BonDLL_aktiv := InitBonDLL;

        if DBonVarnostnaKoda_prm then
          Ok := FkoriscenoVK(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString), ed_VK.Text, tblRacuni_placZNESEK.Value)
        else
          Ok := Fkorisceno(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString), tblRacuni_placZNESEK.Value);

        Z_bona := Fgetznesekbona(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString));
        K_bona := Fgetkorisceno(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString));
      end
      else begin
        Ok := BonKoristi(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString), tblRacuni_placZNESEK.Value);

        BonSaldo(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString), Z_bona,K_bona);
      end;

      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                           'KORIŠÈENJE BONA - R:'+
                           IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                           IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                           ' BON:'+ tblRacuni_placSTEVILKA.AsString +'  '+
                           ' PLAÈILO:'+FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat)+
                           ' Vrednost bona:'+FormatFloat('###,###,##0.00',Z_bona)+
                           ' Korišèeno:'+FormatFloat('###,###,##0.00',K_bona)+
                           ' OPERACIJA:'+IntToStr(Ord(Ok)) );

//      if not Fkorisceno(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString), tblRacuni_placZNESEK.Value) then begin
      if not Ok then begin
        DBEditStevilka.SetFocus;
        Result := false;
      end
      else begin
        try
         // Z_bona := Fgetznesekbona(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString));
         // K_bona := Fgetkorisceno(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString));
          if Z_bona-K_bona<>0 then
            SplosnoSporocilo('Vrednost bona     : '+FormatFloat('##,###,##0.00',Z_bona) +'                    '+#13#13+
                             'Korišèeno             : '+FormatFloat('##,###,##0.00',K_bona) +'                    '+#13#13+
                             'NEIZKORIŠÈENO : '+FormatFloat('##,###,##0.00',Z_bona-K_bona)+ ' EUR');
            //          else
//            SplosnoSporocilo(  'Bon je polno izikorišèen!   ');

        except
        end;
      end;
    end
    else if pnlStevilka.Visible AND (Metoda = 10) AND Kuponi_prm then begin

      Ok := KoristiKupon(dmOdjava.tblRacuni_placVRSTA_REKLAME.AsInteger,
                         dmOdjava.tblRacuni_placSTEVILKA.AsString,
                         dmOdjava.tblRacuni_placZNESEK.Value,
                         KuponCheck,
                         dmOdjava.tblRacuni_placOBRAT_ID.AsInteger,
                         dmOdjava.tblRacuni_placOSEBA_ID.AsInteger,
                         dmOdjava.tblRacuni_placRACUN_ID.AsInteger,
                         dmOdjava.tblRacuni_placRACUN_ZAP.AsInteger);

      if not Ok then begin
        DBEditStevilka.SetFocus;
        Result := false;
      end;
      {else begin
        try
          dmSQL.Query('select ZNESEK, ZNESEK_KORISCEN, DATUM_OD, DATUM_DO from KUPONI '+
                      ' where KUPON_ID = '''+dmOdjava.tblRacuni_placSTEVILKA.AsString+'''', 'dbRecepc');
          if (not dmSQL.Prazno) then begin
            Z_bona := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
            K_bona := dmSQL.SQL.FieldByName('ZNESEK_KORISCEN').AsFloat;
          end;
          if Z_bona-K_bona<>0 then
            SplosnoSporocilo('Vrednost kupona : '+FormatFloat('##,###,##0.00',Z_bona) +'                    '+#13#13+
                             'Korišèeno             : '+FormatFloat('##,###,##0.00',K_bona) +'                    '+#13#13+
                             'NEIZKORIŠÈENO : '+FormatFloat('##,###,##0.00',Z_bona-K_bona)+ ' EUR');
        except
        end;
      end;}
    end
    else if pnlStevilka.Visible AND (Metoda = 14) AND Bon_kartica_prm then begin

      Ok := KoristiBon_kartica(dmOdjava.tblRacuni_placSTEVILKA.AsString,
                               dmOdjava.tblRacuni_placZNESEK.Value,
                               dmOdjava.tblRacuni_placOBRAT_ID.AsInteger,
                               dmOdjava.tblRacuni_placOSEBA_ID.AsInteger,
                               dmOdjava.tblRacuni_placRACUN_ID.AsInteger,
                               dmOdjava.tblRacuni_placRACUN_ZAP.AsInteger);

      if not Ok then begin
        DBEditStevilka.SetFocus;
        Result := false;
      end;
      {else begin
        try
          dmSQL.Query('select ZNESEK, ZNESEK_KORISCEN, DATUM_OD, DATUM_DO from KUPONI '+
                      ' where KUPON_ID = '''+dmOdjava.tblRacuni_placSTEVILKA.AsString+'''', 'dbRecepc');
          if (not dmSQL.Prazno) then begin
            Z_bona := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
            K_bona := dmSQL.SQL.FieldByName('ZNESEK_KORISCEN').AsFloat;
          end;
          if Z_bona-K_bona<>0 then
            SplosnoSporocilo('Vrednost kupona : '+FormatFloat('##,###,##0.00',Z_bona) +'                    '+#13#13+
                             'Korišèeno             : '+FormatFloat('##,###,##0.00',K_bona) +'                    '+#13#13+
                             'NEIZKORIŠÈENO : '+FormatFloat('##,###,##0.00',Z_bona-K_bona)+ ' EUR');
        except
        end;
      end;}
    end
    else if pnlStevilka.Visible AND (Metoda = 15) AND Dobroimetje_prm then begin

      Ok := KoristiDobroimetje(dmOdjava.tblRacuni_placM_REF.AsString,
                               dmOdjava.tblRacuni_placZNESEK.Value,
                               dmOdjava.tblRacuni_placOBRAT_ID.AsInteger,
                               dmOdjava.tblRacuni_placOSEBA_ID.AsInteger,
                               dmOdjava.tblRacuni_placRACUN_ID.AsInteger,
                               dmOdjava.tblRacuni_placRACUN_ZAP.AsInteger);

      if not Ok then begin
        DBEditStevilka.SetFocus;
        Result := false;
      end;
    end;

end;

function TfrmDodaj_Placilo.KontrolaAkcija_OK(Sender: TObject) : boolean;
begin
  Result := true;

  if pnlKoponi.Visible AND (dmOdjava.tblRacuni_placNazivAkcije.AsString = '') then begin
    DBEditKupon.SetFocus;
    Result := false;
  end;
end;

function TfrmDodaj_Placilo.KontrolaVR_OK(Sender: TObject) : boolean;
begin
  Result := true;

  if pnlHit.Visible AND (dmOdjava.tblRacuni_placNazivVrstaReklame.AsString = '') then begin
    DBEditVR.SetFocus;
    Result := false;
  end;
end;

function TfrmDodaj_Placilo.KontrolaSM_OK(Sender: TObject) : boolean;
begin
  Result := true;

  if pnlHit.Visible AND (dmOdjava.tblRacuni_placNazivStrMesto.AsString = '') then begin
    DBEditSM.SetFocus;
    Result := false;
  end;
end;

function TfrmDodaj_Placilo.KontrolaLikv_OK(Sender: TObject) : boolean;
begin
  Result := true;

  if pnlHit.Visible AND (dmOdjava.tblRacuni_placNazivLikvidator.AsString = '') then begin
    DBEditLikv.SetFocus;
    Result := false;
  end;
end;

function TfrmDodaj_Placilo.KontrolaSN_OK(Sender: TObject) : boolean;
begin
  Result := true;

  if pnlHit.Visible AND (dmOdjava.tblRacuni_placNazivStatNalog.AsString = '') then begin
    DBEditSN.SetFocus;
    Result := false;
  end;
end;

function TfrmDodaj_Placilo.KontrolaDN_OK(Sender: TObject; pozor : boolean) : boolean;
begin
  Result := true;

  if pnlDN.Visible AND (dmOdjava.tblRacuni_placSTAT_NALOG.AsInteger<>0) AND (dmOdjava.tblRacuni_placNazivStatNalog.AsString = '') then begin
    DBEditDN.SetFocus;
    Result := false;
  end
  else if pnlDN.Visible AND (dmOdjava.tblRacuni_placSTAT_NALOG.AsInteger=0) AND KontrolaDelovniNalog_prm AND pozor then begin
    Result := Application.MessageBox(PChar(PrevedenTekst('Delovni nalog ni podan! Nadaljujem?')), PChar(PrevedenTekst('Potrdi')),
                              MB_ICONINFORMATION+MB_YESNO) = IDYES;
    if not Result then
      DBEditDN.SetFocus;
  end;
end;

procedure TfrmDodaj_Placilo.Obdelaj_EMA;
var
  Zap,
  Lojalnost_ID:Integer;
  St_KArtice : String;
  Datum_Zadnjega_Azuriranja:TDateTime;
  Provizija : double;
begin
  with dmOdjava do begin
    if tblRacuni_placZNESEK.AsFloat <> tblRacuni_placDEVIZNI_ZNESEK.AsFloat then begin
      SplosnaNapaka('Pozor napaka! Ponovi postopek!');
      DBEditZnesek.SetFocus;
      Exit;
    end;

    dmSQL.Query('select MAX(STEVILKA_RACUNA) ST from SLIP_EMA '+
                ' where STEVILKA_RACUNA LIKE '+#39+IntToStr(tblRacuni_placRACUN_ID.AsInteger)+'%'+#39+
                  ' and PROJEKT_ID = 2', 'dbRecepc');
    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('ST').AsInteger<>0) then
      Zap := (dmSQL.SQL.FieldByName('ST').AsInteger MOD 100) + 1
    else
      Zap := 1;

    if Placaj_Z_Kreditno_Kartico_Complete((tblRacuni_placRACUN_ID.AsInteger*100)+Zap,
                                          tblRacuni_placPOZICIJA.AsInteger,
                                          tblRacuni_placZNESEK.AsFloat,
                                          false {ni storno}, false,
                                          tblRacuni_placOSEBA_ID.AsInteger,
                                          Lojalnost_ID,St_KArtice,Datum_Zadnjega_Azuriranja) then begin

      dmSQL.Query('select PARTNER.PARTNER_ID,PARTNER.PROVIZIJA from PARTNER,SLIP_EMA '+
                  ' where PARTNER.SKLIC = SLIP_EMA.TIP_KARTICE '+
                    ' and SLIP_EMA.PROJEKT_ID = 2 '+
                    ' and SLIP_EMA.USPELO = ''DA''' +
                    ' and SLIP_EMA.STEVILKA_RACUNA = '+IntToStr((tblRacuni_placRACUN_ID.AsInteger*100)+Zap), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger<>0) then begin
        Provizija := dmSQL.SQL.FieldByName('PROVIZIJA').AsFloat;
        tblRacuni_placPARTNER_ID.AsInteger := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        tblRacuni_placPROVIZIJA.AsFloat := Provizija;
        tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger := (tblRacuni_placRACUN_ID.AsInteger*100)+Zap;
        BtnOKClick(Self);

        frmOdjava.btnEscape.Enabled := false;
      end;
    end;
  end;
end;

procedure TfrmDodaj_Placilo.Obdelaj_ICE;
var
  TipKartice,St_Slipa,pRRNreferenca: String;
  St_Slipa_int : integer;
  Provizija : double;
  Napitnina : Currency;
  OK : boolean;
begin
  with dmOdjava do begin
    if (tblRacuni_placZNESEK.AsFloat <> tblRacuni_placDEVIZNI_ZNESEK.AsFloat) OR
       (tblRacuni_placZNESEK.AsFloat < 0) then begin
      SplosnaNapaka('Pozor napaka! Ponovi postopek!');
      DBEditZnesek.SetFocus;
      Exit;
    end;


    frmDodaj_Placilo.Enabled := false;
    Napitnina := 0;


    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                     'VPIS KARTIÈNO PLAÈILO        - R:'+
                     IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                     ' - '  +ImeGosta_1 + ' - ' +
                     tblRacuni_placNazivPlacila.Value+' '+
                     FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat));

    OK := false;
    if Obdelaj_SixPay_prm then begin
      St_Slipa_int := (tblRacuni_placRACUN_ID.AsInteger*100)+tblRacuniRACUN_ZAP.AsInteger+tblRacuni_placPOZICIJA.AsInteger;
//      St_Slipa := IntToStr(St_Slipa_int);
      OK := Placaj_Z_Kreditno_Kartico_SixPay(tblRacuni_placRACUN_ID.AsInteger,
                                             St_Slipa_int,
                                             tblRacuni_placZNESEK.AsFloat, VodilnaValuta_prm,
                                             tblRacuni_placOSEBA_ID.AsInteger,
                                             TipKartice, St_Slipa, Napitnina);
    end
    else if EcrPay_prm then begin
      St_Slipa_int := (tblRacuni_placRACUN_ID.AsInteger*100)+tblRacuniRACUN_ZAP.AsInteger+tblRacuni_placPOZICIJA.AsInteger;

      OK := ECRtransakcija('01',tblRacuni_placZNESEK.AsFloat,tblRacuni_placRACUN_ID.AsInteger,St_Slipa_int, ''{STEVILKA_RACUNA_EMA;pReferenca:string}, 0{;pNapitnina:Currency=0},
                           TipKartice, St_Slipa,pRRNreferenca, Napitnina);
    end
    else
      OK := Placaj_Z_Kreditno_Kartico_ICE(IniDat_ICE_prm, IntToStr(tblRacuni_placOBRAT_ID.AsInteger)+' RAC:'+IntToStr(tblRacuni_placRACUN_ID.AsInteger),
                                             tblRacuni_placRACUN_ID.AsInteger,
                                             tblRacuni_placZNESEK.AsFloat, VodilnaValuta_prm,
                                             St_POS_prm, tblRacuni_placOSEBA_ID.AsInteger,
                                             TipKartice, St_Slipa);

    if OK then begin

      (*TipKartice := 'DINERS';
      St_Slipa := '123';*)

      OK := false;
      if KredKartica_KupecID_prm <> 0 then begin
        dmSQL.Query('select PARTNER.PARTNER_ID,PARTNER.PROVIZIJA from PARTNER '+
                    ' where PARTNER.PARTNER_ID = '+IntToStr(KredKartica_KupecID_prm), 'dbRecepc');

        OK := (not dmSQL.Prazno) AND
              (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger<>0);
      end;

      if not OK then
        dmSQL.Query('select PARTNER.PARTNER_ID,PARTNER.PROVIZIJA from PARTNER '+
                    ' where PARTNER.SKLIC like '''+TipKartice+'''', 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger<>0) then begin
        Provizija := dmSQL.SQL.FieldByName('PROVIZIJA').AsFloat;
        tblRacuni_placPARTNER_ID.AsInteger := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        tblRacuni_placPROVIZIJA.AsFloat := Provizija;
        try
//          if EcrPay_prm then begin
            if (Napitnina>0) {AND (Napitnina<=tblRacuni_placZNESEK.AsFloat)} then
              dmodjava.tblRacuni_placNAPITNINA.AsFloat:= Napitnina;
//          end;

          if EcrPay_ZABA_prm then
            tblRacuni_placM_REF.AsString:=pRRNreferenca
          else
            tblRacuni_placM_REF.AsString:=St_Slipa;

          tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger := StrToInt(St_Slipa);
        except
        end;

        frmDodaj_Placilo.Enabled := true;

        if pnlDN.Visible then begin
          pnlZnesek.Enabled := false;
          pnlPartner.Enabled := false;
          pnlKoponi.Enabled := false;
          pnlStevilka.Enabled := false;
          BtnCancel.Enabled := false;
          DBEditDN.SetFocus;
        end
        else begin
          pnlZnesek.Enabled := false;
          pnlPartner.Enabled := false;
          pnlKoponi.Enabled := false;
          pnlStevilka.Enabled := false;
          BtnCancel.Enabled := false;
          BtnOKClick(Self);
        end;

        frmOdjava.btnEscape.Enabled := false;
      end
      else begin
        tblRacuni_placPARTNER_ID.AsInteger := 0; {9999;}
        tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger := StrToInt(St_Slipa);
        tblRacuni_placSTEVILKA.AsString := TipKartice;

        frmDodaj_Placilo.Enabled := true;

        if pnlDN.Visible then begin
          pnlZnesek.Enabled := false;
          pnlPartner.Enabled := false;
          pnlKoponi.Enabled := false;
          pnlStevilka.Enabled := false;
          BtnCancel.Enabled := false;
          DBEditDN.SetFocus;
        end
        else begin
          pnlZnesek.Enabled := false;
          pnlPartner.Enabled := false;
          pnlKoponi.Enabled := false;
          pnlStevilka.Enabled := false;
          BtnCancel.Enabled := false;
          BtnOKClick(Self);
        end;

        frmOdjava.btnEscape.Enabled := false;
      end;

      if Obdelaj_SixPay_prm then
        dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                         'ODOBRENO SIX KARTIÈNO PLAÈILO    - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         tblRacuni_placNazivPlacila.Value+' '+
                         FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat)+' '+
                         TipKartice)
      else
        dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                         'ODOBRENO KARTIÈNO PLAÈILO    - R:'+
                         IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                         ' - '  +ImeGosta_1 + ' - ' +
                         tblRacuni_placNazivPlacila.Value+' '+
                         FormatFloat('###,###,##0.00',tblRacuni_placZNESEK.AsFloat)+' '+
                         TipKartice);
    end
    else begin
      frmDodaj_Placilo.Enabled := true;
      DBEditZnesek.SetFocus;
    end;

    frmDodaj_Placilo.Enabled := true;
  end;
end;

procedure TfrmDodaj_Placilo.DBEditZnesekEnter(Sender: TObject);
var Av_id : LongInt;
    Saldo : double;
begin
  KontrolaRacun_Avans_OK(Self);

//  if Racun_Avansi_prm AND (dmOdjava.tblRacuni_plac['TIP_PLACILO_ID'] = AvansREC_prm) AND (dmOdjava.tblRacuni_plac.State = dsInsert) AND
//     (dmOdjava.tblRacuni_placRACUN_AVANSI_ID.AsInteger=0) then begin
//    if ListaRacun_Avansi(dmOdjava.TekociObrat, Av_id,Saldo) then begin
//      dmOdjava.tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Saldo;
//      dmOdjava.tblRacuni_placStevilka.AsString := IntToStr(Av_id);
//      dmOdjava.tblRacuni_placRACUN_AVANSI_ID.AsInteger := Av_id;
//      if pnlStevilka.Visible then
//        ActiveControl := DBEditStevilka
//      else
//        ActiveControl := btnOK;
//    end
//    else
//      ActiveControl := DBLCombVrstaPlac;
//  end;
end;

procedure TfrmDodaj_Placilo.DBEditZnesekExit(Sender: TObject);
begin
  PostaviZnesek;
  if KontrolaZneseka_OK(Self) then begin
{    if Obdelaj_EMA_prm AND EMA_kartica AND (ActiveControl = DBEditPartner) then
      Obdelaj_EMA
    else if Obdelaj_ICE_prm AND EMA_kartica AND (ActiveControl = DBEditPartner) then
      Obdelaj_ICE;}

    if DBEditZnesek.Modified and pnlStevilka.Visible AND (Metoda = 5) AND DarilniBonDLL_prm and (ActiveControl = BtnOK) then
      DBEditStevilka.SetFocus;

  end;
end;

procedure TfrmDodaj_Placilo.DBEditPartnerEnter(Sender: TObject);
begin
    if Obdelaj_EMA_prm AND EMA_kartica AND (ActiveControl = DBEditPartner) then
      Obdelaj_EMA
    else if (Obdelaj_ICE_prm OR Obdelaj_SixPay_prm OR EcrPay_prm) AND EMA_kartica AND (ActiveControl = DBEditPartner) then
      Obdelaj_ICE;
end;

procedure TfrmDodaj_Placilo.FormKeyPress(Sender: TObject; var Key: Char);
begin
  {if (ActiveControl = DBLCombVrstaPlac) AND
     (DBLCombVrstaPlac.ListVisible) then
    Exit;}

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodaj_Placilo.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Placnik_1,Placnik_2,Placnik_3,Placnik_4 : string;
begin
  if (not BtnCancel.Enabled) AND (ModalResult <> mrOK) then begin
    CanClose := false;
    Exit;
  end;

  EMA_kartica := false;

  if ModalResult = mrOK then begin
    if (TipPart = 1) {(TipPart <> TipKreditor_prm)} AND (dmOdjava.tblRacuni_placPARTNER_ID.AsInteger <> 0) then begin
      dmOdjava.tblRacuni['PARTNER_ID'] := dmOdjava.tblRacuni_placPARTNER_ID.AsInteger;
    end
    else if (Recepcija_prm='TERME_MB') AND (TipPart <> TipKreditor_prm) AND (dmOdjava.tblRacuni_placPARTNER_ID.AsInteger <> 0) then begin
      dmOdjava.tblRacuni['PARTNER_ID'] := dmOdjava.tblRacuni_placPARTNER_ID.AsInteger;
      {if tblRacuni['TIP_PLACILO_ID'] <> Zavezanec
      dmOdjava.tblRacuni['DAVCNAST'] := '*';}
    end
    else begin
// Igor 16.05.2013 >> ok
      if not ((dmOdjava.tblRacuniPARTNER_ID.AsInteger <> 0) AND (dmOdjava.tblRacuniNAZIV_PARTNER.AsString <> '')) then
        dmOdjava.tblRacuni['PARTNER_ID'] := 0;
// Igor 16.05.2013 <<
      dmOdjava.tblRacuni['ROK_PLACILA'] := null;
    end;

    if pnlRezervacija.Visible AND (dmOdjava.tblRacuniHOTEL_PROST.AsInteger = 2) AND (RezId <> 0) then begin
      dmOdjava.tblRacuniNAZIV_GOST.AsString := RezOseba;
      dmOdjava.ImeGosta_1 := RezOseba;
      dmOdjava.tblRacuniJEZIK_SK.AsInteger := JS_Rezervacije(RezId);
// Igor 07.10.2013 >>
      if RezPart_id <> 0 then begin
        dmSQL.Query('select PARTNER_ID,NAZIV,NAS_ULICA,POSTA_ID,NAZIVPOSTA,DAVCNAST from PARTNER where PARTNER_ID='+IntToStr(RezPart_id), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger<>0) then begin

          Placnik_1 := dmSQL.SQL.FieldByName('NAZIV').AsString;

          Placnik_2 := Trim(dmSQL.SQL.FieldByName('NAS_ULICA').AsString);

          Placnik_3 := Trim(dmSQL.SQL.FieldByName('POSTA_ID').AsString)+'  '+
                       Trim(dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString);
          if dmSQL.SQL.FieldByName('DAVCNAST').AsString <> '' then
            Placnik_4 := dmSQL.SQL.FieldByName('DAVCNAST').AsString
          else
            Placnik_4 := '*';

          dmOdjava.tblRacuniPARTNER_ID.AsInteger := RezPart_id;
          dmOdjava.tblRacuniNAZIV_PARTNER.AsString := Placnik_1;
          dmOdjava.tblRacuniNASLOV_PARTNER.AsString := Placnik_2;
          dmOdjava.tblRacuniKRAJ_PARTNER.AsString := Placnik_3;
          dmOdjava.tblRacuniDAVCNAST.AsString := Placnik_4;

        end;
      end;
// Igor 07.10.2013 <<
    end;

// Igor 08.01.2014 >>
    dmOdjava.tblRacuni_placZNESEK_1.AsFloat := dmOdjava.tblRacuni_placZNESEK.AsFloat;
    if Bally_prm AND (dmOdjava.tblRacuni_placPopust_id.AsInteger <> 0) AND
                     ((dmOdjava.tblRacuni_placMetoda.AsInteger in [11,12]) OR
                      ((dmOdjava.tblRacuni_placMetoda.AsInteger in [8]) and (dmOdjava.tblRacuni_placZNESEK.AsFloat<>0) ) ) then begin
      frmOdjava.ObdelajPlacilo_Popust(dmOdjava.tblRacuni_placPopust_id.AsInteger, dmOdjava.tblRacuni_placZNESEK.AsFloat);
      dmOdjava.tblRacuni_plac['ZNESEK'] := 0;
      dmOdjava.tblRacuni_plac['DEVIZNI_ZNESEK'] := 0;
    end
    else if (dmOdjava.tblRacuni_placPopust_id.AsInteger <> 0) AND
            (dmOdjava.tblRacuni_placMetoda.AsInteger in [8]) AND
            (dmOdjava.tblRacuni_placZNESEK.AsFloat = 0) then begin
      dmOdjava.tblRacuni_placZNESEK_1.AsFloat := (dmOdjava.tblRacuniVR_PROC_POPUST_1.AsFloat +
                                                  dmOdjava.tblRacuniZNESEK_POPUST_1.AsFloat +
                                                  dmOdjava.tblRacuniVR_PROC_POPUST_2.AsFloat +
                                                  dmOdjava.tblRacuniZNESEK_POPUST_2.AsFloat +
                                                  dmOdjava.tblRacuniVR_PROC_POPUST_3.AsFloat +
                                                  dmOdjava.tblRacuniZNESEK_POPUST_3.AsFloat +
                                                  dmOdjava.tblRacuniVR_PROC_POPUST_4.AsFloat +
                                                  dmOdjava.tblRacuniZNESEK_POPUST_4.AsFloat);
    end;

    if (dmOdjava.tblRacuni_placMetoda.AsInteger in [5,8]) and KontrolaReprezentac_prm and
       (dmOdjava.tblRacuni_placPopust_id.AsInteger <> 0) then
      dmOdjava.JeReprezentanca := true;



// Igor 08.01.2014 <<
  end;

  pnlDatum.Visible := false;
  pnlStevilka.Visible := false;
  pnlPartner.Visible := false;
  pnlKoponi.Visible := false;
  pnlRezervacija.Visible := false;
  pnlHit.Visible := false;
  pnlDN.Visible := false;
end;

procedure TfrmDodaj_Placilo.btnRazdeliClick(Sender: TObject);
begin
  if KontrolaZneseka_OK(Self) AND
     KontrolaPartner_OK(Self) then
    try
      if frmObroki = nil then begin
        frmObroki:=TfrmObroki.create(self);
        Prevedi_formo(18, frmObroki);
      end;

      if frmObroki.ShowModal = mrOK then begin
        frmObroki.ZapisiPlacila;
        AutoCeki := true;
        {frmDodaj_Placilo.Close;}
        BtnOKClick(Self);
      end;
    finally
      frmObroki.Free;
      frmObroki:=Nil;
    end;
end;


procedure TfrmDodaj_Placilo.DBEditStevilkaExit(Sender: TObject);
var
  Z_bona, K_bona : double;
  ZeObstaja, OK : boolean;
  Tekst, Naziv : string;
begin
  if (ActiveControl = DBEditZnesek) OR
     (ActiveControl = BtnCancel) then Exit;

  if (Metoda = 5) AND DarilniBonDLL_prm AND DBonVarnostnaKoda_prm AND (DBon_Min_dolzina_prm<>0) then begin
    if (Sender = DBEditStevilka) AND (Length(dmOdjava.tblRacuni_placSTEVILKA.AsString) >= DBon_Min_dolzina_prm) then
      RazbijNiz(dmOdjava.tblRacuni_placSTEVILKA.AsString)
    else if (Sender = ed_VK) AND (Length(ed_VK.Text) >= DBon_Min_dolzina_prm) then
      RazbijNiz(ed_VK.Text);
  end;

  if KontrolaStavilka_OK(Self) then begin

// Igor 28.05.2013 >> ok
    if (ActiveControl = DBEditZnesek) OR
       (ActiveControl = DBEditStevilka) OR
       (ActiveControl = ed_VK) OR
       (ActiveControl = BtnCancel) then Exit;
// Igor 28.05.2013 <<

    with dmOdjava do begin

//      if pnlStevilka.Visible AND
//        (((Metoda = 5) AND DarilniBonDLL_prm) OR
//         ((Metoda = 10) AND Kuponi_prm) OR
//         ((Metoda = 14) AND Bon_kartica_prm) OR
//         ((Metoda = 15) AND Dobroimetje_prm)
//        ) AND (tblRacuni_placDEVIZNI_ZNESEK.AsFloat <= 0) then begin
//
//        SplosnaNapaka('Pozor napaka! Napaèen znesek!');
//        DBEditStevilka.SetFocus;
//        Exit;
//      end;

      if pnlStevilka.Visible AND (Metoda = 5) AND DarilniBonDLL_prm then begin

        OK := true;
        if not DarilniBonBrezDLL_prm then begin
          if not BonDLL_aktiv then
            BonDLL_aktiv := InitBonDLL;

          Z_bona := Fgetznesekbona(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString));
          K_bona := Fgetkorisceno(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString));
        end
        else begin
          if DBonVarnostnaKoda_prm then
            OK := BonSaldoVK(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString),ed_VK.Text, Z_bona,K_bona)
          else
            OK := BonSaldo(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString), Z_bona,K_bona);
        end;


        if (Z_bona<>0) AND (tblRacuni_placDEVIZNI_ZNESEK.AsFloat > Z_bona-K_bona) then begin
          tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Z_bona-K_bona;
          PostaviZnesek;
        end;

        if not OK then begin
          MessageDlg(PrevedenTekst('Številka darilnega bona ni pravilna!'),mtWarning,[mbOk],0);
          DBEditStevilka.SetFocus;
        end
        else if Z_bona<=K_bona then begin
          MessageDlg(PrevedenTekst('Darilni bon je že izkorišèen!'),mtWarning,[mbOk],0);
          DBEditStevilka.SetFocus;
        end
        else if SporociloPotrdi('Vrednost bona     : '+FormatFloat('##,###,##0.00',Z_bona) +'                    '+#13#13+
                           'Korišèeno             : '+FormatFloat('##,###,##0.00',K_bona) +'                    '+#13#13+
                           'Neizkorišèeno       : '+FormatFloat('##,###,##0.00',Z_bona-K_bona)+ ' EUR'+'                    '+#13#13#13#13+
                           'VREDNOST PLAÈILA : '+FormatFloat('##,###,##0.00',tblRacuni_placDEVIZNI_ZNESEK.AsFloat)+ ' EUR'+'                    '+#13#13#13#13+
                           'Potrdi plaèilo z darilnim bonom'+'                    '+#13#13) then begin

          if pnlDN.Visible then
            BtnOK.SetFocus
          else
            BtnOKClick(Self);

        end
        else
          DBEditStevilka.SetFocus;

      end

      else if pnlStevilka.Visible AND (Metoda = 10) AND Kuponi_prm then begin

        if PoisciKupon(dmOdjava.tblRacuni_placVRSTA_REKLAME.AsInteger, dmOdjava.tblRacuni_placSTEVILKA.AsString,
                          dmOdjava.tblRacuni_placZNESEK.Value, KuponCheck,
                          Z_bona,K_bona, ZeObstaja) then
          BtnOK.SetFocus
        else
          DBEditStevilka.SetFocus;

      end

      else if pnlStevilka.Visible AND (Metoda = 14) AND Bon_kartica_prm then begin

        if PoisciBon_kartica(dmOdjava.tblRacuni_placSTEVILKA.AsString,
                             dmOdjava.tblRacuni_placZNESEK.Value,
                             Z_bona,K_bona, ZeObstaja) then begin
          if (Z_bona<>0) AND (tblRacuni_placDEVIZNI_ZNESEK.AsFloat > Z_bona-K_bona) then begin
            tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Z_bona-K_bona;
            PostaviZnesek;

            if not SporociloPotrdi('Vrednost bona     : '+FormatFloat('##,###,##0.00',Z_bona) +'                    '+#13#13+
                               'Korišèeno             : '+FormatFloat('##,###,##0.00',K_bona) +'                    '+#13#13+
                               'Neizkorišèeno       : '+FormatFloat('##,###,##0.00',Z_bona-K_bona)+ ' EUR'+'                    '+#13#13#13#13+
                               'VREDNOST PLAÈILA : '+FormatFloat('##,###,##0.00',tblRacuni_placDEVIZNI_ZNESEK.AsFloat)+ ' EUR'+'                    '+#13#13#13#13+
                               'Potrdi plaèilo z bonom'+'                    '+#13#13) then
              DBEditStevilka.SetFocus;
          end;
        end
        else
          DBEditStevilka.SetFocus;

      end

      else if pnlStevilka.Visible AND (Metoda = 15) AND Dobroimetje_prm then begin

        if PoisciDobroimetje(dmOdjava.tblRacuni_placM_REF.AsString,
                             dmOdjava.tblRacuni_placZNESEK.Value,
                             Z_bona, ZeObstaja, Naziv) then begin
          if (Z_bona<>0) AND (tblRacuni_placDEVIZNI_ZNESEK.AsFloat > Z_bona) then begin
            tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Z_bona;
            PostaviZnesek;

            if not SporociloPotrdi(
                               'Vrednost dobroimetja : '+FormatFloat('##,###,##0.00',Z_bona)+ ' EUR'+'                    '+#13#13#13#13+
                               'VREDNOST PLAÈILA   : '+FormatFloat('##,###,##0.00',tblRacuni_placDEVIZNI_ZNESEK.AsFloat)+ ' EUR'+'                    '+#13#13#13#13+
                               'Potrdi plaèilo z dobroimetjem'+'                    '+#13#13) then
              DBEditStevilka.SetFocus;
          end;
        end
        else
          DBEditStevilka.SetFocus;

      end;
    end;

  end;
end;

procedure TfrmDodaj_Placilo.FormCreate(Sender: TObject);
begin
  EditValuta.Text := SIT_str;
// Igor 28.05.2013 >> ok
  ed_VK.Visible := DarilniBonDLL_prm and DBonVarnostnaKoda_prm;
// Igor 28.05.2013 <<
end;

procedure TfrmDodaj_Placilo.DBEdit2Exit(Sender: TObject);
begin
  KontrolaRezervacija_OK(Self);
end;

procedure TfrmDodaj_Placilo.DBEditVRExit(Sender: TObject);
begin
  if (ActiveControl = BtnCancel) OR (ActiveControl = nil) then exit;

  KontrolaVR_OK(Self);
end;

procedure TfrmDodaj_Placilo.DBEditSMExit(Sender: TObject);
begin
  if (ActiveControl = BtnCancel) OR (ActiveControl = nil) then exit;

  KontrolaSM_OK(Self);
end;

procedure TfrmDodaj_Placilo.DBEditLikvExit(Sender: TObject);
begin
  if (ActiveControl = BtnCancel) OR (ActiveControl = nil) then exit;

  KontrolaLikv_OK(Self);
end;

procedure TfrmDodaj_Placilo.DBEditSNExit(Sender: TObject);
begin
  if (ActiveControl = BtnCancel) OR (ActiveControl = nil) then exit;

  KontrolaSN_OK(Self);
end;

procedure TfrmDodaj_Placilo.DBEditDNExit(Sender: TObject);
begin
  if (ActiveControl = BtnCancel) OR (ActiveControl = nil) then exit;

  KontrolaDN_OK(Self, false);
end;

procedure TfrmDodaj_Placilo.DBEditKuponExit(Sender: TObject);
var
  dmSQL1:TdmSql;
  Stavek : string;
begin
  if (ActiveControl = BtnCancel) OR (ActiveControl = nil) OR (ActiveControl = DBEditZnesek) then exit;

  dmSQL1:=TdmSql.Create(nil);
  with dmOdjava do begin
    Stavek := 'SELECT K.AKCIJA_ID, '+
                     'K.NAZIV, '+
                     'K.PARTNER_ID, '+
                     'K.DATUMPOD, '+
                     'K.DATUMPDO, '+
                     'K.DATUMKOD, '+
                     'K.DATUMKDO, '+
                     'K.VREDNOST, '+
                     'K.KUPON_CHECK '+
               ' FROM KUPON_AKCIJE K left outer join KUPON_AKCIJE_STRM K_SM on K.AKCIJA_ID = K_SM.AKCIJA_ID and '+
                                                                           ' K_SM.STR_MESTO_ID='+IntToStr(tblRacuni_placOBRAT_ID.AsInteger)+
              ' WHERE K.DATUMKOD <= SYSDATE AND K.DATUMKDO >= SYSDATE '+
                 ' and (K.FILTER_STRM=0 or K_SM.STR_MESTO_ID is not null)'+
                 ' and K.AKCIJA_ID='+IntToStr(tblRacuni_placVRSTA_REKLAME.AsInteger);


    dmsql1.query(Stavek, 'dbRecepc');

    if (not dmSQL1.Prazno) AND
       (dmSQL1.SQL.FieldByName('AKCIJA_ID').AsInteger=tblRacuni_placVRSTA_REKLAME.AsInteger) then begin
      tblRacuni_placPARTNER_ID.AsInteger := dmSQL1.SQL.FieldByName('PARTNER_ID').AsInteger;
      DBEditPartner.ReadOnly := true;
      KuponCheck := dmSQL1.SQL.FieldByName('KUPON_CHECK').AsInteger;
      if dmSQL1.SQL.FieldByName('VREDNOST').AsFloat <> 0 then begin
        tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Min(dmSQL1.SQL.FieldByName('VREDNOST').AsFloat, tblRacuni_placDEVIZNI_ZNESEK.AsFloat);
        DBEditZnesek.ReadOnly := true;
        PostaviZnesek;
      end
      else begin
        DBEditZnesek.ReadOnly := false;
      end;
      DBEditStevilka.SetFocus;
    end
    else begin
      DBEditKupon.SetFocus;
      PodajKupon(Self);
      {MessageDlg('Akcija ni veljavna ali ne obstaja!',mtError,[mbOk],0);}
    end;

  end;
  dmSQL1.Free;
  dmSQL1:=Nil;
end;

// Igor 19.12.2013 >>
procedure TfrmDodaj_Placilo.RazbijNiz(Niz : string);
begin
//  DBEditStevilka.Text := Copy(Niz, 1, Length(Niz)-DBon_VrK_dolzina_prm);
  dmOdjava.tblRacuni_placSTEVILKA.AsString := Copy(Niz, 1, Length(Niz)-DBon_VrK_dolzina_prm);
  ed_VK.Text := UpperCase(Copy(Niz, Length(Niz)-DBon_VrK_dolzina_prm+1, DBon_VrK_dolzina_prm));
end;

procedure TfrmDodaj_Placilo.DBEditStevilkaKeyPress(Sender: TObject;
  var Key: Char);
begin
  if (Metoda = 5) AND DarilniBonDLL_prm AND DBonVarnostnaKoda_prm AND (DBon_Stev_dolzina_prm<>0) then

    if Length(DBEditStevilka.Text) = DBon_Stev_dolzina_prm+DBon_VrK_dolzina_prm-1 then begin
      RazbijNiz(DBEditStevilka.Text + Key);

      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
      Perform(WM_NEXTDLGCTL, 0, 0);
    end;
end;

procedure TfrmDodaj_Placilo.ed_VKKeyPress(Sender: TObject; var Key: Char);
begin
  if (Metoda = 5) AND DarilniBonDLL_prm AND DBonVarnostnaKoda_prm AND (DBon_Stev_dolzina_prm<>0) then

    if Length(ed_VK.Text) = DBon_Stev_dolzina_prm+DBon_VrK_dolzina_prm-1 then begin
      RazbijNiz(ed_VK.Text + Key);

      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
    end;
end;
// Igor 19.12.2013 <<


end.
