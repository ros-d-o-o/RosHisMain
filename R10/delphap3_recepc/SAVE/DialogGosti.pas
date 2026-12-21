unit DialogGosti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  wwdblook, StdCtrls, wwdbedit, Wwdotdot, Wwdbcomb, Mask, DBCtrls, Buttons, 
  ExtCtrls, ComCtrls, Db, Wwdatsrc, Wwquery, Grids, DBGrids, wwdbdatetimepicker;

//{$DEFINE HIT_GOST}

type Tkodiraj=function(str:ShortString):ShortString;
type TDEkodiraj=function(str:ShortString):ShortString;

type
  TdlgGosti = class(TForm)
    ScrollBox1: TScrollBox;
    Panel1: TPanel;
    GOST_ID: TDBEdit;
    Label1: TLabel;
    StatusBar1: TStatusBar;
    pnlButtons: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    pnlOsn: TPanel;
    Label4: TLabel;
    NAZIV: TDBEdit;
    DBEdit3: TDBEdit;
    Label5: TLabel;
    SPOL: TwwDBComboBox;
    Label2: TLabel;
    TIP_GOST: TwwDBComboBox;
    Label7: TLabel;
    Label6: TLabel;
    DAT_ROJSTVA: TDBEdit;
    Label8: TLabel;
    KRAJ_ROJSTVA: TDBEdit;
    Panel2: TPanel;
    Label23: TLabel;
    Label24: TLabel;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    pnlBiv: TPanel;
    Label11: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    NAS_ULICA: TDBEdit;
    NAS_POSTA: TDBEdit;
    NAS_KRAJ: TDBEdit;
    pnlDrz: TPanel;
    Label13: TLabel;
    Label17: TLabel;
    DRZAVA_ID: TDBEdit;
    DRZAVA: TEdit;
    TITULA: TDBEdit;
    pnlDok: TPanel;
    Label12: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label18: TLabel;
    Label22: TLabel;
    TIP_OS_DOK: TwwDBComboBox;
    ID_OS_DOK: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    pnlOpom: TPanel;
    Label26: TLabel;
    Label3: TLabel;
    Label14: TLabel;
    Label28: TLabel;
    Label21: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label25: TLabel;
    Label27: TLabel;
    OPOMBA: TDBEdit;
    wwDBLookupCombo1: TwwDBLookupCombo;
    SPOROCILA: TwwDBComboBox;
    Popust_id: TDBEdit;
    POPUST: TEdit;
    Odstotek: TDBEdit;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit8: TDBEdit;
    VrstaVize: TwwDBComboBox;
    StVize: TDBEdit;
    Veljavnost: TwwDBDateTimePicker;
    btn_IR: TSpeedButton;
    Label29: TLabel;
    DBEdit9: TDBEdit;
    Edit1: TEdit;
    Button1: TBitBtn;
    DBEdit10: TDBEdit;
    DatumSporocila: TwwDBDateTimePicker;
    pnlKK: TPanel;
    Label30: TLabel;
    DBEdit11: TDBEdit;
    SpeedButton1: TSpeedButton;
    edIzjajatelj: TDBEdit;
    edVeljavnost: TwwDBDateTimePicker;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    edDatIzdaje: TwwDBDateTimePicker;
    btnCRM_P: TSpeedButton;
    btnCRM_R: TSpeedButton;
    btn_ScanLista: TSpeedButton;
    PnlSporocila: TPanel;
    Label34: TLabel;
    wwDBComboBox1: TwwDBComboBox;
    Label35: TLabel;
    SpeedButton2: TSpeedButton;
    Label36: TLabel;
    SPOROCILA1: TwwDBComboBox;
    DatumSporocila1: TwwDBDateTimePicker;
    Label37: TLabel;
    SpeedButton3: TSpeedButton;
    pnlOpomba: TPanel;
    Memo1: TMemo;
    Panel4: TPanel;
    Label38: TLabel;
    Oseba_id: TDBEdit;
    OsebaNaziv: TEdit;
    edPromet: TEdit;
    ScrollBox2: TScrollBox;
    PageControl1: TPageControl;
    TabControl1: TTabControl;
    procedure TIP_GOSTExit(Sender: TObject);
    procedure DRZAVA_IDChange(Sender: TObject);
    procedure DRZAVA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DRZAVA_IDExit(Sender: TObject);
    procedure NAS_POSTAExit(Sender: TObject);
    procedure NAS_POSTAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure NAZIVExit(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DAT_ROJSTVAExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SPOLExit(Sender: TObject);
    procedure SPOLEnter(Sender: TObject);
    procedure DRZAVA_IDEnter(Sender: TObject);
    procedure Popust_idChange(Sender: TObject);
    procedure Popust_idKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Popust_idExit(Sender: TObject);
    procedure DBEdit6Exit(Sender: TObject);
    procedure Panel2Exit(Sender: TObject);
    procedure DBEdit7Exit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure wwDBDateTimePicker1Exit(Sender: TObject);
    procedure KRAJ_ROJSTVAExit(Sender: TObject);
    procedure NAS_ULICAExit(Sender: TObject);
    procedure ID_OS_DOKExit(Sender: TObject);
    procedure NAS_KRAJExit(Sender: TObject);
    procedure VeljavnostExit(Sender: TObject);
    procedure btn_IRClick(Sender: TObject);
    procedure DBEdit9Change(Sender: TObject);
    procedure DBEdit9Exit(Sender: TObject);
    procedure DBEdit9KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Button1Click(Sender: TObject);
    procedure DBEdit10Change(Sender: TObject);
    procedure DBEdit10Exit(Sender: TObject);
    procedure DBEdit10KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SPOROCILAExit(Sender: TObject);
    procedure DBEdit11Enter(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure DBEdit11Exit(Sender: TObject);
    procedure edVeljavnostExit(Sender: TObject);
    procedure edDatIzdajeExit(Sender: TObject);
    procedure btnCRM_PClick(Sender: TObject);
    procedure btnCRM_RClick(Sender: TObject);
    procedure btn_ScanListaClick(Sender: TObject);
    procedure NAZIVEnter(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SPOROCILA1Exit(Sender: TObject);
    procedure TIP_GOSTEnter(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure Memo1Exit(Sender: TObject);
    procedure Memo1Enter(Sender: TObject);
    procedure Oseba_idChange(Sender: TObject);
    procedure Oseba_idKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Oseba_idExit(Sender: TObject);
  private
    { Private declarations }
    S_save,T_save : string;
    D_save : Integer;
    NoviVnosKK,Odkodiran : boolean;
    procedure PodajTitulo;
    function OznakaDrzaveIzPoste(posta : string; var Ozn : string) : boolean;
    procedure Odkodiraj_KK;
    procedure Zakodiraj_KK;
    procedure PreberiDokument;
  public
    { Public declarations }
    PriimekInImegosta,PriimekGosta,ImeGosta:string;
    OhraniGosta_id : Double;
    function Dodajanje:Boolean;
    function Spreminjanje:Boolean;
  end;

var
  dlgGosti: TdlgGosti;

implementation

uses
  DataGosti, {$IFDEF HIT_GOST}
  HITosebe_API, {$ENDIF}
  FormPosta, FormQR_Obrazec_Morje, UnitKonvertSQL, AppGlob, StrFunc, UnitPrevod, 
  FormGostPonudbe;

{$R *.DFM}

procedure TdlgGosti.TIP_GOSTExit(Sender: TObject);
begin

  if Recepcija_prm='GOLF' then Exit;

  If DmGosti.TblGostiTip_gost.asstring='T' then begin
    drzava_id.enabled:=true;
    if ((Recepcija_prm='HIT')OR(Recepcija_prm='CATEZ')) AND (dmGosti.tblGosti.State=dsInsert) AND
       (DmGosti.TblGostidrzava_id.asinteger=1) then begin
      DmGosti.TblGostidrzava_id.asinteger:=0;
      drzava.text:='';
    end;

    {if Prevedi_prm AND (SIT_str='KN') then
      DmGosti.TblGostiIZD_OS_DOK.AsString := 'Nepoznato'; }
  end
  else begin
    Drzava_id.enabled:=false;
    DmGosti.TblGostidrzava_id.asinteger:=1;
    Drzava.text:=OpisDrzava_str;
  end;

  if (T_save <> dmGosti.TblGostiTip_gost.AsString) OR (TITULA.Text = '') then
    PodajTitulo;
end;

procedure TdlgGosti.TIP_GOSTEnter(Sender: TObject);
begin
  T_save := dmGosti.TblGostiTip_gost.AsString;
end;

procedure TdlgGosti.DRZAVA_IDChange(Sender: TObject);
begin
  drzava.text:='';
end;

procedure TdlgGosti.DRZAVA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin

  case key of
    VK_F2 : if not HIT_GOST_prm then begin
              Key:=0;
              if ListaDrzav(sifra,naziv) then begin
                dmGosti.tblGostiDRZAVA_ID.Asinteger:=sifra;
                Drzava.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgGosti.DRZAVA_IDExit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;

  procedure PreveriPravilnostPoste;
  var
    Oznaka_P, Oznaka_D, Posta : string;
  begin
    if OznakaDrzaveIzPoste(nas_posta.text, Oznaka_P) then begin
      Oznaka_D := OznakaDrzave(st);
      if (Oznaka_D<>'') AND (Oznaka_P<>Oznaka_D)  then begin
        Posta := dmGosti.tblGostiNAS_POSTA.AsString;
        dmGosti.tblGostiNAS_POSTA.AsString := ReplaceS(Posta,Oznaka_P,Oznaka_D);
        ActiveControl:=NAS_POSTA;
      end;
    end
    else
      ActiveControl:=NAS_POSTA;
  end;

begin
  if (ActiveControl = btnCancel) OR (ActiveControl = spol) OR (ActiveControl = nil) then exit;

  val(Drzava_id.text,st,err);
  if (err=0) then begin
    Drzava.text:=NazivDrzave(st,jezik,valuta);
    if(Drzava.text='')then begin
      if Prevedi_prm then
        Tekst := 'Država ne postoji!'
      else
        Tekst := 'Vnešena številka države ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Drzava_id;
      Drzava_id.SelectAll;
    end
    else begin
      if (D_save <> dmGosti.tblGostiDRZAVA_ID.AsInteger) OR (TITULA.Text = '') then
        PodajTitulo;

      if (Recepcija_prm='CATEZ') AND (nas_posta.text<>'') then
        PreveriPravilnostPoste;
    end
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Drzava_id;
    Drzava_id.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit9Change(Sender: TObject);
begin
  Edit1.text:='';
end;

procedure TdlgGosti.DBEdit9Exit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;
begin
  if (ActiveControl = btnCancel) OR (ActiveControl = spol) OR (ActiveControl = nil) then exit;

  val(DBEdit9.text,st,err);
  if (err=0) then begin
    Edit1.text:=NazivDrzave(st,jezik,valuta);
    if(Edit1.text='')then begin
      if Prevedi_prm then
        Tekst := 'Država ne postoji!'
      else
        Tekst := 'Vnešena številka države ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit9;
      DBEdit9.SelectAll;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DBEdit9;
    DBEdit9.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit9KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaDrzav(sifra,naziv) then begin
                dmGosti.tblGostiDRZAVLJAN_ID.Asinteger:=sifra;
                Edit1.text:=naziv;
              end;
            end;
  end;
end;

function TdlgGosti.OznakaDrzaveIzPoste(posta : string; var Ozn : string) : boolean;
var
  S : string;
  I : Integer;
  OK : boolean;
begin
  Result := false;
  if Trim(posta) = '' then Exit;

  Ozn := '';
  I := 1;
  OK := false;

  repeat
    S := copy(posta,I,1);
    if (not IsNumber(S)) AND (S<>' ') then
      Ozn := Ozn + S
    else
      OK := true;

    Inc(I);
    if not OK then
      OK := I > Length(posta);
  until OK;

  Result := Ozn <> '';
end;


procedure TdlgGosti.NAS_POSTAExit(Sender: TObject);
var
  Naziv,Oznaka : string;
  jezik,valuta : integer;
  Drz : Integer;
begin
  if not dmGosti.tblGostinas_kraj.ReadOnly then begin
    Naziv := NazivPoste(nas_posta.text);
    if Naziv<>'' then
      dmGosti.tblGostinas_kraj.asstring:=Naziv
    else if (Racun_IT_prm) AND (DmGosti.TblGostiTip_gost.asstring='D') then begin
      MessageDlg(PrevedenTekst('Vnešena številka pošte ne obstaja!'),mtError,[mbOk],0);
      ActiveControl:=NAS_POSTA;
      NAS_POSTA.SelectAll;
    end;

    if (DmGosti.TblGostiTip_gost.asstring='T') AND OznakaDrzaveIzPoste(nas_posta.text, Oznaka) then begin
      Drz := SifraDrzave(Oznaka);
      if Drz <> 0 then begin
        DmGosti.TblGostidrzava_id.asinteger := Drz;
        Drzava.text:=NazivDrzave(Drz,jezik,valuta);
      end;
    end;
  end;
end;

procedure TdlgGosti.NAS_POSTAKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra,naziv:string;
begin

  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPost(sifra,naziv) then begin
                if not dmGosti.tblGostinas_kraj.ReadOnly then begin
                  dmGosti.tblGostiNAS_POSTA.Asstring:=sifra;
                  dmGosti.tblGostiNAS_KRAJ.asstring:=naziv;
                end;
              end;
            end;
    VK_F4 : begin
              Key:=0;
              try
                if frmPosta = nil then begin
                  frmPosta:=TfrmPosta.create(self);
                  Prevedi_formo(14, frmPosta);
                end;

                if frmPosta.DodajPosto(sifra,naziv) then
                  if not dmGosti.tblGostinas_kraj.ReadOnly then begin
                    dmGosti.tblGostiNAS_POSTA.Asstring:=sifra;
                    dmGosti.tblGostiNAS_KRAJ.asstring:=naziv;
                  end;
              finally
                frmPosta.Free;
                frmPosta:=Nil;
              end;
            end;
  end;
end;



procedure TdlgGosti.FormShow(Sender: TObject);
var
  jezik,valuta : integer;
  odst : double;

  procedure PoisciGostaInPripraviPodatke;
  begin
    with dmgosti do begin
      dmSQL.Query('select * from GOST where GOST_ID='+FloatToStr(OhraniGosta_id), 'DBRECEPC');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('GOST_ID').Value=OhraniGosta_id) then begin

        if tblGostiNAZIV.AsString = '' then begin
          tblGostiPRIIMEK.AsString    := dmSQL.SQL.FieldByName('PRIIMEK').AsString;
          tblGostiIME.AsString        := '';
          tblGostiNAZIV.AsString      := tblGostiPRIIMEK.AsString;
          {tblGostiNAZIV.AsString      := dmSQL.SQL.FieldByName('NAZIV').AsString;}
        end;

        tblGostiStalnost.AsString     := dmSQL.SQL.FieldByName('STALNOST').AsString;
        tblGostiTip_gost.AsString     := dmSQL.SQL.FieldByName('TIP_GOST').AsString;
        tblGostiTip_os_dok.AsString   := dmSQL.SQL.FieldByName('TIP_OS_DOK').AsString;

        tblGostiKraj_rojstva.AsString := dmSQL.SQL.FieldByName('KRAJ_ROJSTVA').AsString;
        tblGostiNas_ulica.AsString    := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
        tblGostiNas_posta.AsString    := dmSQL.SQL.FieldByName('NAS_POSTA').AsString;
        tblGostiNas_kraj.AsString     := dmSQL.SQL.FieldByName('NAS_KRAJ').AsString;
        tblGostiDrzava_id.AsInteger   := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
        tblGostiDrzavljan_id.AsInteger:= dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
      end;
    end;
  end;

  procedure VpisiPodatkeGostaIzRezervacije;

    function GostoviPodatkiOK : boolean;
    var  dmSQL1:TdmSql;
    begin
      dmSQL1:=TdmSql.Create(self);
      Result := false;

      try
        dmSQL1.Query('select KON_OSEBA,NAS_ULICA,NAZIVPOSTA from PARTNER '+
                     'where PARTNER_ID='+IntToStr(dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger), 'dbRecepc');

        if (not dmSQL.Prazno) AND
           (dmSQL1.SQL.FieldByName('KON_OSEBA').AsString<>dmGosti.tblGostiNaziv.asstring) AND
           ((dmSQL1.SQL.FieldByName('NAS_ULICA').AsString<>dmSQL.SQL.FieldByName('NAS_ULICA').AsString) OR
            (dmSQL1.SQL.FieldByName('NAZIVPOSTA').AsString<>dmSQL.SQL.FieldByName('NAS_POSTA').AsString)) then
          Result := true;

      except
      end;

      dmSQL1.Free;
      dmSQL1:=Nil;
    end;

  begin
    with dmgosti do begin
      dmSQL.Query('select * from REZERVACIJA where REZERVACIJA_ID='+IntToStr(IzbranaRez), 'DBRECEPC');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger=IzbranaRez) then begin

        {if tblGostiNAZIV.AsString = '' then
          tblGostiNAZIV.AsString      := dmSQL.SQL.FieldByName('NAZIV').AsString;}

        if (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger=0) OR GostoviPodatkiOK then begin
           //((Recepcija_prm<>'TERME_MB') AND (Recepcija_prm<>'CATEZ') AND (Recepcija_prm<>'DELFIN')) OR
          tblGostiNas_ulica.AsString  := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
          tblGostiNas_posta.AsString  := dmSQL.SQL.FieldByName('POSTA_ID').AsString;
          tblGostiNas_kraj.AsString   := dmSQL.SQL.FieldByName('NAS_POSTA').AsString;
          tblGostiTEL.AsString        := dmSQL.SQL.FieldByName('TEL').AsString;
          tblGostiFAX.AsString        := dmSQL.SQL.FieldByName('FAX').AsString;
          tblGostiEMAIL.AsString      := dmSQL.SQL.FieldByName('EMAIL').AsString;

          tblGostiDrzava_id.AsInteger := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
          tblGostiDrzavljan_id.AsInteger := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
          if (tblGostiDrzava_id.AsInteger=1) OR
             ((not Prevedi_prm) AND (not PrevediAll_prm) AND (tblGostiDrzava_id.AsInteger=705)) then
            tblGostiTip_gost.AsString := 'D'
          else
            tblGostiTip_gost.AsString := 'T';
          tblGostiSPOL.AsString    := dmSQL.SQL.FieldByName('SPOL').AsString;
        end;


        dmSQL.Query('select * from REZERV_DOLOCILA '+
                    'where REZERVACIJA_ID='+IntToStr(IzbranaRez) +
                     ' and DOLOCILO_ID='+IntToStr(IzbranaRez_dol), 'DBRECEPC');
        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger=IzbranaRez) AND
           (dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger=IzbranaRez_dol) then begin

          tblGostiDrzava_id.AsInteger := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
          tblGostiDrzavljan_id.AsInteger := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
          if (tblGostiDrzava_id.AsInteger=1) OR
             ((not Prevedi_prm) AND (not PrevediAll_prm) AND (tblGostiDrzava_id.AsInteger=705)) then
            tblGostiTip_gost.AsString := 'D'
          else
            tblGostiTip_gost.AsString := 'T';
          tblGostiSPOL.AsString    := dmSQL.SQL.FieldByName('SPOL').AsString;
          if ((Recepcija_prm = 'PALACE')OR RezStatusGosta_prm) AND (dmSQL.SQL.FieldByName('STATUS_GOSTA').AsString<>'') then begin
            tblGostiSTALNOST.AsString := dmSQL.SQL.FieldByName('STATUS_GOSTA').AsString;
            if dmSQL.SQL.FieldByName('OSEBA_ID_STAT').asInteger<>0 then
              tblGostiOSEBA_ID_STAT.AsInteger := dmSQL.SQL.FieldByName('OSEBA_ID_STAT').asInteger;
          end;
        end;

        Drzava.text:=NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
        if HIT_GOST_prm then
          Edit1.text:=NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
        if dmgosti.tblGostiOSEBA_ID_STAT.AsInteger <> 0 then
          OsebaNaziv.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_STAT.AsInteger);
      end;
    end;
  end;

  function PrometGosta(G_id : Double) : string;
  var
    Prom : double;
    Stavek : string;
  begin
    Prom := 0;

    Stavek :=
