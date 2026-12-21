unit UnitRezervacija;

interface

uses DBClient, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type TRezervacija = class
  private
  public
    var
    AGENT_ID : integer;
    AMBULANTA : string;
    BARVA	: integer;
    DAT_OPCIJA : TDateTime;
    DAT_REZERVACIJA : TDateTime;
    DATUM_UPDATE : TDateTime;
    DAT_ZDRAVNIK : TDateTime;
    DAVCNASTEVILKA : string;
    DEL_FAKT_1 : string;
    DEL_FAKT_2 : string;
    DEL_FAKT_3 : string;
    DOKUMENT : string;
    DRZAVA_ID : integer;
    EMAIL : string;
    FAX : string;
    JEZIK_SK : integer;
    KK_VELJ : string;
    KK_1 : string;
    KK_2 : string;
    KONC_FAKT : string;
    NAC_OBRAC_PRO : string;
    NAR_PARTNER_ID : string;
    NAS_POSTA	: string;
    NAS_ULICA : string;
    NAS_ZNAK : string;
    NAZIV_OSEBA : string;
    NOSILEC_ID : integer;
    OBRAT_ID : integer;
    OPIS_ZDRAV : string;
    OPOMBA : string;
    OSEBA_ID : integer;
    PARTICIPAC : string;
    PARTNER_ID : integer;
    PLACILO_ID : integer;
    PODATKI : string;
    PODATKI2 : string;
    POGODBA_ID : integer;
    POSTA_ID : string;
    POT_DOKUMENT_1 : string;
    POT_DOKUMENT_2 : string;
    POT_DOKUMENT_3 : string;
    POT_DOKUMENT_4 : string;
    POT_DOKUMENT_5 : string;
    POT_DOKUMENT_6 : string;
    PROC_AVANS : integer;
    RELACIJA : string;
    REZERVACIJA_ID : integer;
    SPOL : string;
    SPOROCILA	: string;
    SPOROCILA_PREK : string;
    STATUS : string;
    STAT_ZDRAV : string;
    STEVILO_DNI	: string;
    TEL : string;
    TEL_GSM	: string;
    TUJA_SIFRA : string;
    VABILO : string;
    ZNE_PROVIZIJA1 : double;
    ZNE_PROVIZIJA2 : double;
    ZNES_AVANS : double;
    ZZZS_ZDRAV : string;

    function Clone : TRezervacija;
    constructor Create(); overload;
    constructor Create(REZERVACIJA_ID : integer); overload;
    constructor Create(Dataset : TClientDataset); overload;
end;

implementation


constructor TRezervacija.Create();
begin
// prazna
end;

