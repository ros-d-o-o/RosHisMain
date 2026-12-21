unit FormPlacilaRez;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, DBCtrls, ExtCtrls, ComCtrls, Math;

type
  TfrmPlacilaRez = class(TForm)
    StatusBar1: TStatusBar;
    pnlZnesek: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    DBLCombVrstaPlac: TDBLookupComboBox;
    edZnesek: TDBEdit;
    DBLookupComboBox2: TDBLookupComboBox;
    pnlPartner: TPanel;
    Label4: TLabel;
    btnPartner: TSpeedButton;
    DBEditPartner: TDBEdit;
    edNazivPartnerja: TEdit;
    pnlStevilka: TPanel;
    Label5: TLabel;
    DBEditStevilka: TDBEdit;
    pnlButtons: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    pnlDatum: TPanel;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    Panel2: TPanel;
    procedure FormActivate(Sender: TObject);
    procedure DBLCombVrstaPlacExit(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBEditPartnerKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnPartnerClick(Sender: TObject);
    procedure DBEditPartnerExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit1Exit(Sender: TObject);
    procedure DBEditPartnerEnter(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure edZnesekEnter(Sender: TObject);
    procedure DBEditStevilkaExit(Sender: TObject);
    procedure edZnesekExit(Sender: TObject);
  private
    { Private declarations }
    Metoda : LongInt;
    TipPart : Integer;
    EMA_kartica : boolean;
    ZnesekTmp : Double;
    procedure PostaviVidnostPanel;
    function KontrolaZneseka_OK(Sender: TObject) : boolean;
    function KontrolaPartner_OK(Sender: TObject) : boolean;
    function KontrolaStavilka_OK(Sender: TObject) : boolean;
    procedure Obdelaj_ICE;
  public
    { Public declarations }
    procedure DodajanjePlacila;
    procedure SpreminjanjePlacila;
    procedure VpogledPlacila;
  end;

var
  frmPlacilaRez: TfrmPlacilaRez;

implementation

uses DataPlacilaRez, AppGlob, FrmPartnerOracle, Global_params, DataPartner, DB,
  DataRezervacije, UnitListeREC, DialogOsnova, DataTecaji,
  FormIzpisAvRacuna, DataSQL, DataPogodbe, DataAIOsnovaSeqRCP, StrFunc,
  UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmPlacilaRez.PostaviVidnostPanel;
var
  Placnik_id : Integer;

  function ObstajaPlacnikIzPogodbe(pog_id : integer; var Plac_id : integer) : boolean;
  begin
    Result := false;
    Plac_id := 0;
    dmSQL.Query('select POG_PARTNER_ID,NAR_PARTNER_ID from POGODBA where POGODBA_ID = '+IntToStr(pog_id), 'DBRECEPC');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('NAR_PARTNER_ID').AsInteger<>0) AND
       (dmSQL.SQL.FieldByName('NAR_PARTNER_ID').AsInteger<>dmSQL.SQL.FieldByName('POG_PARTNER_ID').AsInteger) then begin
      Plac_id := dmSQL.SQL.FieldByName('NAR_PARTNER_ID').AsInteger;
      Result := true;
    end;
  end;

begin
  with dmPlacilaRez do begin
    if tblTipiPlacil.Locate('TIP_PLACILO_ID',sqlPlacila['TIP_PLACILO_ID'],[]) then begin
      Metoda := tblTipiPlacilMETODA.AsInteger;
      TipPart := tblTipiPlacilTIP_PARTNER.AsInteger;
      EMA_kartica := (TipPart = TipKreditor_prm) AND (tblTipiPlacilKNJ_SIFRA.AsString = 'A');
      DBLookupComboBox2.ReadOnly := false;

      if (tblTipiPlacilKNJ_SIFRA.AsString <> 'A') AND
         (tblTipiPlacilKNJ_SIFRA.AsString <> '0') AND
         (sqlPlacila.State = dsInsert) then begin
        sqlPlacila['VALUTA_ID'] := dmTecaji.VrniValuta_ID(tblTipiPlacilKNJ_SIFRA.AsString);
        DBLookupComboBox2.ReadOnly := true;
      end;
    end
    else begin
      Metoda := 1;
      TipPart := 0;
      EMA_kartica := false;
    end;

    case Metoda of
      1    : begin
               pnlStevilka.Visible := false;
               pnlPartner.Visible := false;
             end;
      2,5,9,10: begin
               pnlPartner.Visible := false;
               pnlStevilka.Visible := true;
             end;
      else   begin
               pnlPartner.Visible := true;
               pnlStevilka.Visible := true;
               if sqlPlacila.State = dsInsert then begin
                 if (TipPart <> TipKreditor_prm) AND (sqlPlacilaREZERVACIJA_ID.AsInteger<>0) AND
                                                     (dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger<>0) then begin
                   if dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger<>0 then
                     sqlPlacila['PARTNER_ID'] := dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger
                   else if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger<>0) AND
                            ObstajaPlacnikIzPogodbe(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger, Placnik_id) then
                     sqlPlacila['PARTNER_ID'] := Placnik_id
                   else
                     sqlPlacila['PARTNER_ID'] := dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger {StSkupine};
                   edNazivPartnerja.Text := NazivPartnerja(sqlPlacilaPARTNER_ID.AsInteger);
                 end
                 else if (TipPart <> TipKreditor_prm) AND (sqlPlacilaPOGODBA_ID.AsInteger<>0) AND
                                                          (dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger<>0) then begin
                   sqlPlacila['PARTNER_ID'] := dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger {StSkupine};
                   edNazivPartnerja.Text := NazivPartnerja(sqlPlacilaPARTNER_ID.AsInteger);
                 end
                 else if sqlPlacilaPARTNER_ID.AsInteger <> 0 then
                   sqlPlacila['PARTNER_ID'] := 0;
               end;
             end;
    end;

    pnlDatum.Visible := not (ObdelajPrejemek_prm AND
                             (sqlPlacilaTIP_PLACILO_ID.AsInteger <> AvansDNZ_prm) AND
                             (sqlPlacilaTIP_PLACILO_ID.AsInteger <> AvansDB_prm) AND
//                             (sqlPlacilaTIP_PLACILO_ID.AsInteger <> AvansWEB_prm) AND
                             (sqlPlacilaTIP_PLACILO_ID.AsInteger <> AvansDZ_prm));





  end;
