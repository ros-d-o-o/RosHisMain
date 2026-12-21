unit FormDodajPlacilo1;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DB,DBCtrls, wwdblook, RzEdit,
  RzDBEdit, wwdbedit;


type
  TfrmDodajPlacilo1 = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    pnlZnesek: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    lblCrta: TLabel;
    DBEditZnesek: TDBEdit;
    DBEditValuta: TDBEdit;
    DBEditZnes: TDBEdit;
    EditValuta: TEdit;
    pnlPartner: TPanel;
    Label4: TLabel;
    DBNazivPartnerja: TDBEdit;
    pnlDatum: TPanel;
    Label3: TLabel;
    btnRazdeli: TSpeedButton;
    lblRazdeli: TLabel;
    DBEdit1: TDBEdit;
    pnlStevilka: TPanel;
    Label5: TLabel;
    DBEditStevilka: TDBEdit;
    ed_VK: TEdit;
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
    DBEditPartner: TDBEdit;
    DBLCombVrstaPlac: TwwDBLookupCombo;
    DBEdit4: TDBEdit;
    procedure FormActivate(Sender: TObject);
    procedure DBLCombVrstaPlacExit(Sender: TObject);
    procedure DBEditZnesekKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BtnOKClick(Sender: TObject);
    procedure BtnCancelClick(Sender: TObject);
    procedure DBEditPartnerExit(Sender: TObject);
    procedure DBEditZnesekExit(Sender: TObject);
    function KontrolaZneseka_OK(Sender: TObject) : boolean;
    function KontrolaPartner_OK(Sender: TObject) : boolean;
    function KontrolaRezervacija_OK(Sender: TObject) : boolean;
    function KontrolaStavilka_OK(Sender: TObject) : boolean;
    function KontrolaStavilkaBona_OK(Sender: TObject) : boolean;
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
  private
    { Private declarations }
    Metoda,TipPart,Curr_Plac_id,Curr_Pop_id : Integer;
    EMA_kartica : boolean;
    ValutaOznaka : string;
    RezId,PozicId,RezPart_id : LongInt;
    RezOseba : string;
//    TecajValute : Double;
    procedure ObdelajDeviznoPlacilo(direkt : boolean);
    procedure PostaviZnesek;
    procedure Obdelaj_EMA;
    procedure Obdelaj_ICE;
    function Partner_OK(Tip, Stevilka : LongInt; var Procent : Double; var RP : Integer) : boolean;
    procedure RazbijNiz(Niz : string);
  public
    { Public declarations }
    AutoCeki,AutoAvans : boolean;
    AutoAvansPozic : integer;
  end;

var
  frmDodajPlacilo1: TfrmDodajPlacilo1;

implementation

uses DataOdjava, FrmPartnerOracle, DataSQL, OdjavaGlob, Global_params,
  FormDodajPartner, DataTecaji, DataStor_Cenik, DataPartner, AppGlob,
  EmaConst, FormOdjava, FormObroki, UnitListeREC,
  UnitKonvertSQL, UnitPrevod, FormNosilec;

{$R *.DFM}

procedure PostaviVidnostMenjav;
begin
  with frmDodajPlacilo1,dmOdjava do begin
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

procedure PostaviVidnostPanel;
var
  Procent : Double;
  RP : Integer;
begin
  with frmDodajPlacilo1,dmOdjava do begin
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

//        ActiveControl := DBLCombVrstaPlac;
        DBLCombVrstaPlac.SetFocus;

        DBLCombVrstaPlac.DropDown;
        Exit;
      end;

    except
    end;


