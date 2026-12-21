unit FormCitanjeOsebe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ExtCtrls, Buttons, DB, System.UITypes;

type
  TFrmCitanjeOsebe = class(TForm)
    MEGeslo: TMaskEdit;
    MEIme: TMaskEdit;
    LGeslo: TLabel;
    Label1: TLabel;
    Kljuc: TImage;
    btnShowKontrola: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure MEImeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEImeKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    Function  PrecitajOsebo(Var OSeba_Id : Integer;veljavnost: boolean): Boolean;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MEGesloKeyPress(Sender: TObject; var Key: Char);
    procedure btnShowKontrolaClick(Sender: TObject);
  private
    { Private declarations }
    IzjemaPraznoGeslo:Boolean;
    lUporabnikovNaziv: string;
    lUporabniskoIme : string;
    lUporabnik      : Integer;
    lPrioriteta     : Integer;
    lPrivilegiji    : string;
    CaseInsensitive : Boolean;

    pomuime: String;
    pomgeslo : string;
    Rezultat, VeljavnostDni : Integer;
    Params : array[0..0] of Variant;

    procedure ZagotoviTabeloOsebjeGesla;
    procedure PosodobiDatumPrijave(AOsebaId: Integer);
    function JeBcryptHash(const AHash: string): Boolean;
    procedure PosodobiIkonoOcesa(AButton: TSpeedButton; APokazi: Boolean);
    procedure PonastaviPrikazGesla;
  public
    { Public declarations }
    function GesliEnaki(Geslo1, Geslo2: string; Kodiraj1, Kodiraj2: Boolean): Boolean;
    function KodiranoGeslo(Geslo: string): string;
    function SpremeniGeslo(Uporabnik: Integer; Staro, Novo: string): Integer;
    function NazivOsebeIzSifre(Uporabnik: Integer): string;
    Procedure SpremeniGesloUporabniku(var PomOseba: Integer);
  end;

const
  KodaZaKodiranje : string = 'Btrieve';

var
  FrmCitanjeOsebe: TFrmCitanjeOsebe;

implementation

uses DataSQL, Globals, FormSpremeniGeslo, AppGlob, Bcrypt, DataKronologija, Global_params;

{$R *.DFM}

function TFrmCitanjeOsebe.JeBcryptHash(const AHash: string): Boolean;
begin
  // BCrypt hash se vedno zacne z '$2' (npr. $2a$, $2b$, $2y$) in ima dolzino vsaj 27 znakov
  Result := (Length(AHash) >= 27) and (Copy(AHash, 1, 2) = '$2');
end;

procedure TFrmCitanjeOsebe.ZagotoviTabeloOsebjeGesla;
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

procedure TFrmCitanjeOsebe.PosodobiDatumPrijave(AOsebaId: Integer);
begin
  try
    dmSQL.Exec('UPDATE OSEBJE SET DATUMPRIJAVE=' + FormatSQLDateTime(Now) + ' WHERE OSEBA_ID=' + IntToStr(AOsebaId), 'DBRECEPC');
  except
    try
      dmSQL.Exec('UPDATE OSEBJE SET DATUMPRIJAVE=' + FormatSQLDateTime(Now) + ' WHERE OSEBA_ID=' + IntToStr(AOsebaId), 'DBRECEPC');
    except
      try
        if Oracle then
          dmSQL.Exec('ALTER TABLE OSEBJE ADD (DATUMPRIJAVE DATE)', 'DBRECEPC')
        else if MsSql then
          dmSQL.Exec('ALTER TABLE dbo.OSEBJE ADD DATUMPRIJAVE DATETIME', 'DBRECEPC')
        else
          dmSQL.Exec('ALTER TABLE OSEBJE ADD DATUMPRIJAVE DATE', 'DBRECEPC');
        dmSQL.Exec('UPDATE OSEBJE SET DATUMPRIJAVE=' + FormatSQLDateTime(Now) + ' WHERE OSEBA_ID=' + IntToStr(AOsebaId), 'DBRECEPC');
      except
      end;
    end;
  end;
end;

function TFrmCitanjeOsebe.KodiranoGeslo(Geslo: string): string;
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

function TFrmCitanjeOsebe.GesliEnaki(Geslo1, Geslo2: string; Kodiraj1, Kodiraj2: Boolean): Boolean;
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

procedure TFrmCitanjeOsebe.MEImeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
  begin
    Key := 0;
  end;
end;

