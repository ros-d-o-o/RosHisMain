unit FormOpraviTiskanje;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, Math, tiskalnik, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmOpraviTiskanje = class(TForm)
    sqlGlavaRacuna: TFDQuery;
    sqlStoritveRacuna: TFDQuery;
    sqlPlacilaRacuna: TFDQuery;
    sqlPopustiRacuna: TFDQuery;
    sqlDavkiRacuna: TFDQuery;
    sqlZnesekStoritev: TFDQuery;
    sqlZnesekStoritevZNESEK_STORITEV: TStringField;
    sqlIniPrinter: TFDQuery;
    sqlIniPrinterNAZIV1: TStringField;
    sqlIniPrinterNAZIV2: TStringField;
    sqlIniPrinterNAZIV3: TStringField;
    sqlIniPrinterNAZIV4: TStringField;
    sqlIniPrinterVISINA_GLAVE: TFloatField;
    sqlIniPrinterFIRMA: TStringField;
    sqlGlavaRacunaRACUN_ID: TFloatField;
    sqlGlavaRacunaRACUN_ZAP: TFloatField;
    sqlGlavaRacunaHOTEL_PROST: TFloatField;
    sqlGlavaRacunaSTATUS: TFloatField;
    sqlGlavaRacunaPRIJAVA_ID: TFloatField;
    sqlGlavaRacunaGOST_ID: TFloatField;
    sqlGlavaRacunaOBRAT_ID: TFloatField;
    sqlGlavaRacunaOSEBA_ID: TFloatField;
    sqlGlavaRacunaDATUM_OD: TDateTimeField;
    sqlGlavaRacunaDATUM_DO: TDateTimeField;
    sqlGlavaRacunaDATUM_RACUNA: TDateTimeField;
    sqlGlavaRacunaZNESEK_RACUNA: TStringField;
    sqlGlavaRacunaPROSTOR_ID: TFloatField;
    sqlGlavaRacunaGOST: TStringField;
    sqlGlavaRacunaOBRAT: TStringField;
    sqlGlavaRacunaDAVCNASTEVILKA: TStringField;
    sqlGlavaRacunaNAZIV_GOST: TStringField;
    sqlGlavaRacunaNAZIV_PARTNER: TStringField;
    sqlGlavaRacunaNASLOV_PARTNER: TStringField;
    sqlGlavaRacunaKRAJ_PARTNER: TStringField;
    sqlGlavaRacunaDOKUMENT_ID: TStringField;
    sqlGlavaRacunaF_POS_ID: TFloatField;
    sqlGlavaRacunaF_POSLOVNI_PROSTOR_ID: TFloatField;
    sqlGlavaRacunaF_PODPIS: TStringField;
    sqlGlavaRacunaF_OZNAKA_DU: TStringField;
    sqlGlavaRacunaF_STEVILKA_RACUNA: TFloatField;
    sqlGlavaRacunaFISKALIZACIJA: TFloatField;
    sqlGlavaRacunaBLAGAJNIK: TStringField;
    sqlDavkiRacunaDAVEK_PROC: TFloatField;
    sqlDavkiRacunaZNESEK: TFloatField;
    sqlDavkiRacunaOSNOVA: TFloatField;
    sqlDavkiRacunaDAVEK: TFloatField;
    sqlStoritveRacunaRACUN_ID: TFloatField;
    sqlStoritveRacunaRACUN_ZAP: TFloatField;
    sqlStoritveRacunaSTORITEV_ID: TFloatField;
    sqlStoritveRacunaCENA_SIT: TStringField;
    sqlStoritveRacunaZNESEK: TStringField;
    sqlStoritveRacunaKOLICINA: TFloatField;
    sqlStoritveRacunaTARIFA_ID: TFloatField;
    sqlStoritveRacunaDAVEK_PROC: TFloatField;
    sqlStoritveRacunaSTORITEV: TStringField;
    sqlStoritveRacunaSTORITEV_RACUN: TStringField;
    sqlPlacilaRacunaRACUN_ID: TFloatField;
    sqlPlacilaRacunaRACUN_ZAP: TFloatField;
    sqlPlacilaRacunaTIP_PLACILO_ID: TFloatField;
    sqlPlacilaRacunaPLACILO: TStringField;
    sqlPlacilaRacunaPARTNER: TStringField;
    sqlPlacilaRacunaPLACILO_ZNESEK: TStringField;
    sqlPlacilaRacunaDATUM_PLAC: TDateTimeField;
    sqlPlacilaRacunaVALUTA_ID: TFloatField;
    sqlPlacilaRacunaNAZIV: TStringField;
    sqlPopustiRacunaPOPUST_ID: TFloatField;
    sqlPopustiRacunaNAZIV: TStringField;
    sqlPopustiRacunaPOPUST_ZNESEK: TStringField;
    sqlIniPrinterNAZIVPOSTA: TStringField;
  private
    { Private declarations }
    Blagajnik : string;
    function kreirajESCQrkodo(data: string): string;
    procedure natisniQRKodo(Tiskalnik: TTIskalnik; tip: Integer; data: string);
  public
    procedure InitPrinter();
    procedure UbijPrinter();
    procedure TiskajGlavo(racun_id : integer; racun_zap : integer);
    procedure TiskajStoritve(racun_id : integer; racun_zap : integer);
    procedure TiskajPopuste(racun_id : integer; racun_zap : integer);
    procedure TiskajPlacila(racun_id : integer; racun_zap : integer);
    procedure TiskajDavek(racun_id : integer; racun_zap : integer);
    procedure TiskajNogo;
    procedure TiskajOzekTiskalnik(racun_id : integer; racun_zap : integer);
    function SanitizeExtended(ExtendedNumber : Extended; DecimalPlaces : Integer; TotalTextLength : integer = 0;AddPercentSign : boolean = false) : string;
    var Printer1 : TTiskalnik;
  end;


  TConfigQRCode = class(TPersistent)
  private
    FErrorLevel: Integer;
    FSpace: Integer;
    FTip: Integer;
    procedure SetErrorLevel(AValue: Integer);
    procedure SetSpace(AValue: Integer);
    procedure SetTip(AValue: Integer);
  public
    constructor Create;
  published
    property Tipo: Integer read FTip write SetTip;
    property Space: Integer read FSpace write SetSpace;
    property ErrorLevel: Integer read FErrorLevel write SetErrorLevel;
  end;

