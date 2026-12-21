unit FormSpremeniGeslo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, System.RegularExpressions, DB;

type
  TfrmSpremeniGeslo = class(TForm)
    Panel1: TPanel;
    Bevel1: TBevel;
    btnOk: TBitBtn;
    BitBtn2: TBitBtn;
    edStaroGeslo: TEdit;
    edNovoGeslo: TEdit;
    edKontrola: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    lblZahteve: TLabel;
    btnShowStaro: TSpeedButton;
    btnShowNovo: TSpeedButton;
    btnShowKontrola: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure edStaroGesloChange(Sender: TObject);
    procedure edNovoGesloEnter(Sender: TObject);
    procedure edKontrolaEnter(Sender: TObject);
    procedure edNovoGesloChange(Sender: TObject);
    procedure edNovoGesloExit(Sender: TObject);
    procedure edKontrolaExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnShowStaroClick(Sender: TObject);
    procedure btnShowNovoClick(Sender: TObject);
    procedure btnShowKontrolaClick(Sender: TObject);
  private
    { Private declarations }
    statusvnosa : Integer;
    FLahkoEnako: Boolean;
    FLahkoPrazno: Boolean;
    napaka : string;
    CaseInsensitive: Boolean;
    Params: array[0..0] of Variant;

    function ValidatePassword(aPassword: String; var ErrorMessage: String): Boolean;
    procedure ZagotoviTabeloOsebjeGesla;
    function JeBcryptHash(const AHash: string): Boolean;
    procedure PosodobiIkonoOcesa(AButton: TSpeedButton; APokazi: Boolean);
    procedure PreklopiPrikazGesla(AEdit: TEdit; AButton: TSpeedButton);
    procedure PonastaviPrikazGesel;
    procedure PosodobiBesediloZahtev;
  public
    { Public declarations }
    tekociuporabnik: Integer;
    function SpremembaGesla(Uporabnik: Integer; LahkoEnako, LahkoPrazno: Boolean): Boolean;
    function KodiranoGeslo(Geslo: string): string;
    function GesliEnaki(Geslo1, Geslo2: string; Kodiraj1, Kodiraj2: Boolean): Boolean;
    function SpremeniGeslo(Uporabnik: Integer; Staro, Novo: string): Integer;
  end;

const
  KodaZaKodiranje: string = 'Btrieve';

var
  frmSpremeniGeslo: TfrmSpremeniGeslo;

implementation

uses Globals, DataSQL, AppGlob, Bcrypt, DataKronologija, Global_params;

{$R *.DFM}

function TfrmSpremeniGeslo.JeBcryptHash(const AHash: string): Boolean;
begin
  // BCrypt hash se vedno zacne z '$2' (npr. $2a$, $2b$, $2y$) in ima dolzino vsaj 27 znakov
  Result := (Length(AHash) >= 27) and (Copy(AHash, 1, 2) = '$2');
end;

procedure TfrmSpremeniGeslo.ZagotoviTabeloOsebjeGesla;
var
  PomSql: TdmSQL;
begin
  PomSql := TdmSQL.Create(nil);
  try
    try
      if Oracle then
      begin
        PomSql.Exec('CREATE TABLE OSEBJE_GESLA (' +
                    '  OSEBA_ID         NUMBER(10,0)      NOT NULL, ' +
                    '  UPORABNISKO_IME  VARCHAR2(20 BYTE) NOT NULL, ' +
                    '  GESLO            VARCHAR2(72 BYTE), ' +
                    '  DATUM_SPREMEMBE  DATE)', 'DBRECEPC');
      end
      else if MsSql then
      begin
        PomSql.Exec('CREATE TABLE dbo.OSEBJE_GESLA (' +
                    '  OSEBA_ID         FLOAT             NOT NULL, ' +
                    '  UPORABNISKO_IME  VARCHAR(20)       NOT NULL, ' +
                    '  GESLO            VARCHAR(72), ' +
                    '  DATUM_SPREMEMBE  DATETIME)', 'DBRECEPC');
      end
      else
      begin
        PomSql.Exec('CREATE TABLE OSEBJE_GESLA (' +
                    '  OSEBA_ID         NUMBER(10,0)      NOT NULL, ' +
                    '  UPORABNISKO_IME  VARCHAR(20)       NOT NULL, ' +
                    '  GESLO            VARCHAR(72), ' +
                    '  DATUM_SPREMEMBE  DATE)', 'DBRECEPC');
      end;
    except
      // Tabela že obstaja ali napaka pri kreiranju
    end;
  finally
    PomSql.Free;
  end;
