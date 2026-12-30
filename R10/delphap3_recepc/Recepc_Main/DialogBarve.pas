unit DialogBarve;
// Plahta .. skupina = 1 (ali 11)
// Hotel  .. skupina = 2

interface

uses
  Windows, Dialogs, ExtCtrls, Vcl.Graphics, Forms, Vcl.Menus, Vcl.StdCtrls,
  Vcl.Buttons, System.Classes, Vcl.Controls, Vcl.Grids, System.IniFiles,
  SysUtils;

const
  TableNastavitveName = 'RecepcijaNastavitve';
  database_ime = 'DBRECEPC';
  penwidth = 2; // ŠIRINA OBROBE

(*
  POLJA TABELE RECEPCIJANASTAVITVE
    SKUPINA
    ZAP_ST
    N15_1   FONT_SIZE
    N15_2   FONT_COLOR
    S255_1  FONT_STYLE
    S255_2  FONT_NAME
    N15_3   BARVA_FILL
    N15_4   BARVA_ROB
    KOMENTAR
    IZPIS
*)

type
  TLastnosti = record
    Opis: string[100];
    Komentar: string[100];
    Font: TFont;
    FillRectC: TColor;
    RectangleC: TColor;
  end;

const
  ZapisovBarv = 31;
  ZapisovBarvHotel = 12;

type
  TVseBarve = record
    Barve: array[0..ZapisovBarv + 1] of TLastnosti;
    BarveHotel: array[0..ZapisovBarvHotel + 1] of TLastnosti;
    Aktivno: TColor; // okvir
  end;

type
  TdlgBarveTabela = class(TForm)
    grdB: TDrawGrid;
    PopupMenu1: TPopupMenu;
    Obroba1: TMenuItem;
    FillRect1: TMenuItem;
    Font1: TMenuItem;
    Aktivno1: TMenuItem;
    pnlGumbi: TPanel;
    btnIzvozi: TBitBtn;
    dlgSaveFile: TSaveDialog;
    btnPotrdi: TButton;
    dlgOpen: TOpenDialog;
    btnUvozi: TBitBtn;
    btnPonastavi: TButton;
    btnBeriIzBaze: TButton;
    clr: TColorDialog;
    btnPreklici: TButton;
    procedure grdBDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure Obroba1Click(Sender: TObject);
    procedure FillRect1Click(Sender: TObject);
    procedure Font1Click(Sender: TObject);
    procedure grdBMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure grdBKeyPress(Sender: TObject; var Key: Char);
    procedure btnIzvoziClick(Sender: TObject);
    procedure btnUvoziClick(Sender: TObject);
    procedure Aktivno1Click(Sender: TObject);
    procedure grdBClick(Sender: TObject);
    procedure btnPotrdiClick(Sender: TObject);
    procedure btnPrekliciClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnPonastaviClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure btnBeriIzBazeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    ti_Skupina: Integer;
    ti_Barv: Integer;
    fDelovneBarve: array of TLastnosti;
    fPrivzeteBarve: array of TLastnosti;
    fDelovnoAktivno: TColor;
    fPrivzetoAktivno: TColor;
    fPonastaviBazo: Boolean;
    fSpremenjenoPoPonastavitvi: Boolean;
    fSamoOgled: Boolean;

    procedure SprostitDelovneBarve;
    procedure SprostitPrivzeteBarve;
    procedure NaloziDelovnoKopijo;
    procedure ShraniDelovnoKopijoVGlobal;
    procedure NastaviStolpceGledeNaNacin;
    function JePrivzetaVrstica(ARow: Integer): Boolean;

    procedure UrediOzadje(ARow: Integer);
    procedure UrediObrobo(ARow: Integer);
    procedure UrediPisavo(ARow: Integer);
    procedure PonastaviVrstico(ARow: Integer);

    function Beri_TabelaNastavitve(var pBarve: array of TLastnosti): Boolean;
    procedure ZbrisiIzTabeleNastavitve(piSkupina: Integer);
    procedure ZapisiVTabeloNastavitve(const pBarve: array of TLastnosti;
      pAktivno: TColor; piSkupina: Integer);

    procedure NaloziPrivzetePlahta(var pBarve: array of TLastnosti;
      var pAktivno: TColor);
    procedure NaloziPrivzeteHotel(var pBarve: array of TLastnosti;
      var pAktivno: TColor);
    function NaloziPrivzete(var pBarve: array of TLastnosti;
      piSkupina: Integer; var pAktivno: TColor): Integer;
  protected
    procedure Inicializiraj;
  public
    property SkupinaTabela: Integer read ti_Skupina write ti_Skupina;
    property VrsticTabela: Integer read ti_Barv;
    procedure RefreshBarve;
  end;

var
  DlgBarveTabela: TdlgBarveTabela;
  VseBarve: TVseBarve;

implementation

uses
  APPGlob, DataSQL, UnitPrevod, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, FormStylesRcp;

{$R *.dfm}

procedure SprostitPoljeBarv(var pBarve: array of TLastnosti);
var
  j: Integer;
begin
  for j := Low(pBarve) to High(pBarve) do
    FreeAndNil(pBarve[j].Font);
end;

procedure KopirajPoljeBarv(const pIzvor: array of TLastnosti;
  var pCilj: array of TLastnosti; pStevilo: Integer);
var
  i: Integer;
begin
  for i := 0 to pStevilo - 1 do
  begin
    pCilj[i].Opis := pIzvor[i].Opis;
    pCilj[i].Komentar := pIzvor[i].Komentar;
    pCilj[i].FillRectC := pIzvor[i].FillRectC;
    pCilj[i].RectangleC := pIzvor[i].RectangleC;
    if pCilj[i].Font = nil then
      pCilj[i].Font := TFont.Create;
    if pIzvor[i].Font <> nil then
      pCilj[i].Font.Assign(pIzvor[i].Font);
  end;