const
  GS = #29;

var
  frmOpraviTiskanje: TfrmOpraviTiskanje;

implementation

uses
  Global_params, DelphiZXIngQRCode, UnitListeREC, StrFunc;

{$R *.dfm}

constructor TConfigQRCode.Create;
begin
  inherited;

  FTip := 2;
  Fspace := 4;
  FErrorLevel := 0;
end;

procedure TConfigQRCode.SetSpace(AValue: Integer);
begin
  Fspace := max(min(AValue, 16), 1);
end;

procedure TConfigQRCode.SetErrorLevel(AValue: Integer);
begin
  FErrorLevel := max(min(AValue, 3), 0);
end;

procedure TConfigQRCode.SetTip(AValue: Integer);
begin
  FTip := max(min(AValue, 2), 1);
end;

function IntToLEStr(AInteger: Integer; BytesStr: Integer = 2): AnsiString;
var
  AHexStr: string;
  LenHex, P: Integer;
begin
  LenHex := BytesStr * 2;
  AHexStr := IntToHex(AInteger, LenHex);
  Result := '';

  P := 1;
  while P < LenHex do
  begin
    Result := AnsiChar(chr(StrToInt('$' + copy(AHexStr, P, 2)))) + Result;
    P := P + 2;
  end;
end;

function TfrmOpraviTiskanje.kreirajESCQrkodo(data: string): string;
var
  tip, LM, ErrorLevel: Integer;
var
  a: TConfigQRCode;
begin
  a := TConfigQRCode.Create;
  a.FTip := 2;
  a.FSpace := 4;
  a.FErrorLevel := 1;

  with a do
  begin
    Result := GS + '(k' + #4 + #0 + '1A' + IntToStr(Tip) + #0 +  // Tip
      GS + '(k' + #3 + #0 + '1C' + Chr(Space) +   // razmak
      GS + '(k' + #3 + #0 + '1E' + IntToStr(ErrorLevel) + // Error Level
      GS + '(k' + IntToLEStr(length(data) + 3) + '1P0' + data +  // podatki
      GS + '(k' + #3 + #0 + '1Q0';  // tiskanje
  end;

  a.Free;