function TRezervacija.Clone : TRezervacija;
var KloniranaRezervacija : TRezervacija;
begin
  KloniranaRezervacija := TRezervacija.Create();
  KloniranaRezervacija.AGENT_ID := AGENT_ID;
  KloniranaRezervacija.AMBULANTA := AMBULANTA;
  KloniranaRezervacija.BARVA := BARVA;
  KloniranaRezervacija.DAT_OPCIJA := DAT_OPCIJA;
  KloniranaRezervacija.DAT_REZERVACIJA := DAT_REZERVACIJA;
  KloniranaRezervacija.DATUM_UPDATE := DATUM_UPDATE;
  KloniranaRezervacija.DAT_ZDRAVNIK := DAT_ZDRAVNIK;
  KloniranaRezervacija.DAVCNASTEVILKA := DAVCNASTEVILKA;
  KloniranaRezervacija.DEL_FAKT_1 := DEL_FAKT_1;
  KloniranaRezervacija.DEL_FAKT_2 := DEL_FAKT_2;
  KloniranaRezervacija.DEL_FAKT_3 := DEL_FAKT_3;
  KloniranaRezervacija.DOKUMENT := DOKUMENT;
  KloniranaRezervacija.DRZAVA_ID := DRZAVA_ID;
  KloniranaRezervacija.EMAIL := EMAIL;
  KloniranaRezervacija.FAX := FAX;
  KloniranaRezervacija.JEZIK_SK := JEZIK_SK;
  KloniranaRezervacija.KK_VELJ := KK_VELJ;
  KloniranaRezervacija.KK_1 := KK_1;
  KloniranaRezervacija.KK_2 := KK_2;
  KloniranaRezervacija.KONC_FAKT := KONC_FAKT;
  KloniranaRezervacija.NAC_OBRAC_PRO := NAC_OBRAC_PRO;
  KloniranaRezervacija.NAR_PARTNER_ID := NAR_PARTNER_ID;
  KloniranaRezervacija.NAS_POSTA := NAS_POSTA;
  KloniranaRezervacija.NAS_ULICA := NAS_ULICA;
  KloniranaRezervacija.NAS_ZNAK := NAS_ZNAK;
  KloniranaRezervacija.NAZIV_OSEBA := NAZIV_OSEBA;
  KloniranaRezervacija.NOSILEC_ID := NOSILEC_ID;
  KloniranaRezervacija.OBRAT_ID := OBRAT_ID;
  KloniranaRezervacija.OPIS_ZDRAV := OPIS_ZDRAV;
  KloniranaRezervacija.OPOMBA := OPOMBA;
  KloniranaRezervacija.OSEBA_ID := OSEBA_ID;
  KloniranaRezervacija.PARTICIPAC := PARTICIPAC;
  KloniranaRezervacija.PARTNER_ID := PARTNER_ID;
  KloniranaRezervacija.PLACILO_ID := PLACILO_ID;
  KloniranaRezervacija.PODATKI := PODATKI;
  KloniranaRezervacija.PODATKI2 := PODATKI2;
  KloniranaRezervacija.POGODBA_ID := POGODBA_ID;
  KloniranaRezervacija.POSTA_ID := POSTA_ID;
  KloniranaRezervacija.POT_DOKUMENT_1 := POT_DOKUMENT_1;
  KloniranaRezervacija.POT_DOKUMENT_2 := POT_DOKUMENT_2;
  KloniranaRezervacija.POT_DOKUMENT_3 := POT_DOKUMENT_3;
  KloniranaRezervacija.POT_DOKUMENT_4 := POT_DOKUMENT_4;
  KloniranaRezervacija.POT_DOKUMENT_5 := POT_DOKUMENT_5;
  KloniranaRezervacija.POT_DOKUMENT_6 := POT_DOKUMENT_6;
  KloniranaRezervacija.PROC_AVANS := PROC_AVANS;
  KloniranaRezervacija.RELACIJA := RELACIJA;
  KloniranaRezervacija.REZERVACIJA_ID := REZERVACIJA_ID;
  KloniranaRezervacija.SPOL := SPOL;
  KloniranaRezervacija.SPOROCILA := SPOROCILA;
  KloniranaRezervacija.SPOROCILA_PREK := SPOROCILA_PREK;
  KloniranaRezervacija.STATUS := STATUS;
  KloniranaRezervacija.STAT_ZDRAV := STAT_ZDRAV;
  KloniranaRezervacija.STEVILO_DNI := STEVILO_DNI;
  KloniranaRezervacija.TEL := TEL;
  KloniranaRezervacija.TEL_GSM := TEL_GSM;
  KloniranaRezervacija.TUJA_SIFRA := TUJA_SIFRA;
  KloniranaRezervacija.VABILO := VABILO;
  KloniranaRezervacija.ZNE_PROVIZIJA1 := ZNE_PROVIZIJA1;
  KloniranaRezervacija.ZNE_PROVIZIJA2 := ZNE_PROVIZIJA2;
  KloniranaRezervacija.ZNES_AVANS := ZNES_AVANS;
  KloniranaRezervacija.ZZZS_ZDRAV := ZZZS_ZDRAV;

  Result := KloniranaRezervacija;
end;