//!!    frmDodajPlacilo.Height := 241;
    btnRazdeli.Enabled := false;
    btnRazdeli.Visible := false;
    lblRazdeli.Visible := false;

    case Metoda of
      1    : begin
               {pnlDatum.Enabled := false;
               pnlStevilka.Enabled := false;
               pnlPartner.Enabled := false;
               pnlRezervacija.Enabled := false;
               pnlHit.Enabled := false;
               pnlDN.Enabled := false;

               {pnlDatum.Visible := false;
               pnlStevilka.Visible := false;
               pnlPartner.Visible := false;
               pnlRezervacija.Visible := false;
               pnlHit.Visible := false;
               pnlDN.Visible := false; }
               if (dmOdjava.tblRacuni_plac.State = dsInsert) AND (tblRacuni_placPARTNER_ID.AsInteger <> 0) then begin
                 tblRacuni_plac['PARTNER_ID'] := 0;
                 tblRacuni_plac['STEVILKA'] := '';
               end;
             end;
// Igor 13.12.2013 >>
      2,5,9,10: begin
// Igor 13.12.2013 <<
               {pnlPartner.Enabled := false;
               pnlStevilka.Enabled := true;
               pnlDatum.Enabled := false;
               pnlRezervacija.Enabled := false;
               pnlHit.Enabled := false;
               pnlDN.Enabled := false;
               {pnlPartner.Visible := false;
               pnlStevilka.Visible := true;
               pnlDatum.Visible := false;
               pnlRezervacija.Visible := false;
               pnlHit.Visible := false;
               pnlDN.Visible := false; }
               if (dmOdjava.tblRacuni_plac.State = dsInsert) AND (tblRacuni_placPARTNER_ID.AsInteger <> 0) then begin
                 tblRacuni_plac['PARTNER_ID'] := 0;
                 tblRacuni_plac['STEVILKA'] := '';
               end;
             end;
      8,11,12 : begin
               {pnlDatum.Enabled := false;
               pnlStevilka.Enabled := false;
               pnlPartner.Enabled := false;
               pnlRezervacija.Enabled := false;
               pnlHit.Enabled := true;
               pnlDN.Enabled := false;
               {pnlDatum.Visible := false;
               pnlStevilka.Visible := false;
               pnlPartner.Visible := false;
               pnlRezervacija.Visible := false;
               pnlHit.Visible := true;
               pnlDN.Visible := false;}
//!!               frmDodajPlacilo.Height := 280;
             end;
      else   begin
               {pnlPartner.Enabled := true;
               pnlStevilka.Enabled := true;
               pnlStevilka.Top := 106;
               pnlRezervacija.Enabled := false;
               pnlHit.Enabled := false;
               pnlDatum.Enabled := Metoda = 4;
               {pnlPartner.Visible := true;
               pnlStevilka.Visible := true;
               pnlStevilka.Top := 106;
               pnlRezervacija.Visible := false;
               pnlHit.Visible := false;
               pnlDatum.Visible := Metoda = 4; }
//!!               if pnlDatum.Visible then
//!!                 frmDodajPlacilo.Height := 274;

               pnlDN.Enabled := Metoda = 7;
               {pnlDN.Visible := Metoda = 7; }

               if dmOdjava.tblRacuni_plac.State = dsInsert then begin
                 if pnlDatum.Visible then begin
                   tblRacuni_plac['DATUM_UPDATE'] := Date;
                   btnRazdeli.Enabled := true;
                   btnRazdeli.Visible := true;
                   lblRazdeli.Visible := true;
                 end;

                 if (TipPart = 1) {(TipPart <> TipKreditor_prm)} AND (tblRacuniPARTNER_ID.AsInteger<>0) then begin
                   tblRacuni_plac['PARTNER_ID'] := tblRacuniPARTNER_ID.AsInteger {StSkupine};
                   tblRacuni_plac['STEVILKA'] := PodajStevDokumentaIzRezervacije;
                   if Partner_OK(TipPart, tblRacuni_placPARTNER_ID.AsInteger, Procent, RP) then begin
                     if {(Recepcija_prm='CATEZ') and} (ProvizijaPog<>-1) AND (TipPart<>TipKreditor_prm) then
                       tblRacuni_placPROVIZIJA.AsFloat := ProvizijaPog
                     else
                       tblRacuni_placPROVIZIJA.AsFloat := Procent;

                     if tblRacuni['ROK_PLACILA'] = null then
                       tblRacuni['ROK_PLACILA'] := RP;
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
//!!    if pnlDN.Visible AND (not (Metoda in [1,2,5,9,10])) then
// Igor 13.12.2013 <<
//!!      frmDodajPlacilo.Height := frmDodajPlacilo.Height + 35;


    if PlacRezPanel_prm AND
      ( (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDZ_prm) OR
        (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDNZ_prm) OR
        (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDB_prm) OR
        PlaciloJeZaAvans(tblRacuni_placTIP_PLACILO_ID.AsInteger) ) then begin
//!!      pnlRezervacija.Enabled := true;
      {pnlRezervacija.Visible := true;  }
//!!      frmDodajPlacilo.Height := frmDodajPlacilo.Height + pnlRezervacija.Height;
    end;

    PostaviVidnostMenjav;
  end;
end;

procedure TfrmDodajPlacilo1.FormShow(Sender: TObject);
var
  ID_tip : integer;
begin
  pnlZnesek.Enabled := true;
  pnlPartner.Enabled := true;
  pnlStevilka.Enabled := true;
  pnlStevilka.Top := 106;
  BtnCancel.Enabled := true;
// Igor 28.05.2013 >> ok
  ed_VK.Text := '';
// Igor 28.05.2013 <<

// Igor 03.01.2014 >>
  Curr_Plac_id := 0;
  Curr_Pop_id := 0;
// Igor 03.01.2014 <<
  AutoCeki := false;
  AutoAvans := false;
  DBEditZnesek.ReadOnly := false;

  if dmOdjava.tblRacuni_plac.State = dsInsert then begin
   { pnlDatum.Enabled := false;
    pnlStevilka.Enabled := false;
    pnlPartner.Enabled := false;
    pnlRezervacija.Enabled := false;
    pnlHit.Enabled := false;
    pnlDN.Enabled := false;
    {pnlDatum.Visible := false;
    pnlStevilka.Visible := false;
    pnlPartner.Visible := false;
    pnlRezervacija.Visible := false;
    pnlHit.Visible := false;
    pnlDN.Visible := false; }
    btnRazdeli.Enabled := false;
    btnRazdeli.Visible := false;
    lblRazdeli.Visible := false;
//!!    frmDodajPlacilo.Height := 241;

    DBLCombVrstaPlac.Enabled := true;
    DBLCombVrstaPlac.setfocus;
    DBLCombVrstaPlac.DropDown;
//    TecajValute := 1;
    dmOdjava.tblRacuni_placTECAJ.AsFloat := 1;
    ValutaOznaka := '';
    PostaviVidnostMenjav;
  end
  else begin
    PostaviVidnostPanel;
    DBEditZnesek.setfocus;
    DBLCombVrstaPlac.Enabled := false;
    DBEditZnesek.SelectAll;

   { with dmOdjava do
      if (tblRacuni_placVALUTA_ID.AsInteger = 0) OR
         (tblRacuni_placVALUTA_ID.AsInteger = VodilnaValuta_prm) then
        TecajValute := 1
      else begin
        if DeviznaCena then
          ID_tip := 1
        else
          ID_tip := 2;

        TecajValute := dmTecaji.VrniTec(Date,ID_tip, tblRacuni_placVALUTA_ID.AsInteger);
      end;  }
  end;
end;

procedure TfrmDodajPlacilo1.FormActivate(Sender: TObject);
var
  ID_tip : integer;
begin
(*  AutoCeki := false;
  AutoAvans := false;
  DBEditZnesek.ReadOnly := false;

  if dmOdjava.tblRacuni_plac.State = dsInsert then begin
   { pnlDatum.Enabled := false;
    pnlStevilka.Enabled := false;
    pnlPartner.Enabled := false;
    pnlRezervacija.Enabled := false;
    pnlHit.Enabled := false;
    pnlDN.Enabled := false;
    {pnlDatum.Visible := false;
    pnlStevilka.Visible := false;
    pnlPartner.Visible := false;
    pnlRezervacija.Visible := false;
    pnlHit.Visible := false;
    pnlDN.Visible := false; }
    btnRazdeli.Enabled := false;
    btnRazdeli.Visible := false;
    lblRazdeli.Visible := false;
    frmDodajPlacilo.Height := 241;

    DBLCombVrstaPlac.Enabled := true;
    ActiveControl := DBLCombVrstaPlac;
//!!!    DBLCombVrstaPlac.DropDown;
//    TecajValute := 1;
    dmOdjava.tblRacuni_placTECAJ.AsFloat := 1;
    ValutaOznaka := '';
    PostaviVidnostMenjav;
  end
  else begin
    PostaviVidnostPanel;
    ActiveControl := DBEditZnesek;
    DBLCombVrstaPlac.Enabled := false;
    DBEditZnesek.SelectAll;

   { with dmOdjava do
      if (tblRacuni_placVALUTA_ID.AsInteger = 0) OR
         (tblRacuni_placVALUTA_ID.AsInteger = VodilnaValuta_prm) then
        TecajValute := 1
      else begin
        if DeviznaCena then
          ID_tip := 1
        else
          ID_tip := 2;

        TecajValute := dmTecaji.VrniTec(Date,ID_tip, tblRacuni_placVALUTA_ID.AsInteger);
      end;  }
  end;
  *)
end;

procedure TfrmDodajPlacilo1.DBLCombVrstaPlacEnter(Sender: TObject);
begin
  Curr_Plac_id := dmOdjava.tblRacuni_placTIP_PLACILO_ID.AsInteger;
  if Curr_Pop_id=-1 then
    Curr_Pop_id := 0
  else
    Curr_Pop_id := dmOdjava.tblRacuni_placPopust_id.AsInteger;
end;

procedure TfrmDodajPlacilo1.DBLCombVrstaPlacChange(Sender: TObject);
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


procedure TfrmDodajPlacilo1.DBLCombVrstaPlacExit(Sender: TObject);
begin
  with dmOdjava do begin
    if (tblRacuni_plac.State = dsInsert) AND (Recepcija_prm='CATEZ') then begin
      if ((tblRacuni_plac['TIP_PLACILO_ID'] = AvansDZ_prm) OR
          (tblRacuni_plac['TIP_PLACILO_ID'] = AvansDB_prm) OR
          (tblRacuni_plac['TIP_PLACILO_ID'] = AvansDNZ_prm)) AND (not PrivilegijOK) then begin
//        ActiveControl := DBLCombVrstaPlac;
          DBLCombVrstaPlac.setfocus;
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
//        ActiveControl := DBLCombVrstaPlac;
        DBLCombVrstaPlac.setfocus;
        DBLCombVrstaPlac.DropDown;
        Exit;
      end
      else if (tblRacuniPOPUST_ID_1.AsInteger<>0) OR
              (tblRacuniPOPUST_ID_2.AsInteger<>0) OR
              (tblRacuniPOPUST_ID_3.AsInteger<>0) OR
              (tblRacuniPOPUST_ID_4.AsInteger<>0) then begin
        if Prevedi_prm then
          SplosnaNapaka('Na raèunu je veè stavljen popust. OVA NAPLATA NIJE DOZVOLJA!')
        else
          SplosnaNapaka('Na raèunu je že podan popust. TO PLAÈILO NI DOVOLJENO!');
        Curr_Pop_id := -1;
        tblRacuni_plac['TIP_PLACILO_ID'] := Defolt_placilo_prm;
//        ActiveControl := DBLCombVrstaPlac;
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
    frmOdjava.ObdelajPlacilo_Popust(dmOdjava.tblRacuni_placPopust_id.AsInteger, 0);

  if ValutaOznaka <> '' then
    ObdelajDeviznoPlacilo(true);

end;

procedure TfrmDodajPlacilo1.PodajKreditorja(Sender: TObject);
var Partner : LongInt;
begin
  with dmOdjava do
    if dmPartner.IzberiPartnerja(TipPart, Partner) then
      tblRacuni_plac['PARTNER_ID'] := Partner;
end;

procedure TfrmDodajPlacilo1.PodajRezervacijo(Sender: TObject);
var
  OK : boolean;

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
                   ' FROM REZERVACIJA,REZERV_DOLOCILA,PARTNER '+
                   ' WHERE REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
                     ' AND REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                     ' AND REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(StRezerv)+
                   ' ) R, '+
                   '(select RACUNI_PLACILA.REZERVACIJA_ID, RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.POZICIJA, '+
                           'PLACILO.TIP_PLACILO, RACUNI_PLACILA.DEVIZNI_ZNESEK as ZNESEK, VALUTA.OZNAKA '+
                     ' from RACUNI_PLACILA, PLACILO, VALUTA '+
                    ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                      ' and RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID '+
                      ' and nvl(RACUNI_PLACILA.STATUS,0) <> 3 '+
                      ' and nvl(RACUNI_PLACILA.RACUN_ID,0) = 0 '+
                      ' and nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) <> 0) P '+
                  ' where R.REZERVACIJA_ID = P.REZERVACIJA_ID(+)'), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger=StRezerv) then begin

        if PotrdiRezervacijo then begin
          PozicId := dmSQL.SQL.FieldByName('POZICIJA').AsInteger;
          tblRacuni_plac['REZERVACIJA_ID'] := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
          OK := true;
        end;
      end;
    end;

    if not OK then begin
      if ListaRezervacij_Avans(0,TekociObrat, RezId,PozicId,RezPart_id,RezOseba) then begin
        tblRacuni_plac['REZERVACIJA_ID'] := RezId;
        OK := true;
      end;
    end;

    if OK AND (PozicId <> 0) AND PotrdiPrenos then begin
      AutoAvans := true;
      AutoAvansPozic := PozicId;
      BtnCancelClick(Self);
    end;
  end;
end;

procedure TfrmDodajPlacilo1.PodajVrstoReklame(Sender: TObject);
var ID : LongInt;
    Naziv : string;
begin
  with dmOdjava do
    if ListaVrstaReklame(ID, Naziv) then
      tblRacuni_plac['VRSTA_REKLAME'] := ID;
end;

procedure TfrmDodajPlacilo1.PodajStrMesto(Sender: TObject);
var ID : LongInt;
    Naziv : string;
begin
  with dmOdjava do
    if ListaSTR_MEST_all(ID, Naziv) then
      tblRacuni_plac['STR_MESTO'] := ID;
end;

procedure TfrmDodajPlacilo1.PodajLikvidator(Sender: TObject);
var ID : LongInt;
    Naziv : string;
begin
  with dmOdjava do
    if ListaOsebja(ID_Nosilec_prm, ID, Naziv) then
      tblRacuni_plac['LIKVIDATOR'] := ID;
end;

procedure TfrmDodajPlacilo1.PodajStatNalog(Sender: TObject);
var ID : LongInt;
    Naziv : string;
begin
  with dmOdjava do
    if ListaStatisticniNalog(ID, Naziv) then
      tblRacuni_plac['STAT_NALOG'] := ID;
end;

procedure TfrmDodajPlacilo1.PodajDelovniNalog(Sender: TObject);
var ID,P_id : LongInt;
    Naziv : string;
begin
  with dmOdjava do begin
    if TipPart <> TipKreditor_prm then
      P_id := tblRacuni_placPARTNER_ID.AsInteger
    else
      P_id := 0;

    if ListaDelovniNalog(1, P_id, {tblRacuni_placPARTNER_ID.AsInteger,} ID, P_id, Naziv) then begin
      tblRacuni_plac['STAT_NALOG'] := ID;

//      if (TipPart <> TipKreditor_prm) {(tblRacuni_placPARTNER_ID.AsInteger=0)} and (P_id<>0) then
//        tblRacuni_placPARTNER_ID.AsInteger := P_id;
    end;
  end;
end;

procedure TfrmDodajPlacilo1.VstaviKreditorja(Sender: TObject);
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
          OK := frmDodajPartner.VstaviPartnerja(TekociObrat,TekocaOseba, Partner)
        else
          OK := frmDodajPartner.VsebinaVstaviPartnerja(TekociObrat,TekocaOseba, Partner);

        if OK then
          tblRacuni_plac['PARTNER_ID'] := Partner;
      finally
        frmDodajPartner.Free;
        frmDodajPartner:=Nil;
      end;
    end;
end;

procedure TfrmDodajPlacilo1.PodajSQLKreditorja(Sender: TObject);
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

procedure TfrmDodajPlacilo1.ObdelajDeviznoPlacilo(direkt : boolean);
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

procedure TfrmDodajPlacilo1.DBEditZnesekKeyDown(Sender: TObject;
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
                  PodajRezervacijo(Self);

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

procedure TfrmDodajPlacilo1.BtnOKClick(Sender: TObject);

  function Podatki_OK : boolean;
  begin
    Result := KontrolaZneseka_OK(Self) AND
              KontrolaPartner_OK(Self) AND
              KontrolaRezervacija_OK(Self) AND
              KontrolaStavilka_OK(Self) AND
              KontrolaStavilkaBona_OK(Self) AND
              KontrolaVR_OK(Self) AND
              KontrolaSM_OK(Self) AND
              KontrolaLikv_OK(Self) AND
              KontrolaSN_OK(Self) AND
              KontrolaDN_OK(Self, true);
  end;

begin
  BtnOk.SetFocus;
  if Podatki_OK then begin
    Close;
    ModalResult := mrOK;
  end;
end;

procedure TfrmDodajPlacilo1.BtnCancelClick(Sender: TObject);
begin
  Close;
  ModalResult := mrCancel;
end;

function TfrmDodajPlacilo1.Partner_OK(Tip, Stevilka : LongInt; var Procent : Double; var RP : Integer) : boolean;
begin
  Result := false;
  Procent := 0;
  RP := 0;

  try
    if Tip = TipKreditor_prm then begin
//Igor 26.04.2013 >>  ok
      if OmejitevKK_prm <> '' then
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select PARTNER_ID,PROVIZIJA,DOB_ROK_PLA from PARTNER where NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+
                    ' AND PARTNER_ID in (' + OmejitevKK_prm + ') '+
                    ' AND PARTNER_ID='+IntToStr(Stevilka)), 'dbRecepc')
      else
//Igor 26.04.2013 <<
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select PARTNER_ID,PROVIZIJA,DOB_ROK_PLA from PARTNER where NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+
                    ' AND PARTNER_ID='+IntToStr(Stevilka)), 'dbRecepc');
    end
    else if (Tip in [5,8]) and KontrolaReprezentac_prm then
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select P.PARTNER_ID,P.PROVIZIJA,P.DOB_ROK_PLA '+
                    'from PARTNER P, STR_MESTO A, STR_MESTO B '+
                   'where A.STR_MESTO_ID = '+IntToStr(dmOdjava.TekociObrat) +
                    ' and A.FIRMA = B.FIRMA '+
                    ' and P.OCE_PARTNER_ID = B.STR_MESTO_ID '+
                    ' and NVL(P.V_UPORABI,0)<>2 AND P.PARTNER_ID='+IntToStr(Stevilka)), 'dbRecepc')
    else
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select PARTNER_ID,PROVIZIJA,DOB_ROK_PLA from PARTNER where NVL(V_UPORABI,0)<>2 AND PARTNER_ID='+IntToStr(Stevilka)), 'dbRecepc');

    Result := (not dmSQL.Prazno) AND
              (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger=Stevilka);

    if Result then begin
      Procent := dmSQL.SQL.FieldByName('PROVIZIJA').AsFloat;
      if dmSQL.SQL.FieldByName('DOB_ROK_PLA').AsInteger<>0 then
        RP := dmSQL.SQL.FieldByName('DOB_ROK_PLA').AsInteger
      else
        RP := 8;
    end;

  except
  end;
