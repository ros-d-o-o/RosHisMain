unit DialogGostiHitro;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, wwdbedit, Wwdotdot, Wwdbcomb, StdCtrls, Mask, DBCtrls, Buttons, 
  ExtCtrls, ComCtrls, Db;

type
  TdlgGostiHitro = class(TForm)
    ScrollBox1: TScrollBox;
    Label4: TLabel;
    NAZIV: TDBEdit;
    Label13: TLabel;
    Panel1: TPanel;
    GOST_ID: TDBEdit;
    Label1: TLabel;
    DRZAVA_ID: TDBEdit;
    DRZAVA: TEdit;
    Label5: TLabel;
    SPOL: TwwDBComboBox;
    StatusBar1: TStatusBar;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure DRZAVA_IDChange(Sender: TObject);
    procedure DRZAVA_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DRZAVA_IDExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure NAZIVExit(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    priimekinimegosta:string;
    OhraniGosta_id : LongInt;
    function Dodajanje:Boolean;
    function Spreminjanje:Boolean;
  end;

var
  dlgGostiHitro: TdlgGostiHitro;

implementation

uses
  DataGosti, UnitListeREC, DataSQL, Global_params, UnitPrevod;

{$R *.DFM}

procedure TdlgGostiHitro.DRZAVA_IDChange(Sender: TObject);
begin
  inherited;
  drzava.text:='';
end;

procedure TdlgGostiHitro.DRZAVA_IDKeyDown(Sender: TObject; var Key: Word;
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

procedure TdlgGostiHitro.DRZAVA_IDExit(Sender: TObject);
var st,err,jezik,valuta:integer;
begin
  inherited;
  val(Drzava_id.text,st,err);
  if (err=0) then begin
    Drzava.text:=NazivDrzave(st,jezik,valuta);
    if(Drzava.text='')then begin
      MessageDlg(PrevedenTekst('Vnešena številka države ne obstaja!'),mtError,[mbOk],0);
      ActiveControl:=Drzava_id;
      Drzava_id.SelectAll;
    end
    else begin
      if (st=DrzavaDomaci_prm) OR
         ((not Prevedi_prm) AND (not PrevediAll_prm) AND (st=705)) then
        DmGosti.TblGostiTip_gost.asstring := 'D'
      else
        DmGosti.TblGostiTip_gost.asstring := 'T';
    end;
  end else begin
    MessageDlg(PrevedenTekst('Vnešeni znaki niso število!'),mtError,[mbOk],0);
    ActiveControl:=Drzava_id;
    Drzava_id.SelectAll;
  end;
end;

procedure TdlgGostiHitro.FormShow(Sender: TObject);

begin
  inherited;
  if dmgosti.tblgosti.State=dsedit then begin
//    naziv.Enabled:=false;
    naziv.enabled:=true;
    activecontrol:=spol;
  end else begin
    dmGosti.tblGostiNaziv.asstring:=PriimekInImeGosta;

    naziv.enabled:=true;
    activecontrol:=naziv;
  end;
end;

procedure TdlgGostiHitro.NAZIVExit(Sender: TObject);
var st_gosta : double;
    drzava,JS:integer;
    Nazivg,Priimek,Ime,naslov,kraj,rojen,opomba,spol_g,dokum,TipDok,IdDok:string;
    DatRoj:TDateTime;
begin
  inherited;
    nazivg:=naziv.text;
    if not(naziv.text='') then
    if dmGosti.PrikaziGosta(Nazivg,Priimek,Ime,st_gosta,drzava,JS,naslov,kraj,rojen,opomba,spol_g,dokum,TipDok,IdDok,DatRoj) then begin
      dmGosti.tblGosti.cancel;
      dmGosti.aktivengost:=st_gosta;
      dmGosti.tblgosti.Close;
      dmGosti.tblgosti.Open;
      dmGosti.tblGosti.edit;
      activecontrol:=Spol;
      naziv.enabled:=False;
    end;
end;

procedure TdlgGostiHitro.btnOkClick(Sender: TObject);
begin
  if naziv.text='' then begin
    MessageDlg(PrevedenTekst('Priimek in ime gosta nista vnešena!'),mtError,[mbOk],0);
    activecontrol:=naziv;
    modalresult:=mrnone;
  end
  else
    ModalResult := mrOk;
end;

procedure TdlgGostiHitro.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if ModalResult=mrOk then Begin
    IF dmGosti.tblgosti.state in [dsedit,dsinsert] then
       dmGosti.tblgosti.post;
  end
  else
     dmGosti.tblgosti.cancel;

  if ModalResult=mrNone then CanClose:=False
  else Inherited;
end;

procedure TdlgGostiHitro.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TdlgGostiHitro.FormCreate(Sender: TObject);
begin
  inherited;
//  dlgGostiHitro.BaznoIme:='Gosti';
end;

function TdlgGostiHitro.Dodajanje:Boolean;
begin
  dlgGostiHitro.Caption := 'Dodajanje';
  if not dmGosti.tblGosti.active then
     dmGosti.tblGosti.active:=True;
  dmGosti.tblGosti.Insert;
  Result := ShowModal = mrOk;
end;

function TdlgGostiHitro.Spreminjanje:Boolean;
begin
  dlgGostiHitro.Caption := 'Spreminjanje';
  if not dmGosti.tblGosti.active then
     dmGosti.tblGosti.active:=True;
  dmGosti.tblGosti.Edit;
  Result := ShowModal = mrOk;
end;

initialization
  RegisterClass(TdlgGostiHitro);
end.