constructor TRezervacija.Create(REZERVACIJA_ID : integer);
var SQLQuery : TFDQuery;
begin
  SQLQuery := TFDQuery.Create(nil);
  SQLQuery.ConnectionName := 'DBRECEPC';
  SQLQuery.SQL.Text := 'SELECT * FROM REZERVACIJA WHERE REZERVACIJA_ID = :REZERVACIJA_ID';
  SQLQuery.ParamByName('REZERVACIJA_ID').AsInteger := REZERVACIJA_ID;

  SQLQuery.Open;
  if(SQLQuery.RecordCount = 1) then
  begin
    AGENT_ID := SQLQuery.FieldByName('AGENT_ID').AsInteger;
    AMBULANTA := SQLQuery.FieldByName('AMBULANTA').AsString;
    BARVA := SQLQuery.FieldByName('BARVA').AsInteger;
    DAT_OPCIJA := SQLQuery.FieldByName('DAT_OPCIJA').AsDateTime;
    DAT_REZERVACIJA := SQLQuery.FieldByName('DAT_REZERVACIJA').AsDateTime;
    DATUM_UPDATE := SQLQuery.FieldByName('DATUM_UPDATE').AsDateTime;
    DAT_ZDRAVNIK := SQLQuery.FieldByName('DAT_ZDRAVNIK').AsDateTime;
    DAVCNASTEVILKA := SQLQuery.FieldByName('DAVCNASTEVILKA').AsString;
    DEL_FAKT_1 := SQLQuery.FieldByName('DEL_FAKT_1').AsString;
    DEL_FAKT_2 := SQLQuery.FieldByName('DEL_FAKT_2').AsString;
    DEL_FAKT_3 := SQLQuery.FieldByName('DEL_FAKT_3').AsString;
    DOKUMENT := SQLQuery.FieldByName('DOKUMENT').AsString;
    DRZAVA_ID := SQLQuery.FieldByName('DRZAVA_ID').AsInteger;
    EMAIL := SQLQuery.FieldByName('EMAIL').AsString;
    FAX := SQLQuery.FieldByName('FAX').AsString;
    JEZIK_SK := SQLQuery.FieldByName('JEZIK_SK').AsInteger;
    KK_VELJ := SQLQuery.FieldByName('KK_VELJ').AsString;
    KK_1 := SQLQuery.FieldByName('KK_1').AsString;
    KK_2 := SQLQuery.FieldByName('KK_2').AsString;
    KONC_FAKT := SQLQuery.FieldByName('KONC_FAKT').AsString;
    NAC_OBRAC_PRO := SQLQuery.FieldByName('NAC_OBRAC_PRO').AsString;
    NAR_PARTNER_ID := SQLQuery.FieldByName('NAR_PARTNER_ID').AsString;
    NAS_POSTA := SQLQuery.FieldByName('NAS_POSTA').AsString;
    NAS_ULICA := SQLQuery.FieldByName('NAS_ULICA').AsString;
    NAS_ZNAK := SQLQuery.FieldByName('NAS_ZNAK').AsString;
    NAZIV_OSEBA := SQLQuery.FieldByName('NAZIV_OSEBA').AsString;
    NOSILEC_ID := SQLQuery.FieldByName('NOSILEC_ID').AsInteger;
    OBRAT_ID := SQLQuery.FieldByName('OBRAT_ID').AsInteger;
    OPIS_ZDRAV := SQLQuery.FieldByName('OPIS_ZDRAV').AsString;
    OPOMBA := SQLQuery.FieldByName('OPOMBA').AsString;
    OSEBA_ID := SQLQuery.FieldByName('OSEBA_ID').AsInteger;
    PARTICIPAC := SQLQuery.FieldByName('PARTICIPAC').AsString;
    PARTNER_ID := SQLQuery.FieldByName('PARTNER_ID').AsInteger;
    PLACILO_ID := SQLQuery.FieldByName('PLACILO_ID').AsInteger;
    PODATKI := SQLQuery.FieldByName('PODATKI').AsString;
    PODATKI2 := SQLQuery.FieldByName('PODATKI2').AsString;
    POGODBA_ID := SQLQuery.FieldByName('POGODBA_ID').AsInteger;
    POSTA_ID := SQLQuery.FieldByName('POSTA_ID').AsString;
    POT_DOKUMENT_1 := SQLQuery.FieldByName('POT_DOKUMENT_1').AsString;
    POT_DOKUMENT_2 := SQLQuery.FieldByName('POT_DOKUMENT_2').AsString;
    POT_DOKUMENT_3 := SQLQuery.FieldByName('POT_DOKUMENT_3').AsString;
    POT_DOKUMENT_4 := SQLQuery.FieldByName('POT_DOKUMENT_4').AsString;
    POT_DOKUMENT_5 := SQLQuery.FieldByName('POT_DOKUMENT_5').AsString;
    POT_DOKUMENT_6 := SQLQuery.FieldByName('POT_DOKUMENT_6').AsString;
    PROC_AVANS := SQLQuery.FieldByName('PROC_AVANS').AsInteger;
    RELACIJA := SQLQuery.FieldByName('RELACIJA').AsString;
    REZERVACIJA_ID := SQLQuery.FieldByName('REZERVACIJA_ID').AsInteger;
    SPOL := SQLQuery.FieldByName('SPOL').AsString;
    SPOROCILA := SQLQuery.FieldByName('SPOROCILA').AsString;
    SPOROCILA_PREK := SQLQuery.FieldByName('SPOROCILA_PREK').AsString;
    STATUS := SQLQuery.FieldByName('STATUS').AsString;
    STAT_ZDRAV := SQLQuery.FieldByName('STAT_ZDRAV').AsString;
    STEVILO_DNI := SQLQuery.FieldByName('STEVILO_DNI').AsString;
    TEL := SQLQuery.FieldByName('TEL').AsString;
    TEL_GSM := SQLQuery.FieldByName('TEL_GSM').AsString;
    TUJA_SIFRA := SQLQuery.FieldByName('TUJA_SIFRA').AsString;
    VABILO := SQLQuery.FieldByName('VABILO').AsString;
    ZNE_PROVIZIJA1 := SQLQuery.FieldByName('ZNE_PROVIZIJA1').AsFloat;
    ZNE_PROVIZIJA2 := SQLQuery.FieldByName('ZNE_PROVIZIJA2').AsFloat;
    ZNES_AVANS := SQLQuery.FieldByName('ZNES_AVANS').AsFloat;
    ZZZS_ZDRAV := SQLQuery.FieldByName('ZZZS_ZDRAV').AsString;
  end
  else
  begin
    Free;
  end;

  SQLQuery.Close;
  SQLQuery.Free;
