unit FormCitanjeOsebe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ExtCtrls, DB,System.UItypes;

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
  private
    { Private declarations }
    lUporabnikovNaziv: string;
    lUporabniskoIme : string;
    lUporabnik      : Integer;
    lPrioriteta     : Integer;
    lPrivilegiji    : string;
    CaseInsensitive : Boolean;

    pomuime:String;
    pomgeslo : string;
    Rezultat,VeljavnostDni : Integer;
    Params : array[0..0] of Variant;    

  public
    { Public declarations }
    function GesliEnaki(Geslo1,Geslo2:string;Kodiraj1,Kodiraj2:Boolean):Boolean;
    function KodiranoGeslo(Geslo:string):string;
    function SpremeniGeslo(Uporabnik: Integer; Staro, Novo: string): Integer;
    function NazivOsebeIzSifre(Uporabnik: Integer): string;
    Procedure SpremeniGesloUporabniku(var PomOseba:Integer);
  end;

const
    KodaZaKodiranje : string='Btrieve';
var
  FrmCitanjeOsebe: TFrmCitanjeOsebe;

implementation

uses DataSQL,  Globals, FormSpremeniGeslo,AppGlob, Bcrypt;
//uses DataSQL,  Globals, FormSpremeniGeslo,AppGlob;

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
var
isPasswordValid,passwordRehashNeeded : BooleaN;
begin
  if not geslomix then begin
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
  end
  else begin   // bcrypt pravilo uime+'+'+pass