'select sum (DECODE (SIGN (PREMESTITEV.VRSTA_STORITVE - 4), '+
'                    1, DECODE (NVL (PREMESTITEV.OBLIKA_STORITVE, 0), '+
'                               0, PREMESTITEV.KOLICINA '+
'                                * DECODE (PREMESTITEV.VALUTA_ID, '+
'                                          978, PREMESTITEV.CENA_SIT, '+
'                                            PREMESTITEV.CENA_VLT '+
'                                          / NVL (T.TECAJ, 1) '+
'                                         ), '+
'                                 (  TRUNC (PREMESTITEV.DAT_KON) '+
'                                  - TRUNC (PREMESTITEV.DAT_ZAC) '+
'                                 ) '+
'                               * DECODE (PREMESTITEV.VALUTA_ID, '+
'                                         978, PREMESTITEV.CENA_SIT, '+
'                                           PREMESTITEV.CENA_VLT '+
'                                         / NVL (T.TECAJ, 1) '+
'                                        ) '+
'                              ), '+
'                      (  TRUNC (PREMESTITEV.DAT_KON) '+
'                       - TRUNC (PREMESTITEV.DAT_ZAC) '+
'                      ) '+
'                    * DECODE (PREMESTITEV.VALUTA_ID, '+
'                              978, PREMESTITEV.CENA_SIT, '+
'                              PREMESTITEV.CENA_VLT / NVL (T.TECAJ, 1) '+
'                             ) '+
'                   ) '+
'           ) as PROM '+
'  from PREMESTITEV, PRIJAVA, '+
'       (select TECAJ.VALUTA_ID, '+
'                 DECODE (3, '+
'                         1, TECAJ.NAK_TEC_EFE, '+
'                         2, TECAJ.NAK_TEC_CEK, '+
'                         3, TECAJ.SRE_TEC, '+
'                         4, TECAJ.PRO_TEC_EFE, '+
'                         TECAJ.PRO_TEC_CEK '+
'                        ) '+
'               / TECAJ.EM as TECAJ '+
'          from TECAJ, TECAJNICA '+
'         where TECAJNICA.TECAJNICA_ID = TECAJ.TECAJNICA_ID '+
'           and TECAJNICA.TECAJNICA_ID = '+
'                                       (select max (TECAJNICA_ID) '+
'                                          from TECAJNICA '+
'                                         where DAT_VELJ_OD <= TRUNC (SYSDATE))) T '+
' where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) '+
'   and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID '+
'   and PRIJAVA.PRIJAVLJEN<>''S'' '+
'   and PRIJAVA.GOST_ID='+FloatToStr(G_id);

    dmSQL.Query(Stavek, 'DBRECEPC');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PROM').AsFloat <> 0) then
      Prom := dmSQL.SQL.FieldByName('PROM').AsFloat;

    Result := FormatFloat('##,###,##0.00', Prom) + ' ' + SIT_str;
  end;