end;

function FontStyleToStr(AStyle: TFontStyles): string;
begin
  Result := '';
  if fsBold in AStyle then Result := Result + 'fsBold,';
  if fsItalic in AStyle then Result := Result + 'fsItalic,';
  if fsUnderline in AStyle then Result := Result + 'fsUnderline,';
  if fsStrikeOut in AStyle then Result := Result + 'fsStrikeOut,';
  if Result = '' then
    Result := ' ';
end;

function StrToFontStyle(const AValue: string): TFontStyles;
begin
  Result := [];
  if Pos('fsBold', AValue) > 0 then Include(Result, fsBold);
  if Pos('fsItalic', AValue) > 0 then Include(Result, fsItalic);
  if Pos('fsUnderline', AValue) > 0 then Include(Result, fsUnderline);
  if Pos('fsStrikeOut', AValue) > 0 then Include(Result, fsStrikeOut);
end;

procedure TdlgBarveTabela.NaloziPrivzetePlahta(var pBarve: array of TLastnosti;
  var pAktivno: TColor);
var
  i: Integer;

  procedure Dodaj(const AOpis: ShortString; AFill, ARect: TColor;
    AFontColor: TColor = clBlack; AStyle: TFontStyles = []);
  begin
    Inc(i);
    if i > High(pBarve) then Exit;
    pBarve[i].Font := TFont.Create;
    pBarve[i].Opis := AOpis;
    pBarve[i].Komentar := 'BARVE';
    pBarve[i].Font.Color := AFontColor;
    pBarve[i].Font.Style := AStyle;
    pBarve[i].FillRectC := AFill;
    pBarve[i].RectangleC := ARect;
  end;

begin
  SprostitPoljeBarv(pBarve);
  i := -1;
  pAktivno := clBlack;

  Dodaj('Aktivna celica', clNone, clBlack);                                // 0
  Dodaj('1  - prijavljena soba', $006868F0, $006868F0);                   // 1
  Dodaj('2  - nepotrjena rezervacija - fizièna', $006CD66C, $006CD66C);    // 2
  Dodaj('16 - pogodbena rezervacija - fizièna - A', $0054D2F2, $0054D2F2); // 3
  Dodaj('18 - opcija - rezervacija - fizièna - O', $00A664DE, $00A664DE);  // 4
  Dodaj('3  - potrjena rezervacija - fizièna', clWhite, clWhite);       // 5
  Dodaj('12 - ponudbena rezervacija - fizièna - U', $00CCC2BC, $00CCC2BC); // 6
  Dodaj('13 - informativna rezervacija - fizièna - I', $004699F0, $004699F0); // 7
  Dodaj('4  - nepotrjena rezervacija', $0060B34F, $0060B34F);               // 8
  Dodaj('17 - pogodbena rezervacija - A', $00F08A82, $00F08A82);          // 9
  Dodaj('19 - opcija rezervacija - O', $00A664DE, $00A664DE);             // 10
  Dodaj('5  - potrjena rezervacija', $0054D2F2, $0054D2F2);             // 11
  Dodaj('14 - ponudbena rezervacija - U', $00CCC2BC, $00CCC2BC);          // 12
  Dodaj('15 - informativna rezervacija - I', $004699F0, $004699F0);       // 13
  Dodaj('6  - blokirana soba', $004BABA6, $004BABA6);                     // 14
  Dodaj('7  - zakup sobe', $00F09F5C, $00F09F5C);                         // 15
  Dodaj('8  - zakup', $00F09F5C, $00F09F5C);                              // 16
  Dodaj('20  - fiksirana', $00F09F5C, $00F09F5C);                         // 17
  Dodaj('99 - neuporabna', $00CCC2BC, $00CCC2BC);                         // 18
  Dodaj('21 - S - ponudba - V', $00CCC2BC, $00CCC2BC);                    // 19
  Dodaj('22 - S - ponudba - fizièna - V', $00CCC2BC, $00CCC2BC);          // 20
  Dodaj('23 - V teku  - T', $00CCC2BC, $00CCC2BC);                        // 21
  Dodaj('24 - V teku - fizièna - T', $00CCC2BC, $00CCC2BC);              // 22
  Dodaj('25 - Napotnica - Z', $00CCC2BC, $00CCC2BC);                      // 23
  Dodaj('26 - Napotnica - fizièna - Z', $00CCC2BC, $00CCC2BC);            // 24
  Dodaj('Rezerva 25', $00CCC2BC, $00CCC2BC);                              // 25
  Dodaj('Rezerva 26', $00CCC2BC, $00CCC2BC);                              // 26
  Dodaj('28 - status 28', $00CCC2BC, $00CCC2BC);                          // 27
  Dodaj('29 - avans rezervacija - R', $00CCC2BC, $00CCC2BC);              // 28
  Dodaj('30 - status 30', $00CCC2BC, $00CCC2BC);                          // 29
  Dodaj('31 - status 31', $00CCC2BC, $00CCC2BC);                          // 30
  Dodaj('32 - status 32', $00CCC2BC, $00CCC2BC);                          // 31
  Dodaj('33 - status 33', $00CCC2BC, $00CCC2BC);                          // 32
end;

procedure TdlgBarveTabela.NaloziPrivzeteHotel(var pBarve: array of TLastnosti;
  var pAktivno: TColor);
var
  i: Integer;

  procedure Dodaj(const AOpis: ShortString; AFill, ARect: TColor;
    AStyle: TFontStyles = [fsBold]);
  begin
    Inc(i);
    if i > High(pBarve) then Exit;
    pBarve[i].Font := TFont.Create;
    pBarve[i].Opis := AOpis;
    pBarve[i].Komentar := 'BARVE';
    pBarve[i].Font.Color := clBlack;
    pBarve[i].Font.Style := AStyle;
    pBarve[i].FillRectC := AFill;
    pBarve[i].RectangleC := ARect;
  end;