end;


procedure TfrmOpraviTiskanje.natisniQRKodo(Tiskalnik: TTIskalnik; tip: Integer; data: string);
var
  QRCode: TDelphiZXingQRCode;
  Row, Column: Integer;
  Komanda, ToGo: string;
  I: integer;
  b: byte;
  j: integer;
  Slika: TBitMap;
  S, V: integer;
  K, rstrs: integer;
  Pika: byte;
  m: byte;
var
  RowHeightEscapeStr, SliceEscapeStr, prnBuffer: string;
  myBmp: TBitmap;
  nL, nH: Byte;
  QRCodeBitmap: TBitmap;
  qrstrs: array[0..20] of string;
  pz, ps: boolean;
  znak: Char;
begin
  if not QRKODA_ESC_prm then
  begin


    QRCodeBitmap := TBitmap.Create;
    QRCode := TDelphiZXingQRCode.Create;
    try

      QRCode.Encoding := qrAuto;
      QRCode.Data := data;
      QRCode.QuietZone := 4;
      QRCodeBitmap.SetSize(QRCode.Rows, QRCode.Columns);
      for Row := 0 to QRCode.Rows - 1 do
      begin
        for Column := 0 to QRCode.Columns - 1 do
        begin
          if (QRCode.IsBlack[Row, Column]) then
          begin
            QRCodeBitmap.Canvas.Pixels[Column, Row] := clBlack;
          end
          else
          begin
            QRCodeBitmap.Canvas.Pixels[Column, Row] := clWhite;
          end;
        end;
      end;


      slika := TBitmap.Create;
      Slika.Width := 140;
      Slika.Height := 140;
      Slika.Canvas.StretchDraw(Rect(0, 0, Trunc(slika.Width), Trunc(slika.Height)), QRCodeBitmap);
      S := slika.Width div 8;
      V := slika.Height div 8;

      for I := 0 to (S * 8 - 1) do
      begin
        for j := 0 to V - 1 do
        begin
          b := 0;
          for K := 0 to 7 do
          begin
            if Slika.Canvas.Pixels[I, J * 8 + K] = clBlack then
              Pika := 1
            else
              Pika := 0;
            b := Round(b + Pika * Power(2, 7 - k));
          end;
          Komanda := Komanda + Chr(b);
        end;
      end;




        Komanda := Chr(29) + Chr(42) + Chr(s) + Chr(v) + Komanda;
        Tiskalnik.Surovi_Print(Komanda);
        Komanda := Chr(29) + Chr(47) + Chr(0);
        Tiskalnik.Surovi_Print(Komanda);


    finally
      QRCodeBitmap.Free;
      slika.Free;

      QRCode.Free;
    end;
  end
  else
  begin
   //èe je novejši ki podpira NATIVE tiskanje QRKODE tiskamo z ukazom
    Komanda := kreirajESCQrkodo(data);
    Tiskalnik.Surovi_Print(Komanda);

  end;
    // Racun_Tiskalnik.Blank(1);
end;


procedure TfrmOpraviTiskanje.TiskajOzekTiskalnik(racun_id : integer; racun_zap : integer);
begin
  //Printer1.Tisk_P('UMRE PRINTER');
  InitPrinter();
  TiskajGlavo(racun_id, racun_zap);
  TiskajStoritve(racun_id, racun_zap);
  TiskajPopuste(racun_id, racun_zap);
  Printer1.Blank(1);
  TiskajPlacila(racun_id, racun_zap);
  Printer1.Blank(1);
  TiskajDavek(racun_id, racun_zap);
  Printer1.Blank(1);
  TiskajNogo;
  Printer1.Blank(2);
  Printer1.Odrezi;
  UbijPrinter();
//  frmOpraviTiskanje.Close;
end;

