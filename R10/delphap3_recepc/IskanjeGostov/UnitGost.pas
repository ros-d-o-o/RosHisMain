unit UnitGost;

interface

uses
  Classes, Controls, Forms, DBClient;

type TGost = class
  private
  protected
  public
    MasterRecord : integer;
    Bonus : double;
    CRM : Integer;
    CRM_Datum_Podpisa : TDateTime;
    CRM_ID : string;
    CRM_Obrazec_Podpisan : Integer;
    CRM_Razred_ID : Integer;
    CRM_Status_Clanstva : Integer;
    Dat_Izd_Os_Dok : TDateTime;
    Dat_Velj_Os_Dok : TDateTime;
    Dat_Rojstva : TDateTime;
    Datum_Obrazec : TDateTime;
    Datum_Pristopa : TDateTime;
    Datum_Spremembe : TDateTime;
    DavcnaSt_Podjetje : string;
    Dejavnost_ID : string;
    Drzava_ID : integer;
    Drzavljan_ID : integer;
    EMail : string;
    EMSO : string;
    Fax : string;
    Gost_ID : double;
    ID_Os_Dok : string;
    Ime : string;
    Interes : Integer;
    Izd_Os_Dok : string;
    Jezik_SK : integer;
    Koriscene_Tocke : double;
    Kraj_Podjetje : string;
    Kraj_Rojstva : string;
    Kredit_Kard : string;
    Kredit_Kard_2 : string;
    Nas_Kraj : string;
    Naslov_Podjetje : string;
    Nas_Posta : string;
    Nas_Ulica : string;
    Naziv : string;
    Nivo_Clanstva : double;
    Obcina_ID : integer;
    Odstotek : double;
    Operater_Pristopa : double;
    Opomba : string;
    Opomba2 : string;
    Oseba_ID_Spremembe : integer;
    Oseba_ID_Stat : integer;
    Partner_ID : integer;
    Podjetje : string;
    Poklic_ID : string;
    Popust_ID : integer;
    Priimek : string;
    Pripadnost : string;
    PZ_Kartica : string;
    Skupaj_Tocke : double;
    Spol : string;
    Sporocila : string;
    Sporocila_Prek : string;
    Sprejet_Obrazec : string;
    Stalnost : string;
    Stan : integer;
    Stanje : double;
    Stevilo_Bivanj : integer;
    Stopnja_Izob : integer;
    Strm_Pristopa : double;
    Tel : string;
    Tel_GSM : string;
    Tip_Gost : string;
    Tip_Obrazec : string;
    Tip_Os_Dok : string;
    Tip_SLH_ID : integer;
    Tip_Specifik_ID : integer;
    Tip_Stalnosti_ID : integer;
    Titula : string;
    Vir_Pridobitve : string;
    WRM : string;
    ZZZSStev : string;
    Indeks : integer;

    procedure GenerirajNaziv;
    constructor Create(); overload;
    constructor Create(curDataset : TClientDataSet); overload;
    constructor Create(_Ime : string; _Priimek : string); overload;
    constructor Create(vhodniGost_ID : double); overload;

    function GostImaZZZSStevilko : boolean;
    function GetFieldByNameAsString(FieldName : string) : string;
    function GetFieldByNameAsVariant(FieldName : string) : Variant;
    procedure SetFieldValues(FieldName : string; Value : Variant);

    function ImaGostZZZSStevilko() : boolean;
    function ImaGostCRM() : boolean;

    procedure UpdateDBMasterRecord(Veza_ID : Integer);
    procedure DeleteDBRecord(Veza_ID : Integer);
    procedure InsertGostaVArhiv(Veza_ID : integer; Gost_ID : double; Status : string);
end;

implementation

uses
  Globals, SysUtils, Variants, AppGlob, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

constructor TGost.Create();
begin
  MasterRecord := 0;
  Gost_ID := 0;
  Ime := '';
  Naziv := '';
  GenerirajNaziv;
end;

function TGost.ImaGostZZZSStevilko() : boolean;
begin
  if(ZZZSStev <> '')
  then Result := true
  else Result := false;
end;

function TGost.ImaGostCRM() : boolean;
begin
  if(CRM = 1)
  then Result := true
  else Result := false;
end;