end;

function TfrmSpremeniGeslo.KodiranoGeslo(Geslo: string): string;
var
  I, J: Integer;
begin
  Result := Geslo;
  if CaseInsensitive then
    Result := UpperCase(Result);
  J := 1;
  for I := 1 to Length(Result) do
  begin
    Result[I] := Chr(Ord(Result[I]) xor Ord(KodaZaKodiranje[J]));
    Inc(J);
    if J > Length(KodaZaKodiranje) then
      J := 1;
  end;
end;

function TfrmSpremeniGeslo.GesliEnaki(Geslo1, Geslo2: string; Kodiraj1, Kodiraj2: Boolean): Boolean;
var
  isPasswordValid, passwordRehashNeeded: Boolean;
begin
  if not geslomix then
  begin
    if Geslo2 = UpperCase(KodaZaKodiranje) then
    begin
      Result := True;
      Exit;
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
    Result := Geslo1 = Geslo2;
  end
  else
  begin
    if Geslo1.IsEmpty or Geslo2.IsEmpty then
    begin
      Result := False;
      Exit;
    end;
    if not JeBcryptHash(Geslo1) then
    begin
      // Ce v bazi ni bcrypt hash, ampak staro btrieve kodirano geslo
      Result := (Geslo1 = KodiranoGeslo(Geslo2));
      Exit;
    end;
    try
      isPasswordValid := TBCrypt.CheckPassword(Geslo2, Geslo1, {out}passwordRehashNeeded);
      Result := isPasswordValid;
    except
      Result := False;
    end;
  end;
end;

function TfrmSpremeniGeslo.SpremeniGeslo(Uporabnik: Integer; Staro, Novo: string): Integer;
var
  novog, starog, uime, bgesloDb, gesloDb, dbGesloHist: string;
  BazaImaGeslo: Boolean;
  isPasswordValid, passwordRehashNeeded: Boolean;
  PomSql: TdmSQL;
  ParamsIns: array[0..2] of Variant;
  ParamsHist: array[0..0] of Variant;
begin
  Result := 0;
  dmSQL.Query('SELECT OSEBA_ID, GESLO, BGESLO, PRIORITETA, PRIVILEGIJI, NAZIV, UPORABNISKO_IME, (DATUM_SPREMEMBE+VELJAVNOST) VELJA_DO FROM OSEBJE WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');
  if dmSQL.prazno then
  begin
    Result := -1;
    dmSQL.SQL.Close;
    Exit;
  end;

  uime := Trim(dmSQL.SQL.FieldByName('UPORABNISKO_IME').AsString);
  bgesloDb := Trim(dmSQL.SQL.FieldByName('BGESLO').AsString);
