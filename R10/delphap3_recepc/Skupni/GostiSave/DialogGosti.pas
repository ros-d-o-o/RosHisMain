unit DialogGosti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls, ToolWin, 
  wwdbedit, Wwdotdot, Wwdbcomb, Db, wwdblook;

type
  TdlgGosti = class(TdlgOsnova)
    ScrollBox1: TScrollBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    NAZIV: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    KRAJ_ROJSTVA: TDBEdit;
    Label9: TLabel;
    Label10: TLabel;
    Label13: TLabel;
    Label26: TLabel;
    OPOMBA: TDBEdit;
    Panel1: TPanel;
    GOST_ID: TDBEdit;
    Label1: TLabel;
    SPOL: TwwDBComboBox;
    TIP_GOST: TwwDBComboBox;
    NAS_ULICA: TDBEdit;
    NAS_POSTA: TDBEdit;
    NAS_KRAJ: TDBEdit;
    Label7: TLabel;
    Label11: TLabel;
    DRZAVA_ID: TDBEdit;
    DRZAVA: TEdit;
    Label14: TLabel;
    SPOROCILA: TwwDBComboBox;
    DAT_ROJSTVA: TDBEdit;
    wwDBLookupCombo1: TwwDBLookupCombo;
    Label15: TLabel;
    DBEdit1: TDBEdit;
    Label16: TLabel;
    DBEdit2: TDBEdit;
    Label17: TLabel;
    TITULA: TDBEdit;
    Label18: TLabel;
    DBEdit4: TDBEdit;
    Label12: TLabel;
    Label19: TLabel;
    TIP_OS_DOK: TwwDBComboBox;
    Label20: TLabel;
    ID_OS_DOK: TDBEdit;
    DBEdit3: TDBEdit;
    Label28: TLabel;
    POPUST: TEdit;
    Label21: TLabel;
    Popust_id: TDBEdit;
    Odstotek: TDBEdit;
    Label22: TLabel;
    DBEdit5: TDBEdit;
    Panel2: TPanel;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    Label23: TLabel;
    Label24: TLabel;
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
  private
    { Private declarations }
    S_save : string;
    D_save : Integer;
    procedure PodajTitulo;
  public
    { Public declarations }
    PriimekInImegosta,PriimekGosta,ImeGosta:string;
    OhraniGosta_id : LongInt;
  end;

var
  dlgGosti: TdlgGosti;

implementation

uses
  DataGosti, UnitListeREC, DataSQL, DataRec_init, Global_params, Globals;

{$R *.DFM}

procedure TdlgGosti.TIP_GOSTExit(Sender: TObject);
begin
  inherited;
  if Recepcija_prm='GOLF' then Exit;

  If DmGosti.TblGostiTip_gost.asstring='T' then drzava_id.enabled:=true
     else begin
          Drzava_id.enabled:=false;
          DmGosti.TblGostidrzava_id.asinteger:=1;
          Drzava.text:='Slovenija';
     end;
end;

procedure TdlgGosti.DRZAVA_IDChange(Sender: TObject);
begin
  inherited;
  drzava.text:='';
end;

procedure TdlgGosti.DRZAVA_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  inherited;
  case key of
    VK_F2 : begin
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
begin
  inherited;
  val(Drzava_id.text,st,err);
  if (err=0) then begin
    Drzava.text:=NazivDrzave(st,jezik,valuta);
    if(Drzava.text='')then begin
      MessageDlg('Vnešena številka države ne obstaja!',mtError,[mbOk],0);
      ActiveControl:=Drzava_id;
      Drzava_id.SelectAll;
    end
    else if (D_save <> dmGosti.tblGostiDRZAVA_ID.AsInteger) OR (TITULA.Text = '') then
      PodajTitulo;
  end
  else begin
    MessageDlg('Vnešeni znaki niso število!',mtError,[mbOk],0);
    ActiveControl:=Drzava_id;
    Drzava_id.SelectAll;
  end;
end;

procedure TdlgGosti.NAS_POSTAExit(Sender: TObject);
var
  Naziv : string;
begin
  inherited;

  if not dmGosti.tblGostinas_kraj.ReadOnly then begin
    Naziv := NazivPoste(nas_posta.text);
    if Naziv<>'' then
      dmGosti.tblGostinas_kraj.asstring:=Naziv;
  end;