end;

procedure TfrmPlacilaRez.FormActivate(Sender: TObject);
begin
  inherited;
  if dmPlacilaRez.sqlPlacila.State = dsInsert then begin
    DBLookupComboBox2.ReadOnly := false;
    pnlStevilka.Visible := false;
    pnlPartner.Visible := false;
    pnlDatum.Visible := false;
    ActiveControl := DBLCombVrstaPlac;
    DBLCombVrstaPlac.DropDown;
  end
  else begin
    DBLookupComboBox2.ReadOnly := false;
    PostaviVidnostPanel;
    ActiveControl := edZnesek;
    edZnesek.SelectAll;
  end;
end;

function PrivilegijOK : boolean;
begin
  Result := not Prioriteta_prm;

  if (not Result) AND (AppGlob.Privilegiji <> '') then
    Result := (AppGlob.Privilegiji[1] = 'X');{ OR
              (AppGlob.Privilegiji[1] = 'L');}
end;

procedure TfrmPlacilaRez.DBLCombVrstaPlacExit(Sender: TObject);
begin
  inherited;
  PostaviVidnostPanel;

  with dmPlacilaRez do begin
    if (sqlPlacila.State = dsInsert) AND (Recepcija_prm='CATEZ') then begin
      if ((sqlPlacila['TIP_PLACILO_ID'] = AvansDZ_prm) OR
          (sqlPlacila['TIP_PLACILO_ID'] = AvansDB_prm) OR
          (sqlPlacila['TIP_PLACILO_ID'] = AvansDNZ_prm)) AND (not PrivilegijOK) then
        ActiveControl := DBLCombVrstaPlac;
    end;

    if (sqlPlacila.State = dsInsert) AND (sqlPlacilaSTEVILKA.AsString = '') then
      sqlPlacilaSTEVILKA.AsString := IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger);

  end;