begin
  {inherited;}
  dmgosti.ScanAI := 0;
  TIP_GOST.Enabled := true;
  NoviVnosKK := dmgosti.tblGostiKREDIT_KARD.AsString = '';
  Memo1.Text := '';

  Popust_id.Enabled := Glob_PopustGost;
  Odstotek.Enabled := Glob_PopustGost;


  if dmgosti.tblgosti.State=dsedit then begin
//    naziv.Enabled:=false;
    naziv.enabled:=true;
    activecontrol:=spol;
    Drzava.text:=NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
    if HIT_GOST_prm then
      Edit1.text:=NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
    OsebaNaziv.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_STAT.AsInteger);
    Popust.Text:=NazivPopusta(0,dmgosti.tblGostiPopust_id.AsInteger, odst);

    if ShowPrometGost_prm then begin
      edPromet.Text := PrometGosta(dmGosti.tblGostiGost_id.Value);
    end;

    if Prevedi_prm AND (Recepcija_prm='PALACE') then begin
      TIP_GOST.Enabled := false;
      drzava_id.enabled:=true;
    end;

    Button1.Visible := PrintObrazec_prm;
    DatumSporocila.Enabled := ((Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='PALACE')) AND (dmGosti.tblGostiSporocila.AsString = 'D');

    if btnCRM_P.Visible then
      btnCRM_P.Enabled := ObstajaCRM_HOTEL(0, dmGosti.tblGostiGost_id.Value);

    if btnCRM_R.Visible then
      btnCRM_R.Enabled := ObstajaCRM_HOTEL(1, dmGosti.tblGostiGost_id.Value);

    {if SpeedButton3.Visible then
      Memo1.Text := dmGosti.tblGostiOPOMBA.AsString + dmGosti.tblGostiOPOMBA2.AsString;}
  end
  else begin
    OsebaNaziv.text:='';
    Popust.text:='';
    edPromet.Text := '';
    dmGosti.tblGostiNaziv.asstring:=PriimekInImeGosta;
    dmGosti.tblGostiPriimek.asstring:=PriimekGosta;
    dmGosti.tblGostiIme.asstring:=ImeGosta;
    dmGosti.tblGostiDrzava_id.AsInteger:=DrzavaId;
    dmGosti.tblGostiDrzavljan_id.AsInteger:=DrzavaId;
    if (dmGosti.tblGostiDrzava_id.AsInteger=1) OR
       ((not Prevedi_prm) AND (not PrevediAll_prm) AND (dmGosti.tblGostiDrzava_id.AsInteger=705)) then
      dmGosti.tblGostiTip_gost.AsString := 'D'
    else
      dmGosti.tblGostiTip_gost.AsString := 'T';

    if DatRojen=0 then
      dmGosti.tblGostiDat_rojstva.AsString:=''
    else
      dmGosti.tblGostiDat_rojstva.Value:=DatRojen;

    if KrajRojen<>'' then
      dmGosti.tblGostiKraj_rojstva.AsString:=KrajRojen;

    if (TekociSpol<>'') AND (Recepcija_prm<>'HIT') then
      dmGosti.tblGostiSpol.AsString:=TekociSpol;

    if OhraniGosta_id <> 0 then
      PoisciGostaInPripraviPodatke
    else if (IzbranaRez<>0) AND (IzbraniNazivGosta<>'') then
      VpisiPodatkeGostaIzRezervacije;

    naziv.enabled:=true;

    if Priimek__Ime_prm then
      activecontrol := DBEdit6
    else
      activecontrol := naziv;

    Button1.Visible := false;
    DatumSporocila.Enabled := false;

    btnCRM_P.Enabled := false;
    btnCRM_R.Enabled := false;

  end;