procedure TfrmOpraviTiskanje.InitPrinter();
var I, bB, eB, bI, eI, bW, eW, O: Variant;
begin
  Printer1 := TTiskalnik.Create;
  Printer1.KreirajStringListo;

  Printer1.Preberi_odrezi := Odrezi_prm;
  Printer1.Preberi_Bold_Start := Bold_Start_prm;
  Printer1.Preberi_Bold_End := Bold_End_prm;
  Printer1.Preberi_Wide_Start := Wide_Start_prm;
  Printer1.Preberi_Wide_End := Wide_End_prm;
  Printer1.Preberi_Italic_Start := Italic_Start_prm;
  Printer1.Preberi_Italic_End := Italic_End_prm;
  Printer1.Preberi_Escape_code := Escape_code_prm;

   I := Printer1.Beseda_V_Stevila(Printer1.Beseda(Escape_code_prm, 2));
  bB := Printer1.Beseda_V_Stevila(Printer1.Beseda(Bold_Start_prm, 2));
  eB := Printer1.Beseda_V_Stevila(Printer1.Beseda(Bold_End_prm, 3));
  bI := Printer1.Beseda_V_Stevila(Printer1.Beseda(Italic_Start_prm, 4));
  eI := Printer1.Beseda_V_Stevila(Printer1.Beseda(Italic_End_prm, 5));
  bW := Printer1.Beseda_V_Stevila(Printer1.Beseda(Wide_Start_prm, 6));
  eW := Printer1.Beseda_V_Stevila(Printer1.Beseda(Wide_End_prm, 7));
  O := Printer1.Beseda_V_Stevila(Printer1.Beseda(Odrezi_prm, 8));

  Printer1.Inicializacija(I, bB, eB, bI, eI, bW, eW, O, ImeOzekTiskalnik_prm, Kodna_Tabela_prm);
  Printer1.Resetiraj;
  Printer1.ZacetekDokumenta('');
//  Printer1.Kodna_Tabela := Kodna_Tabela_prm;

{
-----
  Printer1.Preberi_odrezi := frmPrinter.edo.Text;
  Printer1.Preberi_Bold_Start := frmPrinter.edbb.Text;
  Printer1.Preberi_Bold_End := frmPrinter.edeb.Text;
  Printer1.Preberi_Wide_Start := frmPrinter.edbw.Text;
  Printer1.Preberi_Wide_End := frmPrinter.edew.Text;
  Printer1.Preberi_Italic_Start := frmPrinter.edbi.Text;
  Printer1.Preberi_Italic_End := frmPrinter.edei.Text;
  Printer1.Preberi_Escape_code := frmPrinter.edi.Text;
   I := Printer1.Beseda_V_Stevila(Printer1.Beseda(frmprinter.edi.Text, 2));
  bB := Printer1.Beseda_V_Stevila(Printer1.Beseda(frmprinter.edbb.Text, 2));
  eB := Printer1.Beseda_V_Stevila(Printer1.Beseda(frmprinter.edeb.Text, 3));
  bI := Printer1.Beseda_V_Stevila(Printer1.Beseda(frmprinter.edbi.Text, 4));
  eI := Printer1.Beseda_V_Stevila(Printer1.Beseda(frmprinter.edei.Text, 5));
  bW := Printer1.Beseda_V_Stevila(Printer1.Beseda(frmprinter.edbw.Text, 6));
  eW := Printer1.Beseda_V_Stevila(Printer1.Beseda(frmprinter.edew.Text, 7));
  O := Printer1.Beseda_V_Stevila(Printer1.Beseda(frmprinter.edo.Text, 8));
  Printer1.Inicializacija(I, bB, eB, bI, eI, bW, eW, O, frmprinter.sezp.Text,0);
  Printer1.Resetiraj;
  Printer1.ZacetekDokumenta('');
  Printer1.Kodna_Tabela := frmprinter.cp.ItemIndex;
 }
end;

procedure TfrmOpraviTiskanje.UbijPrinter();
begin
    Printer1.KonecDokumenta;
    Printer1.Free;
end;


procedure TfrmOpraviTiskanje.TiskajGlavo(racun_id : integer; racun_zap : integer);
var ZnesekRacuna : double;
    RacunID,RacunZAP, Status : Integer;
    Hotel, Gost : AnsiString;
    DatumRacuna : TDate;
    Naziv_1, Naziv_2, Naziv_3, KrajIzdaje : AnsiString;
    Naziv_Gost, Naziv_Partner, Naslov_Partner, Kraj_Partner, Davcna_Stevilka : AnsiString;
