unit FormDodajNapotnico;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, DBCtrls, Db, Mask, Buttons, ExtCtrls, ComCtrls, wwdbdatetimepicker, 
  wwdbedit, Wwdotdot, Wwdbcomb, Variants;

type
  TfrmDodajNapotnico = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    Label9: TLabel;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    Label11: TLabel;
    edDrzava: TDBEdit;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    DBEdit14: TDBEdit;
    Label15: TLabel;
    wwDBComboBox1: TwwDBComboBox;
    DAT_PREJEM: TwwDBDateTimePicker;
    DAT_IZDAJE: TwwDBDateTimePicker;
    SPOL: TwwDBComboBox;
    cbZZZS_zdrav: TwwDBComboBox;
    edOpombe: TDBMemo;
    edNazivSkupine: TEdit;
    edNazivDrzava: TEdit;
    lblOpomba: TLabel;
    Label6: TLabel;
    DAT_VELJAV: TwwDBDateTimePicker;
    Label10: TLabel;
    edStandard: TDBEdit;
    edNazivStandard: TEdit;
    DatZdravnik: TwwDBDateTimePicker;
    wwDBDateTimePicker1: TwwDBDateTimePicker;
    Label16: TLabel;
    edDni: TEdit;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    DBEdit2: TDBEdit;
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit9Exit(Sender: TObject);
    procedure DBEdit9KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit5Exit(Sender: TObject);
    procedure DBEdit5KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDrzavaExit(Sender: TObject);
    procedure edDrzavaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit7KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit6Exit(Sender: TObject);
    procedure DBEdit7Exit(Sender: TObject);
    procedure DBEdit14Exit(Sender: TObject);
    procedure edStandardExit(Sender: TObject);
    procedure edStandardKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DatZdravnikKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DAT_VELJAVExit(Sender: TObject);
    procedure edDniChange(Sender: TObject);
    procedure edDniExit(Sender: TObject);
    procedure DAT_IZDAJEExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreveriInPostaviGosta(st_gosta : double);
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmDodajNapotnico: TfrmDodajNapotnico;

implementation

uses
  UnitListeREC, DataNapotnice, FormNapotnice, FormDodajPartner, Global_params, 
  RecpGlob, DataSQL, FormTerminiZdravnik, UnitPrevod, AppGlob;

{$R *.DFM}

procedure TfrmDodajNapotnico.FormShow(Sender: TObject);
var
  jezik,valuta,StDni:integer;
begin
  with dmNapotnice do begin
    {ScrollBox1.Enabled := true;
    BitBtn1.Enabled := true;}

    if DAT_PREJEM.CanFocus then
      ActiveControl := DAT_PREJEM
    else
      ActiveControl := BitBtn2;

    if Operacija = 0 then begin
      pnlGlava.Caption := 'Dodajanje podatkov';
      edNazivSkupine.Text := '';
      lblOpomba.Caption := '';
      edNazivDrzava.Text := '';
      edNazivStandard.Text := '';

      DBEdit7.Enabled := true;
    end
    else if Operacija in [1,2] then begin
      if Operacija = 2 then
        pnlGlava.Caption := 'Vpogled podatkov'
      else
        pnlGlava.Caption := 'Spreminjanje podatkov';

      edNazivSkupine.Text := NazivPartnerja(dmNapotnice.sqlNapotnicePARTNER_ID.AsInteger);
      edNazivDrzava.Text := NazivDrzave(dmNapotnice.sqlNapotniceDRZAVA_ID.AsInteger,jezik,valuta);
      edNazivStandard.text := NazivZDR_Standard(dmNapotnice.sqlNapotniceSTANDARD.AsString);

      dmSQL.Query('select OPOMBA '+
                  'from GOST where GOST_ID='+FloatToStr(dmNapotnice.sqlNapotniceGOST_ID.Value),'dbRecepc');

      if not dmSQL.Prazno then
        lblOpomba.Caption := dmSQL.SQL.FieldByName('OPOMBA').AsString
      else
        lblOpomba.Caption := '';

      DBEdit7.Enabled := dmNapotnice.sqlNapotnice['GOST_ID']=Null;
    end;

    try
      StDni := dmNapotnice.sqlNapotnice['DAT_VELJAV'] - dmNapotnice.sqlNapotnice['DAT_IZDAJE'];
    except
      StDni := 0;
    end;
    edDni.Text := IntToStr(StDni);

  end;
end;

procedure TfrmDodajNapotnico.FormKeyPress(Sender: TObject; var Key: Char);
begin
 {if ActiveControl = DBMemo1 then Exit;}

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajNapotnico.DBEdit9Exit(Sender: TObject);
var
  Naziv : string;