procedure TGost.InsertGostaVArhiv(Veza_ID : integer; Gost_ID : double; Status : string);
var InsertSQL : TFDQuery;
begin
  InsertSQL := TFDQuery.Create(nil);
  InsertSQL.ConnectionName := 'DBRECEPC';

  InsertSQL.SQL.Text := 'INSERT INTO GOST_ZDRUZITEV_BACKUP';
  InsertSQL.SQL.Append(' (ZDRUZEVANJE_OPERACIJA, ZDRUZEVANJE_VEZA_ID, ZDRUZEVANJE_DATUM,ZDRUZEVANJE_OSEBA_ID,');
  InsertSQL.SQL.Append(' GOST_ID, TIP_GOST, STALNOST, NAZIV, SPOL, DAT_ROJSTVA, EMSO, KRAJ_ROJSTVA,');
  InsertSQL.SQL.Append(' NAS_ULICA, NAS_POSTA, NAS_KRAJ, OBCINA_ID, DRZAVA_ID, PODJETJE, POKLIC_ID,');
  InsertSQL.SQL.Append(' DEJAVNOST_ID, STOPNJA_IZOB, STAN, TIP_OS_DOK, ID_OS_DOK, IZD_OS_DOK, DAT_IZD_OS_DOK,');
  InsertSQL.SQL.Append(' DAT_VELJ_OS_DOK, SPOROCILA, INTERES, OPOMBA, STEVILO_BIVANJ, TEL, FAX, EMAIL, ZZZSSTEV, TITULA,');
  InsertSQL.SQL.Append(' KREDIT_KARD, PRIPADNOST, POPUST_ID, ODSTOTEK, PRIIMEK, IME, BONUS, DRZAVLJAN_ID, NASLOV_PODJETJE, KRAJ_PODJETJE, DAVCNAST_PODJETJE, CRM_ID,');
  InsertSQL.SQL.Append(' OPOMBA2, OSEBA_ID_STAT, CRM_RAZRED_ID, DATUM_SPREMEMBE, SPREJET_OBRAZEC, DATUM_OBRAZEC, JEZIK_SK, CRM, TEL_GSM,');
  InsertSQL.SQL.Append(' STANJE, NIVO_CLANSTVA, PARTNER_ID,');
  InsertSQL.SQL.Append(' KREDIT_KARD_2, OSEBA_ID_SPREMEMBE, SPOROCILA_PREK, TIP_OBRAZEC, WRM, TIP_STALNOSTI_ID, TIP_SPECIFIK_ID, TIP_SLH_ID, INDEKS');
  if(MsSQL = false) then
  begin
    InsertSQL.SQL.Append(' ,');
    InsertSQL.SQL.Append(' PZ_KARTICA,VIR_PRIDOBITVE,STRM_PRISTOPA,OPERATER_PRISTOPA,DATUM_PRISTOPA,SKUPAJ_TOCKE,KORISCENE_TOCKE,CRM_OBRAZEC_PODPISAN,');
    InsertSQL.SQL.Append(' CRM_STATUS_CLANSTVA,CRM_DATUM_PODPISA');
  end;
  InsertSQL.SQL.Append(' )');
  InsertSQL.SQL.Append(' SELECT');
  InsertSQL.SQL.Append(' :OPERACIJA ZDRUZEVANJE_OPERACIJA, :VEZA_ID ZDRUZEVANJE_VEZA_ID, :DATUM_ZDAJ ZDRUZEVANJE_DATUM, :TEKOCI_UPORABNIK ZDRUZEVANJE_OSEBA_ID,');
  InsertSQL.SQL.Append(' GOST_ID, TIP_GOST, STALNOST, NAZIV, SPOL, DAT_ROJSTVA, EMSO, KRAJ_ROJSTVA,');
  InsertSQL.SQL.Append(' NAS_ULICA, NAS_POSTA, NAS_KRAJ, OBCINA_ID, DRZAVA_ID, PODJETJE, POKLIC_ID,');
  InsertSQL.SQL.Append(' DEJAVNOST_ID, STOPNJA_IZOB, STAN, TIP_OS_DOK, ID_OS_DOK, IZD_OS_DOK, DAT_IZD_OS_DOK,');
  InsertSQL.SQL.Append(' DAT_VELJ_OS_DOK, SPOROCILA, INTERES, OPOMBA, STEVILO_BIVANJ, TEL, FAX, EMAIL, ZZZSSTEV, TITULA,');
  InsertSQL.SQL.Append(' KREDIT_KARD, PRIPADNOST, POPUST_ID, ODSTOTEK, PRIIMEK, IME, BONUS, DRZAVLJAN_ID, NASLOV_PODJETJE, KRAJ_PODJETJE, DAVCNAST_PODJETJE, CRM_ID,');
  InsertSQL.SQL.Append(' OPOMBA2, OSEBA_ID_STAT, CRM_RAZRED_ID, DATUM_SPREMEMBE, SPREJET_OBRAZEC, DATUM_OBRAZEC, JEZIK_SK, CRM, TEL_GSM,');
  InsertSQL.SQL.Append(' STANJE, NIVO_CLANSTVA, PARTNER_ID,');
  InsertSQL.SQL.Append(' KREDIT_KARD_2, OSEBA_ID_SPREMEMBE, SPOROCILA_PREK, TIP_OBRAZEC, WRM, TIP_STALNOSTI_ID, TIP_SPECIFIK_ID, TIP_SLH_ID, INDEKS');
  if(MsSQL = false) then
  begin
    InsertSQL.SQL.Append(' ,');
    InsertSQL.SQL.Append(' PZ_KARTICA,VIR_PRIDOBITVE,STRM_PRISTOPA,OPERATER_PRISTOPA,DATUM_PRISTOPA,SKUPAJ_TOCKE,KORISCENE_TOCKE,CRM_OBRAZEC_PODPISAN,');
    InsertSQL.SQL.Append(' CRM_STATUS_CLANSTVA,CRM_DATUM_PODPISA');
  end;
  InsertSQL.SQL.Append(' FROM GOST');
  InsertSQL.SQL.Append(' WHERE GOST_ID=:GOST_ID');

  InsertSQL.ParamByName('OPERACIJA').AsString := Status;
  InsertSQL.ParamByName('VEZA_ID').AsInteger := Veza_ID;
  InsertSQL.ParamByName('DATUM_ZDAJ').AsDateTime := Now;
  InsertSQL.ParamByName('TEKOCI_UPORABNIK').AsInteger := TekocaOseba;
  InsertSQL.ParamByName('GOST_ID').AsFloat := Gost_ID;
  InsertSQL.ExecSQL;
end;

procedure TGost.DeleteDBRecord(Veza_ID : Integer);
var DeleteSQL : TFDQuery;
begin
  //Naredi BACKUP v GOST_ZDRUZEVANJE_ARHIV
  InsertGostaVArhiv(Veza_ID, Gost_ID, 'D');

  //Zbriši Record
  DeleteSQL := TFDQuery.Create(nil);
  DeleteSQL.SQL.Text := 'DELETE FROM GOST WHERE GOST_ID = :GOST_ID';
  DeleteSQL.ParamByName('GOST_ID').AsFloat := GOST_ID;

  //DeleteSQL.ExecSQL;
end;