begin
  sqlIniPrinter.Close;
  sqlIniPrinter.Open;

  while not (sqlIniPrinter.Eof) do
  begin
    Naziv_1 := sqlIniPrinter.FieldByName('NAZIV1').AsString;
    Naziv_2 := sqlIniPrinter.FieldByName('NAZIV2').AsString;
    Naziv_3 := sqlIniPrinter.FieldByName('NAZIV3').AsString;
    KrajIzdaje := sqlIniPrinter.FieldByName('NAZIVPOSTA').AsString;
    sqlIniPrinter.Next;
  end;
  sqlIniPrinter.Close;

  Printer1.Tisk_B(Naziv_1);
  Printer1.Tisk_P(Naziv_2);
  Printer1.Tisk_P(Naziv_3);

  Printer1.Blank(2);

  sqlGlavaRacuna.Close;
  sqlGlavaRacuna.ParamByName('racun_id').AsInteger := racun_id;
  sqlGlavaRacuna.ParamByName('racun_zap').AsInteger := racun_zap;
  sqlGlavaRacuna.Open;

  while not (sqlGlavaRacuna.Eof) do
  begin

    ZnesekRacuna := sqlGlavaRacuna.FieldByName('ZNESEK_RACUNA').AsFloat;
    RacunID := sqlGlavaRacuna.FieldByName('RACUN_ID').AsInteger;
    RacunZAP := sqlGlavaRacuna.FieldByName('RACUN_ZAP').AsInteger;
    Hotel := sqlGlavaRacuna.FieldByName('OBRAT').AsString;
    DatumRacuna := sqlGlavaRacuna.FieldByName('DATUM_RACUNA').AsDateTime;
    Gost := sqlGlavaRacuna.FieldByName('GOST').AsString;
    Status := sqlGlavaRacuna.FieldByName('STATUS').AsInteger;
    Naziv_gost := sqlGlavaRacuna.FieldByName('NAZIV_GOST').AsString;
    Naziv_Partner := sqlGlavaRacuna.FieldByName('NAZIV_PARTNER').AsString;
    Naslov_Partner := sqlGlavaRacuna.FieldByName('NASLOV_PARTNER').AsString;
    Kraj_Partner := sqlGlavaRacuna.FieldByName('KRAJ_PARTNER').AsString;
    Davcna_Stevilka := sqlGlavaRacuna.FieldByName('DAVCNASTEVILKA').AsString;
    Blagajnik := sqlGlavaRacuna.FieldByName('BLAGAJNIK').AsString;



    Printer1.Tisk_B('Raèun št.: ' + IntToStr(sqlGlavaRacunaF_POSLOVNI_PROSTOR_ID.AsInteger) +
                              '-' + IntToStr(sqlGlavaRacunaF_POS_ID.AsInteger) +
                              '-' + sqlGlavaRacuna.FieldByName('DOKUMENT_ID').AsString);
    Printer1.Tisk_B('Ref. št. : ' + IntToStr(RacunID) + '/' + IntToStr(RacunZAP));

    if sqlGlavaRacunaFISKALIZACIJA.AsInteger = 1 then begin
      natisniQRKodo(Printer1, 1, pripraviFpodatek(sqlGlavaRacunaF_PODPIS.AsString, Furs_DS,
                                                     Int(sqlGlavaRacunaDATUM_RACUNA.AsDateTime),
                                                     Frac(sqlGlavaRacunaDATUM_RACUNA.AsDateTime)));
      Printer1.Tisk_P('ZOI : ' + sqlGlavaRacuna.FieldByName('F_PODPIS').AsString);
      Printer1.Tisk_P('EOR : ' + sqlGlavaRacuna.FieldByName('F_OZNAKA_DU').AsString);
    end;

    if Naziv_gost <> '' then Printer1.Tisk_P(Naziv_gost)
    else Begin
      if Naslov_Partner <> ''
        then
          Begin
            Printer1.Tisk_P(Naziv_Partner + '  IDŠT:' + Davcna_stevilka);
            Printer1.Tisk_P(Naslov_Partner + ' ' + Kraj_Partner);
          End
        else Printer1.Tisk_P(Gost);
    End;

    if KrajIzdaje<>'' then
      Printer1.Tisk_P(DateTimetoStr(DatumRacuna)+'  '+KrajIzdaje)
    else
      Printer1.Tisk_P(DateTimetoStr(DatumRacuna));

    sqlGlavaRacuna.Next;
  end;

  Case Status of
    1 : Printer1.Blank(1);
    2 : Printer1.Blank(1);
    3 : Printer1.Tisk_B('        S T O R N O   R A È U N      ');
    4 : Printer1.Tisk_B('    R A È U N   V   M I R V A N J U  ');
  End;


  sqlGlavaRacuna.Close;