begin
  Naziv := NazivPoste(DBEdit9.text);
  if Naziv<>'' then
    dmNapotnice.sqlNapotniceNAS_POSTA.AsString:=Naziv;
end;

procedure TfrmDodajNapotnico.DBEdit9KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra,naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaPost(sifra,naziv) then begin
                dmNapotnice.sqlNapotnicePOSTA_ID.Asstring:=sifra;
                dmNapotnice.sqlNapotniceNAS_POSTA.AsString:=naziv;
              end;
            end;
  end;
end;

procedure TfrmDodajNapotnico.DBEdit5Exit(Sender: TObject);
var
  Tekst : string;
begin
  edNazivSkupine.text:=NazivPartnerja(dmNapotnice.sqlNapotnicePARTNER_ID.AsInteger);
  if edNazivSkupine.text='' then begin
    if Prevedi_prm then
      Tekst := 'Agencija ili grupa ne postoji!'
    else
      Tekst := 'Vnešena številka partnerja ne obstaja!';

    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DBEdit5;
    DBEdit5.SelectAll;
  end;
end;

procedure TfrmDodajNapotnico.DBEdit5KeyDown(Sender: TObject; var Key: Word;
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
                dmNapotnice.sqlNapotnicePARTNER_ID.AsInteger:=Partner;
                edNazivSkupine.text:=Naziv;
              end;
            end;
    VK_F4 : if NoviKreditor_prm then begin
              Key:=0;
              try
                if frmDodajPartner = nil then begin
                  frmDodajPartner:=TfrmDodajPartner.create(self);
                  Prevedi_formo(14, frmDodajPartner);
                end;

                Partner := dmNapotnice.sqlNapotnicePARTNER_ID.AsInteger;
                if Partner = 0 then
                  OK := frmDodajPartner.VstaviPartnerja(RecpGlob.TekociObrat,AppGlob.Uporabnik, Partner)
                else
                  OK := frmDodajPartner.VsebinaVstaviPartnerja(RecpGlob.TekociObrat,AppGlob.Uporabnik, Partner);

                if OK then begin
                  dmNapotnice.sqlNapotnicePARTNER_ID.AsInteger:=Partner;
                  edNazivSkupine.text:=NazivPartnerja(dmNapotnice.sqlNapotnicePARTNER_ID.AsInteger);
                end;
              finally
                frmDodajPartner.Free;
                frmDodajPartner:=Nil;
              end;
            end;
  end;
end;

procedure TfrmDodajNapotnico.edDrzavaExit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;
begin
  val(edDrzava.text,st,err);
  if (err=0) then begin
    edNazivDrzava.text:=NazivDrzave(st,jezik,valuta);
    if(edNazivDrzava.text='')then begin
      if Prevedi_prm then
        Tekst := 'Država ne postoji!'
      else
        Tekst := 'Vnešena številka države ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=edDrzava;
      edDrzava.SelectAll;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=edDrzava;
    edDrzava.SelectAll;
  end;
end;

procedure TfrmDodajNapotnico.edDrzavaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaDrzav(sifra,naziv) then begin
                dmNapotnice.sqlNapotniceDRZAVA_ID.AsInteger:=sifra;
                edNazivDrzava.text:=naziv;
              end;
            end;
  end;
end;

procedure TfrmDodajNapotnico.PreveriInPostaviGosta(st_gosta : double);
var Naziv,Naslov,post_id,Kraj,Spol,Opomba:string;
    drz_id:integer;
    jezik,valuta:integer;
    Tekst : string;
begin
  dmSQL.Query('select NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, OPOMBA, DRZAVA_ID, SPOL '+
              'from GOST where GOST_ID='+FloatToStr(st_gosta),'dbRecepc');

  if not dmSQL.Prazno then begin
    Naziv := dmSQL.SQL.FieldByName('NAZIV').AsString;
    Naslov := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
    post_id := dmSQL.SQL.FieldByName('NAS_POSTA').AsString;
    Kraj := dmSQL.SQL.FieldByName('NAS_KRAJ').AsString;
    Spol := dmSQL.SQL.FieldByName('SPOL').AsString;
    drz_id := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
    Opomba := dmSQL.SQL.FieldByName('OPOMBA').AsString;

    dmNapotnice.sqlNapotniceGOST_ID.Value := st_gosta;
    dmNapotnice.sqlNapotniceNAZIV_OSEBA.AsString := Naziv;
    dmNapotnice.sqlNapotniceNAS_ULICA.AsString := Naslov;
    dmNapotnice.sqlNapotnicePOSTA_ID.AsString := post_id;
    dmNapotnice.sqlNapotniceNAS_POSTA.AsString := Kraj;
    dmNapotnice.sqlNapotniceDRZAVA_ID.AsInteger := drz_id;
    dmNapotnice.sqlNapotniceSPOL.AsString := Spol;

    lblOpomba.Caption := Opomba;

    edNazivStandard.text := NazivZDR_Standard(dmNapotnice.sqlNapotniceSTANDARD.AsString);

    DBEdit7.Enabled := dmNapotnice.sqlNapotnice['GOST_ID']=Null;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Gost ne postoji!'
    else
      Tekst := 'Vnešena številka gosta ne obstaja!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DBEdit6;
    DBEdit6.SelectAll;
  end;
end;

procedure TfrmDodajNapotnico.DBEdit7KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Naziv,naslov,kraj,rojen,opomba,spol:string;
    st_gosta : double;
    drz_id:integer;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehGostov(st_gosta,Naziv,naslov,kraj,rojen,opomba,drz_id,spol) then begin
                dmNapotnice.sqlNapotniceNAZIV_OSEBA.AsString := Naziv;
                ActiveControl := DBEdit6;
                DBEdit6.SelectAll;
                PreveriInPostaviGosta(st_gosta);
              end;
            end;
  end;
end;

procedure TfrmDodajNapotnico.DBEdit6Exit(Sender: TObject);
begin
  if DBEdit6.Modified then begin
    if dmNapotnice.sqlNapotnice['GOST_ID']<>Null then begin
      PreveriInPostaviGosta(dmNapotnice.sqlNapotniceGOST_ID.Value);
    end
    else
      DBEdit7.Enabled := dmNapotnice.sqlNapotnice['GOST_ID']=Null;
  end;
end;

procedure TfrmDodajNapotnico.DBEdit7Exit(Sender: TObject);
begin
  if DBEdit7.Text = '' then begin
    ActiveControl:=DBEdit7;
    DBEdit7.SelectAll;
  end;
end;

procedure TfrmDodajNapotnico.DBEdit14Exit(Sender: TObject);
begin
  if DBEdit14.Text = '' then begin
    ActiveControl:=DBEdit14;
    DBEdit14.SelectAll;
  end;
end;

procedure TfrmDodajNapotnico.edStandardExit(Sender: TObject);
var st,err,jezik,valuta:integer;
    Tekst : string;
begin
  val(edStandard.text,st,err);
  if (err=0) then begin
    edNazivStandard.text:=NazivZDR_Standard(edStandard.text);
    if (edNazivStandard.text='') then begin
      if Prevedi_prm then
        Tekst := 'Standard ne postoji!'
      else
        Tekst := 'Vnešena številka standarda ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=edStandard;
      edStandard.SelectAll;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=edStandard;
    edStandard.SelectAll;
  end;
end;

procedure TfrmDodajNapotnico.edStandardKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var sifra,naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaZDR_Standard(sifra,naziv) then begin
                dmNapotnice.sqlNapotniceSTANDARD.AsString:=sifra;
                edNazivStandard.text:=naziv;
              end;
            end;
  end;
end;

procedure TfrmDodajNapotnico.DatZdravnikKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  Dat_Ura : TDateTime;
begin
  if Key = VK_F2 then
    begin
      Dat_Ura := dmNapotnice.sqlNapotniceDAT_ZDRAVNIK.AsDateTime;
      if frmTerminiZdravnik.PodajTerminZdravnika(Dat_Ura) then begin
        dmNapotnice.sqlNapotniceDAT_ZDRAVNIK.AsDateTime := Dat_Ura;
      end;
    end;
end;

procedure TfrmDodajNapotnico.DAT_VELJAVExit(Sender: TObject);
var
  StDni : integer;
begin
  StDni := dmNapotnice.sqlNapotnice['DAT_VELJAV'] - dmNapotnice.sqlNapotnice['DAT_IZDAJE'];
  edDni.Text := IntToStr(StDni);
end;

procedure TfrmDodajNapotnico.edDniChange(Sender: TObject);
var
  StDni,C : Integer;
begin
  try
    Val(edDni.Text,StDni,C);
    if C=0 then begin
      if dmNapotnice.sqlNapotnice.State=dsBrowse then
        dmNapotnice.sqlNapotnice.Edit;

      dmNapotnice.sqlNapotnice['DAT_VELJAV'] := dmNapotnice.sqlNapotnice['DAT_IZDAJE'] + StDni;
    end;
  except
  end;
end;

procedure TfrmDodajNapotnico.edDniExit(Sender: TObject);
begin
  edDniChange(Sender);
end;

procedure TfrmDodajNapotnico.DAT_IZDAJEExit(Sender: TObject);
begin
  edDniChange(Sender);
end;

end.
