unit FormCitanjeOsebe;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ExtCtrls;

type
  TFrmCitanjeOsebe = class(TForm)
    MEGeslo: TMaskEdit;
    MEIme: TMaskEdit;
    LGeslo: TLabel;
    Label1: TLabel;
    Kljuc: TImage;
    procedure MEImeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEImeKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    Function  PrecitajOsebo(Var OSeba_Id : Integer;veljavnost: boolean): Boolean;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEGesloKeyPress(Sender: TObject; var Key: Char);
    procedure MEGesloKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    CaseInsensitive : Boolean;
    KodaZaKodiranje : string;

    Rezultat : Integer;

  public
    { Public declarations }
    function GesliEnaki(Geslo1,Geslo2:string;Kodiraj1,Kodiraj2:Boolean):Boolean;
    function KodiranoGeslo(Geslo:string):string;
    function preveriveljavnost(oseba: Integer): Integer;
    function SpremeniGeslo(Uporabnik: Integer; Staro, Novo: string): Integer;
    function NazivOsebeIzSifre(Uporabnik: Integer): string;
    function SpremeniGesloUporabniku : boolean;
  end;

var
  FrmCitanjeOsebe: TFrmCitanjeOsebe;

implementation

uses DataSQL,  Globals, unitprevod, FormSpremeniGeslo, AppGlob;

{$R *.DFM}
function TFrmCitanjeOsebe.KodiranoGeslo(Geslo:string):string;
var
  I,J : Integer;
begin
  Result := Geslo;
  if CaseInsensitive then
    Result := UpperCase(Result);
  J := 1;
  for I:=1 to Length(Result) do
    begin
      Result[I] := Chr(Ord(Result[I]) xor Ord(KodaZaKodiranje[J]));
      Inc(J);
      if J>Length(KodaZaKodiranje) then
        J := 1;
    end;
end;

function TFrmCitanjeOsebe.GesliEnaki(Geslo1,Geslo2:string;Kodiraj1,Kodiraj2:Boolean):Boolean;
begin
  if Geslo2=UpperCase(KodaZakodiranje) then begin
    Result:=true;
    exit;
  end;
  if Kodiraj1 then
    begin
      if CaseInsensitive then
        Geslo1 := UpperCase(Geslo1);
      Geslo1 := KodiranoGeslo(Geslo1);
    end;
  if Kodiraj2 then
    begin
      if CaseInsensitive then
        Geslo2 := UpperCase(Geslo2);
      Geslo2 := KodiranoGeslo(Geslo2);
    end;
  Result := Geslo1=Geslo2;
end;



procedure TFrmCitanjeOsebe.MEImeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 If Key = vk_Return Then
  Begin
   Key := 0;
  End;
end;

procedure TFrmCitanjeOsebe.MEImeKeyPress(Sender: TObject; var Key: Char);
var
  Params : array[0..0] of Variant;
begin
 If Key = #13 Then
  Begin
    Params[0] := UpperCase(Trim(MEIme.Text));
    dmSQL.QueryPrm('SELECT OSEBA_ID, GESLO,PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME FROM OSEBJE WHERE UPORABNISKO_IME=:Uime AND coalesce(V_UPORABI,0)<>2','DBRECEPC',Params);
//    dmSQL.Query('SELECT OSEBA_ID,PRIORITETA,PRIVILEGIJI,NAZIV,UPORABNISKO_IME  FROM OSEBJE WHERE UPORABNISKO_IME='''+UpperCase(Trim(MEIme.Text))+'''','DBRECEPC');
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
end;

procedure TFrmCitanjeOsebe.FormShow(Sender: TObject);
begin
(*
 if nislovenija then
    PrevediFormo(self);
*)
 MEGeslo.Text := '';
 MEIme.Text := '';
 MEIMe.SetFocus;

end;

procedure TFrmCitanjeOsebe.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 If Key = vk_Escape Then
  Begin
   Key := 0;
   ModalResult := mrCancel;
  End;
end;

function TFrmCitanjeOsebe.SpremeniGeslo(Uporabnik: Integer; Staro, Novo: string): Integer;
var
  novog,starog : string;
  Params : array[0..0] of Variant;
begin
  Result := 0;
  dmSQL.Query('SELECT OSEBA_ID, GESLO FROM OSEBJE WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');
  starog:=KodiranoGeslo(staro);
  if dmSql.SQL.fieldbyname('GESLO').AsString<>starog then Begin
     result:=-1;
     dmSQL.SQL.Close;
     exit;
  end;
  novog:=KodiranoGeslo(novo);
  try
    Params[0] := novog;
    dmsql.ExecPrm('UPDATE OSEBJE SET GESLO=:Novog WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC',Params);

//    dmsql.Exec('UPDATE OSEBJE SET GESLO='+''''+novog+''''+' WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');
    dmsql.Exec('UPDATE OSEBJE SET DATUM_SPREMEMBE='+FormatSqlDate(now)+' WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');
    Result := 0;
  except
    Result := -1;
  end;
  dmSQL.SQL.Close;
end;

function TFrmCitanjeOsebe.NazivOsebeIzSifre(Uporabnik: Integer): string;
begin
  dmSQL.Query('SELECT OSEBA_ID, GESLO,PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME FROM OSEBJE WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');
  if not dmsql.prazno then
    Result := dmsql.SQL.fieldbyname('NAZIV').AsString
  else
    Result := '???';
  dmSQL.SQL.Close;
end;

procedure TFrmCitanjeOsebe.MEGesloKeyPress(Sender: TObject; var Key: Char);
begin
 If Key = #13 Then
  Begin
   Key := #0;
  End;