end;

procedure TfrmDodajPlacilo1.DBEditPartnerExit(Sender: TObject);
var
  Procent : Double;
  RP : Integer;
begin
  if ActiveControl = DBEditZnesek then Exit;

  with dmOdjava do
    if pnlPartner.Visible {!!!AND (Metoda <> 4)???? v komentar 16.10.2000} then
      if Partner_OK(TipPart, tblRacuni_placPARTNER_ID.AsInteger, Procent, RP) then begin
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
      end

      else begin
        if pnlPartner.Enabled then
           DBEditPartner.setfocus;
        PodajKreditorja(Self);
        {DBLCombPartner.DropDown;}
      end;
end;

procedure TfrmDodajPlacilo1.PostaviZnesek;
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

function TfrmDodajPlacilo1.KontrolaZneseka_OK(Sender: TObject) : boolean;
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
      DBEditZnesek.setfocus;
      Result := false;
    end;
end;

function TfrmDodajPlacilo1.KontrolaPartner_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmOdjava do
    if pnlPartner.Visible AND (tblRacuni_placPARTNER_ID.AsInteger = 0) then begin
      if pnlPartner.Enabled then
        DBEditPartner.setfocus
      else
        PodajKreditorja(Self);
      Result := false;
    end;
end;

function TfrmDodajPlacilo1.KontrolaRezervacija_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmOdjava do
    if pnlRezervacija.Visible AND (Recepcija_prm<>'BLED_GHT') AND
       ( (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDZ_prm) OR
         (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDNZ_prm) OR
         (tblRacuni_placTIP_PLACILO_ID.AsInteger = AvansDB_prm) OR
         PlaciloJeZaAvans(tblRacuni_placTIP_PLACILO_ID.AsInteger) ) AND
       (dmOdjava.tblRacuni_placREZERVACIJA_ID.AsString = '') AND
       (dmOdjava.tblRacuni_placPOGODBA_ID.AsString = '') then begin
      DBEdit2.setfocus;
      Result := false;
    end;