end;

function TfrmPlacilaRez.KontrolaZneseka_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmPlacilaRez do
    if (TipPart <> TipKreditor_prm) AND (sqlPlacilaDEVIZNI_ZNESEK.AsFloat=0) then begin
      if Prevedi_prm then
        SplosnaNapaka('Iznos naplate nemože biti 0 !')
      else
        SplosnaNapaka('Znesek plaèila ne sme biti 0 !');
      dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.FocusControl;
      Result := false;
    end;
end;

function TfrmPlacilaRez.KontrolaPartner_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmPlacilaRez do
    if pnlPartner.Visible AND (sqlPlacilaPARTNER_ID.AsInteger = 0) then begin
      ActiveControl := DBEditPartner;
      Result := false;
    end;
end;

function TfrmPlacilaRez.KontrolaStavilka_OK(Sender: TObject) : boolean;
begin
  Result := true;

  with dmPlacilaRez do
    if pnlStevilka.Visible AND ((Metoda in [5,9,10]) OR ((Metoda=2) AND Racun_Avansi_prm)) AND
       (sqlPlacilaSTEVILKA.AsString = '') then begin
      DBEditStevilka.SetFocus;
      Result := false;
    end;
end;


procedure TfrmPlacilaRez.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);

  function Podatki_OK : boolean;
  begin
    Result := KontrolaZneseka_OK(Self) AND
              KontrolaStavilka_OK(Self) AND
              KontrolaPartner_OK(Self);
  end;

begin
  EMA_kartica := false;

  if (ModalResult=mrOk) and (not Podatki_OK) then
    CanClose := False
  else
    inherited;
end;

procedure TfrmPlacilaRez.DBEditPartnerKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Partner : Integer;
begin
  if Key = VK_F2 then
    begin
      btnPartnerClick(Self);
      Key := 0;
    end;
//  else if Key = VK_F12 then
//    begin
//      try
//        if FrmPartnerSQL = nil then begin
//          FrmPartnerSQL:=TFrmPartnerSQL.create(self);
//          Prevedi_formo(18, FrmPartnerSQL);
//        end;
//
//        if FrmPartnerSQL.IzbiraPartnerja(Partner) then
//          dmPlacilaRez.sqlPlacila['PARTNER_ID'] := Partner;
//      finally
//        FrmPartnerSQL.Free;
//        FrmPartnerSQL:=Nil;
//      end;
//
//      Key := 0;
//    end;
end;

procedure TfrmPlacilaRez.DBEditStevilkaExit(Sender: TObject);
begin
  KontrolaStavilka_OK(Self);
end;

procedure TfrmPlacilaRez.FormShow(Sender: TObject);
begin
  inherited;

  pnlDatum.Visible := true; {AvansJeRacun_prm OR (Recepcija_prm='OLIMJE');}

  with dmPlacilaRez do
    try
      edNazivPartnerja.Text := NazivPartnerja(sqlPlacilaPARTNER_ID.AsInteger);
    except
    end;

  ZnesekTmp := dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat;
end;

procedure TfrmPlacilaRez.btnPartnerClick(Sender: TObject);
var Partner : LongInt;
begin
  if DBEditPartner.ReadOnly then exit;

  with dmPartner,dmPlacilaRez do
    if IzberiPartnerja(TipPart, Partner) then
      begin
        if sqlPlacila.State=dsBrowse then
          sqlPlacila.Edit;
        sqlPlacilaPARTNER_ID.AsInteger := Partner;
        edNazivPartnerja.Text := NazivPartnerja(sqlPlacilaPARTNER_ID.AsInteger);
        if pnlStevilka.Visible then
          ActiveControl := DBEditStevilka
        else
          ActiveControl := btnOK;
      end;
end;

procedure TfrmPlacilaRez.DBEditPartnerExit(Sender: TObject);
begin
  edNazivPartnerja.Clear;
  if dmPlacilaRez.PreveriPartnerja and
    (dmPlacilaRez.sqlPlacilaPARTNER_ID.AsInteger>0) then
    with dmPlacilaRez do
      edNazivPartnerja.Text := NazivPartnerja(sqlPlacilaPARTNER_ID.AsInteger);
