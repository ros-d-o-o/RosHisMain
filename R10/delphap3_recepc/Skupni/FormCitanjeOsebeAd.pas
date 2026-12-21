unit FormCitanjeOsebeAD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ExtCtrls, DB, activex;
type
   prijaviAD = function(DOMENA, USER, PASS: WideString): Boolean;
//   prijaviAD = function(DOMENA, USER, PASS: WideString;var VELJADO:WideString): Boolean;
type
  TFrmCitanjeOsebeAD = class(TForm)
    MEGeslo: TMaskEdit;
    MEIme: TMaskEdit;
    LGeslo: TLabel;
    Label1: TLabel;
    Kljuc: TImage;
    MEdomena: TMaskEdit;
    ldomena: TLabel;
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
  FrmCitanjeOsebeAD: TFrmCitanjeOsebeAD;

implementation

uses DataSQL,  Globals, AppGlob, Global_params;

{$R *.DFM}



procedure TFrmCitanjeOsebeAD.MEImeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 If Key = vk_Return Then
  Begin
   Key := 0;
  End;
end;

procedure TFrmCitanjeOsebeAD.MEImeKeyPress(Sender: TObject; var Key: Char);
begin
(* v domeni ne preverjamo username posebej !
 If Key = #13 Then
  Begin
    pomuime:=UpperCase(Trim(MEIme.Text));
    Params[0] := pomuime;
    dmSQL.QueryPrm('SELECT OSEBA_ID, GESLO,PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME FROM OSEBJE WHERE UPORABNISKO_IME=:Uime','DBRECEPC',Params);
    If dmSQL.SQL.EOF And dmSQL.SQL.BOF Then
     Begin
      Sporocilo('Wrong username !');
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

procedure TFrmCitanjeOsebeAD.FormShow(Sender: TObject);
begin
// if nislovenija then
//    PrevediFormo(self);
 MEGeslo.Text := '';
 MEIme.Text := '';
 MEdomena.Text := ADnaziv;
 MEIMe.SetFocus;
end;

procedure TFrmCitanjeOsebeAD.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 If Key = vk_Escape Then
  Begin
   Key := 0;
   ModalResult := mrCancel;
  End;
end;


function TFrmCitanjeOsebeAD.OsebaIzNaziva(nazivosebe: string): integer;
begin
// 25.04.2018 Upper ven !!!
  dmSQL.Query('SELECT OSEBA_ID, GESLO,PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME FROM OSEBJE WHERE UPORABNISKO_IME=''' + nazivosebe + '''','DBRECEPC');
//  dmSQL.Query('SELECT OSEBA_ID, GESLO,PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME FROM OSEBJE WHERE UPORABNISKO_IME=''' + UpperCase(nazivosebe) + '''','DBRECEPC');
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

procedure TFrmCitanjeOsebeAD.MEGesloKeyPress(Sender: TObject; var Key: Char);
var
nit:THandle;
//Fdomena,upime,geslo:WideString;
Fdomena,upime,geslo:WideString;
FprijaviAD: prijaviAD;
FDp:Boolean;
begin
 If Key = #13 Then  Begin
  Fdomena:=MEdomena.Text;
  upime := MEIme.Text;
  geslo := MEGeslo.Text;
  global_upime:=upime;   // 30.03.2026
  global_upgeslo:=geslo; // 30.03.2026
  FDp:=false;
  try
    coInitialize(nil);
    nit := LoadLibrary('ADLOGON.DLL');
    if nit > 0 then begin
       @FprijaviAD := GetprocAddress(nit, PAnsiChar(AnsiString('prijaviAD')));
       FDp := fprijaviad(FDOMENA, upime, geslo);
//       FDp := fprijaviad(FDOMENA, upime, geslo,velja);

       freelibrary(nit);
     end;
     if FDp then Begin//poskusimo se prijaviti v domeno…. In ce je prijava uspešna
        Rezultat := FrmCitanjeOsebeAD.OsebaIzNaziva(upime);
        tekocaoseba:=Rezultat;
(*
        veljado:=StrToDate(velja);
        Sporocilo(velja);
        Sporocilo(DateToStr(veljado));
        Sporocilo(DateToStr(date));
        razlika:=veljado-date;
        Sporocilo(FloatToStr(razlika));
        if razlika <14 then
           Sporocilo('Geslo bo poteklo v '+FloatToStr(razlika)+' dni!');
*)
//       Sporocilo('Prijavljen uporabnik '+upime+'/VELJA DO:'+velja);
//        Sporocilo('ADLOGON deluje ! ŠIFRA OSEBE ROS - '+InttoStr(tekocaoseba));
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

procedure TFrmCitanjeOsebeAD.MEGesloKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 If Key = vk_Return Then
  Begin
   Key := 0;
  End;
end;



Function  TFrmCitanjeOsebeAD.PrecitajOsebo(Var OSeba_Id : Integer): Boolean;
Begin
  Rezultat := 0;
  ShowModal;
//  Oseba_id:=tekocaoseba;
  If Oseba_id<>0 Then begin
//    Sporocilo('Po prijavi je Oseba_id/tekocaoseba - '+InttoStr(tekocaoseba));
    Result := true;
  end
  Else begin
    Result := false;
    exit;
 end;
end;

end.