end;

procedure TdlgGosti.NAZIVEnter(Sender: TObject);
begin
  if ScanDokument_prm then begin
    btn_IR.Enabled := dmGosti.tblGosti.State = dsinsert;
    btn_ScanLista.Enabled := dmGosti.tblGosti.State = dsinsert;
  end;
end;

procedure TdlgGosti.NAZIVExit(Sender: TObject);
var st_gosta : double;
    drzava:integer;
    NazivG,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,Dokum:string;
begin

  naziv.text := dmGosti.PocistiTekst(naziv.text);
  dmGosti.tblGostiNAZIV.AsString := naziv.text;

    NazivG:=naziv.text;

    if (ActiveControl=btnCancel) then begin
      if ScanDokument_prm then begin
        btn_IR.Enabled := false;
        btn_ScanLista.Enabled := false;
      end;
      Exit;
    end;

    if naziv.Text = '' then begin
      ActiveControl:=naziv;
      naziv.SelectAll;
    end
    else begin
      if (dmGosti.tblGosti.State = dsinsert) AND
         dmGosti.PrikaziGosta(NazivG,Priimek,Ime,st_gosta,drzava,naslov,kraj,rojen,opomba,spol_g,Dokum) then begin
        dmGosti.tblgosti.Cancel;
        dmGosti.aktivengost:=st_gosta;
        dmGosti.tblgosti.Close;
        dmGosti.tblgosti.Open;
        dmGosti.tblGosti.edit;
        dlgGosti.Caption := 'Spreminjanje';
        activecontrol:=Spol;
        if btnCRM_P.Visible then
          btnCRM_P.Enabled := ObstajaCRM_HOTEL(0, dmGosti.tblGostiGost_id.Value);

        if btnCRM_R.Visible then
          btnCRM_R.Enabled := ObstajaCRM_HOTEL(1, dmGosti.tblGostiGost_id.Value);
        {naziv.enabled:=False;}
      end
      else begin
        with dmGosti do begin
          RazbijPiimekImeGosta(tblGostiNAZIV.AsString, Priimek, Ime);
          tblGosti['PRIIMEK'] := Priimek;
          tblGosti['IME']     := Ime;
        end;
      end;
      if ScanDokument_prm then begin
        btn_IR.Enabled := false;
        btn_ScanLista.Enabled := false;
      end;
    end;
end;

procedure TdlgGosti.btnOkClick(Sender: TObject);
var
  Tekst : string;
begin
  if naziv.text='' then begin
    if Prevedi_prm then
      Tekst := 'Gost nije upisan!'
    else
      Tekst := 'Priimek in ime gosta nista vnešena!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    activecontrol:=naziv;
    modalresult:=mrnone;
  end
  else
    ModalResult := mrOk;
end;

procedure TdlgGosti.FormCloseQuery(Sender: TObject; var CanClose: Boolean);

  function PodatkiOK : boolean;
  begin
    Result := true;

    if (ObvezenRojen_prm AND
        (dmGosti.tblGostiDAT_ROJSTVA.AsString = '') OR
        (dmGosti.tblGostiDAT_ROJSTVA.AsString = '30.12.1899')) then begin
      Result := false;
      ActiveControl:=DAT_ROJSTVA;
    end
    else if GlokadaKrajRoj_prm AND (KRAJ_ROJSTVA.Text = '') then begin
      Result := false;
      ActiveControl:=KRAJ_ROJSTVA;
    end
    else if (dmGosti.tblGostiDRZAVA_ID.AsInteger = 0) then begin
      Result := false;
      ActiveControl:=DRZAVA_ID;
    end;
  end;

begin
  if ModalResult=mrOk then Begin

    if PodatkiOK then begin
      if dmGosti.tblgosti.state in [dsedit,dsinsert] then begin

       { dmGosti.tblGostiOPOMBA.AsString := Copy(Memo1.Text,1,255);
        if SpeedButton3.Visible AND (Length(Memo1.Text) > 255) then
          dmGosti.tblGostiOPOMBA2.AsString := Copy(Memo1.Text,256,Length(Memo1.Text)-255);  }

        dmGosti.tblgosti.post;
        dmGosti.tblgosti.Close;
        dmGosti.tblgosti.Open;
      end;
    end
    else begin
      CanClose:=False;
      Exit;
    end;
  end
  else begin
    activecontrol:=spol;
    if dmGosti.tblgosti.state = dsinsert then begin
      try
        dmsql.Exec('delete from GOST_PONUDBE '+
                    'where GOST_ID = '+ FloatToStr(dmGosti.tblGostiGost_id.Value),'dbRecepc');
      except
      end;
    end;

    dmGosti.tblgosti.cancel;
  end;

  if ModalResult=mrNone then
    CanClose:=False;
  {else Inherited;}
end;

procedure TdlgGosti.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (ssCtrl in Shift) and (Key=VK_RETURN) then
     begin
       Key := 0;
       btnOkClick(self);
     end
   else

end;

procedure TdlgGosti.DAT_ROJSTVAExit(Sender: TObject);
var
  Stat_id : string;

  function JeOtrok : boolean;
  begin
    Result := false;
    try
      Result:= (Date - Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime)) <
               ({dmRec_init.tblRec_initOTROK_STAR.value}Status_otrok_prm * 365);
    except
    end;
  end;

begin

  if (ActiveControl=btnCancel) OR (ActiveControl=NAZIV) OR
     (ActiveControl=DBEdit6) OR (ActiveControl=DBEdit7) then Exit;

  if (Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime) >= Date) OR
     (dmGosti.tblGostiDAT_ROJSTVA.AsString = '30.12.1899')  then begin
    if Prevedi_prm then
      MessageDlg(PrevedenTekst('Birani datum ne odgovara !'),mtError,[mbOk],0)
    else
      MessageDlg(PrevedenTekst('Vnešeni datum ni ustrezen!'),mtError,[mbOk],0);
    ActiveControl:=DAT_ROJSTVA;
    Exit;
  end;

  DatRojen := Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime);
  if JeOtrok then begin
    if VrniStatus_id('OTROK', stat_id) then
      dmGosti.tblGostiStalnost.AsString  := stat_id;
    dmGosti.tblGostiSporocila.AsString := 'N';
  end
  else begin
    if (Recepcija_prm='ZDR_DOM') OR
       (Recepcija_prm='DOBRNA') then
      dmGosti.tblGostiSporocila.AsString := 'D';

    if Recepcija_prm='ZDR_DOM' then
      dmGosti.tblGostiStalnost.AsString := '2'
    else
      dmGosti.tblGostiStalnost.AsString := '1';
  end;
end;