end;

function TfrmDodajPlacilo1.KontrolaStavilka_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmOdjava do
// Igor 13.12.2013 >>
    if pnlStevilka.Visible AND (Metoda in [5,9,10]) AND (dmOdjava.tblRacuni_placSTEVILKA.AsString = '') then begin
// Igor 13.12.2013 <<
      DBEditStevilka.setfocus;
      Result := false;
    end
// Igor 13.12.2013 >>
    else if pnlStevilka.Visible AND (Metoda = 5) AND DarilniBonDLL_prm AND DBonVarnostnaKoda_prm AND (ed_VK.Text = '') then begin
      ed_VK.setfocus;
      Result := false;
    end;
// Igor 13.12.2013 <<

end;

function TfrmDodajPlacilo1.KontrolaStavilkaBona_OK(Sender: TObject) : boolean;
var
  Z_bona, K_bona : double;
  Ok : boolean;
begin
  Result := true;

  with dmOdjava do
    if pnlStevilka.Visible AND (Metoda = 5) AND DarilniBonDLL_prm then begin
      if not BonDLL_aktiv then
        BonDLL_aktiv := InitBonDLL;

// Igor 28.05.2013 >> ok
      if DBonVarnostnaKoda_prm then
        Ok := FkoriscenoVK(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString), ed_VK.Text, tblRacuni_placZNESEK.Value)
      else
        Ok := Fkorisceno(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString), tblRacuni_placZNESEK.Value);