procedure TFrmCitanjeOsebe.MEImeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    pomuime := UpperCase(Trim(MEIme.Text));
    Params[0] := pomuime;
    dmSQL.QueryPrm('SELECT OSEBA_ID, GESLO, BGESLO, PRIORITETA, PRIVILEGIJI, NAZIV, UPORABNISKO_IME, (DATUM_SPREMEMBE+VELJAVNOST) VELJA_DO FROM OSEBJE WHERE UPORABNISKO_IME=:Uime AND V_UPORABI<>2', 'DBRECEPC', Params);
    if dmSQL.SQL.EOF and dmSQL.SQL.BOF then
    begin
      dmKronologija.VpisiKronologijo(-1919, 0, Now, 'PRIJAVA NAPAKA USERIME ZA IME: ' + pomuime + ' EXE: ' + Application.ExeName);
      ShowMessage('Napaèno uporabniško ime ali geslo!');
      MEIme.SetFocus;
      MEIme.SelectAll;
    end
    else
    begin
      MEGeslo.SelectAll;
      MEGeslo.SetFocus;
    end;
    Key := #0;
  end;
end;

procedure TFrmCitanjeOsebe.FormCreate(Sender: TObject);
begin
  PonastaviPrikazGesla;
end;

procedure TFrmCitanjeOsebe.PosodobiIkonoOcesa(AButton: TSpeedButton; APokazi: Boolean);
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

procedure TFrmCitanjeOsebe.PonastaviPrikazGesla;
begin
  MEGeslo.PasswordChar := '*';
  if btnShowKontrola <> nil then
  begin
    btnShowKontrola.Down := False;
    PosodobiIkonoOcesa(btnShowKontrola, False);
  end;
end;

procedure TFrmCitanjeOsebe.btnShowKontrolaClick(Sender: TObject);
var
  SelStartSave, SelLenSave: Integer;
  Pokazi: Boolean;