begin
  SprostitPoljeBarv(pBarve);
  i := -1;
  pAktivno := clBlack;

  Dodaj('Aktivna celica', clNone, clBlack);                                // 0
  Dodaj('0  - Prostor', $00CCC2BC, $00CCC2BC);                            // 1
  Dodaj('0  - Prosta soba', $0060B34F, $0060B34F);                        // 2
  Dodaj('1  - Zasedena soba', $006868F0, $006868F0);                      // 3
  Dodaj('2  - Neoèišèena soba', $0054D2F2, $0054D2F2);                   // 4
  Dodaj('5 - Rezervirana soba', $00A3A84D, $00A3A84D);                    // 5
  Dodaj('6 - Blokirana soba', $004BABA6, $004BABA6);                      // 6
  Dodaj('Neuporabna', $009E928A, $009E928A);                              // 7
  Dodaj('V Odhodu', $006868F0, $006868F0, [fsBold, fsUnderline, fsItalic]); // 8
  Dodaj('V Odhodu + rezervacija', $00D46CD4, $00D46CD4);                  // 9
  Dodaj('konflikt - zasedena in rezervacija', clWhite, clWhite, [fsBold, fsStrikeOut]); // 10
  Dodaj('9 - Zakupljena soba', $00F0A24B, $00F0A24B);                     // 11
end;

function TdlgBarveTabela.NaloziPrivzete(var pBarve: array of TLastnosti;
  piSkupina: Integer; var pAktivno: TColor): Integer;
begin
  case piSkupina of
    2:
      begin
        NaloziPrivzeteHotel(pBarve, pAktivno);
        Result := ZapisovBarvHotel; // 12 vrstic (indeksi 0..11)
      end;
  else
    begin
      NaloziPrivzetePlahta(pBarve, pAktivno);
      Result := ZapisovBarv + 2; // 33 vrstic (indeksi 0..32)
    end;
  end;
end;

procedure TdlgBarveTabela.Inicializiraj;
begin
  case SkupinaTabela of
    1, 11:
      ti_Barv := NaloziPrivzete(VseBarve.Barve, SkupinaTabela, VseBarve.Aktivno);
    2:
      ti_Barv := NaloziPrivzete(VseBarve.BarveHotel, SkupinaTabela, VseBarve.Aktivno);
  end;
end;

procedure TdlgBarveTabela.SprostitDelovneBarve;
var
  i: Integer;
begin
  for i := 0 to High(fDelovneBarve) do
    FreeAndNil(fDelovneBarve[i].Font);
  SetLength(fDelovneBarve, 0);
end;

procedure TdlgBarveTabela.SprostitPrivzeteBarve;
var
  i: Integer;
begin
  for i := 0 to High(fPrivzeteBarve) do
    FreeAndNil(fPrivzeteBarve[i].Font);
  SetLength(fPrivzeteBarve, 0);
end;

function TdlgBarveTabela.JePrivzetaVrstica(ARow: Integer): Boolean;
var
  lDelovnaFont, lPrivzetaFont: TFont;
begin
  Result := False;
  if (ARow < 0) or (ARow > High(fDelovneBarve)) or (ARow > High(fPrivzeteBarve)) then
    Exit;

  if fDelovneBarve[ARow].FillRectC <> fPrivzeteBarve[ARow].FillRectC then
    Exit;
  if (ARow = 0) and (fDelovneBarve[ARow].RectangleC <> fPrivzeteBarve[ARow].RectangleC) then
    Exit;

  lDelovnaFont := fDelovneBarve[ARow].Font;
  lPrivzetaFont := fPrivzeteBarve[ARow].Font;
  if (lDelovnaFont = nil) or (lPrivzetaFont = nil) then
  begin
    Result := (lDelovnaFont = lPrivzetaFont);
    Exit;
  end;

  Result :=
    SameText(lDelovnaFont.Name, lPrivzetaFont.Name) and
    (lDelovnaFont.Size = lPrivzetaFont.Size) and
    (lDelovnaFont.Color = lPrivzetaFont.Color) and
    (lDelovnaFont.Style = lPrivzetaFont.Style);
end;

procedure TdlgBarveTabela.NaloziDelovnoKopijo;
var
  lStevilo: Integer;
begin
  SprostitDelovneBarve;
  SprostitPrivzeteBarve;
  case SkupinaTabela of
    2:
      begin
        lStevilo := ZapisovBarvHotel;
        SetLength(fDelovneBarve, lStevilo);
        KopirajPoljeBarv(VseBarve.BarveHotel, fDelovneBarve, lStevilo);
      end;
  else
    begin
      lStevilo := ZapisovBarv + 2;
      SetLength(fDelovneBarve, lStevilo);
      KopirajPoljeBarv(VseBarve.Barve, fDelovneBarve, lStevilo);
    end;
  end;
  SetLength(fPrivzeteBarve, lStevilo);
  NaloziPrivzete(fPrivzeteBarve, SkupinaTabela, fPrivzetoAktivno);

  ti_Barv := lStevilo;
  fDelovnoAktivno := VseBarve.Aktivno;
  fPonastaviBazo := False;
  fSpremenjenoPoPonastavitvi := False;
end;

procedure TdlgBarveTabela.ShraniDelovnoKopijoVGlobal;
var
  lStevilo: Integer;
begin
  lStevilo := Length(fDelovneBarve);
  if lStevilo = 0 then Exit;

  case SkupinaTabela of
    2:
      KopirajPoljeBarv(fDelovneBarve, VseBarve.BarveHotel, lStevilo);
  else
    KopirajPoljeBarv(fDelovneBarve, VseBarve.Barve, lStevilo);
  end;
  VseBarve.Aktivno := fDelovnoAktivno;