end;

constructor TRezervacija.Create(Dataset : TClientDataset);
begin
  if(Dataset.Active) then
  begin
    AGENT_ID := Dataset.FieldByName('AGENT_ID').AsInteger;
    AMBULANTA := Dataset.FieldByName('AMBULANTA').AsString;
    BARVA := Dataset.FieldByName('BARVA').AsInteger;
    DAT_OPCIJA := Dataset.FieldByName('DAT_OPCIJA').AsDateTime;
    DAT_REZERVACIJA := Dataset.FieldByName('DAT_REZERVACIJA').AsDateTime;
    DATUM_UPDATE := Dataset.FieldByName('DATUM_UPDATE').AsDateTime;
    DAT_ZDRAVNIK := Dataset.FieldByName('DAT_ZDRAVNIK').AsDateTime;
    DAVCNASTEVILKA := Dataset.FieldByName('DAVCNASTEVILKA').AsString;
    DEL_FAKT_1 := Dataset.FieldByName('DEL_FAKT_1').AsString;
    DEL_FAKT_2 := Dataset.FieldByName('DEL_FAKT_2').AsString;
    DEL_FAKT_3 := Dataset.FieldByName('DEL_FAKT_3').AsString;
    DOKUMENT := Dataset.FieldByName('DOKUMENT').AsString;
    DRZAVA_ID := Dataset.FieldByName('DRZAVA_ID').AsInteger;
    EMAIL := Dataset.FieldByName('EMAIL').AsString;
    FAX := Dataset.FieldByName('FAX').AsString;
    JEZIK_SK := Dataset.FieldByName('JEZIK_SK').AsInteger;
    KK_VELJ := Dataset.FieldByName('KK_VELJ').AsString;
    KK_1 := Dataset.FieldByName('KK_1').AsString;
    KK_2 := Dataset.FieldByName('KK_2').AsString;
    KONC_FAKT := Dataset.FieldByName('KONC_FAKT').AsString;
    NAC_OBRAC_PRO := Dataset.FieldByName('NAC_OBRAC_PRO').AsString;
    NAR_PARTNER_ID := Dataset.FieldByName('NAR_PARTNER_ID').AsString;
    NAS_POSTA := Dataset.FieldByName('NAS_POSTA').AsString;
    NAS_ULICA := Dataset.FieldByName('NAS_ULICA').AsString;
    NAS_ZNAK := Dataset.FieldByName('NAS_ZNAK').AsString;
    NAZIV_OSEBA := Dataset.FieldByName('NAZIV_OSEBA').AsString;
    NOSILEC_ID := Dataset.FieldByName('NOSILEC_ID').AsInteger;
    OBRAT_ID := Dataset.FieldByName('OBRAT_ID').AsInteger;
    OPIS_ZDRAV := Dataset.FieldByName('OPIS_ZDRAV').AsString;
    OPOMBA := Dataset.FieldByName('OPOMBA').AsString;
    OSEBA_ID := Dataset.FieldByName('OSEBA_ID').AsInteger;
    PARTICIPAC := Dataset.FieldByName('PARTICIPAC').AsString;
    PARTNER_ID := Dataset.FieldByName('PARTNER_ID').AsInteger;
    PLACILO_ID := Dataset.FieldByName('PLACILO_ID').AsInteger;
    PODATKI := Dataset.FieldByName('PODATKI').AsString;
    PODATKI2 := Dataset.FieldByName('PODATKI2').AsString;
    POGODBA_ID := Dataset.FieldByName('POGODBA_ID').AsInteger;
    POSTA_ID := Dataset.FieldByName('POSTA_ID').AsString;
    POT_DOKUMENT_1 := Dataset.FieldByName('POT_DOKUMENT_1').AsString;
    POT_DOKUMENT_2 := Dataset.FieldByName('POT_DOKUMENT_2').AsString;
    POT_DOKUMENT_3 := Dataset.FieldByName('POT_DOKUMENT_3').AsString;
    POT_DOKUMENT_4 := Dataset.FieldByName('POT_DOKUMENT_4').AsString;
    POT_DOKUMENT_5 := Dataset.FieldByName('POT_DOKUMENT_5').AsString;
    POT_DOKUMENT_6 := Dataset.FieldByName('POT_DOKUMENT_6').AsString;
    PROC_AVANS := Dataset.FieldByName('PROC_AVANS').AsInteger;
    RELACIJA := Dataset.FieldByName('RELACIJA').AsString;
    REZERVACIJA_ID := Dataset.FieldByName('REZERVACIJA_ID').AsInteger;
    SPOL := Dataset.FieldByName('SPOL').AsString;
    SPOROCILA := Dataset.FieldByName('SPOROCILA').AsString;
    SPOROCILA_PREK := Dataset.FieldByName('SPOROCILA_PREK').AsString;
    STATUS := Dataset.FieldByName('STATUS').AsString;
    STAT_ZDRAV := Dataset.FieldByName('STAT_ZDRAV').AsString;
    STEVILO_DNI := Dataset.FieldByName('STEVILO_DNI').AsString;
    TEL := Dataset.FieldByName('TEL').AsString;
    TEL_GSM := Dataset.FieldByName('TEL_GSM').AsString;
    TUJA_SIFRA := Dataset.FieldByName('TUJA_SIFRA').AsString;
    VABILO := Dataset.FieldByName('VABILO').AsString;
    ZNE_PROVIZIJA1 := Dataset.FieldByName('ZNE_PROVIZIJA1').AsFloat;
    ZNE_PROVIZIJA2 := Dataset.FieldByName('ZNE_PROVIZIJA2').AsFloat;
    ZNES_AVANS := Dataset.FieldByName('ZNES_AVANS').AsFloat;
    ZZZS_ZDRAV := Dataset.FieldByName('ZZZS_ZDRAV').AsString;
  end
  else Free;
end;

end.