begin
  SelStartSave := MEGeslo.SelStart;
  SelLenSave := MEGeslo.SelLength;
  Pokazi := (MEGeslo.PasswordChar <> #0);
  if Pokazi then
    MEGeslo.PasswordChar := #0
  else
    MEGeslo.PasswordChar := '*';

  if btnShowKontrola <> nil then
  begin
    btnShowKontrola.Down := Pokazi;
    PosodobiIkonoOcesa(btnShowKontrola, Pokazi);
  end;

  if MEGeslo.CanFocus then
  begin
    MEGeslo.SetFocus;
    MEGeslo.SelStart := SelStartSave;
    MEGeslo.SelLength := SelLenSave;
  end;
end;

procedure TFrmCitanjeOsebe.FormShow(Sender: TObject);
begin
  MEGeslo.Text := '';
  MEIme.Text := '';
  PonastaviPrikazGesla;
  MEIme.SetFocus;
end;

procedure TFrmCitanjeOsebe.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Escape then
  begin
    Key := 0;
    ModalResult := mrCancel;
  end;
end;

function TFrmCitanjeOsebe.SpremeniGeslo(Uporabnik: Integer; Staro, Novo: string): Integer;
var
  novog, starog, uime, bgesloDb, dbGesloHist: string;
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

  uime := dmSQL.SQL.FieldByName('UPORABNISKO_IME').AsString;
  bgesloDb := dmSQL.SQL.FieldByName('BGESLO').AsString;

  if not geslomix then
  begin
    starog := KodiranoGeslo(staro);
    if (dmSQL.SQL.FieldByName('GESLO').AsString <> '') and (dmSQL.SQL.FieldByName('GESLO').AsString <> starog) then
    begin
      Result := -1;
      dmSQL.SQL.Close;
      Exit;
    end;
    novog := KodiranoGeslo(novo);
    dmSQL.SQL.Close;

    PomSql := TdmSQL.Create(nil);
    try
      // Preverba zgodovine gesel
      try
        ParamsHist[0] := Uporabnik;
        PomSql.QueryPrm('SELECT GESLO FROM OSEBJE_GESLA WHERE OSEBA_ID = :OsebaId', 'DBRECEPC', ParamsHist);
        while not PomSql.SQL.Eof do
        begin
          dbGesloHist := PomSql.SQL.FieldByName('GESLO').AsString;
          if dbGesloHist <> '' then
          begin
            if JeBcryptHash(dbGesloHist) then
            begin
              try
                if TBCrypt.CheckPassword(uime + '+' + novo, dbGesloHist, {out}passwordRehashNeeded) then
                begin
                  Result := -2; // Že uporabljeno geslo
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
                Result := -2; // Že uporabljeno geslo
                PomSql.SQL.Close;
                Exit;
              end;
            end;
          end;
          PomSql.SQL.Next;
        end;
        PomSql.SQL.Close;
      except
        ZagotoviTabeloOsebjeGesla;
      end;

      try
        Params[0] := novog;
        PomSql.ExecPrm('UPDATE OSEBJE SET GESLO=:Novog WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC', Params);
        PomSql.Exec('UPDATE OSEBJE SET DATUM_SPREMEMBE=' + FormatSqlDate(Now) + ' WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');
        PomSql.Exec('UPDATE OSEBJE SET VELJAVNOST=' + IntToStr(DefaultVeljavnostGesla) + ' WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');

        // Zapis v tabelo zgodovine gesel OSEBJE_GESLA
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
    else if dmSQL.SQL.FieldByName('GESLO').AsString <> '' then
    begin
      starog := KodiranoGeslo(staro);
      if dmSQL.SQL.FieldByName('GESLO').AsString <> starog then
      begin
        Result := -1;
        dmSQL.SQL.Close;
        Exit;
      end;
    end;
    dmSQL.SQL.Close;

    PomSql := TdmSQL.Create(nil);
    try
      // Preverba zgodovine gesel
      try
        ParamsHist[0] := Uporabnik;
        PomSql.QueryPrm('SELECT GESLO FROM OSEBJE_GESLA WHERE OSEBA_ID = :OsebaId', 'DBRECEPC', ParamsHist);
        while not PomSql.SQL.Eof do
        begin
          dbGesloHist := PomSql.SQL.FieldByName('GESLO').AsString;
          if dbGesloHist <> '' then
          begin
            if JeBcryptHash(dbGesloHist) then
            begin
              try
                if TBCrypt.CheckPassword(uime + '+' + novo, dbGesloHist, {out}passwordRehashNeeded) then
                begin
                  Result := -2; // Že uporabljeno geslo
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
                Result := -2; // Že uporabljeno geslo
                PomSql.SQL.Close;
                Exit;
              end;
            end;
          end;
          PomSql.SQL.Next;
        end;
        PomSql.SQL.Close;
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

function TFrmCitanjeOsebe.NazivOsebeIzSifre(Uporabnik: Integer): string;
begin
  dmSQL.Query('SELECT OSEBA_ID, GESLO, PRIORITETA, PRIVILEGIJI, NAZIV, UPORABNISKO_IME FROM OSEBJE WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');
  if not dmSQL.Prazno then
    Result := dmSQL.SQL.FieldByName('NAZIV').AsString
  else
    Result := '???';
  dmSQL.SQL.Close;
end;

procedure TFrmCitanjeOsebe.MEGesloKeyPress(Sender: TObject; var Key: Char);
var
  geslo1, geslo2: string;
  Uporabnik: Integer;
  NapakaVkronolog: Boolean;
  StevecPrijav: Integer;
begin
  NapakaVkronolog := False;
  if Key = #13 then
  begin
    try
      if not geslomix then
      begin
        pomuime := UpperCase(Trim(MEIme.Text));
        pomgeslo := UpperCase(Trim(MEGeslo.Text));
      end
      else
      begin
        pomuime := UpperCase(Trim(MEIme.Text));
        pomgeslo := Trim(MEGeslo.Text);
      end;
      global_upime := pomuime;
      global_upgeslo := pomgeslo;
      Params[0] := pomuime;
      dmSQL.QueryPrm('SELECT OSEBA_ID, GESLO, BGESLO, PRIORITETA, PRIVILEGIJI, NAZIV, UPORABNISKO_IME, (DATUM_SPREMEMBE+VELJAVNOST) VELJA_DO FROM OSEBJE WHERE UPORABNISKO_IME=:Uime AND V_UPORABI<>2', 'DBRECEPC', Params);
      if dmSQL.SQL.RecordCount = 0 then
      begin
//        dmKronologija.VpisiKronologijo(-1919, 0, Now, 'PRIJAVA NAPAKA USERIME ZA IME: ' + pomuime + ' GESLO: ' + pomgeslo + ' EXE: ' + Application.ExeName);
        dmKronologija.VpisiKronologijo(-1919, 0, Now, 'PRIJAVA NAPAKA USERIME ZA IME: ' + pomuime + ' EXE: ' + Application.ExeName);
        ShowMessage('Napaèno uporabniško ime ali geslo!');
        Exit;
      end;

      Uporabnik := dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger;
      VeljavnostDni := 0;
      if (dmSQL.SQL.FieldByName('VELJA_DO').AsDateTime <= Now) then
      begin
        VeljavnostDni := 9999;
      end
      else if Trunc(Abs(dmSQL.SQL.FieldByName('VELJA_DO').AsDateTime - Now)) <= 7 then
      begin
        VeljavnostDni := Trunc(Abs(Now - dmSQL.SQL.FieldByName('VELJA_DO').AsDateTime));
      end
      else
        VeljavnostDni := -1;

      if not geslomix then
      begin
        geslo1 := dmSQL.SQL.FieldByName('GESLO').AsString;
        geslo2 := pomgeslo;
      end
      else
      begin
        geslo1 := dmSQL.SQL.FieldByName('BGESLO').AsString;
        geslo2 := pomuime + '+' + pomgeslo;
        if (dmSQL.SQL.FieldByName('BGESLO').AsString = '') then
        begin
          Uporabnik := dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger;
          FrmCitanjeOsebe.SpremeniGesloUporabniku(Uporabnik);
          Rezultat := Uporabnik;
          if Rezultat > 0 then
          begin
            Params[0] := pomuime;
            dmSQL.QueryPrm('SELECT OSEBA_ID, GESLO, BGESLO, PRIORITETA, PRIVILEGIJI, NAZIV, UPORABNISKO_IME, (DATUM_SPREMEMBE+VELJAVNOST) VELJA_DO FROM OSEBJE WHERE UPORABNISKO_IME=:Uime AND V_UPORABI<>2', 'DBRECEPC', Params);
            lUporabniskoIme := dmSQL.SQL.FieldByName('UPORABNISKO_IME').AsString;
            lUporabnikovNaziv := dmSQL.SQL.FieldByName('NAZIV').AsString;
            lUporabnik := dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger;
            lPrioriteta := dmSQL.SQL.FieldByName('PRIORITETA').AsInteger;
            lPrivilegiji := dmSQL.SQL.FieldByName('PRIVILEGIJI').AsString;

            PosodobiDatumPrijave(Uporabnik);
            dmKronologija.VpisiKronologijo(-1919, Uporabnik, Now, 'PRIJAVA OK ZA IME: ' + pomuime + ' EXE: ' + Application.ExeName);
            IzjemaPraznoGeslo:=True;
            ModalResult := mrOK;
            Exit;
          end
          else
          begin
            dmKronologija.VpisiKronologijo(-1919, Uporabnik, Now, 'PRIJAVA NAPAKA GESLO ZA IME: ' + pomuime + '  EXE: ' + Application.ExeName);
//            dmKronologija.VpisiKronologijo(-1919, Uporabnik, Now, 'PRIJAVA NAPAKA GESLO ZA IME: ' + pomuime + ' GESLO: ' + pomgeslo + ' EXE: ' + Application.ExeName);
            NapakaVkronolog := True;
            if MessageDlg('Prijava ni uspela - ponovim ?', mtWarning, [mbYes, mbNo], 0) = mrYes then
            begin
              MEGeslo.SelectAll;
              MEGeslo.SetFocus;
              Exit;
            end
            else
            begin
              ModalResult := mrAbort;
              Exit;
            end;
          end;
        end;
      end;

      if not GesliEnaki(geslo1, geslo2, False, True) then
      begin
        try
          dmSQL.Exec('UPDATE OSEBJE SET STEVECPRIJAV = COALESCE(STEVECPRIJAV, 0) + 1 WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');
        except
          try
            if Oracle then
              dmSQL.Exec('ALTER TABLE OSEBJE ADD (STEVECPRIJAV NUMBER(5) DEFAULT 0)', 'DBRECEPC')
            else if MsSql then
              dmSQL.Exec('ALTER TABLE dbo.OSEBJE ADD STEVECPRIJAV FLOAT DEFAULT 0', 'DBRECEPC');
            dmSQL.Exec('UPDATE OSEBJE SET STEVECPRIJAV = COALESCE(STEVECPRIJAV, 0) + 1 WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');
          except
          end;
        end;

        StevecPrijav := 0;
        try
          dmSQL.Query('SELECT STEVECPRIJAV FROM OSEBJE WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');
          StevecPrijav := dmSQL.SQL.FieldByName('STEVECPRIJAV').AsInteger;
        except
        end;

        if StevecPrijav >= 10 then
        begin
          dmKronologija.VpisiKronologijo(-1919, Uporabnik, Now, 'PRIJAVA NAPAKA ZAKLENJENA PRIJAVA ZA IME: ' + pomuime + ' EXE: ' + Application.ExeName);
          try
            dmSQL.Exec('UPDATE OSEBJE SET V_UPORABI=2 WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');
          except
          end;
          ShowMessage('Zaklenjen uporabnik !');
          ModalResult := mrAbort;
          Exit;
        end;

        if not NapakaVkronolog then
          dmKronologija.VpisiKronologijo(-1919, Uporabnik, Now, 'PRIJAVA NAPAKA GESLO ZA IME: ' + pomuime + ' EXE: ' + Application.ExeName);
        ShowMessage('Napaèno uporabniško ime ali geslo !');
        MEGeslo.SelectAll;
        MEGeslo.SetFocus;
      end
      else
      begin
        Rezultat := dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger;
        if Rezultat > 0 then
        begin
          ModalResult := mrOK;
          lUporabniskoIme := dmSQL.SQL.FieldByName('UPORABNISKO_IME').AsString;
          lUporabnikovNaziv := dmSQL.SQL.FieldByName('NAZIV').AsString;
          lUporabnik := dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger;
          lPrioriteta := dmSQL.SQL.FieldByName('PRIORITETA').AsInteger;
          lPrivilegiji := dmSQL.SQL.FieldByName('PRIVILEGIJI').AsString;
          dmSQL.Exec('UPDATE OSEBJE SET STEVECPRIJAV=0 WHERE OSEBA_ID=' + IntToStr(Uporabnik), 'DBRECEPC');

          PosodobiDatumPrijave(Uporabnik);
          dmKronologija.VpisiKronologijo(-1919, Uporabnik, Now, 'PRIJAVA OK ZA IME: ' + pomuime + ' EXE: ' + Application.ExeName);
        end
        else
        begin
          if not NapakaVkronolog then
            dmKronologija.VpisiKronologijo(-1919, Uporabnik, Now, 'PRIJAVA NAPAKA GESLO ZA IME: ' + pomuime + '  EXE: ' + Application.ExeName);
          if MessageDlg('Prijava ni uspela - ponovim ?', mtWarning, [mbYes, mbNo], 0) = mrYes then
          begin
            MEGeslo.SelectAll;
            MEGeslo.SetFocus;
          end
          else
            ModalResult := mrAbort;
        end;
      end;
    finally
      dmSQL.SQL.Close;
    end;
  end;
end;

procedure TFrmCitanjeOsebe.SpremeniGesloUporabniku(var PomOseba: Integer);
var
  frm: TfrmSpremeniGeslo;
begin
  frm := TfrmSpremeniGeslo.Create(Self);
  try
    if not frm.SpremembaGesla(PomOseba, False, False) then
      PomOseba := 0;
  finally
    frm.Free;
  end;
end;

function TFrmCitanjeOsebe.PrecitajOsebo(var OSeba_Id: Integer; veljavnost: Boolean): Boolean;
var
  frm: TfrmSpremeniGeslo;
begin
  Rezultat := 0;
  IzjemaPraznoGeslo:=False;
  if geslomix then
    veljavnost := True;
  ShowModal;
  if ModalResult = mrOK then
  begin
    Result := True;
    if IzjemaPraznoGeslo then
       exit; // 03.09.2026 je to pravilno ? nikoli se NE izvede sprememba gesla. Pri praznem geslu pademo v zanko èe ni exit !
  end
  else
  begin
    Result := False;
    Exit;
  end;

  // CHECK VELJAVNOSTI GESLA NA DATUM
  if veljavnost then
  begin
    if VeljavnostDni <> -1 then
    begin
      if VeljavnostDni = 9999 then
      begin
        MessageDlg('Geslo je poteklo ! ' + #13#10 + 'Spremeni geslo!', mtWarning, [mbOK], 0);
        frm := TfrmSpremeniGeslo.Create(Self);
        try
          if not frm.SpremembaGesla(Rezultat, False, False) then
            Result := False;
        finally
          frm.Free;
        end;
      end
      else
      begin
        if MessageDlg('Geslo bo poteklo v ' + IntToStr(VeljavnostDni) + ' dneh. ' + #13#10 +
                      'Spremenim geslo sedaj ?', mtWarning, [mbYes, mbNo], 0) = mrYes then
        begin
          frm := TfrmSpremeniGeslo.Create(Self);
          try
            if not frm.SpremembaGesla(Rezultat, False, False) then
              Result := False;
          finally
            frm.Free;
          end;
        end;
      end;
    end;
  end;

  if Result then
  begin
    OSeba_Id := Rezultat;
    AppGlob.UporabniskoIme := lUporabniskoIme;
    AppGlob.UporabnikovNaziv := lUporabnikovNaziv;
    AppGlob.Uporabnik := lUporabnik;
    AppGlob.Prioriteta := lPrioriteta;
    AppGlob.Privilegiji := lPrivilegiji;
  end;
end;

end.