end;

procedure TdlgBarveTabela.NastaviStolpceGledeNaNacin;
begin
  if fSamoOgled then
  begin
    grdB.ColCount := 1;
    grdB.ColWidths[0] := grdB.ClientWidth - 4;
    PopupMenu1.Items[0].Enabled := False;
    PopupMenu1.Items[1].Enabled := False;
    PopupMenu1.Items[2].Enabled := False;
    PopupMenu1.Items[3].Enabled := False;
  end
  else
  begin
    grdB.ColCount := 5;
    grdB.ColWidths[1] := 66;
    grdB.ColWidths[2] := 66;
    grdB.ColWidths[3] := 66;
    grdB.ColWidths[4] := 66;
    grdB.ColWidths[0] := grdB.ClientWidth - (4 * 66) - 10;
    PopupMenu1.Items[0].Enabled := True;
    PopupMenu1.Items[1].Enabled := True;
    PopupMenu1.Items[2].Enabled := True;
    PopupMenu1.Items[3].Enabled := True;
  end;
end;

procedure TdlgBarveTabela.grdBDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var
  lBtnRect: TRect;
  lTekst: string;
  lOnemogocen: Boolean;
  lFlags: UINT;
begin
  if (ARow < 0) or (ARow >= Length(fDelovneBarve)) then Exit;

  if ACol = 0 then
  begin
    with grdB.Canvas do
    begin
      Pen.Width := penwidth;
      if fDelovneBarve[ARow].Font <> nil then
      begin
        Font.Name := fDelovneBarve[ARow].Font.Name;
        Font.Style := fDelovneBarve[ARow].Font.Style;
        Font.Color := fDelovneBarve[ARow].Font.Color;
        Font.Size := fDelovneBarve[ARow].Font.Size;
      end;

      if (ARow = grdB.Row) or (ARow = 0) then
        Pen.Color := fDelovneBarve[0].RectangleC
      else
        Pen.Color := fDelovneBarve[ARow].FillRectC;

      if fDelovneBarve[ARow].FillRectC = clNone then
      begin
        Brush.Style := bsSolid;
        Brush.Color := clWindow;
        FillRect(Rect);
        Brush.Style := bsClear;
      end
      else
      begin
        Brush.Style := bsSolid;
        Brush.Color := fDelovneBarve[ARow].FillRectC;
        FillRect(Rect);
      end;
      Rectangle(Rect.Left, Rect.Top, Rect.Right, Rect.Bottom);
      Brush.Style := bsSolid;
      TextOut(Rect.Left + 4, Rect.Top + 4, string(fDelovneBarve[ARow].Opis));
    end;
  end
  else if not fSamoOgled then
  begin
    with grdB.Canvas do
    begin
      Brush.Color := clBtnFace;
      FillRect(Rect);

      lBtnRect := Rect;
      InflateRect(lBtnRect, -2, -2);
      lOnemogocen := ((ACol = 2) and (ARow <> 0)) or ((ACol = 4) and JePrivzetaVrstica(ARow));

      if lOnemogocen then
      begin
        Brush.Color := clBtnFace;
        Pen.Width := 1;
        Pen.Color := clSilver;
        Rectangle(lBtnRect.Left, lBtnRect.Top, lBtnRect.Right, lBtnRect.Bottom);
      end
      else
      begin
        lFlags := DFCS_BUTTONPUSH;
        DrawFrameControl(Handle, lBtnRect, DFC_BUTTON, lFlags);
      end;

      case ACol of
        1: lTekst := 'Ozadje';
        2: lTekst := 'Okvir';
        3: lTekst := 'Pisava';
        4: lTekst := 'Privzeto';
      else
        lTekst := '';
      end;

      Font.Assign(Self.Font);
      if lOnemogocen then
        Font.Color := clGrayText;
      Brush.Style := bsClear;
      DrawText(Handle, PChar(lTekst), Length(lTekst), lBtnRect,
        DT_CENTER or DT_VCENTER or DT_SINGLELINE);
      Brush.Style := bsSolid;
    end;
  end;
end;

procedure TdlgBarveTabela.UrediOzadje(ARow: Integer);
begin
  if fSamoOgled or (ARow < 0) or (ARow >= Length(fDelovneBarve)) then Exit;
  if fDelovneBarve[ARow].FillRectC = clNone then
    clr.Color := clWhite
  else
    clr.Color := fDelovneBarve[ARow].FillRectC;
  if clr.Execute then
  begin
    fDelovneBarve[ARow].FillRectC := clr.Color;
    if ARow <> 0 then
      fDelovneBarve[ARow].RectangleC := clr.Color;
    fSpremenjenoPoPonastavitvi := True;
    grdB.Invalidate;
  end;
end;

procedure TdlgBarveTabela.UrediObrobo(ARow: Integer);
begin
  if fSamoOgled or (ARow <> 0) or (ARow >= Length(fDelovneBarve)) then Exit;
  clr.Color := fDelovneBarve[ARow].RectangleC;
  if clr.Execute then
  begin
    fDelovneBarve[ARow].RectangleC := clr.Color;
    if ARow = 0 then
      fDelovnoAktivno := clr.Color;
    fSpremenjenoPoPonastavitvi := True;
    grdB.Invalidate;
  end;
end;

procedure TdlgBarveTabela.UrediPisavo(ARow: Integer);
var
  fontDlg: TFontDialog;
begin
  if fSamoOgled or (ARow < 0) or (ARow >= Length(fDelovneBarve)) then Exit;
  fontDlg := TFontDialog.Create(nil);
  try
    if fDelovneBarve[ARow].Font <> nil then
      fontDlg.Font.Assign(fDelovneBarve[ARow].Font);
    if fontDlg.Execute then
    begin
      if fDelovneBarve[ARow].Font = nil then
        fDelovneBarve[ARow].Font := TFont.Create;
      fDelovneBarve[ARow].Font.Assign(fontDlg.Font);
      fSpremenjenoPoPonastavitvi := True;
      grdB.Invalidate;
    end;
  finally
    fontDlg.Free;
  end;