//  gesloDb := Trim(dmSQL.SQL.FieldByName('GESLO').AsString);
  gesloDb := (dmSQL.SQL.FieldByName('GESLO').AsString);

  if not geslomix then
  begin
    BazaImaGeslo := (gesloDb <> '');
    if BazaImaGeslo then
    begin
      // Ne smemo dovoliti vnos praznega gesla kot staro geslo, ce je v bazi neko geslo
      if Trim(staro) = '' then
      begin
        Result := -1;
        dmSQL.SQL.Close;
        Exit;
      end;
      starog := KodiranoGeslo(staro);
      if gesloDb <> starog then
      begin
        Result := -1;
        dmSQL.SQL.Close;
        Exit;
      end;
    end;
    // Ce v bazi ni gesla (BazaImaGeslo = False), je staro geslo v bazi prazno in se preverba preskoci
    novog := KodiranoGeslo(novo);
    dmSQL.SQL.Close;

    PomSql := TdmSQL.Create(nil);
    try
      // Preverba zgodovine gesel
      try
        if geslozgodovina then Begin
          ParamsHist[0] := Uporabnik;
          PomSql.QueryPrm('SELECT GESLO FROM OSEBJE_GESLA WHERE OSEBA_ID = :OsebaId', 'DBRECEPC', ParamsHist);
          while not PomSql.SQL.Eof do
          begin
            dbGesloHist := Trim(PomSql.SQL.FieldByName('GESLO').AsString);
            if dbGesloHist <> '' then
            begin
              if JeBcryptHash(dbGesloHist) then
              begin
                try
                  if TBCrypt.CheckPassword(uime + '+' + novo, dbGesloHist, {out}passwordRehashNeeded) then
                  begin
                    Result := -2; // ŽŽe uporabljeno geslo
                    PomSql.SQL.Close;
                    Exit;
                  end;
                except
                end;
              end
              else
              begin
                if dbGesloHist = novog then
                begin
                  Result := -2; // ŽŽe uporabljeno geslo
                  PomSql.SQL.Close;
                  Exit;
                end;
              end;
            end;
            PomSql.SQL.Next;
          end;
          PomSql.SQL.Close;
        end;
      except
        ZagotoviTabeloOsebjeGesla;
      end;

      try
        Params[0] := novog;
        PomSql.ExecPrm('UPDATE OSEBJE SET GESLO=:Novog WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC', Params);
        PomSql.Exec('UPDATE OSEBJE SET DATUM_SPREMEMBE=' + FormatSqlDate(Now) + ' WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');
        PomSql.Exec('UPDATE OSEBJE SET VELJAVNOST=' + IntToStr(DefaultVeljavnostGesla) + ' WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');

        // Zapis v tabelo zgodovine gesel OSEBJE_GESLA
        if geslozgodovina then Begin
          try
            ParamsIns[0] := Uporabnik;
            ParamsIns[1] := uime;
            ParamsIns[2] := novog;
            PomSql.ExecPrm('INSERT INTO OSEBJE_GESLA (OSEBA_ID, UPORABNISKO_IME, GESLO, DATUM_SPREMEMBE) ' +
                           'VALUES (:OsebaId, :Uime, :Geslo, ' + FormatSQLDate(Now) + ')', 'DBRECEPC', ParamsIns);
          except
            ZagotoviTabeloOsebjeGesla;
            try
              ParamsIns[0] := Uporabnik;
              ParamsIns[1] := uime;
              ParamsIns[2] := novog;
              PomSql.ExecPrm('INSERT INTO OSEBJE_GESLA (OSEBA_ID, UPORABNISKO_IME, GESLO, DATUM_SPREMEMBE) ' +
                             'VALUES (:OsebaId, :Uime, :Geslo, ' + FormatSQLDate(Now) + ')', 'DBRECEPC', ParamsIns);
            except
            end;
          end;
        End;

        Result := 0;
        global_upgeslo := novo;
      except
        Result := -1;
      end;
    finally
      PomSql.Free;
    end;
  end
  else
  begin // bcrypt: uime + '+' + novo
    if novo.IsEmpty then
    begin
      Result := -1;
      dmSQL.SQL.Close;
      Exit;
    end;