procedure TdlgGosti.FormCreate(Sender: TObject);
begin
  ScrollBox1.Enabled := Recepcija_prm <> 'BLED_GHT';
  ScrollBox2.Enabled := Recepcija_prm = 'BLED_GHT';
  ScrollBox1.Visible := Recepcija_prm <> 'BLED_GHT';
  ScrollBox2.Visible := Recepcija_prm = 'BLED_GHT';

  if Priimek__Ime_prm then begin
    Panel2.Enabled := true;
    Panel2.Visible := true;
    DBEdit6.Enabled := true;
    DBEdit7.Enabled := true;

    NAZIV.Enabled := false;
    NAZIV.Visible := false;
    DBEdit3.Enabled := false;
    DBEdit3.Visible := false;
    Label4.Visible := false;
  end
  else begin
    Panel2.Enabled := false;
    Panel2.Visible := false;
    DBEdit6.Enabled := false;
    DBEdit7.Enabled := false;

    NAZIV.Enabled := true;
    NAZIV.Visible := true;
    DBEdit3.Enabled := true;
    DBEdit3.Visible := true;
    Label4.Visible := true;
  end;

  Label16.Visible := Recepcija_prm='DOBRNA';
  DBEdit2.Visible := Recepcija_prm='DOBRNA';
  DBEdit3.Visible := (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR') OR Pripadnost_prm;
  DatumSporocila.Visible := ((Recepcija_prm='KRKA_ZDR') OR
                             (Recepcija_prm='PALACE')) AND
                            (not Racun_IT_prm) AND
                            (not GostPonudba_prm);

  if BonusSistem_prm then begin
    Label16.Visible := true;
    DBEdit2.Visible := true;
    Label16.Caption := 'Bonus';
    DBEdit2.DataField := 'BONUS';
  end;

  if ShowPrometGost_prm then begin
    Label16.Visible := true;
    DBEdit2.Visible := false;
    edPromet.Visible := true;
    Label16.Caption := 'Promet';
  end;

  if Prevedi_prm then begin
    {TIP_GOST.Items.Delete(1);}
    TIP_GOST.Items.Strings[1] := 'Strani'+#9+'T';

    if (SIT_str='KN') then begin

      DBEdit10.Visible := SIT_str='KN';
      TIP_OS_DOK.Items.Clear;

      dmSQL.Query('select NAZIV,DOKUMENT_ID from OSEBNI_DOKUMENTI order by NAZIV', 'DBRECEPC');

      while not dmSQL.SQL.EOF do begin

        TIP_OS_DOK.Items.Add(dmSQL.SQL.FieldByName('NAZIV').AsString + #9 +
                             dmSQL.SQL.FieldByName('DOKUMENT_ID').AsString);

        dmSQL.SQL.Next;
      end;
     { TIP_OS_DOK.Items.Strings[0] := 'Osobna iskaznica'+#9+'OI';
      TIP_OS_DOK.Items.Strings[1] := 'Osobna putovnica'+#9+'PL';
      TIP_OS_DOK.Items.Strings[2] := 'Vozaèka dozvola'+#9+'VD';
      TIP_OS_DOK.Items.Strings[3] := 'Osobna isprava za strance'+#9+'OT';

      TIP_OS_DOK.Items.Strings[4] := 'Obiteljska putovnica'+#9+'OP';
      TIP_OS_DOK.Items.Strings[5] := 'Zajednièka putovnica'+#9+'ZP';
      TIP_OS_DOK.Items.Strings[6] := 'Djeèja putovnica'+#9+'JP';

      TIP_OS_DOK.Items.Add('Diplomatska putovnica'+#9+'DP');
      TIP_OS_DOK.Items.Add('Službena putovnica'+#9+'SP');

      TIP_OS_DOK.Items.Add('Pomorska knjižica'+#9+'PK');
      TIP_OS_DOK.Items.Add('Brodarska knjžica'+#9+'BK');

      TIP_OS_DOK.Items.Add('Putna isprava za izbjeglice'+#9+'IZ');
      TIP_OS_DOK.Items.Add('Putna isprava za osobe bez državljanstva'+#9+'BD');
      TIP_OS_DOK.Items.Add('Travel dokument'+#9+'TD');
      TIP_OS_DOK.Items.Add('Propustnica'+#9+'PR');
      TIP_OS_DOK.Items.Add('Potvrda o oduzimanju putne isprave'+#9+'PO');
      TIP_OS_DOK.Items.Add('Potvrda o gubitku putne isprave'+#9+'PG');

      TIP_OS_DOK.Items.Add('Bez isprave'+#9+'BB');  }

    end
    else begin
      DBEdit10.Visible := false;
      DBEdit8.Left := 190;
      DBEdit8.Width := 369;

      TIP_OS_DOK.Items.Strings[0] := 'Lièna karta'+#9+'OI';
      TIP_OS_DOK.Items.Strings[1] := 'Pasoš'+#9+'PL';
      TIP_OS_DOK.Items.Strings[2] := 'Vozaèka dozvola'+#9+'VD';
      TIP_OS_DOK.Items.Strings[3] := 'Lièna karta za strance'+#9+'OT';
      TIP_OS_DOK.Items.Strings[4] := 'Propustnica'+#9+'PR';
      TIP_OS_DOK.Items.Strings[5] := 'Diplomatski pasoš'+#9+'DP';
    end;

    Label25.Visible := true;
    DBEdit8.Visible := true;
    Label27.Visible := true;
    Veljavnost.Visible := true;
    VrstaVize.Visible := true;
    StVize.Visible := true;

    dlgGosti.Height := 668;
  end
  else begin
    Label25.Visible := false;
    DBEdit8.Visible := false;
    DBEdit10.Visible := false;
    Label27.Visible := false;
    Veljavnost.Visible := false;
    VrstaVize.Visible := false;
    StVize.Visible := false;

    dlgGosti.Height := 610;
  end;

  if OS_Dokumenti_prm then begin
    TIP_OS_DOK.Items.Clear;

    dmSQL.Query('select NAZIV,DOKUMENT_ID from OSEBNI_DOKUMENTI order by NAZIV', 'DBRECEPC');

    while not dmSQL.SQL.EOF do begin

      TIP_OS_DOK.Items.Add(dmSQL.SQL.FieldByName('NAZIV').AsString + #9 +
                           dmSQL.SQL.FieldByName('DOKUMENT_ID').AsString);

      dmSQL.SQL.Next;
    end;
  end;

  if not Racun_IT_prm then begin
    pnlDok.Height := 90;
    Label18.Top := 64;
    DBEdit4.Top := 60;
    Label22.Top := 64;
    DBEdit5.Top := 60;
    Label33.Visible := false;
    edDatIzdaje.Visible := false;
    Label31.Visible := false;
    edVeljavnost.Visible := false;
    Label32.Visible := false;
    edIzjajatelj.Visible := false;
  end
  else
    dlgGosti.Height := dlgGosti.Height + 56;


  btn_IR.Visible := HIT_GOST_prm OR ScanDokument_prm;
  btn_ScanLista.Visible := ScanDokument_prm;
  btnCRM_P.Visible := Recepcija_prm = 'HIT';
  btnCRM_R.Visible := Recepcija_prm = 'HIT';

  if btn_IR.Visible AND ScanDokument_prm then
    btn_IR.Caption := PrevedenTekst('Snemanje dokumenta');


  if HIT_GOST_prm then begin
    DBEdit6.ReadOnly := true;
    DBEdit7.ReadOnly := true;
    SPOL.ReadOnly := true;
    DAT_ROJSTVA.ReadOnly := true;
    KRAJ_ROJSTVA.ReadOnly := true;
    DRZAVA_ID.ReadOnly := true;

    pnlBiv.Visible := Prevedi_prm;
    pnlDok.Visible := Prevedi_prm;
    if Prevedi_prm then begin
      Label18.Visible := false;
      DBEdit4.Visible := false;
      Label22.Visible := false;
      DBEdit5.Visible := false;
      pnlDok.Height := 115{60};
      Label33.Visible := true;
      edDatIzdaje.Visible := true;
      Label32.Visible := true;
      edIzjajatelj.Visible := true;
    end;

    Label2.Visible := false;
    TIP_GOST.Visible := false;
    Label14.Visible := false;
    SPOROCILA.Visible := false;

    if Prevedi_prm then
      dlgGosti.Height := 718
    else
      dlgGosti.Height := 472;
  end
  else begin
    pnlDrz.Height := 70;
    Label17.Top := 40;
    TITULA.Top := 36;
    Label29.Visible := false;
    DBEdit9.Visible := false;
    Edit1.Visible := false;
  end;

  pnlKK.Visible := GostKredKard_prm;
  if pnlKK.Visible then
    dlgGosti.Height := dlgGosti.Height + 36;

  PnlSporocila.Visible := GostPonudba_prm;
  Label14.Visible := not GostPonudba_prm;
  SPOROCILA.Visible := not GostPonudba_prm;

  if PnlSporocila.Visible then
    dlgGosti.Height := dlgGosti.Height + PnlSporocila.Height;

  SpeedButton3.Visible := Recepcija_prm = 'TERME_MB';
end;

procedure TdlgGosti.PodajTitulo;
var T : String;
begin
  T := TilulaIzDrzave(dmGosti.tblGostiDRZAVA_ID.AsInteger,dmGosti.tblGostiSPOL.AsString);
  if T <> '' then
    dmGosti.tblGostiTITULA.AsString := T;
end;

procedure TdlgGosti.SPOLExit(Sender: TObject);
begin

  if (S_save <> dmGosti.tblGostiSPOL.AsString) OR (TITULA.Text = '') then
    PodajTitulo;
end;

procedure TdlgGosti.SPOLEnter(Sender: TObject);
begin
  
  S_save := dmGosti.tblGostiSPOL.AsString;
end;

procedure TdlgGosti.DRZAVA_IDEnter(Sender: TObject);
begin
  D_save := dmGosti.tblGostiDRZAVA_ID.AsInteger;
end;

procedure TdlgGosti.Popust_idChange(Sender: TObject);
begin
  Popust.text:='';
end;

procedure TdlgGosti.Popust_idKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odst:Double;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPopustov(0,'R',sifra,naziv,odst) then begin
                dmGosti.tblGostiPOPUST_ID.Asinteger:=sifra;
                dmGosti.tblGostiODSTOTEK.AsFloat:=odst;
                Popust.text:=naziv;
              end;
            end;
  end;
end;

procedure TdlgGosti.Popust_idExit(Sender: TObject);
var st,err:integer;
    odst:double;
    Tekst : string;
begin

  if Popust_id.text = '' then Exit;

  val(Popust_id.text,st,err);
  if (err=0) then begin
    Popust.text:=NazivPopusta(0,st, odst);
    if(Popust.text='')then begin
      if Prevedi_prm then
        Tekst := 'Popust ne postoji!'
      else
        Tekst := 'Vnešena številka popusta ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Popust_id;
      Popust_id.SelectAll;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Popust_id;
    Popust_id.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit6Exit(Sender: TObject);
begin

  if (ActiveControl=btnCancel) then Exit;

  if DBEdit6.Text = '' then begin
    ActiveControl:=DBEdit6;
    DBEdit6.SelectAll;
  end
  else begin
    with dmGosti do
      tblGostiNAZIV.AsString := Trim(Trim(tblGostiPRIIMEK.AsString) + ' ' + Trim(tblGostiIME.AsString));
  end;
end;

procedure TdlgGosti.DBEdit7Exit(Sender: TObject);
begin

  if (ActiveControl=btnCancel) OR (ActiveControl=DBEdit6) then Exit;

  if DBEdit7.Text = '' then begin
    ActiveControl:=DBEdit7;
    DBEdit7.SelectAll;
  end
  else begin
    with dmGosti do
      tblGostiNAZIV.AsString := Trim(Trim(tblGostiPRIIMEK.AsString) + ' ' + Trim(tblGostiIME.AsString));
  end;
end;

procedure TdlgGosti.Panel2Exit(Sender: TObject);
var st_gosta : double;
    drzava:integer;
    NazivG,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,Dokum:string;
begin
    NazivG:=naziv.text;
    if not(naziv.text='') then
    if (dmGosti.tblGosti.State = dsinsert) AND
       dmGosti.PrikaziGosta(NazivG,Priimek,Ime,st_gosta,drzava,naslov,kraj,rojen,opomba,spol_g,Dokum) then begin
      dmGosti.tblgosti.Cancel;
      dmGosti.aktivengost:=st_gosta;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      dmGosti.tblGosti.edit;
      dlgGosti.Caption := 'Spreminjanje';
      activecontrol:=Spol;
      if btnCRM_P.Visible then
        btnCRM_P.Enabled := ObstajaCRM_HOTEL(0, dmGosti.tblGostiGost_id.Value);

      if btnCRM_R.Visible then
        btnCRM_R.Enabled := ObstajaCRM_HOTEL(1, dmGosti.tblGostiGost_id.Value);
      {naziv.enabled:=False;}
    end;
end;

function TdlgGosti.Dodajanje:Boolean;
begin
  dlgGosti.Caption := 'Dodajanje';
  if not dmGosti.tblGosti.active then
     dmGosti.tblGosti.active:=True;
  dmGosti.tblGosti.Insert;
  Result := ShowModal = mrOk;
end;

function TdlgGosti.Spreminjanje:Boolean;
begin
  dlgGosti.Caption := 'Spreminjanje';
  if not dmGosti.tblGosti.active then
     dmGosti.tblGosti.active:=True;
  dmGosti.tblGosti.Edit;
  Result := ShowModal = mrOk;
end;


procedure TdlgGosti.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #10 then
    begin
      Key := #0;
      exit;
    end
  else if Key <> #13 then
    Exit;                           { if isnt's an enter key }
  with Sender as TForm do
    if (ActiveControl is TDBLookupComboBox) and TDBLookupComboBox(ActiveControl).ListVisible then
      { nic }
//    else if (ActiveControl is TComboBox) and TComboBox(ActiveControl).ListVisible then
//      { nic }
    else if (ActiveControl is TDBMemo) then
      { nic }
    else if (ActiveControl is TMemo) then
      { nic }
    else if (ActiveControl is TDBGrid) then      { if it is a TDBGrid }
      begin
        with TDBGrid(ActiveControl) do
          if selectedindex < (fieldcount -1) then  { increment the field }
            selectedindex := selectedindex +1
          else
            selectedindex := 0;
      end
    else { if not on a TDBGrid or TDBMemo }
      begin
        Key := #0;                                 { eat enter key }
        Perform(WM_NEXTDLGCTL, 0, 0);              { move to next control }
      end;

end;

procedure TdlgGosti.wwDBDateTimePicker1Exit(Sender: TObject);
var
  Stat_id : string;

  function JeOtrok : boolean;
  begin
    Result := false;
    try
      Result:= (Date - Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime)) <
               ({dmRec_init.tblRec_initOTROK_STAR.value}Status_otrok_prm * 365);
    except
    end;
  end;

begin

  if (ActiveControl=btnCancel) OR (ActiveControl=NAZIV) OR
     (ActiveControl=DBEdit6) OR (ActiveControl=DBEdit6) then Exit;

  if ((not ObvezenRojen_prm) AND
      (Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime) >= Date)) OR
     ((ObvezenRojen_prm) AND
      ((Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime) >= Date) OR
       (dmGosti.tblGostiDAT_ROJSTVA.AsString = '') OR
       (dmGosti.tblGostiDAT_ROJSTVA.AsString = '30.12.1899')))  then begin
    if Prevedi_prm then
      MessageDlg(PrevedenTekst('Birani datum ne odgovara !'),mtError,[mbOk],0)
    else
      MessageDlg(PrevedenTekst('Vnešeni datum ni ustrezen!'),mtError,[mbOk],0);
    ActiveControl:=DAT_ROJSTVA;
    Exit;
  end;

  DatRojen := Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime);
  if JeOtrok then begin
    if VrniStatus_id('OTROK', stat_id) then
      dmGosti.tblGostiStalnost.AsString  := stat_id;
    dmGosti.tblGostiSporocila.AsString := 'N';
  end;
 { else begin
    if (Recepcija_prm='ZDR_DOM') OR
       (Recepcija_prm='DOBRNA') then
      dmGosti.tblGostiSporocila.AsString := 'D';

    if Recepcija_prm='ZDR_DOM' then
      dmGosti.tblGostiStalnost.AsString := '2'
    else
      dmGosti.tblGostiStalnost.AsString := '1';
  end; }
end;

procedure TdlgGosti.KRAJ_ROJSTVAExit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then Exit;

  if GlokadaKrajRoj_prm then
    if KRAJ_ROJSTVA.Text = '' then begin
      ActiveControl:=KRAJ_ROJSTVA;
      KRAJ_ROJSTVA.SelectAll;
    end;
end;

procedure TdlgGosti.NAS_ULICAExit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then Exit;

  if GlokadaGosta_prm then
    if NAS_ULICA.Text = '' then begin
      ActiveControl:=NAS_ULICA;
      NAS_ULICA.SelectAll;
    end;
end;

procedure TdlgGosti.ID_OS_DOKExit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then Exit;

  if GlokadaGosta_prm then
    if ID_OS_DOK.Text = '' then begin
      ActiveControl:=ID_OS_DOK;
      ID_OS_DOK.SelectAll;
    end;
end;

procedure TdlgGosti.NAS_KRAJExit(Sender: TObject);
begin
 { if (ActiveControl=btnCancel) then Exit;

  if GlokadaGosta_prm then
    if NAS_KRAJ.Text = '' then begin
      ActiveControl:=NAS_KRAJ;
      NAS_KRAJ.SelectAll;
    end; }
end;

procedure TdlgGosti.VeljavnostExit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) OR (ActiveControl=DBEdit8) then  Exit;

  if (Int(dmGosti.tblGostiDAT_VELJ_OS_DOK.AsDateTime) >= Date) OR
     {(dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '') OR}
     (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '30.12.1899')  then begin
    if Prevedi_prm then
      MessageDlg(PrevedenTekst('Birani datum ne odgovara !'),mtError,[mbOk],0)
    else
      MessageDlg(PrevedenTekst('Vnešeni datum ni ustrezen!'),mtError,[mbOk],0);
    ActiveControl:=Veljavnost;
  end;
end;

procedure TdlgGosti.edVeljavnostExit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then  Exit;

  if {(Int(dmGosti.tblGostiDAT_VELJ_OS_DOK.AsDateTime) < Date) OR}
     (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '') OR
     (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '30.12.1899')  then begin
    if Prevedi_prm then
      MessageDlg(PrevedenTekst('Birani datum ne odgovara !'),mtError,[mbOk],0)
    else
      MessageDlg(PrevedenTekst('Vnešeni datum ni ustrezen!'),mtError,[mbOk],0);
    ActiveControl:=edVeljavnost;
  end;
end;

procedure TdlgGosti.edDatIzdajeExit(Sender: TObject);
begin
  if (ActiveControl=btnCancel) then  Exit;

  if {(Int(dmGosti.tblGostiDAT_VELJ_OS_DOK.AsDateTime) < Date) OR}
     (dmGosti.tblGostiDAT_IZD_OS_DOK.AsString = '') OR
     (dmGosti.tblGostiDAT_IZD_OS_DOK.AsString = '30.12.1899')  then begin
    if Prevedi_prm then
      MessageDlg(PrevedenTekst('Birani datum ne odgovara !'),mtError,[mbOk],0)
    else
      MessageDlg(PrevedenTekst('Vnešeni datum ni ustrezen!'),mtError,[mbOk],0);
    ActiveControl:=edVeljavnost;
  end;
end;

procedure TdlgGosti.btn_IRClick(Sender: TObject);
var jezik,valuta:integer;
  odst : double;
begin
{$IFDEF HIT_GOST}
  if dmGosti.tblgosti.state in [dsedit,dsinsert] then
    dmGosti.tblgosti.post;

  if HIT_GOST_OK(dmGosti.aktivengost, dmGosti.tblgostiSTALNOST.AsString,dmGosti.tblgostiOSEBA_ID_STAT.AsInteger) then begin
    dmGosti.tblgosti.Close;
    dmGosti.tblgosti.Open;
    Drzava.text:=NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
    Edit1.text:=NazivDrzave(dmgosti.tblGostiDrzavljan_id.AsInteger,jezik,valuta);
    OsebaNaziv.text:=NazivOsebja(dmgosti.tblGostiOSEBA_ID_STAT.AsInteger);
    Popust.Text:=NazivPopusta(0,dmgosti.tblGostiPopust_id.AsInteger, odst);
  end;
  dmGosti.tblgosti.Edit;
{$ENDIF}

  if ScanDokument_prm then
    PreberiDokument;
end;

procedure TdlgGosti.Button1Click(Sender: TObject);
begin
  try
    if QR_Obrazec_Morje = nil then begin
      QR_Obrazec_Morje:=TQR_Obrazec_Morje.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Obrazec_Morje');
      Prevedi_formo(18, QR_Obrazec_Morje);
    end;

    TiskajObrazec_Morje(dmGosti.tblGostiGOST_ID.Value, '', '', {DateToStr(DatBiva_od), DateToStr(DatBiva_do),}
                        '','','','','','','','');

  finally
    QR_Obrazec_Morje.Free;
    QR_Obrazec_Morje:=Nil;
  end;
end;

procedure TdlgGosti.DBEdit10Change(Sender: TObject);
begin
  if dmGosti.tblgosti.state in [dsedit,dsinsert] then
    dmGosti.tblGostiIZD_OS_DOK.AsString:='';
end;

procedure TdlgGosti.DBEdit10Exit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;
begin
  val(DBEdit10.text,st,err);
  if (err=0) AND (st<>0) then begin
    dmGosti.tblGostiIZD_OS_DOK.AsString:=NazivMejPrehoda(st);
    if(dmGosti.tblGostiIZD_OS_DOK.AsString='')then begin
      if Prevedi_prm then
        Tekst := 'Mjesto ulaska ne postoji!'
      else
        Tekst := 'Vnešena številka vstopnega mesta ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit10;
      DBEdit10.SelectAll;
    end;
  end
  else begin
    if DmGosti.TblGostiTip_gost.asstring='T' then begin
      if Prevedi_prm then
        Tekst := 'Birani znaki nisu brojke!'
      else
        Tekst := 'Vnešeni znaki niso številke!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit10;
      DBEdit10.SelectAll;
    end;
  end;
end;

procedure TdlgGosti.DBEdit10KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaMejPrehodov(sifra,naziv) then begin
                dmGosti.tblGostiDEJAVNOST_ID.Asinteger:=sifra;
                dmGosti.tblGostiIZD_OS_DOK.AsString:=naziv;
              end;
            end;
  end;
end;

procedure TdlgGosti.SPOROCILAExit(Sender: TObject);
begin
  if ((Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='PALACE')) AND (not Racun_IT_prm) then begin
    if dmGosti.tblGostiSporocila.AsString = 'N' then begin
      dmGosti.tblGosti['DAT_VELJ_OS_DOK'] := 0;
      DatumSporocila.Enabled := false;
      if (ActiveControl=nil) or (ActiveControl = DatumSporocila) then
        ActiveControl := Popust_id;
    end
    else begin
      if (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '30.12.1899') OR
         (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '') then
        dmGosti.tblGosti['DAT_VELJ_OS_DOK'] := Date;
      DatumSporocila.Enabled := true;
    end;
  end;
end;

procedure TdlgGosti.SPOROCILA1Exit(Sender: TObject);
begin
  if dmGosti.tblGostiSporocila.AsString = 'N' then begin
    dmGosti.tblGosti['DAT_VELJ_OS_DOK'] := 0;
    DatumSporocila1.Enabled := false;
    if (ActiveControl=nil) or (ActiveControl = DatumSporocila1) then
      ActiveControl := wwDBComboBox1;
  end
  else begin
    if (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '30.12.1899') OR
       (dmGosti.tblGostiDAT_VELJ_OS_DOK.AsString = '') then
      dmGosti.tblGosti['DAT_VELJ_OS_DOK'] := Date;
    DatumSporocila1.Enabled := true;
  end;
end;

procedure TdlgGosti.Odkodiraj_KK;
var nit: Thandle;
  kodiraj: Tkodiraj;
  dekodiraj: TDEkodiraj;
  Niz : string;
begin
  try
    nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'crypt.dll'));
    if nit > 0 then begin
      @kodiraj := GetprocAddress(nit, 'kodiraj');
      @dekodiraj := GetProcAddress(nit, 'dekodiraj');
    end;

    Niz:=dekodiraj(dmgosti.tblGostiKREDIT_KARD.AsString);

    if Niz <> '' then
      dmgosti.tblGostiKREDIT_KARD.AsString := Niz;

    freelibrary(nit);

    Odkodiran := true;
  except
    MessageDlg(PrevedenTekst('Napaka pri zapisovanu številke KK'),mtError,[mbOk],0);
  end;
end;

procedure TdlgGosti.Zakodiraj_KK;
var nit: Thandle;
  kodiraj: Tkodiraj;
  dekodiraj: TDEkodiraj;
  Niz : string;
begin
  try
    nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'crypt.dll'));
    if nit > 0 then begin
      @kodiraj := GetprocAddress(nit, 'kodiraj');
      @dekodiraj := GetProcAddress(nit, 'dekodiraj');
    end;

    Niz:=kodiraj(dmgosti.tblGostiKREDIT_KARD.AsString);

    if Niz <> '' then
      dmgosti.tblGostiKREDIT_KARD.AsString := Niz;

    freelibrary(nit);
  except
    MessageDlg(PrevedenTekst('Napaka pri zapisovanu številke KK'),mtError,[mbOk],0);
  end;
end;

procedure TdlgGosti.DBEdit11Enter(Sender: TObject);
begin
  SpeedButton1.Visible := Glob_KK_Gost AND (not NoviVnosKK);
  Odkodiran := false;

  if NoviVnosKK then begin
    DBEdit11.PasswordChar := #0;
    DBEdit11.ReadOnly := false;

    Odkodiran := true;
    if dmgosti.tblGostiKREDIT_KARD.AsString <> '' then
      Odkodiraj_KK;
  end
  else begin
    DBEdit11.PasswordChar := '*';
    DBEdit11.ReadOnly := true;
  end;
end;

procedure TdlgGosti.SpeedButton1Click(Sender: TObject);
begin
  if not Odkodiran then begin
    DBEdit11.PasswordChar := #0;
    DBEdit11.ReadOnly := false;
    Odkodiraj_KK;
  end;
end;

procedure TdlgGosti.DBEdit11Exit(Sender: TObject);
begin
  DBEdit11.PasswordChar := '*';
  DBEdit11.ReadOnly := true;
  SpeedButton1.Visible := false;

  if Odkodiran then
    Zakodiraj_KK;
end;



procedure TdlgGosti.PreberiDokument;
var
  D_Tip : string;
  D_Drava : string;
  D_Ime : string;
  D_Priim : string;
  D_Naziv : string;
  D_Spol : string;
  D_RojDat : TDateTime;
  D_RojKraj : string;
  D_IdDok : string;
  D_DatIzd : TDateTime;
  D_DatVelj : TDateTime;
  jezik,valuta:integer;
begin
  if dmGosti.ScanDokumentICAR(D_Tip, D_Drava, D_Ime, D_Priim, D_Naziv, D_Spol, D_RojKraj, D_IdDok,
                              D_RojDat, D_DatIzd, D_DatVelj) then begin

    with dmGosti do begin
      tblGostiPRIIMEK.AsString    := D_Priim;
      tblGostiIME.AsString        := D_Ime;
      tblGostiNAZIV.AsString      := D_Naziv;

      tblGostiDrzava_id.AsInteger   := SifraDrzaveNarod(D_Drava);
      tblGostiDrzavljan_id.AsInteger := tblGostiDrzava_id.AsInteger;
      if (tblGostiDrzava_id.AsInteger=1) OR
         ((not Prevedi_prm) AND (not PrevediAll_prm) AND (tblGostiDrzava_id.AsInteger=705)) then
        tblGostiTip_gost.AsString := 'D'
      else
        tblGostiTip_gost.AsString := 'T';

      Drzava.text:=NazivDrzave(tblGostiDrzava_id.AsInteger,jezik,valuta);
      if HIT_GOST_prm then
        Edit1.text:=NazivDrzave(tblGostiDrzavljan_id.AsInteger,jezik,valuta);

      if D_Spol = 'M' then
        tblGostiSPOL.AsString := 'M'
      else
        tblGostiSPOL.AsString := 'Z';
      PodajTitulo;

      tblGostiDAT_ROJSTVA.AsDateTime := D_RojDat;
      tblGostiKraj_rojstva.AsString := D_RojKraj;

      if D_Tip = 'PASSPORT' then
        tblGostiTip_os_dok.AsString := 'PL'
      else
        tblGostiTip_os_dok.AsString := 'OI';

      tblGostiID_OS_DOK.AsString := D_IdDok;
      tblGostiDAT_IZD_OS_DOK.AsDateTime := D_DatIzd;
      tblGostiDAT_VELJ_OS_DOK.AsDateTime := D_DatVelj;
    end;
  end;
end;

procedure TdlgGosti.btn_ScanListaClick(Sender: TObject);
var
  D_Tip : string;
  D_Drava : string;
  D_Ime : string;
  D_Priim : string;
  D_Naziv : string;
  D_Spol : string;
  D_RojDat : TDateTime;
  D_RojKraj : string;
  D_IdDok : string;
  D_DatIzd : TDateTime;
  D_DatVelj : TDateTime;
  jezik,valuta:integer;
  Scan_ai : LongInt;
begin
  if Lista_ScanDokumentov(D_Tip, D_Drava, D_Ime, D_Priim, D_Naziv, D_Spol, D_RojKraj, D_IdDok,
                              D_RojDat, D_DatIzd, D_DatVelj,
                              Scan_ai) then begin

    with dmGosti do begin
      ScanAi := Scan_ai;
      tblGostiPRIIMEK.AsString    := D_Priim;
      tblGostiIME.AsString        := D_Ime;
      tblGostiNAZIV.AsString      := D_Naziv;

      tblGostiDrzava_id.AsInteger   := SifraDrzaveNarod(D_Drava);
      tblGostiDrzavljan_id.AsInteger := tblGostiDrzava_id.AsInteger;
      if (tblGostiDrzava_id.AsInteger=1) OR
         ((not Prevedi_prm) AND (not PrevediAll_prm) AND (tblGostiDrzava_id.AsInteger=705)) then
        tblGostiTip_gost.AsString := 'D'
      else
        tblGostiTip_gost.AsString := 'T';

      Drzava.text:=NazivDrzave(tblGostiDrzava_id.AsInteger,jezik,valuta);
      if HIT_GOST_prm then
        Edit1.text:=NazivDrzave(tblGostiDrzavljan_id.AsInteger,jezik,valuta);

      if D_Spol = 'M' then
        tblGostiSPOL.AsString := 'M'
      else
        tblGostiSPOL.AsString := 'Z';
      PodajTitulo;

      tblGostiDAT_ROJSTVA.AsDateTime := D_RojDat;
      tblGostiKraj_rojstva.AsString := D_RojKraj;

      if D_Tip = 'PASSPORT' then
        tblGostiTip_os_dok.AsString := 'PL'
      else
        tblGostiTip_os_dok.AsString := 'OI';

      tblGostiID_OS_DOK.AsString := D_IdDok;
      tblGostiDAT_IZD_OS_DOK.AsDateTime := D_DatIzd;
      tblGostiDAT_VELJ_OS_DOK.AsDateTime := D_DatVelj;
    end;
  end;
end;


procedure TdlgGosti.btnCRM_PClick(Sender: TObject);
begin
  ListaCRM_HOTEL(0, dmGosti.tblGostiGOST_ID.Value);
end;

procedure TdlgGosti.btnCRM_RClick(Sender: TObject);
begin
  ListaCRM_HOTEL(1, dmGosti.tblGostiGOST_ID.Value);
end;

procedure TdlgGosti.SpeedButton2Click(Sender: TObject);
begin
  try
    if frmGostPonudbe = nil then begin
      frmGostPonudbe:=TfrmGostPonudbe.create(self);
      Prevedi_formo(14, frmGostPonudbe);
    end;

    frmGostPonudbe.ObdelajGostPonudbe(dmGosti.tblGostiGOST_ID.Value,dmGosti.tblGostiNAZIV.AsString,false);
  finally
    frmGostPonudbe.Free;
    frmGostPonudbe:=Nil;
  end;
end;

procedure TdlgGosti.SpeedButton3Click(Sender: TObject);
begin
  pnlOpomba.Visible := true;
  pnlOpomba.Top := PnlSporocila.Top;
  pnlOpomba.Left := Label26.Left;
  pnlOpomba.Width := 600;
  pnlOpomba.Height := 170;
  ActiveControl := Memo1;
end;

procedure TdlgGosti.Memo1Enter(Sender: TObject);
begin
  Memo1.Text := dmGosti.tblGostiOPOMBA.AsString + dmGosti.tblGostiOPOMBA2.AsString;
end;

procedure TdlgGosti.Memo1Exit(Sender: TObject);
begin
  pnlOpomba.Visible := false;
  dmGosti.tblGostiOPOMBA.AsString := Copy(Memo1.Text,1,255);
  if Length(Memo1.Text) > 255 then
    dmGosti.tblGostiOPOMBA2.AsString := Copy(Memo1.Text,256,Length(Memo1.Text)-255)
  else
    dmGosti.tblGostiOPOMBA2.AsString := '';
end;

procedure TdlgGosti.Oseba_idChange(Sender: TObject);
begin
  OsebaNaziv.text:='';
end;

procedure TdlgGosti.Oseba_idKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Sif:integer;
    Naz:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaOsebja(ID_Inspektor_prm, Sif,Naz) then begin
                dmGosti.tblGostiOSEBA_ID_STAT.Asinteger:=Sif;
                OsebaNaziv.text:=Naz;
              end;
            end;
  end;
end;

procedure TdlgGosti.Oseba_idExit(Sender: TObject);
var st,err:integer;
    Tekst : string;
begin

  if Oseba_id.text = '' then Exit;

  val(Oseba_id.text,st,err);
  if (err=0) then begin
    OsebaNaziv.text:=NazivOsebja(st);
    if(OsebaNaziv.text='')then begin
      if Prevedi_prm then
        Tekst := 'Osoba ne postoji!'
      else
        Tekst := 'Vnešena številka osebe ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=Oseba_id;
      Oseba_id.SelectAll;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=Oseba_id;
    Oseba_id.SelectAll;
  end;
end;

end.