end;

procedure TdlgBarveTabela.PonastaviVrstico(ARow: Integer);
begin
  if fSamoOgled or (ARow < 0) or (ARow >= Length(fDelovneBarve)) or
     (ARow >= Length(fPrivzeteBarve)) or JePrivzetaVrstica(ARow) then
    Exit;

  fDelovneBarve[ARow].Opis := fPrivzeteBarve[ARow].Opis;
  fDelovneBarve[ARow].Komentar := fPrivzeteBarve[ARow].Komentar;
  fDelovneBarve[ARow].FillRectC := fPrivzeteBarve[ARow].FillRectC;
  fDelovneBarve[ARow].RectangleC := fPrivzeteBarve[ARow].RectangleC;
  if fDelovneBarve[ARow].Font = nil then
    fDelovneBarve[ARow].Font := TFont.Create;
  if fPrivzeteBarve[ARow].Font <> nil then
    fDelovneBarve[ARow].Font.Assign(fPrivzeteBarve[ARow].Font);
  if ARow = 0 then
    fDelovnoAktivno := fPrivzetoAktivno;
  fSpremenjenoPoPonastavitvi := True;
  grdB.Invalidate;
end;

procedure TdlgBarveTabela.Obroba1Click(Sender: TObject);
begin
  UrediObrobo(grdB.Row);
end;

procedure TdlgBarveTabela.FillRect1Click(Sender: TObject);
begin
  UrediOzadje(grdB.Row);
end;

procedure TdlgBarveTabela.Font1Click(Sender: TObject);
begin
  UrediPisavo(grdB.Row);
end;

procedure TdlgBarveTabela.grdBMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  c, r: Integer;
begin
  grdB.MouseToCell(X, Y, c, r);
  if (r < 0) or (r >= Length(fDelovneBarve)) then Exit;

  grdB.Row := r;
  if (Button = mbLeft) and (not fSamoOgled) then
  begin
    case c of
      1: UrediOzadje(r);
      2: if r = 0 then UrediObrobo(r);
      3: UrediPisavo(r);
      4: if not JePrivzetaVrstica(r) then
           PonastaviVrstico(r);
    end;
  end;
end;

procedure TdlgBarveTabela.grdBKeyPress(Sender: TObject; var Key: Char);
begin
  if Ord(Key) = 27 then
    btnPrekliciClick(Sender);
end;

procedure TdlgBarveTabela.btnIzvoziClick(Sender: TObject);
var
  lIni: TMemIniFile;
  i: Integer;
  lSekcija, lDatoteka: string;
begin
  try
    dlgSaveFile.Filter := 'Datoteke z barvami (*.dat)|*.dat|Vse datoteke (*.*)|*.*';
    dlgSaveFile.DefaultExt := 'dat';
    if not dlgSaveFile.Execute then Exit;

    lDatoteka := dlgSaveFile.FileName;
    if ExtractFileExt(lDatoteka) = '' then
      lDatoteka := lDatoteka + '.dat';

    lIni := TMemIniFile.Create(lDatoteka, TEncoding.GetEncoding(1250));
    try
      lIni.Clear;
      lIni.WriteInteger('Splosno', 'Skupina', SkupinaTabela);
      lIni.WriteInteger('Splosno', 'Aktivno', Integer(fDelovnoAktivno));
      lIni.WriteInteger('Splosno', 'Stevilo', Length(fDelovneBarve));

      for i := 0 to High(fDelovneBarve) do
      begin
        lSekcija := 'Vrstica_' + IntToStr(i);
        lIni.WriteString(lSekcija, 'Opis', string(fDelovneBarve[i].Opis));
        lIni.WriteString(lSekcija, 'Komentar', string(fDelovneBarve[i].Komentar));
        lIni.WriteInteger(lSekcija, 'FillRectC', Integer(fDelovneBarve[i].FillRectC));
        lIni.WriteInteger(lSekcija, 'RectangleC', Integer(fDelovneBarve[i].RectangleC));
        if fDelovneBarve[i].Font <> nil then
        begin
          lIni.WriteString(lSekcija, 'FontName', fDelovneBarve[i].Font.Name);
          lIni.WriteInteger(lSekcija, 'FontSize', fDelovneBarve[i].Font.Size);
          lIni.WriteInteger(lSekcija, 'FontColor', Integer(fDelovneBarve[i].Font.Color));
          lIni.WriteString(lSekcija, 'FontStyle', FontStyleToStr(fDelovneBarve[i].Font.Style));
        end;
      end;
      lIni.UpdateFile;
    finally
      lIni.Free;
    end;
  finally
    if grdB.CanFocus then
      grdB.SetFocus;
  end;
end;

procedure TdlgBarveTabela.btnUvoziClick(Sender: TObject);
var
  lIni: TMemIniFile;
  i, lStevilo, lMax: Integer;
  lSekcija, lFontName: string;