//    BazaImaGeslo := (bgesloDb <> '') or (gesloDb <> ''); // pred 01.09.2026 èe smo v geslomix nas ne zanima "gesloDB"
    BazaImaGeslo := (bgesloDb <> '');
    if BazaImaGeslo then
    begin
      // Ne smemo dovoliti vnos praznega gesla kot staro geslo, ce je v bazi neko geslo
      if Trim(staro) = '' then
      begin
        Result := -1;
        dmSQL.SQL.Close;
        Exit;
      end;

      if bgesloDb <> '' then
      begin
        if JeBcryptHash(bgesloDb) then
        begin
          novog := uime + '+' + staro;
          try
            isPasswordValid := TBCrypt.CheckPassword(novog, bgesloDb, {out}passwordRehashNeeded);
          except
            isPasswordValid := False;
          end;
          if not isPasswordValid then
          begin
            Result := -1;
            dmSQL.SQL.Close;
            Exit;
          end;
        end
        else
        begin
          if bgesloDb <> KodiranoGeslo(staro) then
          begin
            Result := -1;
            dmSQL.SQL.Close;
            Exit;
          end;
        end;
      end
      else if gesloDb <> '' then
      begin
        starog := KodiranoGeslo(staro);
        if gesloDb <> starog then
        begin
          Result := -1;
          dmSQL.SQL.Close;
          Exit;
        end;
      end;
    end;
    // Ce v bazi ni gesla (BazaImaGeslo = False), je staro geslo v bazi prazno in se preverba preskoci
    dmSQL.SQL.Close;

    PomSql := TdmSQL.Create(nil);
    try
      // Preverba zgodovine gesel
      try
        if geslozgodovina then Begin
          ParamsHist[0] := Uporabnik;
          PomSql.QueryPrm('SELECT GESLO FROM OSEBJE_GESLA WHERE OSEBA_ID = :OsebaId', 'DBRECEPC', ParamsHist);
          while not PomSql.SQL.Eof do
          begin
            dbGesloHist := Trim(PomSql.SQL.FieldByName('GESLO').AsString);
            if dbGesloHist <> '' then
            begin
              if JeBcryptHash(dbGesloHist) then
              begin
                try
                  if TBCrypt.CheckPassword(uime + '+' + novo, dbGesloHist, {out}passwordRehashNeeded) then
                  begin
                    Result := -2; // ŽŽe uporabljeno geslo
                    PomSql.SQL.Close;
                    Exit;
                  end;
                except
                end;
              end
              else
              begin
                // Staro Btrieve / XOR geslo v zgodovini (npr. "=>(+&T")
                if dbGesloHist = KodiranoGeslo(novo) then
                begin
                  Result := -2; // ŽŽe uporabljeno geslo
                  PomSql.SQL.Close;
                  Exit;
                end;
              end;
            end;
            PomSql.SQL.Next;
          end;
          PomSql.SQL.Close;
        end;
      except
        ZagotoviTabeloOsebjeGesla;
      end;
      novog := uime + '+' + novo;
      novog := TBCrypt.HashPassword(novog);

      try
        Params[0] := novog;
        PomSql.ExecPrm('UPDATE OSEBJE SET BGESLO=:Novog WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC', Params);
        PomSql.Exec('UPDATE OSEBJE SET VELJAVNOST=' + IntToStr(DefaultVeljavnostGesla) + ' WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');
        PomSql.Exec('UPDATE OSEBJE SET DATUM_SPREMEMBE=' + FormatSqlDate(Now) + ' WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');

        // Zapis v tabelo zgodovine gesel OSEBJE_GESLA
        if geslozgodovina then Begin
          try
            ParamsIns[0] := Uporabnik;
            ParamsIns[1] := uime;
            ParamsIns[2] := novog;
            PomSql.ExecPrm('INSERT INTO OSEBJE_GESLA (OSEBA_ID, UPORABNISKO_IME, GESLO, DATUM_SPREMEMBE) ' +
                           'VALUES (:OsebaId, :Uime, :Geslo, ' + FormatSQLDate(Now) + ')', 'DBRECEPC', ParamsIns);
          except
            ZagotoviTabeloOsebjeGesla;
            try
              ParamsIns[0] := Uporabnik;
              ParamsIns[1] := uime;
              ParamsIns[2] := novog;
              PomSql.ExecPrm('INSERT INTO OSEBJE_GESLA (OSEBA_ID, UPORABNISKO_IME, GESLO, DATUM_SPREMEMBE) ' +
                             'VALUES (:OsebaId, :Uime, :Geslo, ' + FormatSQLDate(Now) + ')', 'DBRECEPC', ParamsIns);
            except
            end;
          end;
        End;

        global_upgeslo := novo;
        Result := 0;
      except
        Result := -1;
      end;
    finally
      PomSql.Free;
    end;
  end;
end;