end;

procedure TfrmOpraviTiskanje.TiskajNogo;
begin
  Printer1.Tisk_P('Raèun izdal: ' + Blagajnik);
  Printer1.Tisk_P('Hvala za obisk.');
  Printer1.Tisk_P('Nasvidenje');
end;


procedure TfrmOpraviTiskanje.TiskajStoritve(racun_id : integer; racun_zap : integer);
var Storitev, Kolicina, Cena, Znesek : String;
begin
  sqlStoritveRacuna.Close;
  sqlStoritveRacuna.ParamByName('racun_id').AsInteger := racun_id;
  sqlStoritveRacuna.ParamByName('racun_zap').AsInteger := racun_zap;
  sqlStoritveRacuna.Open;

  Printer1.Tisk_P('Naziv                  KOL   CENA   ZNESEK');
  Printer1.Tisk_P('------------------------------------------');

  while not (sqlStoritveRacuna.Eof) do
  begin

    Kolicina := SanitizeExtended(sqlStoritveRacuna.FieldByName('KOLICINA').AsExtended,0,5);
    Cena     := SanitizeExtended(sqlStoritveRacuna.FieldByName('CENA_SIT').AsExtended,2,7);
    Znesek   := SanitizeExtended(sqlStoritveRacuna.FieldByName('ZNESEK').AsExtended,2,9);

    Storitev := RPAD(sqlStoritveRacuna.FieldByName('STORITEV_RACUN').AsString,42-Length(Kolicina)-Length(Cena)-Length(Znesek));

    Printer1.Tisk_P(Storitev + Kolicina + Cena + Znesek);

    sqlStoritveRacuna.Next;
  end;

  Printer1.Tisk_P('------------------------------------------');

  sqlStoritveRacuna.Close;
end;

procedure TfrmOpraviTiskanje.TiskajPopuste(racun_id : integer; racun_zap : integer);
var Znesek_storitev, Znesek_Racuna, Naziv_popusta, Znesek_popusta : String;
begin
  sqlZnesekStoritev.Close;
  sqlZnesekStoritev.ParamByName('racun_id').AsInteger := racun_id;
  sqlZnesekStoritev.ParamByName('racun_zap').AsInteger := racun_zap;
  sqlZnesekStoritev.Open;

  Znesek_storitev := sqlZnesekStoritev.FieldByName('ZNESEK_STORITEV').AsString;

  sqlZnesekStoritev.Close;

  Printer1.Tisk_P('Skupaj EUR:                      ' + Znesek_storitev);

  sqlPopustiRacuna.Close;
  sqlPopustiRacuna.ParamByName('racun_id').AsInteger := racun_id;
  sqlPopustiRacuna.ParamByName('racun_zap').AsInteger := racun_zap;
  sqlPopustiRacuna.Open;

  while not (sqlPopustiRacuna.Eof) do
  begin

    Naziv_popusta := sqlPopustiRacuna.FieldByName('NAZIV').AsString;
    Znesek_popusta := SanitizeExtended(sqlPopustiRacuna.FieldByName('POPUST_ZNESEK').AsExtended,2,42-Length(Naziv_popusta),false);

    Printer1.Tisk_P(Naziv_popusta + Znesek_popusta);

    sqlPopustiRacuna.Next;
  end;
  sqlPopustiRacuna.Close;

  sqlGlavaRacuna.Close;
  sqlGlavaRacuna.ParamByName('racun_id').AsInteger := racun_id;
  sqlGlavaRacuna.ParamByName('racun_zap').AsInteger := racun_zap;
  sqlGlavaRacuna.Open;

  Znesek_racuna := sqlGlavaRacuna.FieldByName('ZNESEK_RACUNA').AsString;

  Printer1.Tisk_B('Za plaèilo EUR:                  ' + Znesek_Racuna);

end;