//      if not Fkorisceno(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString), tblRacuni_placZNESEK.Value) then begin
      if not Ok then begin
// Igor 28.05.2013 <<
        DBEditStevilka.setfocus;
        Result := false;
      end
      else begin
        try
          Z_bona := Fgetznesekbona(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString));
          K_bona := Fgetkorisceno(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString));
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
// Igor 19.12.2013 >>
    else if pnlStevilka.Visible AND (Metoda = 10) AND Kuponi_prm then begin

      Ok := KoristiKupon(dmOdjava.tblRacuni_placSTEVILKA.AsString,
                         dmOdjava.tblRacuni_placZNESEK.Value,
                         dmOdjava.tblRacuni_placOBRAT_ID.AsInteger,
                         dmOdjava.tblRacuni_placOSEBA_ID.AsInteger,
                         dmOdjava.tblRacuni_placRACUN_ID.AsInteger,
                         dmOdjava.tblRacuni_placRACUN_ZAP.AsInteger);

      if not Ok then begin
        DBEditStevilka.setfocus;
        Result := false;
      end
      else begin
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
      end;
    end;
// Igor 19.12.2013 <<

end;

function TfrmDodajPlacilo1.KontrolaVR_OK(Sender: TObject) : boolean;
begin
  Result := true;

  if pnlHit.Visible AND (dmOdjava.tblRacuni_placNazivVrstaReklame.AsString = '') then begin
    DBEditVR.setfocus;
    Result := false;
  end;