end;

procedure TfrmPlacilaRez.DodajanjePlacila;

  procedure IzisiRacun;
  var
    ok : boolean;
  begin
    ok := true;
    if FiskalDLL_prm then
      ok := dmPlacilaRez.FiskalDLL_Racun_OK(dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger);

    if ok then
    try
      if frmIzpisAvRacuna = nil then begin
        frmIzpisAvRacuna:=TfrmIzpisAvRacuna.create(self);
      end;

      frmIzpisAvRacuna.IzpisAvansnegaRacuna(dmPlacilaRez.sqlPlacilaRACUN_ID.AsInteger,
                                            dmPlacilaRez.sqlPlacilaRACUN_ZAP.AsInteger,
                                            dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger,
                                            dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger,
                                            true);

    finally
      frmIzpisAvRacuna.Free;
      frmIzpisAvRacuna:=Nil;
    end;
  end;

  procedure ZapisiRacun_Avansi;
  const
    Tar_id : integer = 10;
  var
    Znesek_str,Saldo_str, DavekProc_str,Davek_str : string;
    Tar_proc,Davek : Double;
    AvansID : LongInt;
  begin
    if (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansWEB_prm) OR
       (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansDNZ_prm) then begin

      AvansID := dmAIOsnovaSeqRCP.NovaSifra('RACUN_AVANSI_ID');

      dmPlacilaRez.sqlPlacilaSTATUS.AsInteger := 1;
      dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime := Int(dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime) + EncodeTime(12,0,0,0);
      dmPlacilaRez.sqlPlacilaRACUN_AVANSI_ID.AsInteger := AvansID;


      str(dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat:13:2,Znesek_str);
      Saldo_str := '0.0';

      Tar_proc := 0;
      Davek := 0;
      dmSQL.Query('select DAVEK_PROC from TARIFA where TARIFA_ID = '+IntToStr(Tar_id), 'DBRECEPC');
      if (not dmSQL.Prazno) then
        Tar_proc := dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat;

      Davek := dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat * Tar_proc / (100 + Tar_proc);

      str(Tar_proc:13:2,DavekProc_str);
      str(Davek:13:2,Davek_str);

      dmSQL.Exec('insert into RACUN_AVANSIGL '+
                   '(RACUN_AVANSI_ID, '+
                    'DATUM, IZVOR, NAMEN, '+
                    'RACUN_ID, RACUN_ZAP, REZERVACIJA_ID, '+
                    'TIP_PLACILO_ID, NAZIV_GOST, PARTNER_ID, OBRAT_ID, '+
                    'VALUTA_ID, SKLICNASTEVILKO, VEZA_ERP, '+
                    'ZNESEK_RACUNA, SALDO) '+
                   'values ('+IntToStr(AvansID)+','+
                              FormatSQLDateTime(dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime)+','+
                              IntToStr(2)+','+
                              IntToStr(1)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+','+
                              IntToStr(dmPlacilaRez.sqlPlacilaTIP_PLACILO_ID.AsInteger)+','+
                              #39+DvaApostrofa(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString)+#39+','+
                              IntToStr(dmPlacilaRez.sqlPlacilaPARTNER_ID.AsInteger)+','+
                              IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+
                              IntToStr(dmPlacilaRez.sqlPlacilaVALUTA_ID.AsInteger)+','+
                              #39+dmPlacilaRez.sqlPlacilaSTEVILKA.AsString+#39+','+
                              'null'+','+
                              Znesek_str+','+
                              Saldo_str+')', 'DBRECEPC');

      dmSQL.Exec('insert into RACUN_AVANSIVR '+
                   '(RACUN_AVANSI_ID, '+
                    'TARIFA_ID, DAVEK_PROC, DAVEK) '+
                   'values ('+IntToStr(AvansID)+','+
                              IntToStr(Tar_id)+','+
                              DavekProc_str+','+
                              Davek_str+')', 'DBRECEPC');
    end
    else if dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansREC_prm then begin

      AvansID := dmPlacilaRez.sqlPlacilaRACUN_AVANSI_ID.AsInteger;
      if AvansID<>0 then begin
        str(dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat:13:2,Znesek_str);
        dmSQL.Exec('update RACUN_AVANSIGL set SALDO = SALDO - '+Znesek_str+' where RACUN_AVANSI_ID = '+IntToStr(AvansID), 'DBRECEPC');
      end;

    end;
  end;

