unit DialogGostiHitro1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls, ToolWin, 
  wwdbedit, Wwdotdot, Wwdbcomb, Db, wwdblook;

type
  TdlgGostiHitro1 = class(TdlgOsnova)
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
  end;

var
  dlgGostiHitro1: TdlgGostiHitro1;

implementation

uses
  DataGosti, UnitListeREC, DataSQL, DataRec_init, Global_params;

{$R *.DFM}

procedure TdlgGostiHitro1.DRZAVA_IDChange(Sender: TObject);
begin
  inherited;
  drzava.text:='';
end;

procedure TdlgGostiHitro1.DRZAVA_IDKeyDown(Sender: TObject; var Key: Word;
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

procedure TdlgGostiHitro1.DRZAVA_IDExit(Sender: TObject);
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
    else begin
      if (st=1) OR (st=705) then
        DmGosti.TblGostiTip_gost.asstring := 'D'
      else
        DmGosti.TblGostiTip_gost.asstring := 'T';
    end;
  end else begin
    MessageDlg('Vnešeni znaki niso število!',mtError,[mbOk],0);
    ActiveControl:=Drzava_id;
    Drzava_id.SelectAll;
  end;
end;

procedure TdlgGostiHitro1.FormShow(Sender: TObject);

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

procedure TdlgGostiHitro1.NAZIVExit(Sender: TObject);
var st_gosta,drzava:integer;
    Nazivg,Priimek,Ime,naslov,kraj,rojen,opomba:string;
begin
  inherited;
    nazivg:=naziv.text;
    if not(naziv.text='') then
    if dmGosti.PrikaziGosta(Nazivg,Priimek,Ime,st_gosta,drzava,naslov,kraj,rojen,opomba) then begin
      dmGosti.tblGosti.cancel;
      dmGosti.tblGosti.locate('GOST_ID',st_gosta,[]);
      dmGosti.tblGosti.edit;
      activecontrol:=Spol;
      naziv.enabled:=False;
    end;
end;

procedure TdlgGostiHitro1.btnOkClick(Sender: TObject);
begin
  if naziv.text='' then begin
    MessageDlg('Priimek in ime gosta nista vnešena!',mtError,[mbOk],0);
    activecontrol:=naziv;
    modalresult:=mrnone;
  end else inherited;
end;

procedure TdlgGostiHitro1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    if ModalResult=mrNone then CanClose:=False
                          else Inherited;
end;

procedure TdlgGostiHitro1.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TdlgGostiHitro1.FormCreate(Sender: TObject);
begin
  inherited;
  dlgGostiHitro.BaznoIme:='Gosti';
end;

initialization
  RegisterClass(TdlgGostiHitro1);
end.
