unit FormCitanjeOsebeAd;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Mask, ExtCtrls, DB, activex;
type
 prijaviAD = function(DOMENA, USER, PASS: WideString): Boolean;
type
  TFrmCitanjeOsebeAd = class(TForm)
    MEGeslo: TMaskEdit;
    MEIme: TMaskEdit;
    LGeslo: TLabel;
    Label1: TLabel;
    Kljuc: TImage;
    MEdomena: TMaskEdit;
    procedure MEImeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEImeKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    Function  PrecitajOsebo(Var OSeba_Id : Integer): Boolean;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEGesloKeyPress(Sender: TObject; var Key: Char);
    procedure MEGesloKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    { Private declarations }
    CaseInsensitive : Boolean;
    KodaZaKodiranje : string;
    pomuime:String;
    Rezultat : Integer;
    Params : array[0..0] of Variant;    

  public
    { Public declarations }
    function OsebaIzNaziva(NazivOsebe: string): integer;
  end;

var
  FrmCitanjeOsebeAd: TFrmCitanjeOsebeAd;

implementation

uses
  DataSQL, Globals, unitprevod, AppGlob;

{$R *.DFM}



procedure TFrmCitanjeOsebeAd.MEImeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 If Key = vk_Return Then
  Begin
   Key := 0;
  End;
end;

procedure TFrmCitanjeOsebeAd.MEImeKeyPress(Sender: TObject; var Key: Char);
begin
(* v domeni ne preverjamo username posebej !
 If Key = #13 Then
  Begin
    pomuime:=UpperCase(Trim(MEIme.Text));
    Params[0] := pomuime;
    dmSQL.QueryPrm('SELECT OSEBA_ID, GESLO,PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME FROM OSEBJE WHERE UPORABNISKO_IME=:Uime','DBRECEPC',Params);
    If dmSQL.SQL.EOF And dmSQL.SQL.BOF Then
     Begin
      ShowMessage('Wrong username !');
      MEIme.SetFocus;
      MEIme.SelectAll;
     End Else
     Begin
      MEGeslo.SelectAll;
      MEGeslo.SetFocus;
     End;
    Key := #0;
  End;
*)
end;

procedure TFrmCitanjeOsebeAd.FormShow(Sender: TObject);
begin
// if nislovenija then
//    PrevediFormo(self);
 MEGeslo.Text := '';
 MEIme.Text := '';
 MEdomena.Text := FDnaziv;
 MEIMe.SetFocus;
end;

procedure TFrmCitanjeOsebeAd.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 If Key = vk_Escape Then
  Begin
   Key := 0;
   ModalResult := mrCancel;
  End;
end;


function TFrmCitanjeOsebeAd.OsebaIzNaziva(nazivosebe: string): integer;
begin
  dmSQL.Query('SELECT OSEBA_ID, GESLO,PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME FROM OSEBJE WHERE UPORABNISKO_IME=''' + UpperCase(nazivosebe) + '''','DBRECEPC');
  if not dmsql.prazno then Begin
    Result := dmsql.SQL.fieldbyname('OSEBA_ID').AsInteger;
    UporabniskoIme:=dmSql.SQL.fieldbyname('UPORABNISKO_IME').AsString;
    UporabnikovNaziv:=dmSql.SQL.fieldbyname('NAZIV').AsString;
    Uporabnik:=dmSql.SQL.fieldbyname('OSEBA_ID').AsInteger;
    Prioriteta:=dmSql.SQL.fieldbyname('PRIORITETA').AsInteger;
    Privilegiji:=dmSql.SQL.fieldbyname('PRIVILEGIJI').AsString;    
  end
  else
    Result :=0;
  dmSQL.SQL.Close;
end;

procedure TFrmCitanjeOsebeAd.MEGesloKeyPress(Sender: TObject; var Key: Char);
var
nit:THandle;
Fdomena,upime,geslo:WideString;
FprijaviAD: prijaviAD;
FDp:Boolean;
begin
 If Key = #13 Then  Begin
  Fdomena:=MEdomena.Text;
  upime := MEIme.Text;
  geslo := MEGeslo.Text;
  FDp:=false;
  try
    coInitialize(nil);
    nit := LoadLibrary('FDLOGON.DLL');
    if nit > 0 then begin
       @FprijaviAD := GetprocAddress(nit, 'prijaviAD');
       FDp := fprijaviad(FDOMENA, upime, geslo);
       freelibrary(nit);
     end;
     if FDp then Begin//poskusimo se prijaviti v domeno…. In èe je prijava uspešna
        Rezultat := FrmCitanjeOsebeAD.OsebaIzNaziva(upime);
        tekocaoseba:=Rezultat;
//        showmessage('FDLOGON deluje ! ŠIFRA OSEBE ROS - '+InttoStr(tekocaoseba));
     end
     else Begin
        upime:='';
        rezultat:=0;
        tekocaoseba:=0;
     end;
   except
      rezultat:=0;
      tekocaoseba:=0;
   end;
//
   if rezultat>0 then Begin
      ModalResult := mrOK;
      FrmCitanjeOsebeAD.Close;
    end
    else  Begin
        if MessageDlg('Prijava ni uspela - ponovim ?',  mtWarning, [mbYes, mbNo], 0) = mrYes then Begin
           MEGeslo.Selectall;
           MEGeslo.SetFocus;
        end
        else
           ModalResult := mrAbort;
    end; // if rezultat>0
  End; // if Key = #13
end;

procedure TFrmCitanjeOsebeAd.MEGesloKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 If Key = vk_Return Then
  Begin
   Key := 0;
  End;
end;



Function  TFrmCitanjeOsebeAd.PrecitajOsebo(Var OSeba_Id : Integer): Boolean;
Begin
  Rezultat := 0;
  ShowModal;
//  Oseba_id:=tekocaoseba;
  If Oseba_id<>0 Then begin
//    showmessage('Po prijavi je Oseba_id/tekocaoseba - '+InttoStr(tekocaoseba));
    Result := true;
  end
  Else begin
    Result := false;
    exit;
 end;
end;

end.