end;

procedure TFrmCitanjeOsebe.MEGesloKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Params : array[0..0] of Variant;
  pomuime : string;
begin
 If Key=vk_Return Then
  Begin
    CaseInsensitive := True;
    KodaZaKodiranje := 'Btrieve';

    pomuime:=UpperCase(Trim(MEIme.Text));
    Params[0] := pomuime;

//    dmSQL.QueryPrm('SELECT OSEBA_ID, GESLO,PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME FROM OSEBJE WHERE UPORABNISKO_IME=:Uime','DBRECEPC',Params);
    dmSQL.QueryPrm('SELECT OSEBA_ID, GESLO,PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME FROM OSEBJE WHERE UPORABNISKO_IME=:Uime AND coalesce(V_UPORABI,0)<>2','DBRECEPC',Params);

    If Not GesliEnaki(dmSQL.SQL.FieldByName('GESLO').AsString, Trim(UpperCase(MEGeslo.Text)), False, True) Then

//    dmSQL.Query('SELECT OSEBA_ID, GESLO,PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME FROM OSEBJE WHERE UPORABNISKO_IME='''+UpperCase(Trim(MEIme.Text))+'''','DBRECEPC');
//    If Not GesliEnaki(dmSQL.SQL.FieldByName('GESLO').AsString,Trim(UpperCase(MEGeslo.Text)),False, True) Then
     Begin
      ShowMessage('Wrong Password !');
      MEGeslo.SelectAll;
      MEGeslo.SetFocus;
     End Else
     Begin
      Rezultat := dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger;
      if rezultat>0 then
        ModalResult := mrOK
      else begin
        ShowMessage('Wrong username !');
        MEIme.SetFocus;
        MEIme.SelectAll;
      end;
     End;
    Key := 0;
  End;
end;

function TFrmCitanjeOsebe.preveriveljavnost(oseba: Integer): Integer;
begin
  Result := 0;
  dmSQL.Query('select (DATUM_SPREMEMBE+VELJAVNOST) VELJA_DO from osebje where OSEBA_ID=' + IntToStr(oseba),'DBRECEPC' );
  if (dmSQL.sql.FieldByName('VELJA_DO').AsDateTime <= now) then
  begin //geslo je že poteklo ali poteèe danes
    Result := 9999;
  end
  else if TRUNC(ABS(dmSQL.sql.FieldByName('VELJA_DO').AsDateTime-now))<=7 then
  begin //geslo bo poteklo
    //geslo poteèe èez...
    Result := TRUNC(ABS(now-dmSQL.sql.FieldByName('VELJA_DO').AsDateTime))
  end
  else
    Result := -1; //vse ok
  dmSQL.SQL.Close;
end;

Function  TFrmCitanjeOsebe.PrecitajOsebo(Var OSeba_Id : Integer;veljavnost: boolean): Boolean;
var
  velj:Integer;
  lUporabnikovNaziv: string;
  lUporabniskoIme : string;
  lUporabnik      : Integer;
  lPrioriteta     : Integer;
  lPrivilegiji    : string;
Begin
  Rezultat := 0;
  ShowModal;
  If ModalResult = mrOK Then begin
    Result := true;
    lUporabniskoIme:=dmSql.SQL.fieldbyname('UPORABNISKO_IME').AsString;
    lUporabnikovNaziv:=dmSql.SQL.fieldbyname('NAZIV').AsString;
    lUporabnik:=dmSql.SQL.fieldbyname('OSEBA_ID').AsInteger;
    lPrioriteta:=dmSql.SQL.fieldbyname('PRIORITETA').AsInteger;
    lPrivilegiji:=dmSql.SQL.fieldbyname('PRIVILEGIJI').AsString;
  end
  Else
    Result := false;

  If Result Then
   // CHECK VELJAVNOSTI GESLA NA DATUM
    IF veljavnost then Begin
      velj:=FrmCitanjeOsebe.preveriveljavnost(Rezultat);
      IF VELJ<>-1 THEN begin
        if velj=9999 then begin
          MessageDlg('Password expiried ! '+ #13#10 +
                     'Please change your password!',  mtWarning, [mbOK], 0);
          with TfrmSpremeniGeslo.Create(Self) do { kreiranje on-the-fly }
            begin
              if not SpremembaGesla(Rezultat, false, false) then Begin
                 Result:=false;
              end;
              Release;
            end;
        END
        ELSE BEGIN
          if MessageDlg('Password will expire in '+IntToStr(velj)+' days. ' + #13#10 +
                       'Change password now ?',  mtWarning, [mbYes, mbNo], 0) = mrYes then Begin
            with TfrmSpremeniGeslo.Create(Self) do { kreiranje on-the-fly }
            begin
              if not SpremembaGesla(Rezultat, false, false) then Begin
                 Result:=false;
              end;
              Release;
            end;
          end;
        END;
      end;
    end; // if preverjamo veljavnost

  If Result Then begin
    Oseba_Id := Rezultat;
    appglob.UporabniskoIme:=lUporabniskoIme;
    appglob.UporabnikovNaziv:=lUporabnikovNaziv;
    appglob.Uporabnik:=lUporabnik;
    appglob.Prioriteta:=lPrioriteta;
    appglob.Privilegiji:=lPrivilegiji;
  end;
End;

function TFrmCitanjeOsebe.SpremeniGesloUporabniku : boolean;
begin
  Result := false;
  with TfrmSpremeniGeslo.Create(Self) do { kreiranje on-the-fly }
  begin
    Result := SpremembaGesla(appglob.Uporabnik, false, false);
    Release;
  end;
end;


end.