procedure TGost.UpdateDBMasterRecord(Veza_ID : Integer);
var UpdateSQL : TFDQuery;
begin
  //Naredi BACKUP v GOST_ZDRUZEVANJE_ARHIV
  //Preveri èe sluèajno je že narejeno
  InsertGostaVArhiv(Veza_ID,Gost_ID,'U');

  //DRZAVA_ID,SPOL,EMSO,TEL,TEL_GSM,FAX,EMAIL,TITULA
  //Updataj Master Rerocrd
  UpdateSQL := TFDQuery.Create(nil);
  UpdateSQL.ConnectionName := 'DBRECEPC';
  
  UpdateSQL.SQL.Text := 'UPDATE GOST SET';
  UpdateSQL.SQL.Append(' DAT_ROJSTVA = :DAT_ROJSTVA,');
  UpdateSQL.SQL.Append(' KRAJ_ROJSTVA = :KRAJ_ROJSTVA,');
  UpdateSQL.SQL.Append(' IME = :IME,');
  UpdateSQL.SQL.Append(' PRIIMEK = :PRIIMEK,');
  UpdateSQL.SQL.Append(' NAZIV = :NAZIV,');
  UpdateSQL.SQL.Append(' NAS_KRAJ = :NAS_KRAJ,');
  UpdateSQL.SQL.Append(' NAS_POSTA = :NAS_POSTA,');
  UpdateSQL.SQL.Append(' NAS_ULICA = :NAS_ULICA,');
  UpdateSQL.SQL.Append(' OPOMBA = :OPOMBA,');
  UpdateSQL.SQL.Append(' PRIPADNOST = :PRIPADNOST,');  
  UpdateSQL.SQL.Append(' DRZAVA_ID = :DRZAVA_ID,');
  UpdateSQL.SQL.Append(' SPOL = :SPOL,');
  UpdateSQL.SQL.Append(' EMSO = :EMSO,');
  UpdateSQL.SQL.Append(' TEL = :TEL,');
  UpdateSQL.SQL.Append(' TEL_GSM = :TEL_GSM,');
  UpdateSQL.SQL.Append(' FAX = :FAX,');
  UpdateSQL.SQL.Append(' EMAIL = :EMAIL,');
  UpdateSQL.SQL.Append(' TITULA = :TITULA');
  UpdateSQL.SQL.Append(' WHERE GOST_ID = :GOST_ID');

  UpdateSQL.ParamByName('DAT_ROJSTVA').AsDateTime := DAT_ROJSTVA;
  UpdateSQL.ParamByName('KRAJ_ROJSTVA').AsString := KRAJ_ROJSTVA;
  UpdateSQL.ParamByName('IME').AsString := IME;
  UpdateSQL.ParamByName('PRIIMEK').AsString := PRIIMEK;
  UpdateSQL.ParamByName('NAZIV').AsString := NAZIV;
  UpdateSQL.ParamByName('NAS_KRAJ').AsString := NAS_KRAJ;
  UpdateSQL.ParamByName('NAS_POSTA').AsString := NAS_POSTA;
  UpdateSQL.ParamByName('NAS_ULICA').AsString := NAS_ULICA;
  UpdateSQL.ParamByName('OPOMBA').AsString := OPOMBA;
  UpdateSQL.ParamByName('PRIPADNOST').AsString := PRIPADNOST;  
  UpdateSQL.ParamByName('DRZAVA_ID').AsInteger := DRZAVA_ID;
  UpdateSQL.ParamByName('SPOL').AsString := SPOL;
  UpdateSQL.ParamByName('EMSO').AsString := EMSO;
  UpdateSQL.ParamByName('TEL').AsString := TEL;
  UpdateSQL.ParamByName('TEL_GSM').AsString := TEL_GSM;
  UpdateSQL.ParamByName('FAX').AsString := FAX;
  UpdateSQL.ParamByName('EMAIL').AsString := EMAIL;
  UpdateSQL.ParamByName('TITULA').AsString := TITULA;
  UpdateSQL.ParamByName('GOST_ID').AsFloat := GOST_ID;

  UpdateSQL.ExecSQL;
end;

procedure TGost.SetFieldValues(FieldName : string; Value : Variant);
begin
  if(FieldName = 'BONUS') then Bonus := Value
  else if(FieldName = 'CRM_DATUM_PODPISA') then CRM_Datum_Podpisa := Value
  else if(FieldName = 'CRM') then CRM := Value
  else if(FieldName = 'CRM_ID') then CRM_ID := Value
  else if(FieldName = 'CRM_OBRAZEC_PODPISAN') then CRM_Obrazec_Podpisan := Value
  else if(FieldName = 'CRM_RAZRED_ID') then CRM_Razred_ID := Value
  else if(FieldName = 'CRM_STATUS_CLANSTVA') then CRM_STATUS_CLANSTVA := Value
  else if(FieldName = 'DAT_IZD_OS_DOK') then DAT_IZD_OS_DOK := Value
  else if(FieldName = 'DAT_VELJ_OS_DOK') then DAT_IZD_OS_DOK := Value
  else if(FieldName = 'DAT_ROJSTVA') then DAT_ROJSTVA := Value
  else if(FieldName = 'DATUM_OBRAZEC') then DATUM_OBRAZEC := Value
  else if(FieldName = 'DATUM_PRISTOPA') then DATUM_PRISTOPA := Value
  //else if(FieldName = 'DATUM_SPREMEMBE') then DATUM_SPREMEMBE := Value -- ROÈNO?
  else if(FieldName = 'DAVCNAST_PODJETJE') then DAVCNAST_PODJETJE := Value
  else if(FieldName = 'DEJAVNOST_ID') then DEJAVNOST_ID := Value
  else if(FieldName = 'DRZAVA_ID') then DRZAVA_ID := Value
  else if(FieldName = 'DRZAVLJAN_ID') then DRZAVLJAN_ID := Value
  else if(FieldName = 'EMAIL') then EMail := Value
  else if(FieldName = 'EMSO') then EMSO := Value
  else if(FieldName = 'FAX') then FAX := Value
  else if(FieldName = 'GOST_ID') then GOST_ID := Value
  else if(FieldName = 'ID_OS_DOK') then ID_OS_DOK := Value
  else if(FieldName = 'IME') then Ime := Value
  else if(FieldName = 'INTERES') then INTERES := Value
  else if(FieldName = 'IZD_OS_DOK') then IZD_OS_DOK := Value
  else if(FieldName = 'JEZIK_SK') then JEZIK_SK := Value
  else if(FieldName = 'KORISCENE_TOCKE') then KORISCENE_TOCKE := Value
  else if(FieldName = 'KRAJ_PODJETJE') then KRAJ_PODJETJE := Value
  else if(FieldName = 'KRAJ_ROJSTVA') then KRAJ_ROJSTVA := Value
  else if(FieldName = 'KREDIT_KARD') then KREDIT_KARD := Value
  else if(FieldName = 'KREDIT_KARD_2') then KREDIT_KARD_2 := Value
  else if(FieldName = 'NAS_KRAJ') then NAS_KRAJ := Value
  else if(FieldName = 'NASLOV_PODJETJE') then NASLOV_PODJETJE := Value
  else if(FieldName = 'NAS_POSTA') then NAS_POSTA := Value
  else if(FieldName = 'NAS_ULICA') then NAS_ULICA := Value
  //NAZIV JE GENERIRAN NA KONCU
  else if(FieldName = 'NIVO_CLANSTVA') then NIVO_CLANSTVA := Value
  else if(FieldName = 'OBCINA_ID') then OBCINA_ID := Value
  else if(FieldName = 'ODSTOTEK') then ODSTOTEK := Value
  else if(FieldName = 'OPERATER_PRISTOPA') then OPERATER_PRISTOPA := Value
  else if(FieldName = 'OPOMBA') then OPOMBA := Value
  else if(FieldName = 'OPOMBA2') then OPOMBA2 := Value
  //else if(FieldName = 'OSEBA_ID_SPREMEMBE') then OSEBA_ID_SPREMEMBE := Value -- roèno?
  else if(FieldName = 'OSEBA_ID_STAT') then OSEBA_ID_STAT := Value
  else if(FieldName = 'PARTNER_ID') then PARTNER_ID := Value
  else if(FieldName = 'PODJETJE') then PODJETJE := Value
  else if(FieldName = 'POKLIC_ID') then POKLIC_ID := Value
  else if(FieldName = 'POPUST_ID') then POPUST_ID := Value
  else if(FieldName = 'PRIIMEK') then PRIIMEK := Value
  else if(FieldName = 'PRIPADNOST') then PRIPADNOST := Value
  else if(FieldName = 'PZ_KARTICA') then PZ_KARTICA := Value
  else if(FieldName = 'SKUPAJ_TOCKE') then SKUPAJ_TOCKE := Value
  else if(FieldName = 'SPOL') then SPOL := Value
  else if(FieldName = 'SPOROCILA') then SPOROCILA := Value
  else if(FieldName = 'SPOROCILA_PREK') then SPOROCILA_PREK := Value
  else if(FieldName = 'SPREJET_OBRAZEC') then SPREJET_OBRAZEC := Value
  else if(FieldName = 'STALNOST') then STALNOST := Value
  else if(FieldName = 'STAN') then STAN := Value
  else if(FieldName = 'STANJE') then STANJE := Value
  else if(FieldName = 'STEVILO_BIVANJ') then STEVILO_BIVANJ := Value
  else if(FieldName = 'STOPNJA_IZOB') then STOPNJA_IZOB := Value
  else if(FieldName = 'STRM_PRISTOPA') then STRM_PRISTOPA := Value
  else if(FieldName = 'TEL') then TEL := Value
  else if(FieldName = 'TEL_GSM') then TEL_GSM := Value
  else if(FieldName = 'TIP_GOST') then TIP_GOST := Value
  else if(FieldName = 'TIP_OBRAZEC') then TIP_OBRAZEC := Value
  else if(FieldName = 'TIP_OS_DOK') then TIP_OS_DOK := Value
  else if(FieldName = 'TIP_SLH_ID') then TIP_SLH_ID := Value
  else if(FieldName = 'TIP_SPECIFIK_ID') then TIP_SPECIFIK_ID := Value
  else if(FieldName = 'TIP_STALNOSTI_ID') then TIP_STALNOSTI_ID := Value
  else if(FieldName = 'TITULA') then TITULA := Value
  else if(FieldName = 'VIR_PRIDOBITVE') then VIR_PRIDOBITVE := Value
  else if(FieldName = 'WRM') then WRM := Value
  else if(FieldName = 'ZZZSSTEV') then ZZZSStev := Value
  else if(FieldName = 'INDEKS') then INDEKS := Value;

  GenerirajNaziv;