end;

procedure TdlgGosti.NAS_POSTAKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra,naziv:string;
begin
  inherited;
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
  end;
end;



procedure TdlgGosti.FormShow(Sender: TObject);
var
  jezik,valuta : integer;
  odst : double;

  procedure PoisciGostaInPripraviPodatke;
  begin
    with dmgosti do begin
      dmSQL.Query('select * from GOST where GOST_ID='+IntToStr(OhraniGosta_id), 'DBRECEPC');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('GOST_ID').AsInteger=OhraniGosta_id) then begin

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
      end;
    end;
  end;

  procedure VpisiPodatkeGostaIzRezervacije;
  begin
    with dmgosti do begin
      dmSQL.Query('select * from REZERVACIJA where REZERVACIJA_ID='+IntToStr(IzbranaRez), 'DBRECEPC');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger=IzbranaRez) then begin

        {if tblGostiNAZIV.AsString = '' then
          tblGostiNAZIV.AsString      := dmSQL.SQL.FieldByName('NAZIV').AsString;}

        tblGostiNas_ulica.AsString    := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
        tblGostiNas_posta.AsString    := dmSQL.SQL.FieldByName('POSTA_ID').AsString;
        tblGostiNas_kraj.AsString     := dmSQL.SQL.FieldByName('NAS_POSTA').AsString;
        tblGostiDrzava_id.AsInteger   := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
        if (tblGostiDrzava_id.AsInteger=1) OR (tblGostiDrzava_id.AsInteger=705) then
          tblGostiTip_gost.AsString := 'D'
        else
          tblGostiTip_gost.AsString := 'T';
        tblGostiSPOL.AsString    := dmSQL.SQL.FieldByName('SPOL').AsString;
        tblGostiTEL.AsString    := dmSQL.SQL.FieldByName('TEL').AsString;
        tblGostiFAX.AsString    := dmSQL.SQL.FieldByName('FAX').AsString;
        tblGostiEMAIL.AsString     := dmSQL.SQL.FieldByName('EMAIL').AsString;

        Drzava.text:=NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
      end;
    end;
  end;

begin
  inherited;
  if dmgosti.tblgosti.State=dsedit then begin
//    naziv.Enabled:=false;
    naziv.enabled:=true;
    activecontrol:=spol;
    Drzava.text:=NazivDrzave(dmgosti.tblGostiDrzava_id.AsInteger,jezik,valuta);
    Popust.Text:=NazivPopusta(dmgosti.tblGostiPopust_id.AsInteger,odst);
  end else begin
    Popust.text:='';
    dmGosti.tblGostiNaziv.asstring:=PriimekInImeGosta;
    dmGosti.tblGostiPriimek.asstring:=PriimekGosta;
    dmGosti.tblGostiIme.asstring:=ImeGosta;
    dmGosti.tblGostiDrzava_id.AsInteger:=DrzavaId;
    dmGosti.tblGostiDat_rojstva.Value:=DatRojen;
    if TekociSpol<>'' then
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
  end;
end;

procedure TdlgGosti.NAZIVExit(Sender: TObject);
var st_gosta,drzava:integer;
    NazivG,Priimek,Ime,naslov,kraj,rojen,opomba:string;
begin
  inherited;
    NazivG:=naziv.text;

    if (ActiveControl=btnCancel) then Exit;

    if naziv.Text = '' then begin
      ActiveControl:=naziv;
      naziv.SelectAll;
    end
    else begin
      if dmGosti.PrikaziGosta(NazivG,Priimek,Ime,st_gosta,drzava,naslov,kraj,rojen,opomba) then begin
        dmGosti.tblGosti.cancel;
        dmgosti.tblGosti.IndexFieldNames := 'GOST_ID';
        dmGosti.tblGosti.locate('GOST_ID',st_gosta,[]);
        dmGosti.tblGosti.edit;
        activecontrol:=Spol;
        {naziv.enabled:=False;}
      end
      else begin
        with dmGosti do begin
          RazbijPiimekImeGosta(tblGostiNAZIV.AsString, Priimek, Ime);
          tblGosti['PRIIMEK'] := Priimek;
          tblGosti['IME']     := Ime;
        end;
      end;
    end;
end;