begin
  try
    dlgOpen.Filter := 'Datoteke z barvami (*.dat)|*.dat|Vse datoteke (*.*)|*.*';
    dlgOpen.DefaultExt := 'dat';
    if not dlgOpen.Execute then Exit;

    lIni := TMemIniFile.Create(dlgOpen.FileName, TEncoding.GetEncoding(1250));
    try
      lStevilo := lIni.ReadInteger('Splosno', 'Stevilo', 0);
      if lStevilo <= 0 then
      begin
        MessageDlg(PrevedenTekst('Neveljavna ali pokodovana datoteka z nastavitvami barv!'),
          mtError, [mbOK], 0);
        Exit;
      end;

      fDelovnoAktivno := TColor(lIni.ReadInteger('Splosno', 'Aktivno', Integer(fDelovnoAktivno)));
      lMax := Length(fDelovneBarve);
      if lStevilo < lMax then
        lMax := lStevilo;

      for i := 0 to lMax - 1 do
      begin
        lSekcija := 'Vrstica_' + IntToStr(i);
        if not lIni.SectionExists(lSekcija) then Continue;

        fDelovneBarve[i].Opis := ShortString(lIni.ReadString(lSekcija, 'Opis', string(fDelovneBarve[i].Opis)));
        fDelovneBarve[i].Komentar := ShortString(lIni.ReadString(lSekcija, 'Komentar', string(fDelovneBarve[i].Komentar)));
        fDelovneBarve[i].FillRectC := TColor(lIni.ReadInteger(lSekcija, 'FillRectC', Integer(fDelovneBarve[i].FillRectC)));
        fDelovneBarve[i].RectangleC := TColor(lIni.ReadInteger(lSekcija, 'RectangleC', Integer(fDelovneBarve[i].RectangleC)));

        if fDelovneBarve[i].Font = nil then
          fDelovneBarve[i].Font := TFont.Create;
        lFontName := Trim(lIni.ReadString(lSekcija, 'FontName', ''));
        if lFontName <> '' then
          fDelovneBarve[i].Font.Name := lFontName;
        if lIni.ReadInteger(lSekcija, 'FontSize', 0) > 0 then
          fDelovneBarve[i].Font.Size := lIni.ReadInteger(lSekcija, 'FontSize', 8);
        fDelovneBarve[i].Font.Color := TColor(lIni.ReadInteger(lSekcija, 'FontColor', Integer(clBlack)));
        fDelovneBarve[i].Font.Style := StrToFontStyle(lIni.ReadString(lSekcija, 'FontStyle', ''));
      end;

      fSpremenjenoPoPonastavitvi := True;
    finally
      lIni.Free;
    end;
  finally
    if grdB.CanFocus then
      grdB.SetFocus;
    grdB.Repaint;
  end;
end;

procedure TdlgBarveTabela.Aktivno1Click(Sender: TObject);
begin
  if fSamoOgled then Exit;
  clr.Color := fDelovnoAktivno;
  if clr.Execute then
  begin
    fDelovnoAktivno := clr.Color;
    fSpremenjenoPoPonastavitvi := True;
  end;
end;

procedure TdlgBarveTabela.grdBClick(Sender: TObject);
begin
  grdB.Repaint;
end;

procedure TdlgBarveTabela.btnPotrdiClick(Sender: TObject);
begin
  if fPonastaviBazo then
  begin
    ZbrisiIzTabeleNastavitve(SkupinaTabela);
    if fSpremenjenoPoPonastavitvi then
      ZapisiVTabeloNastavitve(fDelovneBarve, fDelovnoAktivno, SkupinaTabela);
  end
  else
    ZapisiVTabeloNastavitve(fDelovneBarve, fDelovnoAktivno, SkupinaTabela);

  ShraniDelovnoKopijoVGlobal;
  btnPotrdi.Tag := 1;
  ModalResult := mrOk;
end;

procedure TdlgBarveTabela.btnPrekliciClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TdlgBarveTabela.FormCreate(Sender: TObject);
begin
  ti_Skupina := 1;
  Inicializiraj;
  if not Beri_TabelaNastavitve(VseBarve.Barve) then
    Inicializiraj;

  ti_Skupina := 2;
  if not Beri_TabelaNastavitve(VseBarve.BarveHotel) then
    Inicializiraj;

  ti_Skupina := 1;
  NaloziDelovnoKopijo;
  grdB.RowCount := VrsticTabela;
end;

procedure TdlgBarveTabela.FormDestroy(Sender: TObject);
begin
  SprostitDelovneBarve;
  SprostitPrivzeteBarve;
end;

procedure TdlgBarveTabela.btnPonastaviClick(Sender: TObject);
var
  lAktivno: TColor;
begin
  ti_Barv := NaloziPrivzete(fDelovneBarve, SkupinaTabela, lAktivno);
  fDelovnoAktivno := lAktivno;
  fPonastaviBazo := True;
  fSpremenjenoPoPonastavitvi := False;
  grdB.RowCount := Length(fDelovneBarve);
  grdB.Repaint;
end;

procedure TdlgBarveTabela.PopupMenu1Popup(Sender: TObject);
begin
  Obroba1.Enabled := (not fSamoOgled) and (grdB.Row = 0);
end;

procedure TdlgBarveTabela.btnBeriIzBazeClick(Sender: TObject);
var
  LOK: Boolean;
begin
  case SkupinaTabela of
    1, 11: LOK := Beri_TabelaNastavitve(VseBarve.Barve);
    2:     LOK := Beri_TabelaNastavitve(VseBarve.BarveHotel);
  else
    LOK := False;
  end;

  if not LOK then
    MessageDlg(PrevedenTekst('Napaka pri branju podatkov iz baze! Uporabite ponastavitev!'),
      mtConfirmation, [mbOK], 0)
  else
  begin
    NaloziDelovnoKopijo;
    grdB.Repaint;
  end;
end;

function JeStaraPrivzetaBarva(piSkupina, pIdx: Integer;
  pFill, pRect: TColor): Boolean;