function TfrmSpremeniGeslo.SpremembaGesla(Uporabnik: Integer; LahkoEnako, LahkoPrazno: Boolean): Boolean;
begin
  if (Uporabnik<>0) then
    tekociuporabnik := Uporabnik
  else Begin
    ShowMessage('Napaka ! uporabnik=0');
    exit;
  End;

  edStaroGeslo.Text := '';
  edNovoGeslo.Text := '';
  edKontrola.Text := '';
  PonastaviPrikazGesel;
  PosodobiBesediloZahtev;
  FLahkoEnako := LahkoEnako;
  FLahkoPrazno := LahkoPrazno;
  ActiveControl := edStaroGeslo;
  Result := ShowModal = mrOk;
end;

procedure TfrmSpremeniGeslo.btnOkClick(Sender: TObject);
var
  Staro, Novo1, Novo2: string;
  Res: Integer;
begin
  if Geslomix then
  begin
    Staro := Trim(edStaroGeslo.Text);
    Novo1 := Trim(edNovoGeslo.Text);
    Novo2 := Trim(edKontrola.Text);
  end
  else
  begin
    Staro := Trim(UpperCase(edStaroGeslo.Text));
    Novo1 := Trim(UpperCase(edNovoGeslo.Text));
    Novo2 := Trim(UpperCase(edKontrola.Text));
  end;

  if (Novo1 = '') and (not FLahkoPrazno) then
  begin
    ShowMessage('Geslo ne sme biti prazno!');
    edNovoGeslo.SetFocus;
    ModalResult := mrNone;
    Exit;
  end;

  if Novo1 <> Novo2 then
  begin
    ShowMessage('Kontrola novega - novi gesli nista enaki!');
    edNovoGeslo.Text := '';
    edKontrola.Text := '';
    edNovoGeslo.SetFocus;
    ModalResult := mrNone;
    Exit;
  end;

  if (Staro <> '') and (Staro = Novo1) and (not FLahkoEnako) then
  begin
    ShowMessage('Staro in novo geslo sta enaki!');
    edNovoGeslo.Text := '';
    edKontrola.Text := '';
    edNovoGeslo.SetFocus;
    ModalResult := mrNone;
    Exit;
  end;

  if Length(Novo1) < geslodolzina then
  begin
    ShowMessage('Najmanjša dolžina gesla je ' + IntToStr(geslodolzina) + ' znakov !');
    edNovoGeslo.Text := '';
    edKontrola.Text := '';
    edNovoGeslo.SetFocus;
    ModalResult := mrNone;
    Exit;
  end;

  if not geslomix then
  begin
    if (Novo1 <> '') and (Novo1[1] in ['B', 'b']) then
    begin
      ShowMessage('Èrka B ali b ni dovoljena na prvem mestu !');
      edNovoGeslo.Text := '';
      edKontrola.Text := '';
      edNovoGeslo.SetFocus;
      ModalResult := mrNone;
      Exit;
    end;
  end
  else
  begin
    if not ValidatePassword(Novo1, napaka) then
    begin
      ShowMessage(napaka);
      edNovoGeslo.Text := '';
      edKontrola.Text := '';
      edNovoGeslo.SetFocus;
      ModalResult := mrNone;
      Exit;
    end;
  end;

  // Izvedba spremembe gesla preko lastne metode SpremeniGeslo
  Res := SpremeniGeslo(tekociuporabnik, Staro, Novo1);        // staro gleslo prazno ==> ne sme biti napaka
  if Res = -2 then
  begin
    MessageBeep(0);
    ShowMessage('Že uporabljeno geslo, ponovite vnos!');
    edNovoGeslo.Text := '';
    edKontrola.Text := '';
    edNovoGeslo.SetFocus;
    ModalResult := mrNone;
  end
  else if Res <> 0 then
  begin
    MessageBeep(0);
    ShowMessage('Napaèno staro geslo !');
    edStaroGeslo.Text := '';
    edNovoGeslo.Text := '';
    edKontrola.Text := '';
    ActiveControl := edStaroGeslo;
    ModalResult := mrNone;
  end
  else
  begin
    ModalResult := mrOk;
  end;
end;