procedure TfrmOpraviTiskanje.TiskajPlacila(racun_id : integer; racun_zap : integer);
var Naziv_placila, Znesek_placila, Partner : AnsiString;
begin
  sqlPlacilaRacuna.Close;
  sqlPlacilaRacuna.ParamByName('racun_id').AsInteger := racun_id;
  sqlPlacilaRacuna.ParamByName('racun_zap').AsInteger := racun_zap;
  sqlPlacilaRacuna.Open;

  Printer1.Tisk_P('Plaèilo                             Znesek');
  Printer1.Tisk_P('------------------------------------------');

  while not (sqlPlacilaRacuna.Eof) do
  begin

    Naziv_placila := sqlPlacilaRacuna.FieldByName('PLACILO').AsString;
    Znesek_placila := SanitizeExtended(sqlPlacilaRacuna.FieldByName('PLACILO_ZNESEK').AsExtended,2,42-((Length(Partner)+3) + Length(Naziv_placila)));
    Partner := sqlPlacilaRacuna.FieldByName('PARTNER').AsString;
    Partner := '   ' + Partner;
    Printer1.Tisk_P(Naziv_placila + Partner + Znesek_placila);

    sqlPlacilaRacuna.Next;
  end;
  sqlPlacilaRacuna.Close;

end;

function TfrmOpraviTiskanje.SanitizeExtended(ExtendedNumber : Extended; DecimalPlaces : Integer; TotalTextLength : integer = 0; AddPercentSign : boolean = false) : string;
var
  ResultStr : string;
  StrLength : integer;
  DecimalPosition : integer;
  LengthAfterDecimalPos : integer;
  Difference : integer;
  I: Integer;
begin
    ExtendedNumber := Math.RoundTo(ExtendedNumber,DecimalPlaces*(-1));
    ResultStr := FloatToStr(ExtendedNumber);
    StrLength := Length(ResultStr);
    DecimalPosition := ansipos(',', ResultStr);

    if(DecimalPosition = 0)
    then LengthAfterDecimalPos := 0
    else LengthAfterDecimalPos := StrLength-DecimalPosition; //-1 because of the decimal marker itself.

    if(LengthAfterDecimalPos < DecimalPlaces) then
    begin
      Difference := DecimalPlaces-LengthAfterDecimalPos;
      if(LengthAfterDecimalPos = 0) then
      begin
        ResultStr := ResultStr + ',';
        for I := 1 to Difference do
        begin
          ResultStr := ResultStr + '0';
        end;
      end
      else
      begin
        for I := 1 to Difference do
        begin
          ResultStr := ResultStr + '0';
        end;
      end;
    end;

    if(AddPercentSign) then ResultStr := ResultStr + '%';

    StrLength := Length(ResultStr);
    ResultStr := LPad(ResultStr,TotalTextLength);
    Result := ResultStr;
end;

procedure TfrmOpraviTiskanje.TiskajDavek(racun_id : integer; racun_zap : integer);
var
  Stopnja, Osnova, Znesek, Davek : AnsiString;
  Dolzina : integer;
  MyFormatSettings: TFormatSettings;
begin
  getlocaleformatsettings(locale_system_default, MyFormatSettings);

  sqlDavkiRacuna.Close;
  sqlDavkiRacuna.ParamByName('racun_id').AsInteger := racun_id;
  sqlDavkiRacuna.ParamByName('racun_zap').AsInteger := racun_zap;
  sqlDavkiRacuna.Open;

  Printer1.Tisk_B('Stopnja      Osnova        Znesek      DDV');
  Printer1.Tisk_P('------------------------------------------');

  while not (sqlDavkiRacuna.Eof) do
  begin
    Stopnja := SanitizeExtended(sqlDavkiRacuna.FieldByName('DAVEK_PROC').AsExtended, 2, 7, true);
    Osnova := SanitizeExtended(sqlDavkiRacuna.FieldByName('OSNOVA').AsExtended, 2, 12);
    Znesek := SanitizeExtended(sqlDavkiRacuna.FieldByName('ZNESEK').AsExtended, 2, 14);
    Davek := SanitizeExtended(sqlDavkiRacuna.FieldByName('DAVEK').AsExtended, 2, 9);


    //Printer1.Tisk_P(Stopnja + ' %    ' + osnova + '      ' + znesek + ' ' + davek);
    Printer1.Tisk_P(Stopnja + osnova + znesek + davek);

    sqlDavkiRacuna.Next;
  end;
  sqlDavkiRacuna.Close;

end;

end.