begin
  Caption := 'Dodajanje plaèila';

  if AvansJeRacun_prm AND (not KontrolaFisk(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)) then exit;


  edZnesek.ReadOnly := false;
  if AvansJeRacun_prm AND (dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat < 0) then
    edZnesek.ReadOnly := true;

  if ShowModal = mrOK then begin
    if Racun_Avansi_prm then
      ZapisiRacun_Avansi;

    dmPlacilaRez.sqlPlacila.Post;

    if AvansJeRacun_prm then
      IzisiRacun;
  end
  else
    dmPlacilaRez.sqlPlacila.Cancel;
end;

procedure TfrmPlacilaRez.edZnesekEnter(Sender: TObject);
var Av_id : LongInt;
    Saldo : double;
begin
  if Racun_Avansi_prm AND (dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansREC_prm) AND (dmPlacilaRez.sqlPlacila.State = dsInsert) then begin
    if ListaRacun_Avansi(dmPlacilaRez.sqlPlacilaOBRAT_ID.AsInteger, Av_id,Saldo) then begin
      if dmPlacilaRez.sqlPlacila.State=dsBrowse then
        dmPlacilaRez.sqlPlacila.Edit;
      dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat := Saldo;
      dmPlacilaRez.sqlPlacilaStevilka.AsString := IntToStr(Av_id);
      dmPlacilaRez.sqlPlacilaRACUN_AVANSI_ID.AsInteger := Av_id;
      if pnlStevilka.Visible then
        ActiveControl := DBEditStevilka
      else
        ActiveControl := btnOK;
    end
    else
      ActiveControl := DBLCombVrstaPlac;
  end;
end;

procedure TfrmPlacilaRez.edZnesekExit(Sender: TObject);
begin
  if (ZnesekTmp<>0) AND (Sign(dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat) <> Sign(ZnesekTmp)) then begin
    dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat := ZnesekTmp;
    ActiveControl := edZnesek;
  end;
end;

procedure TfrmPlacilaRez.VpogledPlacila;
begin
  Caption := 'Prikaz podatkov';

  DBLCombVrstaPlac.ReadOnly := true;
  edZnesek.ReadOnly := true;
  DBLookupComboBox2.Enabled := false;
  DBEditPartner.ReadOnly := true;
  DBEditStevilka.ReadOnly := true;
  DBEdit1.ReadOnly := true;

  if ShowModal = mrOK then begin
    dmPlacilaRez.sqlPlacila.Cancel;
  end
  else
    dmPlacilaRez.sqlPlacila.Cancel;

  DBLCombVrstaPlac.ReadOnly := false;
  edZnesek.ReadOnly := false;
  DBLookupComboBox2.Enabled := true;
  DBEditPartner.ReadOnly := false;
  DBEditStevilka.ReadOnly := false;
  DBEdit1.ReadOnly := false;
end;

procedure TfrmPlacilaRez.SpreminjanjePlacila;
begin
  Caption := 'Spreminjanje podatkov';

  if not Racun_Avansi_prm then
    dmPlacilaRez.sqlPlacila.Edit
  else begin
    DBLCombVrstaPlac.ReadOnly := true;
    edZnesek.ReadOnly := true;
    DBLookupComboBox2.ReadOnly := true;
    DBEditPartner.ReadOnly := true;
    DBEditStevilka.ReadOnly := true;
    DBEdit1.ReadOnly := true;
  end;

  if ShowModal = mrOK then begin
    if not Racun_Avansi_prm then
      dmPlacilaRez.sqlPlacila.Post
    else
      dmPlacilaRez.sqlPlacila.Cancel;
  end
  else
    dmPlacilaRez.sqlPlacila.Cancel;

  DBLCombVrstaPlac.ReadOnly := false;
  edZnesek.ReadOnly := false;
  DBLookupComboBox2.ReadOnly := false;
  DBEditPartner.ReadOnly := false;
  DBEditStevilka.ReadOnly := false;
  DBEdit1.ReadOnly := false;