end;

constructor TGost.Create(vhodniGost_ID : double);
var Query : TFDQuery;
begin
    MasterRecord := 0;
    
    Query := TFDQuery.Create(nil);
    Query.ConnectionName := 'DBRECEPC';
    Query.SQL.Text := 'SELECT * FROM GOST WHERE GOST_ID = :GOST_ID';
    Query.ParamByName('GOST_ID').AsFloat := vhodniGost_ID;
    Query.Open;

    Bonus := Query.FieldByName('BONUS').AsFloat;
    CRM := Query.FieldByName('CRM').AsInteger;
    CRM_ID := Query.FieldByName('CRM_ID').AsString;
    CRM_Razred_ID := Query.FieldByName('CRM_RAZRED_ID').AsInteger;
    Dat_Izd_Os_Dok := Query.FieldByName('DAT_IZD_OS_DOK').AsDateTime;
    Dat_Velj_Os_Dok := Query.FieldByName('DAT_VELJ_OS_DOK').AsDateTime;
    Dat_Rojstva := Query.FieldByName('DAT_ROJSTVA').AsDateTime;
    Datum_Obrazec := Query.FieldByName('DATUM_OBRAZEC').AsDateTime;
    Datum_Spremembe := Query.FieldByName('DATUM_SPREMEMBE').AsDateTime;
    DavcnaSt_Podjetje := Query.FieldByName('DAVCNAST_PODJETJE').AsString;
    Dejavnost_ID := Query.FieldByName('DEJAVNOST_ID').AsString;
    Drzava_ID := Query.FieldByName('DRZAVA_ID').AsInteger;
    Drzavljan_ID := Query.FieldByName('DRZAVLJAN_ID').AsInteger;
    EMail := Query.FieldByName('EMAIL').AsString;
    EMSO := Query.FieldByName('EMSO').AsString;
    Fax := Query.FieldByName('FAX').AsString;
    Gost_ID := Query.FieldByName('GOST_ID').AsFloat;
    ID_Os_Dok := Query.FieldByName('ID_OS_DOK').AsString;
    Ime := Query.FieldByName('IME').AsString;
    Interes := Query.FieldByName('INTERES').AsInteger;
    Izd_Os_Dok := Query.FieldByName('IZD_OS_DOK').AsString;
    Jezik_SK := Query.FieldByName('JEZIK_SK').AsInteger;
    Kraj_Podjetje := Query.FieldByName('KRAJ_PODJETJE').AsString;
    Kraj_Rojstva := Query.FieldByName('KRAJ_ROJSTVA').AsString;
    Kredit_Kard := Query.FieldByName('KREDIT_KARD').AsString;
    Kredit_Kard_2 := Query.FieldByName('KREDIT_KARD_2').AsString;
    Nas_Kraj := Query.FieldByName('NAS_KRAJ').AsString;
    Naslov_Podjetje := Query.FieldByName('NASLOV_PODJETJE').AsString;
    Nas_Posta := Query.FieldByName('NAS_POSTA').AsString;
    Nas_Ulica := Query.FieldByName('NAS_ULICA').AsString;
    Naziv := Query.FieldByName('NAZIV').AsString;
    Nivo_Clanstva := Query.FieldByName('NIVO_CLANSTVA').AsFloat;
    Obcina_ID := Query.FieldByName('OBCINA_ID').AsInteger;
    Odstotek := Query.FieldByName('ODSTOTEK').AsFloat;

    Opomba := Query.FieldByName('OPOMBA').AsString;
    Opomba2 := Query.FieldByName('OPOMBA2').AsString;
    Oseba_ID_Spremembe := Query.FieldByName('OSEBA_ID_SPREMEMBE').AsInteger;
    Oseba_ID_Stat := Query.FieldByName('OSEBA_ID_STAT').AsInteger;
    Partner_ID := Query.FieldByName('PARTNER_ID').AsInteger;
    Podjetje := Query.FieldByName('PODJETJE').AsString;
    Poklic_ID := Query.FieldByName('POKLIC_ID').AsString;
    Popust_ID := Query.FieldByName('POPUST_ID').AsInteger;
    Priimek := Query.FieldByName('PRIIMEK').AsString;
    Pripadnost := Query.FieldByName('PRIPADNOST').AsString;
    Spol := Query.FieldByName('SPOL').AsString;
    Sporocila := Query.FieldByName('SPOROCILA').AsString;
    Sporocila_Prek := Query.FieldByName('SPOROCILA_PREK').AsString;
    Sprejet_Obrazec := Query.FieldByName('SPREJET_OBRAZEC').AsString;
    Stalnost := Query.FieldByName('STALNOST').AsString;
    Stan := Query.FieldByName('STAN').AsInteger;
    Stanje := Query.FieldByName('STANJE').AsFloat;
    Stevilo_Bivanj := Query.FieldByName('STEVILO_BIVANJ').AsInteger;
    Stopnja_Izob := Query.FieldByName('STOPNJA_IZOB').AsInteger;
    Tel := Query.FieldByName('TEL').AsString;
    Tel_GSM := Query.FieldByName('TEL_GSM').AsString;
    Tip_Gost := Query.FieldByName('TIP_GOST').AsString;
    Tip_Obrazec := Query.FieldByName('TIP_OBRAZEC').AsString;
    Tip_Os_Dok := Query.FieldByName('TIP_OS_DOK').AsString;
    Tip_SLH_ID := Query.FieldByName('TIP_SLH_ID').AsInteger;
    Tip_Specifik_ID := Query.FieldByName('TIP_SPECIFIK_ID').AsInteger;
    Tip_Stalnosti_ID := Query.FieldByName('TIP_STALNOSTI_ID').AsInteger;
    Titula := Query.FieldByName('TITULA').AsString;
    WRM := Query.FieldByName('WRM').AsString;
    ZZZSStev := Query.FieldByName('ZZZSSTEV').AsString;
    Indeks := Query.FieldByName('INDEKS').AsInteger;

    if(MsSQL = false) then
    begin
      CRM_Datum_Podpisa := Query.FieldByName('CRM_Datum_Podpisa').AsDateTime;
      CRM_Obrazec_Podpisan := Query.FieldByName('CRM_OBRAZEC_PODPISAN').AsInteger;
      CRM_Status_Clanstva := Query.FieldByName('CRM_STATUS_CLANSTVA').AsInteger;
      Datum_Pristopa := Query.FieldByName('DATUM_PRISTOPA').AsDateTime;
      Koriscene_Tocke := Query.FieldByName('KORISCENE_TOCKE').AsFloat;
      PZ_Kartica := Query.FieldByName('PZ_KARTICA').AsString;
      Operater_Pristopa := Query.FieldByName('OPERATER_PRISTOPA').AsFloat;
      Strm_Pristopa := Query.FieldByName('STRM_PRISTOPA').AsFloat;
      Skupaj_Tocke := Query.FieldByName('SKUPAJ_TOCKE').AsFloat;
      Vir_Pridobitve := Query.FieldByName('VIR_PRIDOBITVE').AsString;
    end;

    Query.Close;
    Query.Free;