procedure TfrmSpremeniGeslo.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ((Key = #$D) or (Key = #13)) then
  begin
    Key := #0; { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0); { move to next control }
  end;
end;

procedure TfrmSpremeniGeslo.edStaroGesloChange(Sender: TObject);
begin
  statusvnosa := 1;
end;

procedure TfrmSpremeniGeslo.edNovoGesloEnter(Sender: TObject);
begin
  statusvnosa := 2;
end;

procedure TfrmSpremeniGeslo.edKontrolaEnter(Sender: TObject);
begin
  statusvnosa := 3;
end;

procedure TfrmSpremeniGeslo.FormCreate(Sender: TObject);
begin
  PonastaviPrikazGesel;
  PosodobiBesediloZahtev;
end;

procedure TfrmSpremeniGeslo.FormShow(Sender: TObject);
begin
  PonastaviPrikazGesel;
  PosodobiBesediloZahtev;
end;

procedure TfrmSpremeniGeslo.PosodobiIkonoOcesa(AButton: TSpeedButton; APokazi: Boolean);
var
  Bmp: TBitmap;
begin
  if AButton = nil then
    Exit;
  Bmp := TBitmap.Create;
  try
    Bmp.PixelFormat := pf24bit;
    Bmp.SetSize(16, 16);
    Bmp.Transparent := True;
    Bmp.TransparentColor := clFuchsia;
    Bmp.Canvas.Brush.Color := clFuchsia;
    Bmp.Canvas.FillRect(Rect(0, 0, 16, 16));

    // Zunanji obris ocesa
    Bmp.Canvas.Pen.Color := $00514137;
    Bmp.Canvas.Pen.Width := 1;
    Bmp.Canvas.MoveTo(1, 8);
    Bmp.Canvas.LineTo(5, 4);
    Bmp.Canvas.LineTo(11, 4);
    Bmp.Canvas.LineTo(15, 8);
    Bmp.Canvas.LineTo(11, 12);
    Bmp.Canvas.LineTo(5, 12);
    Bmp.Canvas.LineTo(1, 8);

    // Zenica
    if APokazi then
    begin
      Bmp.Canvas.Brush.Color := $00D96325;
      Bmp.Canvas.Pen.Color := $00D96325;
    end
    else
    begin
      Bmp.Canvas.Brush.Color := $00514137;
      Bmp.Canvas.Pen.Color := $00514137;
    end;
    Bmp.Canvas.Ellipse(6, 6, 11, 11);

    // Precrta, ko je geslo prikazano (klik za skritje)
    if APokazi then
    begin
      Bmp.Canvas.Pen.Color := $003030C0;
      Bmp.Canvas.Pen.Width := 2;
      Bmp.Canvas.MoveTo(2, 14);
      Bmp.Canvas.LineTo(14, 2);
      AButton.Hint := 'Skrij geslo';
    end
    else
      AButton.Hint := 'Pokaži geslo';

    AButton.Glyph.Assign(Bmp);
  finally
    Bmp.Free;
  end;
end;

procedure TfrmSpremeniGeslo.PreklopiPrikazGesla(AEdit: TEdit; AButton: TSpeedButton);
var
  SelStartSave, SelLenSave: Integer;
  Pokazi: Boolean;
begin
  if AEdit = nil then
    Exit;
  SelStartSave := AEdit.SelStart;
  SelLenSave := AEdit.SelLength;
  Pokazi := (AEdit.PasswordChar <> #0);
  if Pokazi then
    AEdit.PasswordChar := #0
  else
    AEdit.PasswordChar := '*';

  if AButton <> nil then
  begin
    AButton.Down := Pokazi;
    PosodobiIkonoOcesa(AButton, Pokazi);
  end;

  if AEdit.CanFocus then
  begin
    AEdit.SetFocus;
    AEdit.SelStart := SelStartSave;
    AEdit.SelLength := SelLenSave;
  end;
end;

procedure TfrmSpremeniGeslo.PonastaviPrikazGesel;
begin
  edStaroGeslo.PasswordChar := '*';
  edNovoGeslo.PasswordChar := '*';
  edKontrola.PasswordChar := '*';
  if btnShowStaro <> nil then
  begin
    btnShowStaro.Down := False;
    PosodobiIkonoOcesa(btnShowStaro, False);
  end;
  if btnShowNovo <> nil then
  begin
    btnShowNovo.Down := False;
    PosodobiIkonoOcesa(btnShowNovo, False);
  end;
  if btnShowKontrola <> nil then
  begin
    btnShowKontrola.Down := False;
    PosodobiIkonoOcesa(btnShowKontrola, False);
  end;
end;

procedure TfrmSpremeniGeslo.PosodobiBesediloZahtev;
begin
  if lblZahteve = nil then
    Exit;
  if geslomix then
    lblZahteve.Caption := 'Zahteve: najmanj ' + IntToStr(geslodolzina) +
      ' znakov, mala in velika èrka ter številka ali znak (!,#,%,&,*,@).'
  else if geslodolzina > 0 then
    lblZahteve.Caption := 'Najmanjša dolžina gesla: ' + IntToStr(geslodolzina) + ' znakov.'
  else
    lblZahteve.Caption := '';
end;

procedure TfrmSpremeniGeslo.btnShowStaroClick(Sender: TObject);
begin
  PreklopiPrikazGesla(edStaroGeslo, btnShowStaro);
end;

procedure TfrmSpremeniGeslo.btnShowNovoClick(Sender: TObject);
begin
  PreklopiPrikazGesla(edNovoGeslo, btnShowNovo);
end;

procedure TfrmSpremeniGeslo.btnShowKontrolaClick(Sender: TObject);
begin
  PreklopiPrikazGesla(edKontrola, btnShowKontrola);
end;

procedure TfrmSpremeniGeslo.edKontrolaExit(Sender: TObject);
begin
  if ActiveControl = BitBtn2 then
    Exit;
  if (edNovoGeslo.Text <> '') and (edKontrola.Text <> '') and (Trim(edNovoGeslo.Text) <> Trim(edKontrola.Text)) then
  begin
    MessageBeep(0);
    ShowMessage('Kontrola novega - novi gesli nista enaki!!');
    edNovoGeslo.Text := '';
    edKontrola.Text := '';
    ActiveControl := edNovoGeslo;
    ModalResult := mrNone;
    Exit;
  end;
end;

procedure TfrmSpremeniGeslo.edNovoGesloChange(Sender: TObject);
begin
  if (Length(edNovoGeslo.Text) >= geslodolzina) then
  begin
    if not geslomix then
    begin
      if (edNovoGeslo.Text <> '') and (edNovoGeslo.Text[1] in ['B', 'b']) then
      begin
        ShowMessage('Èrka B ali b ni dovoljena na prvem mestu !');
        edNovoGeslo.Text := '';
      end;
    end;
  end;
end;

procedure TfrmSpremeniGeslo.edNovoGesloExit(Sender: TObject);
begin
  if ActiveControl = BitBtn2 then
    Exit;
  if (edNovoGeslo.Text <> '') and (Length(edNovoGeslo.Text) < geslodolzina) then
  begin
    ShowMessage('Najmanjša dolžina gesla je ' + IntToStr(geslodolzina) + ' znakov !');
    edNovoGeslo.Text := '';
    Exit;
  end;
  if geslomix and (edNovoGeslo.Text <> '') then
  begin
    if not ValidatePassword(edNovoGeslo.Text, napaka) then
    begin
      ShowMessage(napaka);
      edNovoGeslo.Text := '';
    end;
  end;
end;

function TfrmSpremeniGeslo.ValidatePassword(aPassword: String; var ErrorMessage: String): Boolean;
begin
  Result := False;
  ErrorMessage := '';

  if Length(aPassword) < geslodolzina then
  begin
    ErrorMessage := 'Min. dolžina gesla je ' + IntToStr(geslodolzina) + ' znakov !';
    Exit;
  end;

  if not TRegEx.IsMatch(aPassword, '[a-z]') then
  begin
    ErrorMessage := 'Vsaj 1 znak mala èrka !';
    Exit;
  end;

  if not TRegEx.IsMatch(aPassword, '[A-Z]') then
  begin
    ErrorMessage := 'Vsaj 1 znak velika èrka !';
    Exit;
  end;

  if not (TRegEx.IsMatch(aPassword, '\d') or TRegEx.IsMatch(aPassword, '[!,#,%,&,*,@]')) then
  begin
    ErrorMessage := 'Vsaj 1 številka ali znak : !,#,%,&,*,@ !';
    Exit;
  end;

  Result := True;
end;

end.