begin
  Result := False;
  if piSkupina = 2 then
  begin
    case pIdx of
      0:  Result := ((pFill = clAqua) or (pFill = $00FAF5B2) or (pFill = $00F5EB6B)) and (pRect = clBlue);
      1:  Result := (pFill = clSilver) and (pRect = clSilver);
      2:  Result := (pFill = clGreen) and (pRect = clSilver);
      3:  Result := (pFill = clRed) and (pRect = clSilver);
      4:  Result := (pFill = clYellow) and (pRect = clSilver);
      5:  Result := (pFill = clTeal) and (pRect = clSilver);
      6:  Result := (pFill = clOlive) and (pRect = clSilver);
      7:  Result := (pFill = clGray) and (pRect = clSilver);
      8:  Result := (pFill = clRed) and (pRect = clSilver);
      9:  Result := (pFill = clFuchsia) and (pRect = clSilver);
      10: Result := (pFill = clWhite) and (pRect = clSilver);
      11: Result := (pFill = $00FF8000) and (pRect = clSilver);
    end;
  end
  else
  begin
    case pIdx of
      0:      Result := ((pFill = clAqua) or (pFill = $00FAF5B2) or (pFill = $00F5EB6B)) and (pRect = clBlue);
      1:      Result := (pFill = clRed) and (pRect = clGreen);
      2:      Result := (pFill = clLime) and (pRect = clGreen);
      3, 11:  Result := (pFill = clYellow) and (pRect = clGreen);
      4, 10:  Result := (pFill = $008000FF) and (pRect = clGreen);
      5:      Result := (pFill = clWhite) and (pRect = clGreen);
      6, 12,
      18..32: Result := (pFill = clSilver) and (pRect = clGreen);
      7, 13:  Result := (pFill = $000080FF) and (pRect = clGreen);
      8:      Result := (pFill = clGreen) and (pRect = clGreen);
      9:      Result := (pFill = $00FF8080) and (pRect = clGreen);
      14:     Result := (pFill = clOlive) and (pRect = clGreen);
      15..17: Result := (pFill = clBlue) and (pRect = clGreen);
    end;
  end;
end;

function TdlgBarveTabela.Beri_TabelaNastavitve(var pBarve: array of TLastnosti): Boolean;
var
  lSQL: TFDQuery;
  zapSt, idx: Integer;
  ls: string;
  liZapisovBarv: Integer;
  imaAktivno: Boolean;
begin
  lSQL := TFDQuery.Create(nil);
  Result := False;
  imaAktivno := False;

  case SkupinaTabela of
    2: liZapisovBarv := ZapisovBarvHotel;
  else
    liZapisovBarv := ZapisovBarv + 2;
  end;

  // Najprej naložimo privzete barve za vse indekse, nato èez njih prepišemo zapise iz baze
  Inicializiraj;

  try
    try
      lSQL.ConnectionName := database_ime;
      lSQL.SQL.Text :=
        'SELECT ZAP_ST, IZPIS, N15_1 FONT_SIZE, N15_2 FONT_COLOR, ' +
        '       S255_1 FONT_STYLE, S255_2 FONT_NAME, N15_3 BARVA_FILL, N15_4 BARVA_ROB, KOMENTAR ' +
        'FROM ' + TableNastavitveName + ' ' +
        'WHERE SKUPINA = :SKUPINA ' +
        'ORDER BY ZAP_ST ASC';
      lSQL.ParamByName('SKUPINA').AsInteger := SkupinaTabela;
      lSQL.Open;

      while not lSQL.Eof do
      begin
        zapSt := lSQL.FieldByName('ZAP_ST').AsInteger;
        idx := zapSt - 1;

        if (idx >= 0) and (idx < liZapisovBarv) then
        begin
          if pBarve[idx].Opis = '' then
            pBarve[idx].Opis := ShortString(lSQL.FieldByName('IZPIS').AsString);
          if pBarve[idx].Font = nil then
            pBarve[idx].Font := TFont.Create;
          pBarve[idx].Font.Color := TColor(lSQL.FieldByName('FONT_COLOR').AsInteger);
          if lSQL.FieldByName('FONT_SIZE').AsInteger > 0 then
            pBarve[idx].Font.Size := lSQL.FieldByName('FONT_SIZE').AsInteger;
          if Trim(lSQL.FieldByName('FONT_NAME').AsString) <> '' then
            pBarve[idx].Font.Name := Trim(lSQL.FieldByName('FONT_NAME').AsString);

          ls := lSQL.FieldByName('FONT_STYLE').AsString;
          pBarve[idx].Font.Style := StrToFontStyle(ls);

          if not JeStaraPrivzetaBarva(SkupinaTabela, idx,
               TColor(lSQL.FieldByName('BARVA_FILL').AsInteger),
               TColor(lSQL.FieldByName('BARVA_ROB').AsInteger)) then
          begin
            pBarve[idx].FillRectC := TColor(lSQL.FieldByName('BARVA_FILL').AsInteger);
            pBarve[idx].RectangleC := TColor(lSQL.FieldByName('BARVA_ROB').AsInteger);
          end;
        end
        else if zapSt = 99 then
        begin
          if TColor(lSQL.FieldByName('BARVA_ROB').AsInteger) <> clBlue then
          begin
            VseBarve.Aktivno := TColor(lSQL.FieldByName('BARVA_ROB').AsInteger);
            imaAktivno := True;
          end;
        end;

        lSQL.Next;
      end;

      if not imaAktivno then
        VseBarve.Aktivno := pBarve[0].RectangleC;

      ti_Barv := liZapisovBarv;
      Result := True;
    except
      Result := False;
    end;
  finally
    lSQL.Free;
  end;
end;

procedure TdlgBarveTabela.ZbrisiIzTabeleNastavitve(piSkupina: Integer);
var
  lSQL: TFDQuery;
begin
  lSQL := TFDQuery.Create(nil);
  try
    lSQL.ConnectionName := database_ime;
    lSQL.SQL.Text := 'DELETE FROM ' + TableNastavitveName + ' WHERE SKUPINA = :SKUPINA';
    lSQL.ParamByName('SKUPINA').AsInteger := piSkupina;
    lSQL.ExecSQL;
  finally
    lSQL.Free;
  end;
end;

procedure TdlgBarveTabela.ZapisiVTabeloNastavitve(const pBarve: array of TLastnosti;
  pAktivno: TColor; piSkupina: Integer);