end;

constructor TGost.Create(curDataset : TClientDataSet);
begin
    MasterRecord := 0;
    
    Bonus := curDataset.FieldByName('BONUS').AsFloat;
    CRM := curDataset.FieldByName('CRM').AsInteger;
    CRM_ID := curDataset.FieldByName('CRM_ID').AsString;
    CRM_Razred_ID := curDataset.FieldByName('CRM_RAZRED_ID').AsInteger;
    Dat_Izd_Os_Dok := curDataset.FieldByName('DAT_IZD_OS_DOK').AsDateTime;
    Dat_Velj_Os_Dok := curDataset.FieldByName('DAT_VELJ_OS_DOK').AsDateTime;
    Dat_Rojstva := curDataset.FieldByName('DAT_ROJSTVA').AsDateTime;
    Datum_Obrazec := curDataset.FieldByName('DATUM_OBRAZEC').AsDateTime;
    Datum_Spremembe := curDataset.FieldByName('DATUM_SPREMEMBE').AsDateTime;
    DavcnaSt_Podjetje := curDataset.FieldByName('DAVCNAST_PODJETJE').AsString;
    Dejavnost_ID := curDataset.FieldByName('DEJAVNOST_ID').AsString;
    Drzava_ID := curDataset.FieldByName('DRZAVA_ID').AsInteger;
    Drzavljan_ID := curDataset.FieldByName('DRZAVLJAN_ID').AsInteger;
    EMail := curDataset.FieldByName('EMAIL').AsString;
    EMSO := curDataset.FieldByName('EMSO').AsString;
    Fax := curDataset.FieldByName('FAX').AsString;
    Gost_ID := curDataset.FieldByName('GOST_ID').AsFloat;
    ID_Os_Dok := curDataset.FieldByName('ID_OS_DOK').AsString;
    Ime := curDataset.FieldByName('IME').AsString;
    Interes := curDataset.FieldByName('INTERES').AsInteger;
    Izd_Os_Dok := curDataset.FieldByName('IZD_OS_DOK').AsString;
    Jezik_SK := curDataset.FieldByName('JEZIK_SK').AsInteger;
    Kraj_Podjetje := curDataset.FieldByName('KRAJ_PODJETJE').AsString;
    Kraj_Rojstva := curDataset.FieldByName('KRAJ_ROJSTVA').AsString;
    Kredit_Kard := curDataset.FieldByName('KREDIT_KARD').AsString;
    Kredit_Kard_2 := curDataset.FieldByName('KREDIT_KARD_2').AsString;
    Nas_Kraj := curDataset.FieldByName('NAS_KRAJ').AsString;
    Naslov_Podjetje := curDataset.FieldByName('NASLOV_PODJETJE').AsString;
    Nas_Posta := curDataset.FieldByName('NAS_POSTA').AsString;
    Nas_Ulica := curDataset.FieldByName('NAS_ULICA').AsString;
    Naziv := curDataset.FieldByName('NAZIV').AsString;
    Nivo_Clanstva := curDataset.FieldByName('NIVO_CLANSTVA').AsFloat;
    Obcina_ID := curDataset.FieldByName('OBCINA_ID').AsInteger;
    Odstotek := curDataset.FieldByName('ODSTOTEK').AsFloat;

    Opomba := curDataset.FieldByName('OPOMBA').AsString;
    Opomba2 := curDataset.FieldByName('OPOMBA2').AsString;
    Oseba_ID_Spremembe := curDataset.FieldByName('OSEBA_ID_SPREMEMBE').AsInteger;
    Oseba_ID_Stat := curDataset.FieldByName('OSEBA_ID_STAT').AsInteger;
    Partner_ID := curDataset.FieldByName('PARTNER_ID').AsInteger;
    Podjetje := curDataset.FieldByName('PODJETJE').AsString;
    Poklic_ID := curDataset.FieldByName('POKLIC_ID').AsString;
    Popust_ID := curDataset.FieldByName('POPUST_ID').AsInteger;
    Priimek := curDataset.FieldByName('PRIIMEK').AsString;
    Pripadnost := curDataset.FieldByName('PRIPADNOST').AsString;
    Spol := curDataset.FieldByName('SPOL').AsString;
    Sporocila := curDataset.FieldByName('SPOROCILA').AsString;
    Sporocila_Prek := curDataset.FieldByName('SPOROCILA_PREK').AsString;
    Sprejet_Obrazec := curDataset.FieldByName('SPREJET_OBRAZEC').AsString;
    Stalnost := curDataset.FieldByName('STALNOST').AsString;
    Stan := curDataset.FieldByName('STAN').AsInteger;
    Stanje := curDataset.FieldByName('STANJE').AsFloat;
    Stevilo_Bivanj := curDataset.FieldByName('STEVILO_BIVANJ').AsInteger;
    Stopnja_Izob := curDataset.FieldByName('STOPNJA_IZOB').AsInteger;
    Tel := curDataset.FieldByName('TEL').AsString;
    Tel_GSM := curDataset.FieldByName('TEL_GSM').AsString;
    Tip_Gost := curDataset.FieldByName('TIP_GOST').AsString;
    Tip_Obrazec := curDataset.FieldByName('TIP_OBRAZEC').AsString;
    Tip_Os_Dok := curDataset.FieldByName('TIP_OS_DOK').AsString;
    Tip_SLH_ID := curDataset.FieldByName('TIP_SLH_ID').AsInteger;
    Tip_Specifik_ID := curDataset.FieldByName('TIP_SPECIFIK_ID').AsInteger;
    Tip_Stalnosti_ID := curDataset.FieldByName('TIP_STALNOSTI_ID').AsInteger;
    Titula := curDataset.FieldByName('TITULA').AsString;
    WRM := curDataset.FieldByName('WRM').AsString;
    ZZZSStev := curDataset.FieldByName('ZZZSSTEV').AsString;
    Indeks := curDataset.FieldByName('INDEKS').AsInteger;

    if(MsSQL = false) then
    begin
      CRM_Datum_Podpisa := curDataset.FieldByName('CRM_Datum_Podpisa').AsDateTime;
      CRM_Obrazec_Podpisan := curDataset.FieldByName('CRM_OBRAZEC_PODPISAN').AsInteger;
      CRM_Status_Clanstva := curDataset.FieldByName('CRM_STATUS_CLANSTVA').AsInteger;
      Datum_Pristopa := curDataset.FieldByName('DATUM_PRISTOPA').AsDateTime;
      Koriscene_Tocke := curDataset.FieldByName('KORISCENE_TOCKE').AsFloat;
      PZ_Kartica := curDataset.FieldByName('PZ_KARTICA').AsString;
      Strm_Pristopa := curDataset.FieldByName('STRM_PRISTOPA').AsFloat;
      Operater_Pristopa := curDataset.FieldByName('OPERATER_PRISTOPA').AsFloat;
      Skupaj_Tocke := curDataset.FieldByName('SKUPAJ_TOCKE').AsFloat;
      Vir_Pridobitve := curDataset.FieldByName('VIR_PRIDOBITVE').AsString;
    end;