end;

procedure TfrmPlacilaRez.FormKeyPress(Sender: TObject; var Key: Char);
begin
  dlgOsnova.FormKeyPress(Sender,Key);
end;

procedure TfrmPlacilaRez.DBEdit1Exit(Sender: TObject);
var Tekst : string;
begin
  if Int(dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime) > Date then begin
    dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime := Date;
    ActiveControl := DBEdit1;
  end
  else if Int(dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime) < Date-5 then begin
    Tekst := 'Izbran je datum za '+IntToStr(Trunc(Date-Int(dmPlacilaRez.sqlPlacilaDATUM_UPDATE.AsDateTime)))+' dni nazaj! Ali obdržim datum?';
    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0) <> mrYes then
      ActiveControl := DBEdit1;
  end;
end;

procedure TfrmPlacilaRez.Obdelaj_ICE;
var
  TipKartice,St_Slipa: String;
  St_Slipa_int : integer;
  Napitnina : Currency;
  OK : boolean;
begin
  with dmPlacilaRez do begin

    frmPlacilaRez.Enabled := false;
    Napitnina := 0;


    OK := false;
    if Obdelaj_SixPay_prm then begin
      St_Slipa_int := sqlPlacilaREZERVACIJA_ID.AsInteger+sqlPlacilaPOZICIJA.AsInteger;
//      St_Slipa := IntToStr(St_Slipa_int);
      OK := Placaj_Z_Kreditno_Kartico_SixPay(sqlPlacilaREZERVACIJA_ID.AsInteger,
                                             St_Slipa_int,
                                             sqlPlacilaDEVIZNI_ZNESEK.AsFloat, VodilnaValuta_prm,
                                             sqlPlacilaOSEBA_ID.AsInteger,
                                             TipKartice, St_Slipa, Napitnina);
    end

    else
      OK := Placaj_Z_Kreditno_Kartico_ICE(IniDat_ICE_prm, IntToStr(sqlPlacilaOBRAT_ID.AsInteger)+' REZ:'+IntToStr(sqlPlacilaREZERVACIJA_ID.AsInteger),
                                     sqlPlacilaREZERVACIJA_ID.AsInteger,
                                     sqlPlacilaDEVIZNI_ZNESEK.AsFloat, VodilnaValuta_prm,
                                     St_POS_prm, sqlPlacilaOSEBA_ID.AsInteger,
                                     TipKartice, St_Slipa);

    if OK then begin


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
        sqlPlacilaPARTNER_ID.AsInteger := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        sqlPlacilaSTEVILKA_RACUNA_EMA.AsInteger := StrToInt(St_Slipa);

        frmPlacilaRez.Enabled := true;
        BtnOKClick(Self);

      end
      else begin
        sqlPlacilaPARTNER_ID.AsInteger := 0; {9999;}
        sqlPlacilaSTEVILKA_RACUNA_EMA.AsInteger := StrToInt(St_Slipa);
        sqlPlacilaSTEVILKA.AsString := TipKartice;

        frmPlacilaRez.Enabled := true;
        BtnOKClick(Self);

      end;
    end
    else begin
      frmPlacilaRez.Enabled := true;
      ActiveControl := edZnesek;
    end;

    frmPlacilaRez.Enabled := true;
  end;
end;

procedure TfrmPlacilaRez.DBEditPartnerEnter(Sender: TObject);
begin
  {  if Obdelaj_EMA_prm AND EMA_kartica AND (ActiveControl = DBEditPartner) then
      Obdelaj_EMA
    else}
    if (Obdelaj_ICE_prm OR Obdelaj_SixPay_prm) AND EMA_kartica AND (ActiveControl = DBEditPartner) then
      Obdelaj_ICE;
end;

procedure TfrmPlacilaRez.btnOkClick(Sender: TObject);
begin
  Close;
  ModalResult := mrOK;
end;

end.