var
  i: Integer;
  lSQL: TFDQuery;
  lsFontStyle: string;
  lFont: TFont;
begin
  lSQL := TFDQuery.Create(nil);
  try
    lSQL.ConnectionName := database_ime;

    for i := 0 to High(pBarve) do
    begin
      lFont := pBarve[i].Font;
      if lFont <> nil then
        lsFontStyle := FontStyleToStr(lFont.Style)
      else
        lsFontStyle := ' ';

      lSQL.SQL.Text :=
        'UPDATE ' + TableNastavitveName + ' SET ' +
        '  IZPIS = :IZPIS, N15_1 = :N15_1, N15_2 = :N15_2, ' +
        '  S255_1 = :S255_1, S255_2 = :S255_2, N15_3 = :N15_3, N15_4 = :N15_4 ' +
        'WHERE ZAP_ST = :ZAP_ST AND SKUPINA = :SKUPINA';
      lSQL.ParamByName('IZPIS').AsString := string(pBarve[i].Opis);
      if lFont <> nil then
      begin
        lSQL.ParamByName('N15_1').AsInteger := lFont.Size;
        lSQL.ParamByName('N15_2').AsInteger := Integer(lFont.Color);
        lSQL.ParamByName('S255_2').AsString := lFont.Name;
      end
      else
      begin
        lSQL.ParamByName('N15_1').AsInteger := 8;
        lSQL.ParamByName('N15_2').AsInteger := Integer(clBlack);
        lSQL.ParamByName('S255_2').AsString := 'MS Sans Serif';
      end;
      lSQL.ParamByName('S255_1').AsString := lsFontStyle;
      lSQL.ParamByName('N15_3').AsInteger := Integer(pBarve[i].FillRectC);
      lSQL.ParamByName('N15_4').AsInteger := Integer(pBarve[i].RectangleC);
      lSQL.ParamByName('ZAP_ST').AsInteger := i + 1;
      lSQL.ParamByName('SKUPINA').AsInteger := piSkupina;
      lSQL.ExecSQL;

      if lSQL.RowsAffected = 0 then
      begin
        lSQL.SQL.Text :=
          'INSERT INTO ' + TableNastavitveName +
          ' (ZAP_ST, IZPIS, N15_1, N15_2, S255_1, S255_2, N15_3, N15_4, KOMENTAR, SKUPINA) ' +
          'VALUES (:ZAP_ST, :IZPIS, :N15_1, :N15_2, :S255_1, :S255_2, :N15_3, :N15_4, :KOMENTAR, :SKUPINA)';
        lSQL.ParamByName('ZAP_ST').AsInteger := i + 1;
        lSQL.ParamByName('IZPIS').AsString := string(pBarve[i].Opis);
        if lFont <> nil then
        begin
          lSQL.ParamByName('N15_1').AsInteger := lFont.Size;
          lSQL.ParamByName('N15_2').AsInteger := Integer(lFont.Color);
          lSQL.ParamByName('S255_2').AsString := lFont.Name;
        end
        else
        begin
          lSQL.ParamByName('N15_1').AsInteger := 8;
          lSQL.ParamByName('N15_2').AsInteger := Integer(clBlack);
          lSQL.ParamByName('S255_2').AsString := 'MS Sans Serif';
        end;
        lSQL.ParamByName('S255_1').AsString := lsFontStyle;
        lSQL.ParamByName('N15_3').AsInteger := Integer(pBarve[i].FillRectC);
        lSQL.ParamByName('N15_4').AsInteger := Integer(pBarve[i].RectangleC);
        lSQL.ParamByName('KOMENTAR').AsString := string(pBarve[i].Komentar);
        lSQL.ParamByName('SKUPINA').AsInteger := piSkupina;
        lSQL.ExecSQL;
      end;
    end;

    // Aktivna celica (ZAP_ST = 99)
    lSQL.SQL.Text :=
      'UPDATE ' + TableNastavitveName + ' SET N15_4 = :N15_4 ' +
      'WHERE ZAP_ST = 99 AND SKUPINA = :SKUPINA';
    lSQL.ParamByName('N15_4').AsInteger := Integer(pAktivno);
    lSQL.ParamByName('SKUPINA').AsInteger := piSkupina;
    lSQL.ExecSQL;

    if lSQL.RowsAffected = 0 then
    begin
      lSQL.SQL.Text :=
        'INSERT INTO ' + TableNastavitveName +
        ' (ZAP_ST, IZPIS, N15_1, N15_2, S255_1, N15_3, N15_4, KOMENTAR, SKUPINA) ' +
        'VALUES (99, ''Aktivna obroba'', 0, 0, '' '', 0, :N15_4, ''Komentar'', :SKUPINA)';
      lSQL.ParamByName('N15_4').AsInteger := Integer(pAktivno);
      lSQL.ParamByName('SKUPINA').AsInteger := piSkupina;
      lSQL.ExecSQL;
    end;
  finally
    lSQL.Free;
  end;
end;

procedure TdlgBarveTabela.FormShow(Sender: TObject);
begin
  fSamoOgled := not pnlGumbi.Visible;
  RefreshBarve;
  NaloziDelovnoKopijo;
  grdB.RowCount := Length(fDelovneBarve);
  NastaviStolpceGledeNaNacin;
  btnPotrdi.Tag := 0;
end;

procedure TdlgBarveTabela.RefreshBarve;
begin
  case SkupinaTabela of
    1, 11: if not Beri_TabelaNastavitve(VseBarve.Barve) then Inicializiraj;
    2:     if not Beri_TabelaNastavitve(VseBarve.BarveHotel) then Inicializiraj;
  end;
end;

initialization

finalization
  SprostitPoljeBarv(VseBarve.Barve);
  SprostitPoljeBarv(VseBarve.BarveHotel);

end.