end;

function TfrmDodajPlacilo1.KontrolaSM_OK(Sender: TObject) : boolean;
begin
  Result := true;

  if pnlHit.Visible AND (dmOdjava.tblRacuni_placNazivStrMesto.AsString = '') then begin
    DBEditSM.setfocus;
    Result := false;
  end;
end;

function TfrmDodajPlacilo1.KontrolaLikv_OK(Sender: TObject) : boolean;
begin
  Result := true;

  if pnlHit.Visible AND (dmOdjava.tblRacuni_placNazivLikvidator.AsString = '') then begin
    DBEditLikv.setfocus;
    Result := false;
  end;
end;

function TfrmDodajPlacilo1.KontrolaSN_OK(Sender: TObject) : boolean;
begin
  Result := true;

  if pnlHit.Visible AND (dmOdjava.tblRacuni_placNazivStatNalog.AsString = '') then begin
    DBEditSN.setfocus;
    Result := false;
  end;
end;

function TfrmDodajPlacilo1.KontrolaDN_OK(Sender: TObject; pozor : boolean) : boolean;
begin
  Result := true;

  if pnlDN.Visible AND (dmOdjava.tblRacuni_placSTAT_NALOG.AsInteger<>0) AND (dmOdjava.tblRacuni_placNazivStatNalog.AsString = '') then begin
    DBEditDN.setfocus;
    Result := false;
  end
  else if pnlDN.Visible AND (dmOdjava.tblRacuni_placSTAT_NALOG.AsInteger=0) AND KontrolaDelovniNalog_prm AND pozor then begin
    Result := Application.MessageBox(PChar(PrevedenTekst('Delovni nalog ni podan! Nadaljujem?')), PChar(PrevedenTekst('Potrdi')),
                              MB_ICONINFORMATION+MB_YESNO) = IDYES;
    if not Result then
      DBEditDN.setfocus;
  end;
end;

procedure TfrmDodajPlacilo1.Obdelaj_EMA;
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
      DBEditZnesek.setfocus;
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

procedure TfrmDodajPlacilo1.Obdelaj_ICE;
var
  TipKartice,St_Slipa: String;
  Provizija : double;