//    Result := Geslo1=Geslo2; // ne rabimo kodirat, saj samo preverjamo ali je user odtipkal enaki string
    if Geslo1.IsEmpty or Geslo2.IsEmpty then begin
       Result:=False;
       exit;
    end;
    isPasswordValid := TBCrypt.CheckPassword(Geslo2, Geslo1, {out}passwordRehashNeeded);
    if isPasswordValid then
       Result:=True
    else
       Result:=False;
  end;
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
begin
 If Key = #13 Then
  Begin
    if geslomix then
      pomuime:=UpperCase(Trim(MEIme.Text))
    else
      pomuime:=UpperCase(Trim(MEIme.Text));
    Params[0] := pomuime;
    dmSQL.QueryPrm('SELECT OSEBA_ID, GESLO,BGESLO, PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME,(DATUM_SPREMEMBE+VELJAVNOST) VELJA_DO FROM OSEBJE WHERE UPORABNISKO_IME=:Uime AND V_UPORABI<>2','DBRECEPC',Params);
    If dmSQL.SQL.EOF And dmSQL.SQL.BOF Then
     Begin
      Sporocilo('Napaèno uporabniško ime !');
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
// if nislovenija then
//    PrevediFormo(self);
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
var novog,starog : string;
isPasswordValid,passwordRehashNeeded : BooleaN;
PomSql : TdmSql;
begin
  Result := 0;
  dmSQL.Query('SELECT OSEBA_ID, GESLO,BGESLO, PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME,(DATUM_SPREMEMBE+VELJAVNOST) VELJA_DO FROM OSEBJE WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');
  if not geslomix then Begin
    starog:=KodiranoGeslo(staro);
    if dmSql.SQL.fieldbyname('GESLO').AsString<>starog then Begin
       result:=-1;
       dmSQL.SQL.Close;
       exit;
    end;
    novog:=KodiranoGeslo(novo);
    try
      PomSql:=Tdmsql.Create(self);
      Params[0] := novog;
      PomSql.ExecPrm('UPDATE OSEBJE SET GESLO=:Novog WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC',Params);
      PomSql.Exec('UPDATE OSEBJE SET DATUM_SPREMEMBE='+FormatSqlDate(now)+' WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');
      PomSql.Exec('UPDATE OSEBJE SET VELJAVNOST='+IntToStr(DefaultVeljavnostGesla)+' WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');
      Result := 0;
    except
      Result := -1;
    end;
    dmSQL.SQL.Close;
  End
  else begin   //bcrypt   MEIme.text+MEgeslo.text !!! to do
    if novo.IsEmpty then begin //
       result:=-1;
       exit;
    end;
    if dmSql.SQL.fieldbyname('BGESLO').AsString<>'' then begin
      novog := dmSql.SQL.fieldbyname('UPORABNISKO_IME').AsString+'+'+staro;
      isPasswordValid := TBCrypt.CheckPassword(novog, dmSql.SQL.fieldbyname('BGESLO').AsString, {out}passwordRehashNeeded);
      if not isPasswordValid then Begin // preverimo èe je staro geslo pravilno
         result:=-1;
         dmSQL.SQL.Close;
         exit;
      end;
      novog := dmSql.SQL.fieldbyname('UPORABNISKO_IME').AsString+'+'+novo;
      isPasswordValid := TBCrypt.CheckPassword(novog, dmSql.SQL.fieldbyname('BGESLO').AsString, {out}passwordRehashNeeded);
      if isPasswordValid then Begin // preverimo èe je novo geslo enako staremu ==> je veljavno ni prav !!
         result:=-1;
         dmSQL.SQL.Close;
         exit;
      end;

    end;
    novog := dmSql.SQL.fieldbyname('UPORABNISKO_IME').AsString+'+'+novo;
    novog := TBCrypt.HashPassword(novog);
    try
      PomSql:=Tdmsql.Create(self);
      Params[0] := novog;
      PomSql.ExecPrm('UPDATE OSEBJE SET BGESLO=:Novog WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC',Params);
      PomSql.Exec('UPDATE OSEBJE SET VELJAVNOST='+IntToStr(DefaultVeljavnostGesla)+' WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');
      PomSql.Exec('UPDATE OSEBJE SET DATUM_SPREMEMBE='+FormatSqlDate(now)+' WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');
      Result := 0;
    except
      Result := -1;
    end;

  end;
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
var geslo1,geslo2 : string;
Uporabnik:Integer;
begin
 If Key = #13 Then
  Begin
   try
   if not geslomix then Begin
      pomuime:=UpperCase(Trim(MEIme.Text));
      pomgeslo:=UpperCase(Trim(MEGeslo.Text));
   End
   else Begin
      pomuime:=UpperCase(Trim(MEIme.Text));
      pomgeslo:=Trim(MEGeslo.Text);
   End;
   Params[0] := pomuime;
   dmSQL.QueryPrm('SELECT OSEBA_ID, GESLO,BGESLO, PRIORITETA,PRIVILEGIJI,NAZIV, UPORABNISKO_IME,(DATUM_SPREMEMBE+VELJAVNOST) VELJA_DO FROM OSEBJE WHERE UPORABNISKO_IME=:Uime AND V_UPORABI<>2','DBRECEPC',Params);

   if dmSQL.sql.RecordCount=0 then
      exit;

   Uporabnik:=dmSql.SQL.fieldbyname('OSEBA_ID').AsInteger;  //10.10.2025
   VeljavnostDni := 0;
   if (dmSQL.sql.FieldByName('VELJA_DO').AsDateTime <= now) then
    begin //geslo je že poteklo ali poteèe danes
      VeljavnostDni := 9999;
    end
   else if TRUNC(ABS(dmSQL.sql.FieldByName('VELJA_DO').AsDateTime-now))<=7 then
    begin //geslo bo poteklo
      //geslo poteèe èez...
      VeljavnostDni := TRUNC(ABS(now-dmSQL.sql.FieldByName('VELJA_DO').AsDateTime))
    end
   else
      VeljavnostDni := -1; //vse ok

   if not geslomix then Begin
      geslo1:=dmSQL.SQL.FieldByName('GESLO').AsString;
      geslo2:=pomgeslo;
   End
   else Begin  //bcrypt   MEIme.text+MEgeslo.text !!! to do
      geslo1:=dmSQL.SQL.FieldByName('BGESLO').AsString;
      geslo2:=pomuime+'+'+pomgeslo;
      if (dmSQL.SQL.FieldByName('BGESLO').AsString='') then begin // èe še nimamo gesla takoj v sprememba gesla - zato je koda podvojena:-(
         Uporabnik:=dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger;
         FrmCitanjeOsebe.SpremeniGesloUporabniku(Uporabnik);  // za tem je aktiven  Sql iz SpremeniGeslo !!
         Rezultat := Uporabnik;
          if rezultat>0 then Begin
            lUporabniskoIme:=dmSql.SQL.fieldbyname('UPORABNISKO_IME').AsString;
            lUporabnikovNaziv:=dmSql.SQL.fieldbyname('NAZIV').AsString;
            lUporabnik:=dmSql.SQL.fieldbyname('OSEBA_ID').AsInteger;
            lPrioriteta:=dmSql.SQL.fieldbyname('PRIORITETA').AsInteger;
            lPrivilegiji:=dmSql.SQL.fieldbyname('PRIVILEGIJI').AsString;
            ModalResult := mrOK;
            exit;
          End
          else  Begin
            if MessageDlg('Prijava ni uspela - ponovim ?',  mtWarning, [mbYes, mbNo], 0) = mrYes then Begin
            //if Show1t('Prijava ni uspela - ponovim ?') then Begin
               MEGeslo.Selectall;
               MEGeslo.SetFocus;
               exit;
              end
            else Begin
               ModalResult := mrAbort;
               exit;
            End;
           end;
     end;
   End;
   If Not GesliEnaki(geslo1,geslo2,False, True) Then
     Begin

      dmSQL.Exec('UPDATE OSEBJE SET STEVECPRIJAV= COALESCE(STEVECPRIJAV, 0) + 1 WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');//10.10.2025
      dmSQL.Query('SELECT STEVECPRIJAV FROM OSEBJE WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');//10.10.2025
      If dmSql.sql.FieldByName('STEVECPRIJAV').AsInteger>=10 then Begin
         dmSQL.Exec('UPDATE OSEBJE SET V_UPORABI=2 WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');//10.10.2025
         Sporocilo('Zaklenjen uporabnik !');
         ModalResult := mrAbort;
         exit;
      end;

      Sporocilo('Napaèno geslo !');
      MEGeslo.SelectAll;
      MEGeslo.SetFocus;
     End Else
     Begin
      Rezultat := dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger;
      if rezultat>0 then begin
        ModalResult := mrOK;
        lUporabniskoIme:=dmSql.SQL.fieldbyname('UPORABNISKO_IME').AsString;
        lUporabnikovNaziv:=dmSql.SQL.fieldbyname('NAZIV').AsString;
        lUporabnik:=dmSql.SQL.fieldbyname('OSEBA_ID').AsInteger;
        lPrioriteta:=dmSql.SQL.fieldbyname('PRIORITETA').AsInteger;
        lPrivilegiji:=dmSql.SQL.fieldbyname('PRIVILEGIJI').AsString;
        dmSQL.Exec('UPDATE OSEBJE SET STEVECPRIJAV=0 WHERE OSEBA_ID='+IntToStr(Uporabnik),'DBRECEPC');//10.10.2025
      end
      else  Begin
        if MessageDlg('Prijava ni uspela - ponovim ?',  mtWarning, [mbYes, mbNo], 0) = mrYes then Begin