end;

function TGost.GetFieldByNameAsVariant(FieldName : string) : Variant;
begin
  if(FieldName = 'BONUS') then Result := Bonus
  else if(FieldName = 'CRM') then Result := CRM
  else if(FieldName = 'CRM_DATUM_PODPISA') then Result := CRM_Datum_Podpisa
  else if(FieldName = 'CRM_ID') then Result := CRM_ID
  else if(FieldName = 'CRM_OBRAZEC_PODPISAN') then Result := CRM_Obrazec_Podpisan
  else if(FieldName = 'CRM_RAZRED_ID') then Result := CRM_Razred_ID
  else if(FieldName = 'CRM_STATUS_CLANSTVA') then Result := CRM_Status_Clanstva
  else if(FieldName = 'DAT_IZD_OS_DOK') then Result := Dat_Izd_Os_Dok
  else if(FieldName = 'DAT_VELJ_OS_DOK') then Result := Dat_Velj_Os_Dok
  else if(FieldName = 'DAT_ROJSTVA') then Result := Dat_Rojstva
  else if(FieldName = 'DATUM_OBRAZEC') then Result := Datum_Obrazec
  else if(FieldName = 'DATUM_PRISTOPA') then Result := Datum_Pristopa
  else if(FieldName = 'DATUM_SPREMEMBE') then Result := Datum_Spremembe
  else if(FieldName = 'DAVCNAST_PODJETJE') then Result := DavcnaSt_Podjetje
  else if(FieldName = 'DEJAVNOST_ID') then Result := Dejavnost_ID
  else if(FieldName = 'DRZAVA_ID') then Result := Drzava_ID
  else if(FieldName = 'DRZAVLJAN_ID') then Result := Drzavljan_ID
  else if(FieldName = 'EMAIL') then Result := EMail
  else if(FieldName = 'EMSO') then Result := EMSO
  else if(FieldName = 'FAX') then Result := Fax
  else if(FieldName = 'GOST_ID') then Result := Gost_ID
  else if(FieldName = 'IME') then Result := Ime
  else if(FieldName = 'INTERES') then Result := Interes
  else if(FieldName = 'IZD_OS_DOK') then Result := Izd_Os_Dok
  else if(FieldName = 'JEZIK_SK') then Result := Jezik_SK
  else if(FieldName = 'KORISCENE_TOCKE') then Result := Koriscene_Tocke
  else if(FieldName = 'KRAJ_PODJETJE') then Result := KRAJ_PODJETJE
  else if(FieldName = 'KRAJ_ROJSTVA') then Result := KRAJ_ROJSTVA
  else if(FieldName = 'KREDIT_KARD') then Result := KREDIT_KARD
  else if(FieldName = 'KREDIT_KARD_2') then Result := KREDIT_KARD_2
  else if(FieldName = 'NAS_KRAJ') then Result := NAS_KRAJ
  else if(FieldName = 'NASLOV_PODJETJE') then Result := NASLOV_PODJETJE
  else if(FieldName = 'NAS_POSTA') then Result := NAS_POSTA
  else if(FieldName = 'NAS_ULICA') then Result := NAS_ULICA
  else if(FieldName = 'NAZIV') then Result := NAZIV
  else if(FieldName = 'NIVO_CLANSTVA') then Result := NIVO_CLANSTVA
  else if(FieldName = 'OBCINA_ID') then Result := OBCINA_ID
  else if(FieldName = 'ODSTOTEK') then Result := ODSTOTEK
  else if(FieldName = 'OPERATER_PRISTOPA') then Result := OPERATER_PRISTOPA
  else if(FieldName = 'OPOMBA') then Result := OPOMBA
  else if(FieldName = 'OPOMBA2') then Result := OPOMBA2
  else if(FieldName = 'OSEBA_ID_SPREMEMBE') then Result := OSEBA_ID_SPREMEMBE
  else if(FieldName = 'OSEBA_ID_STAT') then Result := OSEBA_ID_STAT
  else if(FieldName = 'PARTNER_ID') then Result := PARTNER_ID
  else if(FieldName = 'PODJETJE') then Result := PODJETJE
  else if(FieldName = 'POKLIC_ID') then Result := POKLIC_ID
  else if(FieldName = 'POPUST_ID') then Result := POPUST_ID
  else if(FieldName = 'PRIIMEK') then Result := PRIIMEK
  else if(FieldName = 'PRIPADNOST') then Result := PRIPADNOST
  else if(FieldName = 'PZ_KARTICA') then Result := PZ_KARTICA
  else if(FieldName = 'SKUPAJ_TOCKE') then Result := SKUPAJ_TOCKE
  else if(FieldName = 'SPOL') then Result := SPOL
  else if(FieldName = 'SPOROCILA') then Result := SPOROCILA
  else if(FieldName = 'SPOROCILA_PREK') then Result := SPOROCILA_PREK
  else if(FieldName = 'SPREJET_OBRAZEC') then Result := SPREJET_OBRAZEC
  else if(FieldName = 'STALNOST') then Result := STALNOST
  else if(FieldName = 'STAN') then Result := STAN
  else if(FieldName = 'STANJE') then Result := STANJE
  else if(FieldName = 'STEVILO_BIVANJ') then Result := STEVILO_BIVANJ
  else if(FieldName = 'STOPNJA_IZOB') then Result := STOPNJA_IZOB
  else if(FieldName = 'STRM_PRISTOPA') then Result := STRM_PRISTOPA
  else if(FieldName = 'TEL') then Result := TEL
  else if(FieldName = 'TEL_GSM') then Result := TEL_GSM
  else if(FieldName = 'TIP_GOST') then Result := TIP_GOST
  else if(FieldName = 'TIP_OBRAZEC') then Result := TIP_OBRAZEC
  else if(FieldName = 'TIP_OS_DOK') then Result := TIP_OS_DOK
  else if(FieldName = 'TIP_SLH_ID') then Result := TIP_SLH_ID
  else if(FieldName = 'TIP_SPECIFIK_ID') then Result := TIP_SPECIFIK_ID
  else if(FieldName = 'TIP_STALNOSTI_ID') then Result := TIP_STALNOSTI_ID
  else if(FieldName = 'TITULA') then Result := TITULA
  else if(FieldName = 'VIR_PRIDOBITVE') then Result := VIR_PRIDOBITVE
  else if(FieldName = 'WRM') then Result := WRM
  else if(FieldName = 'ZZZSSTEV') then Result := ZZZSSTEV
  else if(FieldName = 'INDEKS') then Result := Indeks
  else Result := null;