begin
  with dmOdjava do begin
    if tblRacuni_placZNESEK.AsFloat <> tblRacuni_placDEVIZNI_ZNESEK.AsFloat then begin
      SplosnaNapaka('Pozor napaka! Ponovi postopek!');
      DBEditZnesek.setfocus;
      Exit;
    end;


    frmDodajPlacilo1.Enabled := false;

    if Placaj_Z_Kreditno_Kartico_ICE(IniDat_ICE_prm, IntToStr(tblRacuni_placOBRAT_ID.AsInteger)+' RAC:'+IntToStr(tblRacuni_placRACUN_ID.AsInteger),
                                             tblRacuni_placZNESEK.AsFloat, VodilnaValuta_prm,
                                             St_POS_prm, tblRacuni_placOSEBA_ID.AsInteger,
                                             TipKartice, St_Slipa) then begin

      (*TipKartice := 'DINERS';
      St_Slipa := '123';*)

      dmSQL.Query('select PARTNER.PARTNER_ID,PARTNER.PROVIZIJA from PARTNER '+
                  ' where PARTNER.SKLIC like '''+TipKartice+'''', 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger<>0) then begin
        Provizija := dmSQL.SQL.FieldByName('PROVIZIJA').AsFloat;
        tblRacuni_placPARTNER_ID.AsInteger := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        tblRacuni_placPROVIZIJA.AsFloat := Provizija;
        try
          tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger := StrToInt(St_Slipa);
        except
        end;

        frmDodajPlacilo1.Enabled := true;

        if pnlDN.Visible then begin
          pnlZnesek.Enabled := false;
          pnlPartner.Enabled := false;
          pnlStevilka.Enabled := false;
          BtnCancel.Enabled := false;
          DBEditDN.setfocus;
        end
        else begin
          pnlZnesek.Enabled := false;
          pnlPartner.Enabled := false;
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

        frmDodajPlacilo1.Enabled := true;

        if pnlDN.Visible then begin
          pnlZnesek.Enabled := false;
          pnlPartner.Enabled := false;
          pnlStevilka.Enabled := false;
          BtnCancel.Enabled := false;
          DBEditDN.setfocus;
        end
        else begin
          pnlZnesek.Enabled := false;
          pnlPartner.Enabled := false;
          pnlStevilka.Enabled := false;
          BtnCancel.Enabled := false;
          BtnOKClick(Self);
        end;

        frmOdjava.btnEscape.Enabled := false;
      end;
    end
    else begin
      frmDodajPlacilo1.Enabled := true;
      DBEditZnesek.setfocus;
    end;

    frmDodajPlacilo1.Enabled := true;
  end;
end;

procedure TfrmDodajPlacilo1.DBEditZnesekExit(Sender: TObject);
begin
  PostaviZnesek;
  if KontrolaZneseka_OK(Self) then
{    if Obdelaj_EMA_prm AND EMA_kartica AND (ActiveControl = DBEditPartner) then
      Obdelaj_EMA
    else if Obdelaj_ICE_prm AND EMA_kartica AND (ActiveControl = DBEditPartner) then
      Obdelaj_ICE;}
{  if dmOdjava.tblRacuni_plactip_placilo_id.asinteger=3 then  Begin
    DBEditPartner.SetFocus;
  End;}
  
end;

procedure TfrmDodajPlacilo1.DBEditPartnerEnter(Sender: TObject);
begin
    if Obdelaj_EMA_prm AND EMA_kartica AND (ActiveControl = DBEditPartner) then
      Obdelaj_EMA
    else if Obdelaj_ICE_prm AND EMA_kartica AND (ActiveControl = DBEditPartner) then
      Obdelaj_ICE
    else
      DBEditPartner.Refresh;
end;

procedure TfrmDodajPlacilo1.FormKeyPress(Sender: TObject; var Key: Char);
begin
  {if (ActiveControl = DBLCombVrstaPlac) AND
     (DBLCombVrstaPlac.ListVisible) then
    Exit;}
  if Key = #13 then begin                        { if it's an enter key }
    //Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajPlacilo1.FormCloseQuery(Sender: TObject;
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
        dmSQL.Query('select * from PARTNER where PARTNER_ID='+IntToStr(RezPart_id), 'dbRecepc');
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
    if Bally_prm AND (dmOdjava.tblRacuni_placPopust_id.AsInteger <> 0) AND (dmOdjava.tblRacuni_placMetoda.AsInteger in [11,12]) then begin
      frmOdjava.ObdelajPlacilo_Popust(dmOdjava.tblRacuni_placPopust_id.AsInteger, dmOdjava.tblRacuni_placZNESEK.AsFloat);
      dmOdjava.tblRacuni_plac['ZNESEK'] := 0;
      dmOdjava.tblRacuni_plac['DEVIZNI_ZNESEK'] := 0;
    end;
// Igor 08.01.2014 <<
  end;

  {pnlDatum.Visible := false;
  pnlStevilka.Visible := false;
  pnlPartner.Visible := false;
  pnlRezervacija.Visible := false;
  pnlHit.Visible := false;
  pnlDN.Visible := false; }
end;

procedure TfrmDodajPlacilo1.btnRazdeliClick(Sender: TObject);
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
        {frmDodajPlacilo.Close;}
        BtnOKClick(Self);
      end;
    finally
      frmObroki.Free;
      frmObroki:=Nil;
    end;
end;


procedure TfrmDodajPlacilo1.DBEditStevilkaExit(Sender: TObject);
var
  Z_bona, K_bona : double;
  OK : boolean;
  Tekst : string;
begin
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
       (ActiveControl = ed_VK) then Exit;
// Igor 28.05.2013 <<

    with dmOdjava do
      if pnlStevilka.Visible AND (Metoda = 5) AND DarilniBonDLL_prm then begin
        if not BonDLL_aktiv then
          BonDLL_aktiv := InitBonDLL;

        Z_bona := Fgetznesekbona(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString));
        K_bona := Fgetkorisceno(StrToInt(dmOdjava.tblRacuni_placSTEVILKA.AsString));
//        if Z_bona-K_bona<>0 then
        if SporociloPotrdi('Vrednost bona     : '+FormatFloat('##,###,##0.00',Z_bona) +'                    '+#13#13+
                           'Korišèeno             : '+FormatFloat('##,###,##0.00',K_bona) +'                    '+#13#13+
                           'NEIZKORIŠÈENO : '+FormatFloat('##,###,##0.00',Z_bona-K_bona)+ ' EUR'+'                    '+#13#13#13#13+
                           'Potrdi prenos neizkorišèene vrednosti?'+'                    '+#13#13) then begin

          tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Z_bona-K_bona;
          PostaviZnesek;
        end;

        BtnOK.setfocus;
      end
// Igor 19.12.2013 >>
      else if pnlStevilka.Visible AND (Metoda = 10) AND Kuponi_prm then begin

        OK := PoisciKupon(dmOdjava.tblRacuni_placSTEVILKA.AsString, tblRacuni_placZNESEK.Value, false, Z_bona,K_bona);

        if OK then begin
          if tblRacuni_placDEVIZNI_ZNESEK.AsFloat > Z_bona-K_bona then
            tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Z_bona-K_bona;

          MessageDlg('VREDNOST KUPONA : '+FormatFloat('##,###,##0.00',Z_bona)+ ' EUR'+'                    '+#13,mtInformation,[mbOk],0);
         { if SporociloPotrdi('Vrednost kupona : '+FormatFloat('##,###,##0.00',Z_bona) +'                    '+#13#13+
                             'Korišèeno             : '+FormatFloat('##,###,##0.00',K_bona) +'                    '+#13#13+
                             'NEIZKORIŠÈENO : '+FormatFloat('##,###,##0.00',Z_bona-K_bona)+ ' EUR'+'                    '+#13#13#13#13+
                             'Potrdi prenos neizkorišèene vrednosti?'+'                    '+#13#13) then begin}

            tblRacuni_placDEVIZNI_ZNESEK.AsFloat := Z_bona-K_bona;
            DBEditZnesek.ReadOnly := true;
            PostaviZnesek;
          {end;}

          BtnOK.setfocus;
        end
        else
          DBEditStevilka.setfocus;

      end;
// Igor 19.12.2013 <<

  end;
end;

procedure TfrmDodajPlacilo1.FormCreate(Sender: TObject);
begin
  EditValuta.Text := SIT_str;
// Igor 28.05.2013 >> ok
  ed_VK.Visible := DarilniBonDLL_prm and DBonVarnostnaKoda_prm;
// Igor 28.05.2013 <<
end;

procedure TfrmDodajPlacilo1.DBEdit2Exit(Sender: TObject);
begin
  KontrolaRezervacija_OK(Self);
end;

procedure TfrmDodajPlacilo1.DBEditVRExit(Sender: TObject);
begin
  if (ActiveControl = BtnCancel) OR (ActiveControl = nil) then exit;

  KontrolaVR_OK(Self);
end;

procedure TfrmDodajPlacilo1.DBEditSMExit(Sender: TObject);
begin
  if (ActiveControl = BtnCancel) OR (ActiveControl = nil) then exit;

  KontrolaSM_OK(Self);
end;

procedure TfrmDodajPlacilo1.DBEditLikvExit(Sender: TObject);
begin
  if (ActiveControl = BtnCancel) OR (ActiveControl = nil) then exit;

  KontrolaLikv_OK(Self);
end;

procedure TfrmDodajPlacilo1.DBEditSNExit(Sender: TObject);
begin
  if (ActiveControl = BtnCancel) OR (ActiveControl = nil) then exit;

  KontrolaSN_OK(Self);
end;

procedure TfrmDodajPlacilo1.DBEditDNExit(Sender: TObject);
begin
  if (ActiveControl = BtnCancel) OR (ActiveControl = nil) then exit;

  KontrolaDN_OK(Self, false);
end;

// Igor 19.12.2013 >>
procedure TfrmDodajPlacilo1.RazbijNiz(Niz : string);
begin
//  DBEditStevilka.Text := Copy(Niz, 1, Length(Niz)-DBon_VrK_dolzina_prm);
  dmOdjava.tblRacuni_placSTEVILKA.AsString := Copy(Niz, 1, Length(Niz)-DBon_VrK_dolzina_prm);
  ed_VK.Text := Copy(Niz, Length(Niz)-DBon_VrK_dolzina_prm+1, DBon_VrK_dolzina_prm);
end;

procedure TfrmDodajPlacilo1.DBEditStevilkaKeyPress(Sender: TObject;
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

procedure TfrmDodajPlacilo1.ed_VKKeyPress(Sender: TObject; var Key: Char);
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