//        if Show1t('Prijava ni uspela - ponovim ?') then Begin
           MEGeslo.Selectall;
           MEGeslo.SetFocus;
          end
        else
           ModalResult := mrAbort;
       end;
     End;
   finally
     dmSql.sql.close;
   end;
  End;
end;


Procedure TFrmCitanjeOsebe.SpremeniGesloUporabniku(var PomOseba:Integer);
begin
  with TfrmSpremeniGeslo.Create(Self) do { kreiranje on-the-fly }
  begin
    if not SpremembaGesla(PomOseba, false, false) then Begin
      PomOseba:=0;
    end;
    Release;
  end;
end;


Function  TFrmCitanjeOsebe.PrecitajOsebo(Var OSeba_Id : Integer;veljavnost: boolean): Boolean;
Begin
  Rezultat := 0;
  if geslomix then
     veljavnost:=true;
  ShowModal;
  If ModalResult = mrOK Then begin
//    Oseba_Id := Rezultat;
    Result := true;
  end
  Else begin
    Result := false;
    //Oseba_ID := 0;
    exit;
  end;
 // CHECK VELJAVNOSTI GESLA NA DATUM
  IF veljavnost then Begin
    IF VeljavnostDni<>-1 THEN begin
      if VeljavnostDni=9999 then begin
        MessageDlg('Geslo je poteklo ! '+ #13#10 +
                   'Spremeni geslo!',  mtWarning, [mbOK], 0);
        with TfrmSpremeniGeslo.Create(Self) do { kreiranje on-the-fly }
        begin
          if not SpremembaGesla(Rezultat{Oseba_Id}, false, false) then Begin
            Result:=false;
            // Oseba_Id:=0;
          end;
          Release;
        end;
      END
      ELSE BEGIN
       if MessageDlg('Password will expire in '+IntToStr(VeljavnostDni)+' days. ' + #13#10 +
                     'Change password now ?',  mtWarning, [mbYes, mbNo], 0) = mrYes then Begin
          with TfrmSpremeniGeslo.Create(Self) do { kreiranje on-the-fly }
          begin
            if not SpremembaGesla(Rezultat{Oseba_Id}, false, false) then Begin
              Result:=false;
              //Oseba_Id:=0;
            end;
            Release;
          end;
        END;
      end;
    end;
  end; // if preverjamo veljavnost
//  if oseba_id=0 then
//    result:=false
//  else
//    result:=true;

  If Result Then begin
    Oseba_Id := Rezultat;
    appglob.UporabniskoIme:=lUporabniskoIme;
    appglob.UporabnikovNaziv:=lUporabnikovNaziv;
    appglob.Uporabnik:=lUporabnik;
    appglob.Prioriteta:=lPrioriteta;
    appglob.Privilegiji:=lPrivilegiji;
  end;

End;

end.