end;

function TGost.GetFieldByNameAsString(FieldName : string) : string;
begin
  if(FieldName = 'BONUS') then Result := FloatToStr(Bonus)
  else if(FieldName = 'CRM') then Result := IntToStr(CRM)
  else if(FieldName = 'CRM_DATUM_PODPISA') then Result := FormatDateTime('dd.mi.yyyy',CRM_Datum_Podpisa)
  else if(FieldName = 'CRM_ID') then Result := CRM_ID
  else if(FieldName = 'CRM_OBRAZEC_PODPISAN') then Result := IntToStr(CRM_OBRAZEC_PODPISAN)
  else if(FieldName = 'CRM_RAZRED_ID') then Result := IntToStr(CRM_Razred_ID)
  else if(FieldName = 'CRM_STATUS_CLANSTVA') then Result := IntToStr(CRM_Status_Clanstva)
  else if(FieldName = 'DAT_IZD_OS_DOK') then Result := FormatDateTime('dd.mm.yyyy',Dat_Izd_Os_Dok)
  else if(FieldName = 'DAT_VELJ_OS_DOK') then Result := FormatDateTime('dd.mm.yyyy',Dat_Velj_Os_Dok)
  else if(FieldName = 'DAT_ROJSTVA') then Result := FormatDateTime('dd.mm.yyyy',Dat_Rojstva)
  else if(FieldName = 'DATUM_OBRAZEC') then Result := FormatDateTime('dd.mm.yyyy',Datum_Obrazec)
  else if(FieldName = 'DATUM_PRISTOPA') then Result := FormatDateTime('dd.mm.yyyy',Datum_Pristopa)
  else if(FieldName = 'DATUM_SPREMEMBE') then Result := FormatDateTime('dd.mm.yyyy',Datum_Spremembe)
  else if(FieldName = 'DAVCNAST_PODJETJE') then Result := DavcnaSt_Podjetje
  else if(FieldName = 'DEJAVNOST_ID') then Result := Dejavnost_ID
  else if(FieldName = 'DRZAVA_ID') then Result := IntToStr(Drzava_ID)
  else if(FieldName = 'DRZAVLJAN_ID') then Result := IntToStr(Drzavljan_ID)
  else if(FieldName = 'EMAIL') then Result := EMail
  else if(FieldName = 'EMSO') then Result := EMSO
  else if(FieldName = 'FAX') then Result := Fax
  else if(FieldName = 'GOST_ID') then Result := FloatToStr(Gost_ID)
  else if(FieldName = 'IME') then Result := Ime
  else if(FieldName = 'INTERES') then Result := IntToStr(Interes)
  else if(FieldName = 'IZD_OS_DOK') then Result := Izd_Os_Dok
  else if(FieldName = 'JEZIK_SK') then Result := IntToStr(Jezik_SK)
  else if(FieldName = 'KORISCENE_TOCKE') then Result := FloatToStr(Koriscene_Tocke)
  else if(FieldName = 'KRAJ_PODJETJE') then Result := KRAJ_PODJETJE
  else if(FieldName = 'KRAJ_ROJSTVA') then Result := KRAJ_ROJSTVA
  else if(FieldName = 'KREDIT_KARD') then Result := KREDIT_KARD
  else if(FieldName = 'KREDIT_KARD_2') then Result := KREDIT_KARD_2
  else if(FieldName = 'NAS_KRAJ') then Result := NAS_KRAJ
  else if(FieldName = 'NASLOV_PODJETJE') then Result := NASLOV_PODJETJE
  else if(FieldName = 'NAS_POSTA') then Result := NAS_POSTA
  else if(FieldName = 'NAS_ULICA') then Result := NAS_ULICA
  else if(FieldName = 'NAZIV') then Result := NAZIV
  else if(FieldName = 'NIVO_CLANSTVA') then Result := FloatToStr(NIVO_CLANSTVA)
  else if(FieldName = 'OBCINA_ID') then Result := IntToStr(OBCINA_ID)
  else if(FieldName = 'ODSTOTEK') then Result := FloatToStr(ODSTOTEK)
  else if(FieldName = 'OPERATER_PRISTOPA') then Result := FloatToStr(OPERATER_PRISTOPA)
  else if(FieldName = 'OPOMBA') then Result := OPOMBA
  else if(FieldName = 'OPOMBA2') then Result := OPOMBA2
  else if(FieldName = 'OSEBA_ID_SPREMEMBE') then Result := IntToStr(OSEBA_ID_SPREMEMBE)
  else if(FieldName = 'OSEBA_ID_STAT') then Result := IntToStr(OSEBA_ID_STAT)
  else if(FieldName = 'PARTNER_ID') then Result := IntToStr(PARTNER_ID)
  else if(FieldName = 'PODJETJE') then Result := PODJETJE
  else if(FieldName = 'POKLIC_ID') then Result := POKLIC_ID
  else if(FieldName = 'POPUST_ID') then Result := IntToStr(POPUST_ID)
  else if(FieldName = 'PRIIMEK') then Result := PRIIMEK
  else if(FieldName = 'PRIPADNOST') then Result := PRIPADNOST
  else if(FieldName = 'PZ_KARTICA') then Result := PZ_KARTICA
  else if(FieldName = 'SKUPAJ_TOCKE') then Result := FloatToStr(SKUPAJ_TOCKE)
  else if(FieldName = 'SPOL') then Result := SPOL
  else if(FieldName = 'SPOROCILA') then Result := SPOROCILA
  else if(FieldName = 'SPOROCILA_PREK') then Result := SPOROCILA_PREK
  else if(FieldName = 'SPREJET_OBRAZEC') then Result := SPREJET_OBRAZEC
  else if(FieldName = 'STALNOST') then Result := STALNOST
  else if(FieldName = 'STAN') then Result := IntToStr(STAN)
  else if(FieldName = 'STANJE') then Result := FloatToStr(STANJE)
  else if(FieldName = 'STEVILO_BIVANJ') then Result := IntToStr(STEVILO_BIVANJ)
  else if(FieldName = 'STOPNJA_IZOB') then Result := IntToStr(STOPNJA_IZOB)
  else if(FieldName = 'STRM_PRISTOPA') then Result := FloatToStr(STRM_PRISTOPA)
  else if(FieldName = 'TEL') then Result := TEL
  else if(FieldName = 'TEL_GSM') then Result := TEL_GSM
  else if(FieldName = 'TIP_GOST') then Result := TIP_GOST
  else if(FieldName = 'TIP_OBRAZEC') then Result := TIP_OBRAZEC
  else if(FieldName = 'TIP_OS_DOK') then Result := TIP_OS_DOK
  else if(FieldName = 'TIP_SLH_ID') then Result := IntToStr(TIP_SLH_ID)
  else if(FieldName = 'TIP_SPECIFIK_ID') then Result := IntToStr(TIP_SPECIFIK_ID)
  else if(FieldName = 'TIP_STALNOSTI_ID') then Result := IntToStr(TIP_STALNOSTI_ID)
  else if(FieldName = 'TITULA') then Result := TITULA
  else if(FieldName = 'VIR_PRIDOBITVE') then Result := VIR_PRIDOBITVE
  else if(FieldName = 'WRM') then Result := WRM
  else if(FieldName = 'ZZZSSTEV') then Result := ZZZSSTEV
  else if(FieldName = 'INDEKS') then Result := IntToStr(Indeks)
  else Result := null;
end;

function TGost.GostImaZZZSStevilko : boolean;
begin
  if(ZZZSStev = '')
  then Result := false
  else Result := true;
end;

constructor TGost.Create(_Ime : string; _Priimek : string);
begin
  MasterRecord := 0;
  Ime := _Ime;
  Naziv := _Priimek;
  GenerirajNaziv;
end;
{
procedure TSkupinaGostov.Add(curGost: TGost);
begin
  Gosti.Add(curGost);
end;
 }
procedure TGost.GenerirajNaziv;
begin
  Naziv := Priimek + ' ' + Ime;
end;


end.