procedure TdlgGosti.btnOkClick(Sender: TObject);
begin
  if naziv.text='' then begin
    MessageDlg('Priimek in ime gosta nista vnešena!',mtError,[mbOk],0);
    activecontrol:=naziv;
    modalresult:=mrnone;
  end else inherited;
end;

procedure TdlgGosti.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    if ModalResult=mrNone then CanClose:=False
                          else Inherited;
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
     inherited;
end;

procedure TdlgGosti.DAT_ROJSTVAExit(Sender: TObject);
var
  Stat_id : string;

  function JeOtrok : boolean;
  begin
    Result := false;
    try
      Result:= (Date - Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime)) <
               (dmRec_init.tblRec_initOTROK_STAR.value * 365);
    except
    end;
  end;

  function Status_id(Niz:string; var ID : string) : boolean;
  begin
    Result := false;
    try
      dmSQL.Query('select * from STATUS_GOSTA where upper(NAZIV) like '''+Niz+'%''', 'DBRECEPC');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('STATUS_GOSTA_ID').AsString<>'') then begin
        Result := true;
        ID := dmSQL.SQL.FieldByName('STATUS_GOSTA_ID').AsString;
      end;
    except
    end;
  end;

begin
  inherited;
  if (ActiveControl=btnCancel) OR (ActiveControl=NAZIV) OR
     (ActiveControl=DBEdit6) OR (ActiveControl=DBEdit6) then Exit;

  if (Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime) >= Date) OR
     (dmGosti.tblGostiDAT_ROJSTVA.AsString = '30.12.1899')  then begin
    MessageDlg('Vnešeni datum ni ustrezen!',mtError,[mbOk],0);
    ActiveControl:=DAT_ROJSTVA;
    Exit;
  end;

  DatRojen := Int(dmGosti.tblGostiDAT_ROJSTVA.AsDateTime);
  if JeOtrok then begin
    if Status_id('OTROK', stat_id) then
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
  inherited;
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
  DBEdit3.Visible := (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR');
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
  inherited;
  if (S_save <> dmGosti.tblGostiSPOL.AsString) OR (TITULA.Text = '') then
    PodajTitulo;
end;

procedure TdlgGosti.SPOLEnter(Sender: TObject);
begin
  inherited;
  S_save := dmGosti.tblGostiSPOL.AsString;
end;

procedure TdlgGosti.DRZAVA_IDEnter(Sender: TObject);
begin
  inherited;
  D_save := dmGosti.tblGostiDRZAVA_ID.AsInteger;
end;

procedure TdlgGosti.Popust_idChange(Sender: TObject);
begin
  inherited;
  Popust.text:='';
end;

procedure TdlgGosti.Popust_idKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
    odst:Double;
begin
  inherited;
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPopustov('R',sifra,naziv,odst) then begin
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
begin
  inherited;
  if Popust_id.text = '' then Exit;

  val(Popust_id.text,st,err);
  if (err=0) then begin
    Popust.text:=NazivPopusta(st,odst);
    if(Popust.text='')then begin
      MessageDlg('Vnešena številka popusta ne obstaja!',mtError,[mbOk],0);
      ActiveControl:=Popust_id;
      Popust_id.SelectAll;
    end;
  end
  else begin
    MessageDlg('Vnešeni znaki niso število!',mtError,[mbOk],0);
    ActiveControl:=Popust_id;
    Popust_id.SelectAll;
  end;
end;

procedure TdlgGosti.DBEdit6Exit(Sender: TObject);
begin
  inherited;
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
  inherited;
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
var st_gosta,drzava:integer;
    NazivG,Priimek,Ime,naslov,kraj,rojen,opomba:string;
begin
  inherited;
    NazivG:=naziv.text;
    if not(naziv.text='') then
    if dmGosti.PrikaziGosta(NazivG,Priimek,Ime,st_gosta,drzava,naslov,kraj,rojen,opomba) then begin
      dmGosti.tblGosti.cancel;
      dmgosti.tblGosti.IndexFieldNames := 'GOST_ID';
      dmGosti.tblGosti.locate('GOST_ID',st_gosta,[]);
      dmGosti.tblGosti.edit;
      activecontrol:=Spol;
      {naziv.enabled:=False;}
    end;
end;

initialization
  RegisterClass(TdlgGosti);
end.
