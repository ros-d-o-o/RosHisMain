unit DataROpomba;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.dateutils, System.Variants, Vcl.Dialogs, Generics.Collections, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf;

type
  TOpombeInputIDs = record
    IzvorOpombe : Integer;        // Izvor opombe - Glej tabelo HIS_IZVOR_OPOMBE
    ID: Integer;
    ID1: Integer;
  end;

type
  TOpombeParameters = record
    PrivzetiIzvorZaDodajanje: Integer; // Nastavitev privzetega izvora za dodajanje. Èe ni definiran bo vzel prvega iz seznama.
    LocenTabStopZaOpombe: Boolean; // Èe pride focus na eno kontrolo iz opombe potem deluje tab stop med kontrolami na opombah.
    DovoliDodajanjeZaRazlicneIzvore: Boolean; // Èe želimo dodajati opombe za veè razliènih izvorov potem nastavimo na TRUE (Privzeto FALSE)

    Dovoljenje_Urejanje: Boolean;  // Ali ima upobnik dovoljenje za urejanje opombe - prioriteta
    Dovoljenje_Brisanje: Boolean;  // Ali ima upobnik dovoljenje za brisanje opombe - prioriteta
    Dovoljenje_UrejanjeVseh: Boolean;  // Ali ima upobnik dovoljenje za urejanje vseh opomb - prioriteta
    Dovoljenje_TekocaOseba: Integer;   // Oseba, ki je (bo) dodala opombo
    Dovoljenje_FunkcijaPrejemnikaAlarma: string; // Uporabljeno pri izbiri prejemnikov alarma. Uporabnik mora imet nastavljeno funkcijo. Privzeto: '12,42'

    Pogled_ExtendedOpobe: Boolean;        // Razširjen model opombe (Sava) z delovnimi nalogi, prejemniki,
    Pogled_FilterPoIzvoru: Boolean;        // Combo z izvori opombe. Videm je samo èe je veè kot en izvor
    Pogled_FilterPoIzvoruPrivzeto: Integer; // Default izvor opombe
    Pogled_FilterPoTipu: Boolean;          // Combo z naštetimi prejemniki alarma
    Pogled_FilterPoTipuPrivzeto: Integer;  // Default prejemnik alarma
    Pogled_DatumVnosaDanesMinusDni: Boolean;         // Ali je viden panel Danes - dni
    Pogled_DatumVnosaDanesMinusDniStevilo: Integer;  // Vidne bodo opombe kjer je datum vnosa danes minus Stevilo dni
    Pogled_OmogociZgoscenPogled: Boolean;  // Ali dovolimo, da si uporabnik lahko nastavi zgošèen pogled
    Pogled_ZgoscenPogledPrivzeto: Boolean; // Omogoèi kljukico Zgošèen pogled

    STRM_SamoDoloceneDestinacije: string;
    STRM_RecepZdravParameter: string;
    STRM_TekociObrat: Integer;

    Kontrola_firma: Boolean; // Parameter iz INIja
    Firma_obrat: Integer; // Parameter iz INIja
    procedure InicijalizacijaParametrov;
  end;

type
  TdmROpombe = class(TDataModule)
    sqlHISOpomba: TFDQuery;
    dsHISOpomba: TDataSource;
    sqlOpombeTipiPrejemniki: TFDQuery;
    dsOpombeTipiPrejemniki: TDataSource;
    sqlOpombeTipiPrejemnikiAI: TFloatField;
    sqlOpombeTipiPrejemnikiTIP_ID: TFloatField;
    sqlOpombeTipi: TFDQuery;
    dsOpombeTipi: TDataSource;
    sqlOpombeTipiTIP_ID: TFloatField;
    sqlOpombeTipiNAZIV: TStringField;
    sqlHISOpombaZA_STRM_ID: TFloatField;
    sqlHISOpombaZA_BRANJE: TFloatField;
    sqlHISOpombaV_UPORABI: TFloatField;
    sqlHISOpombaOSEBA_ID: TFloatField;
    sqlHISOpombaKOLICINA: TFloatField;
    sqlHISOpombaIZVOR_ID: TFloatField;
    sqlHISOpombaID_D: TFloatField;
    sqlHISOpombaID: TFloatField;
    sqlHISOpombaDATUM_VPISA: TDateTimeField;
    sqlHISOpombaDATUM_VELJ_OD: TDateTimeField;
    sqlHISOpombaDATUM_VELJ_DO: TDateTimeField;
    sqlHISOpombaDATUM_SPREMEMBE: TDateTimeField;
    sqlHISOpombaCENA: TFloatField;
    sqlHISOpombaALARM_PREJEMNIK: TStringField;
    sqlHISOpombaALARM_DATUM: TDateTimeField;
    sqlHISOpombaAI: TFloatField;
    sqlAI: TFDQuery;
    sqlKombinacijeOpombeTipi: TFDQuery;
    dsKombinacijeOpombeTipi: TDataSource;
    sqlHISOpombaNAZIV_OSEBA: TStringField;
    sqlHISOpombaALARM_STATUS_OPIS: TStringField;
    sqlHISOpombaSTR_MESTO_NAZIV: TStringField;
    sqlHISOpombaALARM_STATUS: TFloatField;
    sqlHISOpombaTIP_ID: TFloatField;
    sqlKombinacijeOpombeTipiAI: TFloatField;
    sqlKombinacijeOpombeTipiTIP_ID: TFloatField;
    sqlHISOpombaOPOMBA: TMemoField;
    sqlSTRM: TFDQuery;
    dsSTRM: TDataSource;
    sqlSTRMSTR_MESTO_ID: TFloatField;
    sqlSTRMNAZIV: TStringField;
    sqlSelectedOpombeTipiAll: TFDQuery;
    FloatField13: TFloatField;
    StringField3: TStringField;
    dsSelectedOpombeTipiAll: TDataSource;
    sqlSelectedOpombeTipi: TFDQuery;
    FloatField14: TFloatField;
    StringField4: TStringField;
    dsSelectedOpombeTipi: TDataSource;
    sqlHISOpombaSPREMENIL_OSEBA_ID: TFloatField;
    sqlHISOpombaSPREMENIL_NAZIV: TStringField;
    sqlHISOpombaNAZIV_IZVOR: TStringField;
    sqlHISOpombaIZVOR_BARVA: TFloatField;
    sqlVir: TFDQuery;
    dsVir: TDataSource;
    sqlVirIZVOR_ID: TFloatField;
    sqlVirNAZIV: TStringField;
    sqlVirBARVA: TFloatField;
    sqlVirAll: TFDQuery;
    FloatField1: TFloatField;
    StringField1: TStringField;
    FloatField2: TFloatField;
    dsVirAll: TDataSource;
    sqlHISOpombaDELOVNI_NALOG: TFloatField;
    sqlHISOpombaPONUDBA: TFloatField;
    qryDeleteOpombe: TFDQuery;
    sqlHISOpombaGLAVA1: TStringField;
    sqlHISOpombaOPOMBA_CAPTION: TStringField;
    sqlHISOpombaINFO_1: TStringField;
    sqlHISOpombaINFO_2: TStringField;
    sqlHISOpombaINFO_3: TStringField;
    sqlHISOpombaINFO_4: TStringField;
    dsOsebje: TDataSource;
    sqlOsebje: TFDQuery;
    sqlOsebjeNAZIV: TStringField;
    sqlOsebjeEMAIL: TStringField;
    sqlOsebjeSIFRA: TFloatField;
    sqlHISOpombaOPOMBA_ZA: TStringField;
    sqlWork: TFDQuery;
    procedure DataModuleCreate(Sender: TObject);
    procedure sqlOpombeTipiPrejemnikiBeforeOpen(DataSet: TDataSet);
    procedure sqlHISOpombaAfterDelete(DataSet: TDataSet);
    procedure sqlHISOpombaAfterPost(DataSet: TDataSet);
    procedure sqlHISOpombaBeforeOpen(DataSet: TDataSet);
    procedure sqlHISOpombaNewRecord(DataSet: TDataSet);
    procedure sqlKombinacijeOpombeTipiBeforeOpen(DataSet: TDataSet);
    procedure sqlHISOpombaBeforePost(DataSet: TDataSet);
    procedure sqlHISOpombaAfterOpen(DataSet: TDataSet);
    procedure DataModuleDestroy(Sender: TObject);
  private
    function IsEmptyOrNull(const Value: Variant): Boolean;
    var PrivzetiIzvorView : integer;
    var PrivzetiIzvorInsert : integer;
    var shranjenSQL_sqlHISOpomba: string;
  public
    var TOpombeInputIDsList:  TList<TOpombeInputIDs>;
    var TOpombeInputIDsListPrevious:  TList<TOpombeInputIDs>;
    filterOpombaString: string;
    filterDanesMinusDni: Integer;
    var OpombaParams : TOpombeParameters; // integer;
    var PrivzetiTip : integer;
    procedure SetPrivzetiIzvorView(izvor: Integer);
    function GetPrivzetiIzvorView(): Integer;
    procedure SetPrivzetiIzvorInsert(izvor: Integer);
    function GetPrivzetiIzvorInsert(): Integer;
    procedure SetOpombeParameters(params: TOpombeParameters);
    procedure SetPrivzetiTip(tip_id: integer);
    function UrediPrejemnikTip(const pTip: Integer; const pChecked: Boolean): Integer;
    function SteviloSpremembPrejemnikTip(const pTip:Integer; const pChecked:Boolean): Integer;
    procedure PripraviSTRM(pCentralnoUPR: Boolean; pSamoDoloceneDestinacije: string; pRecepZdravParameter: string; pTekociObrat: Integer; pKontrolaFirma: Boolean; pFirmaID: Integer; pTipSTRM: Integer; pKontrolaOce: Boolean; pOceObrat: Integer);
    procedure PripraviSTRM_CentralnoUpravljanje(pSamoDoloceneDestinacije: string; pRecepZdravParameter: string; pTekociObrat: Integer);
    procedure PripraviSTRM_NecentralnoUpravljanje(pRecepZdravParameter: string; pTekociObrat: Integer; pKontrolaFirma: Boolean; pFirmaID: Integer; pTipSTRM: Integer; pKontrolaOce: Boolean; pOceObrat: Integer);
    procedure BrisanjeVsehOpomb(pIzvor: Integer; pID: Integer; pID1: Integer);
    procedure KopirajOpombo(pOpombaAI: Integer; pID: Integer; pID1: Integer);
    procedure OsveziOpombe();

    const
      IZVOR_CENIK       = 1;
      IZVOR_POGODBA     = 2;
      IZVOR_REZERVACIJA = 3;
      IZVOR_DOLOCILO    = 4;
      IZVOR_PRIJAVA     = 5;
      IZVOR_GOST        = 6;
      IZVOR_RACUN       = 7;
  end;

var
  dmROpombe: TdmROpombe;

implementation

uses AppGlob;
{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TOpombeParameters.InicijalizacijaParametrov;
begin
  PrivzetiIzvorZaDodajanje := 0; // Nastavitev privzetega izvora za dodajanje. Èe ni definiran bo vzel prvega iz seznama.
  LocenTabStopZaOpombe := True; // Privzeto s tab lahko skoèimo na opombe
  DovoliDodajanjeZaRazlicneIzvore := False; // Èe želimo dodajati opombe za veè razliènih izvorov potem nastavimo na TRUE (Privzeto FALSE)

  Dovoljenje_Urejanje := False;  // Ali ima upobnik dovoljenje za urejanje opombe - prioriteta
  Dovoljenje_Brisanje := False;  // Ali ima upobnik dovoljenje za brisanje opombe - prioriteta
  Dovoljenje_UrejanjeVseh := False;   // Ali ima upobnik dovoljenje za urejanje vseh opomb - prioriteta
  Dovoljenje_TekocaOseba := 0;    // Oseba, ki je (bo) dodala opombo
  Dovoljenje_FunkcijaPrejemnikaAlarma := '12,42';

  Pogled_FilterPoIzvoru := False;        // Combo z izvori opombe. Videm je samo èe je veè kot en izvor
  Pogled_FilterPoIzvoruPrivzeto := 0;
  Pogled_FilterPoTipu := False;          // Combo z naštetimi prejemniki alarma
  Pogled_FilterPoTipuPrivzeto := 0;
  Pogled_DatumVnosaDanesMinusDni := False;          // Ali je viden panel Danes - dni
  Pogled_DatumVnosaDanesMinusDniStevilo := -1;   // Vidne bodo opombe kjer je datum vnosa danes minus Stevilo dni
  Pogled_OmogociZgoscenPogled := False;   // Ali dovolimo, da si uporabnik lahko nastavi zgošèen pogled
  Pogled_ZgoscenPogledPrivzeto := False;  // Omogoèi kljukico Zgošèen pogled

  STRM_SamoDoloceneDestinacije := '';
  STRM_RecepZdravParameter := '';
  STRM_TekociObrat := 0;

  Kontrola_firma := False;
  Firma_obrat := 0;
end;

procedure TdmROpombe.DataModuleCreate(Sender: TObject);
var vir: Integer;
begin
  // TODO: HINT: Client dataset ima težave z zapisom v bazo v clob polje. Zapiše ??? namesto teksta zato preverjamo katera baza je in nastavimo pravi tip cloba
  if MSSQL then
  begin
    sqlHISOpombaOPOMBA.BlobType := ftWideMemo;
  end else
  begin
    sqlHISOpombaOPOMBA.BlobType := ftOraClob;
  end;

  // Query za opombe
  sqlHISOpomba.SQL.Clear;
  sqlHISOpomba.SQL.Text := 'SELECT' +
                           ' HIS_OPOMBE.ZA_BRANJE,' +
                           ' HIS_OPOMBE.V_UPORABI,' +
                           ' obv.OPOMBA_ZA,' +
                           ' HIS_OPOMBE.KOLICINA,' +
                           ' HIS_OPOMBE.DATUM_SPREMEMBE,' +
                           ' HIS_OPOMBE.CENA,' +
//                           ' obv.ALARM_PREJEMNIK,' +
                           ' HIS_OPOMBE.ALARM_PREJEMNIK, ' +
                           ' HIS_OPOMBE.ALARM_STATUS,' +
                           ' CASE WHEN COALESCE(HIS_OPOMBE.ALARM_STATUS,0) = 0 THEN ''Neaktiven'' ELSE ''Aktiven'' END AS ALARM_STATUS_OPIS,' +
                           ' HIS_OPOMBE.ALARM_DATUM,' +
                           ' HIS_OPOMBE.ZA_STRM_ID,' +
                           ' STR_MESTO.NAZIV AS STR_MESTO_NAZIV,' +
                           ' HIS_OPOMBE.AI,HIS_OPOMBE.IZVOR_ID,' +
                           ' HIS_IZVOR_OPOMBE.NAZIV AS NAZIV_IZVOR,' +
                           ' HIS_IZVOR_OPOMBE.BARVA AS IZVOR_BARVA,' +
                           ' HIS_OPOMBE.ID, HIS_OPOMBE.ID_D,' +
                           ' HIS_OPOMBE.OPOMBA,' +
                           ' HIS_OPOMBE.DATUM_VPISA,' +
                           ' HIS_OPOMBE.DATUM_VELJ_OD,' +
                           ' HIS_OPOMBE.DATUM_VELJ_DO,' +
                           ' HIS_OPOMBE.OSEBA_ID, OSEBJE.NAZIV AS NAZIV_OSEBA,' +
                           ' HIS_OPOMBE.TIP_ID,' +
                           ' HIS_OPOMBE.SPREMENIL_OSEBA_ID,' +
                           ' OSEBJES.NAZIV AS SPREMENIL_NAZIV,' +
                           ' HIS_OPOMBE.DELOVNI_NALOG,' +
                           ' HIS_OPOMBE.PONUDBA, ';
  if MsSql then
  begin
//    // TODO: to na MSSQLu zagotovo ne bo delovalo - Popravi!!!
//  // GLAVA1
////    sqlHISOpomba.SQL.Append('(''Opomba '' || HIS_IZVOR_OPOMBE.NAZIV || '' ('' || TO_CHAR(HIS_OPOMBE.AI) || '') Vnešeno: '' || TO_CHAR(HIS_OPOMBE.DATUM_VPISA, ''DD.MM.YYYY'') || '' - '' || OSEBJE.NAZIV) AS GLAVA1,');
//    sqlHISOpomba.SQL.Append('(HIS_IZVOR_OPOMBE.NAZIV + '' - '' + CONVERT(VARCHAR,HIS_OPOMBE.DATUM_VPISA,104) + '' - '' + OSEBJE.NAZIV + ');
//    sqlHISOpomba.SQL.Append(' CASE WHEN HIS_OPOMBE.DELOVNI_NALOG = 1 THEN '' - DN'' ELSE '''' END + ');
//    sqlHISOpomba.SQL.Append(' CASE WHEN HIS_OPOMBE.PONUDBA = 1 THEN '' - PON'' ELSE '''' END + ');
//    sqlHISOpomba.SQL.Append(' CASE WHEN HIS_OPOMBE.ALARM_STATUS = 1 THEN '' - AL'' ELSE '''' END) ');
//    sqlHISOpomba.SQL.Append(' AS GLAVA1,');
//    // INFO_1
////    sqlHISOpomba.SQL.Append('''Prejemniki: '' || CASE WHEN obv.ALARM_PREJEMNIK IS NOT null THEN (obv.ALARM_PREJEMNIK) ELSE ''-'' END AS INFO_1,');
////    sqlHISOpomba.SQL.Append('CASE WHEN obv.OPOMBA_ZA IS NOT null THEN (obv.OPOMBA_ZA) ELSE ''-'' END AS INFO_1,');
//    sqlHISOpomba.SQL.Append('CAST('''' AS VARCHAR(100)) AS INFO_1,');
//    // INFO_2
//    sqlHISOpomba.SQL.Append('CAST((''Velja od: '' + CASE WHEN HIS_OPOMBE.DATUM_VELJ_OD IS NOT NULL THEN FORMAT(HIS_OPOMBE.DATUM_VELJ_OD,''dd.mm.yyyy HH:mm'') ELSE ''-'' END +');
//    sqlHISOpomba.SQL.Append(' '' do '' + CASE WHEN HIS_OPOMBE.DATUM_VELJ_DO IS NOT NULL THEN FORMAT(HIS_OPOMBE.DATUM_VELJ_DO,''dd.mm.yyyy HH:mm'') ELSE ''-'' END +');
//    sqlHISOpomba.SQL.Append('   CASE WHEN COALESCE (HIS_OPOMBE.ALARM_STATUS, 0) = 1 AND HIS_OPOMBE.ALARM_DATUM IS NOT NULL THEN ''  Alarm: DA ('' + FORMAT(HIS_OPOMBE.ALARM_DATUM,''dd.mm.yyyy HH:mm'') + '')'' ELSE ''  Alarm: NE'' END');
//    sqlHISOpomba.SQL.Append(') AS VARCHAR(100)) AS INFO_2,');
//    // INFO_3
//    sqlHISOpomba.SQL.Append('CAST((''Str. mesto: '' + CASE WHEN HIS_OPOMBE.ZA_STRM_ID IS NOT NULL THEN CONVERT(VARCHAR,HIS_OPOMBE.ZA_STRM_ID) + ''-'' + STR_MESTO.NAZIV ELSE ''-'' END +');
//    sqlHISOpomba.SQL.Append(' '', Kolièina: '' + CONVERT(VARCHAR,COALESCE(HIS_OPOMBE.KOLICINA,0)) + '', Cena: '' + CONVERT(VARCHAR,COALESCE(HIS_OPOMBE.CENA,0)) ) AS VARCHAR(100)) AS INFO_3,');
//    // INFO_4
////    sqlHISOpomba.SQL.Append(' TRIM(CASE WHEN HIS_OPOMBE.ZA_STRM_ID IS NOT NULL AND HIS_OPOMBE.DELOVNI_NALOG = 1 THEN ''Str. mesto: '' || STR_MESTO.NAZIV ELSE '''' END ||');
////    sqlHISOpomba.SQL.Append('      CASE WHEN HIS_OPOMBE.PONUDBA = 1 THEN '' Kolièina: '' || TO_CHAR(COALESCE(HIS_OPOMBE.KOLICINA,0)) || '' Cena: '' || TO_CHAR(COALESCE(HIS_OPOMBE.CENA,0)) ELSE '''' END) AS INFO_4,');
//    sqlHISOpomba.SQL.Append('CAST((CASE WHEN obv.OPOMBA_ZA IS NOT null THEN (obv.OPOMBA_ZA) ELSE ''-'' END) AS VARCHAR(100))  AS INFO_4,');
    // GLAVA1
    sqlHISOpomba.SQL.Append(
      '(COALESCE(HIS_IZVOR_OPOMBE.NAZIV, '''') + '' - '' + CONVERT(VARCHAR(10), HIS_OPOMBE.DATUM_VPISA, 104) + '' - '' + COALESCE(OSEBJE.NAZIV, '''') + ' +
      ' CASE WHEN HIS_OPOMBE.DELOVNI_NALOG = 1 THEN '' - DN'' ELSE '''' END + ' +
      ' CASE WHEN HIS_OPOMBE.PONUDBA = 1 THEN '' - PON'' ELSE '''' END + ' +
      ' CASE WHEN HIS_OPOMBE.ALARM_STATUS = 1 THEN '' - AL'' ELSE '''' END) AS GLAVA1,');
    // INFO_1
    sqlHISOpomba.SQL.Append('CAST('''' AS VARCHAR(100)) AS INFO_1,');
    // INFO_2
    sqlHISOpomba.SQL.Append(
      'CAST((''Velja od: '' + ' +
      ' CASE WHEN HIS_OPOMBE.DATUM_VELJ_OD IS NOT NULL THEN CONVERT(VARCHAR(10), HIS_OPOMBE.DATUM_VELJ_OD, 104) + '' '' + CONVERT(VARCHAR(5), HIS_OPOMBE.DATUM_VELJ_OD, 108) ELSE ''-'' END + ' +
      ' '' do '' + ' +
      ' CASE WHEN HIS_OPOMBE.DATUM_VELJ_DO IS NOT NULL THEN CONVERT(VARCHAR(10), HIS_OPOMBE.DATUM_VELJ_DO, 104) + '' '' + CONVERT(VARCHAR(5), HIS_OPOMBE.DATUM_VELJ_DO, 108) ELSE ''-'' END + ' +
      ' CASE WHEN COALESCE(HIS_OPOMBE.ALARM_STATUS, 0) = 1 AND HIS_OPOMBE.ALARM_DATUM IS NOT NULL ' +
      '      THEN ''  Alarm: DA ('' + CONVERT(VARCHAR(10), HIS_OPOMBE.ALARM_DATUM, 104) + '' '' + CONVERT(VARCHAR(5), HIS_OPOMBE.ALARM_DATUM, 108) + '')'' ' +
      '      ELSE ''  Alarm: NE'' END' +
      ') AS VARCHAR(100)) AS INFO_2,');
    // INFO_3
    sqlHISOpomba.SQL.Append(
      'CAST((''Str. mesto: '' + ' +
      ' CASE WHEN HIS_OPOMBE.ZA_STRM_ID IS NOT NULL THEN CONVERT(VARCHAR(20), HIS_OPOMBE.ZA_STRM_ID) + ''-'' + COALESCE(STR_MESTO.NAZIV, '''') ELSE ''-'' END + ' +
      ' '', Kolièina: '' + CONVERT(VARCHAR(20), COALESCE(HIS_OPOMBE.KOLICINA, 0)) + ' +
      ' '', Cena: '' + CONVERT(VARCHAR(20), COALESCE(HIS_OPOMBE.CENA, 0))' +
      ') AS VARCHAR(100)) AS INFO_3,');
    // INFO_4
    sqlHISOpomba.SQL.Append('CAST(COALESCE(obv.OPOMBA_ZA, ''-'') AS VARCHAR(100)) AS INFO_4,');
  end else
  begin
    // GLAVA1
//    sqlHISOpomba.SQL.Append('(''Opomba '' || HIS_IZVOR_OPOMBE.NAZIV || '' ('' || TO_CHAR(HIS_OPOMBE.AI) || '') Vnešeno: '' || TO_CHAR(HIS_OPOMBE.DATUM_VPISA, ''DD.MM.YYYY'') || '' - '' || OSEBJE.NAZIV) AS GLAVA1,');
    sqlHISOpomba.SQL.Append('(HIS_IZVOR_OPOMBE.NAZIV || '' - '' || TO_CHAR(HIS_OPOMBE.DATUM_VPISA, ''DD.MM.YYYY'') || '' - '' || OSEBJE.NAZIV || ');
    sqlHISOpomba.SQL.Append(' CASE WHEN HIS_OPOMBE.DELOVNI_NALOG = 1 THEN '' - DN'' ELSE '''' END || ');
    sqlHISOpomba.SQL.Append(' CASE WHEN HIS_OPOMBE.PONUDBA = 1 THEN '' - PON'' ELSE '''' END || ');
    sqlHISOpomba.SQL.Append(' CASE WHEN HIS_OPOMBE.ALARM_STATUS = 1 THEN '' - AL'' ELSE '''' END) ');
    sqlHISOpomba.SQL.Append(' AS GLAVA1,');
    // INFO_1
//    sqlHISOpomba.SQL.Append('''Prejemniki: '' || CASE WHEN obv.ALARM_PREJEMNIK IS NOT null THEN (obv.ALARM_PREJEMNIK) ELSE ''-'' END AS INFO_1,');
//    sqlHISOpomba.SQL.Append('CASE WHEN obv.OPOMBA_ZA IS NOT null THEN (obv.OPOMBA_ZA) ELSE ''-'' END AS INFO_1,');
    sqlHISOpomba.SQL.Append(''''' AS INFO_1,');
    // INFO_2
    sqlHISOpomba.SQL.Append('(''Velja od: '' || CASE WHEN HIS_OPOMBE.DATUM_VELJ_OD IS NOT NULL THEN TO_CHAR(HIS_OPOMBE.DATUM_VELJ_OD, ''DD.MM.YYYY HH24:MI'') ELSE ''-'' END ||');
    sqlHISOpomba.SQL.Append(' '' do '' || CASE WHEN HIS_OPOMBE.DATUM_VELJ_DO IS NOT NULL THEN TO_CHAR(HIS_OPOMBE.DATUM_VELJ_DO, ''DD.MM.YYYY HH24:MI'') ELSE ''-'' END ||');
    sqlHISOpomba.SQL.Append('   CASE WHEN COALESCE (HIS_OPOMBE.ALARM_STATUS, 0) = 1 AND HIS_OPOMBE.ALARM_DATUM IS NOT NULL THEN ''  Alarm: DA ('' ||  TO_CHAR(HIS_OPOMBE.ALARM_DATUM, ''DD.MM.YYYY'') || '')'' ELSE ''  Alarm: NE'' END');
    sqlHISOpomba.SQL.Append(') AS INFO_2,');
    // INFO_3
    sqlHISOpomba.SQL.Append('(''Str. mesto: '' || CASE WHEN HIS_OPOMBE.ZA_STRM_ID IS NOT NULL THEN TO_CHAR(HIS_OPOMBE.ZA_STRM_ID) || ''-'' || STR_MESTO.NAZIV ELSE ''-'' END ||');
    sqlHISOpomba.SQL.Append(' '', Kolièina: '' || TO_CHAR(COALESCE(HIS_OPOMBE.KOLICINA,0)) || '', Cena: '' || TO_CHAR(COALESCE(HIS_OPOMBE.CENA,0))) AS INFO_3,');
    // INFO_4
//    sqlHISOpomba.SQL.Append(' TRIM(CASE WHEN HIS_OPOMBE.ZA_STRM_ID IS NOT NULL AND HIS_OPOMBE.DELOVNI_NALOG = 1 THEN ''Str. mesto: '' || STR_MESTO.NAZIV ELSE '''' END ||');
//    sqlHISOpomba.SQL.Append('      CASE WHEN HIS_OPOMBE.PONUDBA = 1 THEN '' Kolièina: '' || TO_CHAR(COALESCE(HIS_OPOMBE.KOLICINA,0)) || '' Cena: '' || TO_CHAR(COALESCE(HIS_OPOMBE.CENA,0)) ELSE '''' END) AS INFO_4,');
    sqlHISOpomba.SQL.Append('CASE WHEN obv.OPOMBA_ZA IS NOT null THEN (obv.OPOMBA_ZA) ELSE ''-'' END AS INFO_4,');
  end;

  // OPOMBA_CAPTION
  //  sqlHISOpomba.SQL.Append(' ''Opomba:'' AS OPOMBA_CAPTION ' +
  sqlHISOpomba.SQL.Append('CASE WHEN obv.OPOMBA_ZA IS NOT null THEN (obv.OPOMBA_ZA) ELSE ''-'' END AS OPOMBA_CAPTION' +

                          ' FROM HIS_OPOMBE' +
                          ' LEFT OUTER JOIN HIS_IZVOR_OPOMBE ON HIS_IZVOR_OPOMBE.IZVOR_ID = HIS_OPOMBE.IZVOR_ID' +
                          ' LEFT OUTER JOIN OSEBJE ON OSEBJE.OSEBA_ID = HIS_OPOMBE.OSEBA_ID' +
                          ' LEFT OUTER JOIN OSEBJE OSEBJES ON OSEBJES.OSEBA_ID = HIS_OPOMBE.SPREMENIL_OSEBA_ID' +
// Komentirano dokler ne razrešimo kako želimo sortirat
//                          ' LEFT OUTER JOIN HIS_DOSTOP_OPOMBE ON HIS_DOSTOP_OPOMBE.TIP_ID = HIS_OPOMBE.TIP_ID AND HIS_DOSTOP_OPOMBE.IZVOR_ID = HIS_OPOMBE.IZVOR_ID' +
                          ' LEFT OUTER JOIN STR_MESTO ON STR_MESTO.STR_MESTO_ID = HIS_OPOMBE.ZA_STRM_ID ' +
                          ' LEFT JOIN (');
  // Query ki iz zapisov v tabeli naredi niz in med njimi vejice
  // Tega veè ne potrbujemo, ker bomo alarm prejemnike (emaila) dodajali skozi kontrolo ZL 26.4.2021
  if MSSQL then
  begin
    // Za verzijo MSSQLa >= 2017
//      SELECT HIS_OPOMBE_TIP_VR.AI, STRING_AGG(HIS_TIP_OPOMBE.NAZIV, ', ') WITHIN GROUP (ORDER BY ORDER BY HIS_TIP_OPOMBE.TIP_ID) AS ALARM_PREJEMNIK
//      FROM HIS_OPOMBE_TIP_VR
//      LEFT JOIN HIS_TIP_OPOMBE ON HIS_OPOMBE_TIP_VR.TIP_ID = HIS_TIP_OPOMBE.TIP_ID
//      GROUP BY HIS_OPOMBE_TIP_VR.AI

    // Za verzijo MSSQLa <= 2016  (še ne pozna STRING_AGG funkcije  ŠE NETESTIRANO!!!  - KOMENTIRANO, KER SE NIKJER NE UPORABLJA IN NE DELUJE
//    sqlHISOpomba.SQL.Append(
//      ' WITH CTE_TableName AS (' +
//      ' SELECT HIS_OPOMBE_TIP_VR.AI, HIS_TIP_OPOMBE.NAZIV' +
//      '   FROM HIS_OPOMBE_TIP_VR' +
//      ' LEFT JOIN HIS_TIP_OPOMBE ON HIS_OPOMBE_TIP_VR.TIP_ID = HIS_TIP_OPOMBE.TIP_ID)' +
//      ' SELECT t0.AI,' +
//      ' 		STUFF((SELECT '', '' + t1.NAZIV' +
//      ' 				 FROM CTE_TableName t1' +
//      ' 				WHERE t1.AI = t0.AI' +
//      ' 				ORDER BY t1.NAZIV' +
//      ' 				  FOR XML PATH('''')), 1, LEN('', ''), '''') AS OPOMBA_ZA' +
//      '   FROM CTE_TableName t0' +
//      '  GROUP BY t0.AI' +
//      '  ORDER BY AI');

    // Za starejše verzije
    sqlHISOpomba.SQL.Append(
      ' SELECT v.AI, ' +
      '        CAST(STUFF((SELECT '', '' + t.NAZIV ' +
      '                    FROM HIS_OPOMBE_TIP_VR v2 ' +
      '                    LEFT JOIN HIS_TIP_OPOMBE t ON v2.TIP_ID = t.TIP_ID ' +
      '                    WHERE v2.AI = v.AI ' +
      '                    ORDER BY t.TIP_ID ' +
      '                    FOR XML PATH(''''), TYPE).value(''.'', ''NVARCHAR(MAX)''), 1, 2, '''') AS VARCHAR(4000)) AS OPOMBA_ZA ' +
      ' FROM HIS_OPOMBE_TIP_VR v ' +
      ' GROUP BY v.AI');


    //sqlHISOpomba.SQL.Append(' SELECT 0 AS AI, '''' AS OPOMBA_ZA');
  end else
  begin
    sqlHISOpomba.SQL.Append(
      ' SELECT HIS_OPOMBE_TIP_VR.AI, LISTAGG(HIS_TIP_OPOMBE.NAZIV, '', '') WITHIN GROUP (ORDER BY HIS_TIP_OPOMBE.TIP_ID) AS OPOMBA_ZA' +
      ' FROM HIS_OPOMBE_TIP_VR' +
      ' LEFT JOIN HIS_TIP_OPOMBE ON HIS_OPOMBE_TIP_VR.TIP_ID = HIS_TIP_OPOMBE.TIP_ID' +
      ' GROUP BY HIS_OPOMBE_TIP_VR.AI');
  end;
  sqlHISOpomba.SQL.Append(' ) obv ON HIS_OPOMBE.AI = obv.AI');

  // Do sem je osnovni query. Vsa selekcija in sort je v sqlHISOpombaBeforeOpen!!!
  shranjenSQL_sqlHISOpomba := sqlHISOpomba.SQL.Text;

//  sqlHISOpombaINFO3.ProviderFlags := [];

  filterOpombaString := '';
  filterDanesMinusDni := 0;

  // OPOMBA_AI
  sqlAI.SQL.Clear;
  if MsSql
    then sqlAI.SQL.Text := 'SELECT NEXT VALUE FOR OPOMBA_AI_SEQ'
    else sqlAI.SQL.Text := 'SELECT OPOMBA_AI.NEXTVAL FROM DUAL';

  // Query za prikaz kateri tipi opomb bodo vidni na formi (combobox)
  sqlSelectedOpombeTipiAll.SQL.Clear;
  sqlSelectedOpombeTipiAll.SQL.Text := 'SELECT 0 AS TIP_ID, ''Vsi prejemniki'' AS NAZIV';
  if not MsSql then sqlSelectedOpombeTipiAll.SQL.Append(' FROM DUAL');
  sqlSelectedOpombeTipiAll.SQL.Append(' UNION SELECT TIP_ID, NAZIV FROM HIS_TIP_OPOMBE');

  // Kreiramo prazno listo z ID-ji
  TOpombeInputIDsList := TList<TOpombeInputIDs>.Create;
  TOpombeInputIDsListPrevious := TList<TOpombeInputIDs>.Create;
end;

procedure TdmROpombe.DataModuleDestroy(Sender: TObject);
begin
  FreeAndNil(TOpombeInputIDsList);
  FreeAndNil(TOpombeInputIDsListPrevious);
end;

procedure TdmROpombe.sqlOpombeTipiPrejemnikiBeforeOpen(DataSet: TDataSet);
begin
  sqlOpombeTipiPrejemniki.ParamByName('PAI').AsInteger := sqlHISOpombaAI.AsInteger;
end;

procedure TdmROpombe.sqlHISOpombaAfterDelete(DataSet: TDataSet);
begin
   sqlHISOpomba.ApplyUpdates(-1);
   sqlHISOpomba.CommitUpdates;
end;

procedure TdmROpombe.sqlHISOpombaAfterOpen(DataSet: TDataSet);
begin
//  sqlHISOpomba.
end;

procedure TdmROpombe.sqlHISOpombaAfterPost(DataSet: TDataSet);
begin
  sqlHISOpomba.ApplyUpdates(-1);
  sqlHISOpomba.CommitUpdates;
  sqlHISOpomba.Refresh;
end;

procedure TdmROpombe.sqlHISOpombaBeforeOpen(DataSet: TDataSet);
var
  i, vir: Integer;
  IDs: TOpombeInputIDs;
  filterOdDatuma: TDateTime;
begin
  sqlHISOpomba.SQL.Text := shranjenSQL_sqlHISOpomba;

  // Sort je nastavljen v tabeli HIS_DOSTOP_OPOMBE. Èe ga ni sortira po datumu vnosa DESC
  if (PrivzetiIzvorView > 0) or (OpombaParams.PrivzetiIzvorZaDodajanje > 0) then
  begin
    if PrivzetiIzvorView > 0
      then vir := PrivzetiIzvorView
      else vir := OpombaParams.PrivzetiIzvorZaDodajanje;

    if MSSQL then
    begin
//      ta query je dummy in nima nobene funkcije
//      sqlHISOpomba.SQL.Append(
//        ' LEFT JOIN (SELECT 0 AS AI, ''0'' AS OPOMBE_SORT) S ON S.AI = HIS_OPOMBE.AI '
//      );
            sqlHISOpomba.SQL.Append(
        ' LEFT JOIN (SELECT VR.AI, ' +
        '                   (SELECT RIGHT(''0000'' + CAST(SR.ID_SORT AS VARCHAR(10)), 4) ' +
        '                    FROM HIS_OPOMBE_TIP_VR VR2 ' +
        '                      INNER JOIN HIS_DOSTOP_OPOMBE SR ON SR.IZVOR_ID = ' + IntToStr(vir) +
        '                                                     AND SR.TIP_ID = VR2.TIP_ID ' +
        '                    WHERE VR2.AI = VR.AI ' +
        '                    ORDER BY SR.ID_SORT ' +
        '                    FOR XML PATH(''''), TYPE).value(''.'', ''VARCHAR(4000)'') AS OPOMBE_SORT ' +
        '            FROM HIS_OPOMBE_TIP_VR VR ' +
        '            GROUP BY VR.AI ' +
        '            ) S ON S.AI = HIS_OPOMBE.AI '
      );
    end else
    begin
      sqlHISOpomba.SQL.Append(
        ' LEFT JOIN (SELECT VR.AI, ' +
        '                   LISTAGG( TO_CHAR(SR.ID_SORT,''0009'') || '''' ) WITHIN GROUP (ORDER BY VR.AI) AS OPOMBE_SORT ' +
        '            FROM HIS_OPOMBE_TIP_VR VR ' +
        '              INNER JOIN HIS_DOSTOP_OPOMBE SR ON SR.IZVOR_ID = ' + IntToStr(vir) +    // 7 = izvor RACUN  - ta bi bil parameter in ti pove kje v programu si
        '                                             AND SR.TIP_ID = VR.TIP_ID ' +
        '            GROUP BY VR.AI ' +
        '            ) S ON S.AI = HIS_OPOMBE.AI '
      );
    end;
  end;

  // SELEKCIJA ZAPISOV OPOMB
  if (PrivzetiTip <> 0)
    then sqlHISOpomba.SQL.Append(' INNER JOIN HIS_OPOMBE_TIP_VR ON HIS_OPOMBE.AI = HIS_OPOMBE_TIP_VR.AI AND HIS_OPOMBE_TIP_VR.TIP_ID = ' + IntToStr(PrivzetiTip));

  sqlHISOpomba.SQL.Append(' WHERE 1 = 1');

  if (PrivzetiIzvorView <> 0)
    then sqlHISOpomba.SQL.Append(' AND HIS_OPOMBE.IZVOR_ID = ' + IntToStr(PrivzetiIzvorView));

  if filterDanesMinusDni > -1 then
  begin
    sqlHISOpomba.SQL.Append(' AND HIS_OPOMBE.DATUM_VPISA >= :OD_DATUMA');
  //  if filterDanesMinusDni > 10000 then filterDanesMinusDni := 999;
    filterOdDatuma := IncDay(Date, - filterDanesMinusDni);
    sqlHISOpomba.ParamByName('OD_DATUMA').AsDateTime := filterOdDatuma;
  end;

  if Assigned(TOpombeInputIDsList) and (TOpombeInputIDsList.Count > 0) then
  begin
    //Selekcija po izvoru in ID-jih
    sqlHISOpomba.SQL.Append(' AND (');
    for i := 0 to TOpombeInputIDsList.Count - 1 do
    begin
      //IDs := TOpombeInputIDs.Create;
      IDs := TOpombeInputIDsList[i];
      if i > 0 then sqlHISOpomba.SQL.Append(' OR ');
      sqlHISOpomba.SQL.Append('(HIS_OPOMBE.IZVOR_ID = ' + IntToStr(IDs.IzvorOpombe) + ' AND HIS_OPOMBE.ID = ' + IntToStr(IDs.ID));
      if IDs.IzvorOpombe = IZVOR_REZERVACIJA  then sqlHISOpomba.SQL.Append(' AND COALESCE(HIS_OPOMBE.ID_D,0) = 0');  // Rezervacije
      if IDs.IzvorOpombe = IZVOR_DOLOCILO  then sqlHISOpomba.SQL.Append(' AND HIS_OPOMBE.ID_D = ' + IntToStr(IDs.ID1)); // Doloèila
      sqlHISOpomba.SQL.Append(')');
    end;
    sqlHISOpomba.SQL.Append(') AND HIS_OPOMBE.V_UPORABI = 1 AND HIS_OPOMBE.ID > 0');

    // Selekcija po vnešenem filtru
//    if filterOpombaString <> ''
//      then sqlHISOpomba.SQL.Append(' AND UPPER(HIS_OPOMBE.OPOMBA) LIKE ''%' + AnsiUpperCase(filterOpombaString) + '%''');
    if filterOpombaString <> '' then
    begin
      sqlHISOpomba.SQL.Append(' AND UPPER(HIS_OPOMBE.OPOMBA) LIKE :FILTER_OPOMBA');
      sqlHISOpomba.ParamByName('FILTER_OPOMBA').AsString := '%' + AnsiUpperCase(filterOpombaString) + '%';
    end;

    // Sortiranje ZL - 5.5.2020 (Klemen, Igor, Željko)
//    sqlHISOpomba.SQL.Append(' ORDER BY HIS_OPOMBE.IZVOR_ID DESC, HIS_OPOMBE.DATUM_VPISA DESC');
    sqlHISOpomba.SQL.Append(' ORDER BY ');
        if (PrivzetiIzvorView > 0) or (OpombaParams.PrivzetiIzvorZaDodajanje > 0) then
    begin
      // V Oracle se NULL vrednosti pri ORDER BY S.OPOMBE_SORT razvrstijo na konec, v MSSQL pa na zaèetek zato COALESC
      if MSSQL
        then sqlHISOpomba.SQL.Append(' COALESCE(S.OPOMBE_SORT, ''9999''), ')
        else sqlHISOpomba.SQL.Append(' S.OPOMBE_SORT, ');
    end;
    sqlHISOpomba.SQL.Append(' HIS_OPOMBE.DATUM_VPISA DESC');

  end else
  begin
    // Èe ni parametrov nima kaj vrnit
    sqlHISOpomba.SQL.Append(' AND 1 = 0');
  end;
end;


procedure TdmROpombe.sqlHISOpombaBeforePost(DataSet: TDataSet);
var temp: WideString;
begin
  // Sekvenca šele pred postom èe smo v dodajanju in vse kontrole štimajo
  if sqlHISOpomba.State = dsInsert then
  begin
    sqlAI.Open();
    sqlHISOpombaAI.AsInteger:= sqlAI.Fields[0].AsInteger;
    temp := Trim(sqlHISOpombaOPOMBA.AsWideString);
    sqlHISOpombaOPOMBA.Text := temp;
    sqlHISOpombaDATUM_VPISA.AsDateTime := Now;
    sqlHISOpombaOSEBA_ID.AsInteger := OpombaParams.Dovoljenje_TekocaOseba;
    sqlAI.Close;
  end else
  if sqlHISOpomba.State = dsEdit then
  begin
    temp := Trim(sqlHISOpombaOPOMBA.AsWideString);
    sqlHISOpombaOPOMBA.Text := temp;
    sqlHISOpombaDATUM_SPREMEMBE.AsDateTime := Now;
    sqlHISOpombaSPREMENIL_OSEBA_ID.AsInteger := OpombaParams.Dovoljenje_TekocaOseba;
  end;
end;

procedure TdmROpombe.SetOpombeParameters(params : TOpombeParameters);
begin
  OpombaParams := params;
end;

procedure TdmROpombe.SetPrivzetiIzvorView(izvor: integer);
begin
  PrivzetiIzvorView := izvor;
end;

function TdmROpombe.GetPrivzetiIzvorView(): integer;
begin
  Result := PrivzetiIzvorView;
end;

procedure TdmROpombe.SetPrivzetiIzvorInsert(izvor: integer);
begin
  PrivzetiIzvorInsert := izvor;
end;

function TdmROpombe.GetPrivzetiIzvorInsert(): integer;
begin
  Result := PrivzetiIzvorInsert;
end;

procedure TdmROpombe.SetPrivzetiTip(tip_id: integer);
begin
  PrivzetiTip := tip_id;
end;

//procedure TdmTOpombe.SetID(ID: Integer);
//begin
//  SetID(ID, Null);
//end;
//
//procedure TdmTOpombe.SetID(ID: Integer; ID_D: Variant);
//begin
//  TrenutniID := ID;
//  TrenutniID_D := ID_D;
//end;


// BRIŠEMO ALI DODAJAMO ZAPISE V TABELO HIS_OPOMBE_TIP_VR - vrne število sprememb
function TdmROpombe.UrediPrejemnikTip(const pTip:Integer; const pChecked:Boolean): Integer;
var i: Integer;
begin
  i := 0;
  if sqlkombinacijeOpombeTipi.Locate('TIP_ID', pTip,[]) then
  begin
     if not pChecked then // briši
     begin
      sqlkombinacijeOpombeTipi.Delete;
      Inc(i);
     end;
  end
  else
  if pChecked then
  begin
     sqlkombinacijeOpombeTipi.Insert;
     sqlkombinacijeOpombeTipiAI.AsInteger := sqlHISOpombaAI.AsInteger;
     sqlkombinacijeOpombeTipiTIP_ID.AsInteger := pTip;
     sqlkombinacijeOpombeTipi.Post;
     Inc(i);
  end;
  Result := i;
end;

// BRIŠEMO ALI DODAJAMO ZAPISE V TABELO HIS_OPOMBE_TIP_VR - vrne število sprememb
function TdmROpombe.SteviloSpremembPrejemnikTip(const pTip:Integer; const pChecked:Boolean): Integer;
var i: Integer;
begin
  i := 0;
  if sqlkombinacijeOpombeTipi.Locate('TIP_ID', pTip,[]) then
  begin
     if not pChecked then // briši
     begin
//      sqlkombinacijeOpombeTipi.Delete;
      Inc(i);
     end;
  end
  else
  if pChecked then
  begin
     Inc(i);
  end;
  Result := i;
end;

procedure TdmROpombe.sqlHISOpombaNewRecord(DataSet: TDataSet);
var
  i: Integer;
  ID, ID1: Integer;
begin
  ID := 0;
  ID1 := 0;

// Izloèeno ker mora obstajat kontrola na zaèetku
//  if PrivzetiIzvorView = 0
//    then PrivzetiIzvorInsert := TOpombeInputIDsList[0].IzvorOpombe
//    else PrivzetiIzvorInsert := PrivzetiIzvorView;

  for i := 0 to TOpombeInputIDsList.Count -1 do
  begin
    // Poišèemo pravi ID in ID1
    if TOpombeInputIDsList[i].IzvorOpombe = PrivzetiIzvorInsert then
    begin
      ID := TOpombeInputIDsList[i].ID;
      ID1 := TOpombeInputIDsList[i].ID1;
      Break;
    end;
  end;

  sqlHISOpombaIZVOR_ID.AsInteger := PrivzetiIzvorInsert; // PrivzetiIzvorView; // OpombaParams.IzvorOpombe;
  sqlHISOpombaID.AsInteger := ID; // TrenutniID;
  sqlHISOpombaTIP_ID.AsInteger := 0; // TrenutniTip; Ni uporabljen zato je 0
  sqlHISOpombaDATUM_VPISA.AsDateTime := DateOf(now);
  sqlHISOpombaOSEBA_ID.AsInteger := OpombaParams.Dovoljenje_TekocaOseba; //AppGlob.TekocaOseba;
//  if not IsEmptyOrNull(TrenutniID_D) then sqlHISOpombaID_D.AsInteger := TrenutniID_D;
  if PrivzetiIzvorInsert = IZVOR_DOLOCILO  then sqlHISOpombaID_D.AsInteger := ID1;
//    else sqlHISOpombaID_D.AsInteger := 0;
  sqlHISOpombaV_UPORABI.AsInteger := 1;
  sqlHISOpombaKOLICINA.AsInteger := 0;
  sqlHISOpombaCENA.AsFloat := 0;
  // Za izvor cenik (1) in pogodba (2) je privzeto samo za branje. ZL (Klemen) 7.5.2021
  if (PrivzetiIzvorInsert = IZVOR_CENIK) or (PrivzetiIzvorInsert = IZVOR_POGODBA)
    then sqlHISOpombaZA_BRANJE.AsInteger := 1
    else sqlHISOpombaZA_BRANJE.AsInteger := 0;
  sqlHISOpombaPONUDBA.AsInteger := 0;
  sqlHISOpombaDELOVNI_NALOG.AsInteger := 0;
//  sqlHISOpombaGLAVA1.AsString := 'Dodajanje opombe';
//  sqlHISOpombaOPOMBA_CAPTION.AsString := 'Opomba:';
//  sqlHISOpombaINFO_1.AsString := '';
//  sqlHISOpombaINFO_2.AsString := '';
//  sqlHISOpombaINFO_3.AsString := '';
//  sqlHISOpombaZA_STRM_ID.AsInteger := 1210;
//  sqlHISOpombaALARM_STATUS.AsInteger := 1;


end;

procedure TdmROpombe.sqlKombinacijeOpombeTipiBeforeOpen(DataSet: TDataSet);
begin
  sqlKombinacijeOpombeTipi.ParamByName('POPOMBA_AI').AsInteger := sqlHisOpombaAI.ASINTEGER;
end;

procedure TdmROpombe.PripraviSTRM_CentralnoUpravljanje(pSamoDoloceneDestinacije: string; pRecepZdravParameter: string; pTekociObrat: Integer);
begin
  PripraviSTRM(True, pSamoDoloceneDestinacije, pRecepZdravParameter, pTekociObrat, False, 0, 0, False, 0);
end;

procedure TdmROpombe.PripraviSTRM_NecentralnoUpravljanje(pRecepZdravParameter: string; pTekociObrat: Integer; pKontrolaFirma: Boolean; pFirmaID: Integer; pTipSTRM: Integer; pKontrolaOce: Boolean; pOceObrat: Integer);
begin
  PripraviSTRM(False, '', pRecepZdravParameter, pTekociObrat, pKontrolaFirma, pFirmaID, pTipSTRM, pKontrolaOce, pOceObrat);
end;

procedure TdmROpombe.PripraviSTRM(pCentralnoUPR: Boolean; pSamoDoloceneDestinacije: string; pRecepZdravParameter: string; pTekociObrat: Integer; pKontrolaFirma: Boolean; pFirmaID: Integer; pTipSTRM: Integer; pKontrolaOce: Boolean; pOceObrat: Integer);
var
  DestParts: TArray<string>;
  DestIDs: TList<Integer>;
  ParamNames: TStringList;
  i, DestID: Integer;
begin

  sqlSTRM.Active := False;
  sqlSTRM.SQL.Clear;

  if pCentralnoUPR then
  begin
    sqlSTRM.SQL.Text := ' SELECT STR_MESTO_ID, STR_MESTO.NAZIV FROM STR_MESTO ';

    if pRecepZdravParameter = '' then pRecepZdravParameter := 'X';

    // Èe je preko parametra dovoljeno urejanje samo doloèenih destinacij
//    if (opt_firma_id = 0) and
    if (pSamoDoloceneDestinacije <> '') and
       (pSamoDoloceneDestinacije <> '0')
    then sqlSTRM.SQL.Append('LEFT JOIN DESTINACIJE ON STR_MESTO.FIRMA = DESTINACIJE.FIRMA');

    // Nabor
    if(pRecepZdravParameter = 'Z') OR (pRecepZdravParameter = 'Z2') OR (pRecepZdravParameter = 'W2') OR (pRecepZdravParameter = 'ZW') then
    begin
      //sqlObrati.SQL.Append(' WHERE TIP_STR_MESTO = 16');
      sqlSTRM.SQL.Append(' WHERE STR_MESTO_ID = :str_mesto_id');
      sqlSTRM.ParamByName('str_mesto_id').AsInteger := pTekociObrat;
    end
    else if (pRecepZdravParameter = 'R') then
    begin
      sqlSTRM.SQL.Append(' WHERE TIP_STR_MESTO = 14');
    end
    else if (pRecepZdravParameter = 'X') then
    begin
      sqlSTRM.SQL.Append(' WHERE TIP_STR_MESTO IN (14)');
    end
    else if (pRecepZdravParameter = 'ADMIN') then
    begin
      sqlSTRM.SQL.Append(' WHERE TIP_STR_MESTO IN (14,16)');
    end
    else
    begin
      sqlSTRM.SQL.Append(' WHERE TIP_STR_MESTO IN (14,16)');
    end;
    sqlSTRM.SQL.Append(' AND V_UPORABI = 1');


    if(pFirmaID <> 0) then sqlSTRM.SQL.Append(' AND FIRMA = ' + IntToStr(pFirmaID))
    else if (pSamoDoloceneDestinacije <> '') and (pSamoDoloceneDestinacije <> '0') then
    begin
      DestParts := pSamoDoloceneDestinacije.Split([',']);
      DestIDs := TList<Integer>.Create;
      ParamNames := TStringList.Create;
      try
        // 1. Zberemo veljavne ID-je in imena parametrov
        for i := 0 to High(DestParts) do
        begin
          if TryStrToInt(Trim(DestParts[i]), DestID) then
          begin
            ParamNames.Add(':dest_id_' + IntToStr(DestIDs.Count));
            DestIDs.Add(DestID);
          end;
        end;
        // 2. Èe imamo vsaj en veljaven ID, najprej dodamo SQL...
        if DestIDs.Count > 0 then
        begin
          ParamNames.Delimiter := ',';
          ParamNames.StrictDelimiter := True;
          sqlSTRM.SQL.Append(' AND DESTINACIJE.DESTINACIJA_ID IN (' + ParamNames.DelimitedText + ')');
          // 3. ...in TAKOJ za Appendom nastavimo vrednosti parametrov
          for i := 0 to DestIDs.Count - 1 do
            sqlSTRM.ParamByName('dest_id_' + IntToStr(i)).AsInteger := DestIDs[i];
        end;
      finally
        ParamNames.Free;
        DestIDs.Free;
      end;
    end;

    sqlSTRM.SQL.Append(' ORDER BY STR_MESTO_ID ASC');

  end
  else
  begin
    if(pRecepZdravParameter = 'Z') OR (pRecepZdravParameter = 'Z2') OR (pRecepZdravParameter = 'W2') OR (pRecepZdravParameter = 'ZW') then
    begin
      sqlSTRM.SQL.Append(' SELECT strm.STR_MESTO_ID, strm.NAZIV ');
      sqlSTRM.SQL.Append(' FROM STR_MESTO strm ');
      sqlSTRM.SQL.Append(' WHERE strm.STR_MESTO_ID = :obrat_id ');
      sqlSTRM.SQL.Append(' AND strm.V_UPORABI = 1');

      sqlSTRM.ParamByName('obrat_id').AsString := IntToStr(pTekociObrat);
    end
    else
    begin
      sqlSTRM.SQL.Append(' SELECT STR_MESTO_ID, NAZIV ');
      sqlSTRM.SQL.Append(' FROM STR_MESTO ');
      sqlSTRM.SQL.Append(' WHERE V_UPORABI = 1 ');

      if pKontrolaFirma then
      begin
      sqlSTRM.SQL.Append(' AND FIRMA = :destinacija ');
      sqlSTRM.ParamByName('destinacija').AsInteger := pFirmaID;
      end;

      if pTipSTRM > 0 then
      begin
      sqlSTRM.SQL.Append(' AND TIP_STR_MESTO = :tip_strm ');
      sqlSTRM.ParamByName('tip_strm').AsInteger := pTipSTRM;
      end;

      if pKontrolaOce then
      begin
      sqlSTRM.SQL.Append(' AND OCE_STR_MESTO_ID = :oce_obrat ');
      sqlSTRM.ParamByName('oce_obrat').AsInteger := pOceObrat;
      end;
    end;
  end;

  sqlSTRM.Active := True;

end;

function TdmROpombe.IsEmptyOrNull(const Value: Variant): Boolean;
begin
  Result := VarIsClear(Value) or VarIsEmpty(Value) or VarIsNull(Value) or (VarCompareValue(Value, Unassigned) = vrEqual);
  if (not Result) and VarIsStr(Value) then
    Result := Value = '';
end;

procedure TdmROpombe.BrisanjeVsehOpomb(pIzvor: Integer; pID: Integer; pID1: Integer);
begin
  // Brisanje je v bistvu deaktivacija
  qryDeleteOpombe.SQL.Clear;
  qryDeleteOpombe.SQL.Text := 'UPDATE HIS_OPOMBE SET V_UPORABI = 0 WHERE IZVOR_ID = :IZVOR_ID AND ID = :ID AND COALESCE(ID_D, 0) = :ID_D';
  qryDeleteOpombe.ParamByName('IZVOR_ID').AsInteger := pIzvor;
  qryDeleteOpombe.ParamByName('ID').AsInteger := pID;
  qryDeleteOpombe.ParamByName('ID_D').AsInteger := pID1;
  qryDeleteOpombe.ExecSQL;
end;

procedure TdmROpombe.KopirajOpombo(pOpombaAI: Integer; pID: Integer; pID1: Integer);
var
  cenAI: Integer;
begin
  sqlAI.Close;
  sqlAI.Open();
  cenAI:= sqlAI.Fields[0].AsInteger;
  sqlAI.Close;

  sqlWork.Close;
  sqlWork.SQL.Clear;
  sqlWork.SQL.Text := 'INSERT INTO HIS_OPOMBE (AI, IZVOR_ID, ID, ID_D, TIP_ID, OPOMBA, DATUM_VPISA, DATUM_VELJ_OD, DATUM_VELJ_DO, OSEBA_ID, DATUM_SPREMEMBE, ' +
                      '       V_UPORABI, ZA_BRANJE, ZA_STRM_ID, ALARM_DATUM, ALARM_STATUS, ALARM_PREJEMNIK, CENA, KOLICINA, SPREMENIL_OSEBA_ID, DELOVNI_NALOG, PONUDBA) '+
                      ' SELECT :AINEW, IZVOR_ID, :ID, (CASE WHEN IZVOR_ID = ' + IntToStr(IZVOR_DOLOCILO) + ' THEN :ID_D ELSE NULL END) AS ID_D, TIP_ID, OPOMBA, :DATUM_VPISA, DATUM_VELJ_OD, DATUM_VELJ_DO, :OSEBA_ID, DATUM_SPREMEMBE, '+
                      '       V_UPORABI, ZA_BRANJE, ZA_STRM_ID, ALARM_DATUM, ALARM_STATUS, ALARM_PREJEMNIK, CENA, KOLICINA, NULL, DELOVNI_NALOG, PONUDBA FROM HIS_OPOMBE ' +
                      ' WHERE AI = :AI AND V_UPORABI = 1';
  sqlWork.ParamByName('AINEW').AsInteger := cenAI;
  sqlWork.ParamByName('ID').AsInteger := pID;
  sqlWork.ParamByName('ID_D').AsInteger := pID1;
  sqlWork.ParamByName('DATUM_VPISA').AsDateTime := DateOf(now);
  sqlWork.ParamByName('OSEBA_ID').AsInteger := OpombaParams.Dovoljenje_TekocaOseba;
  sqlWork.ParamByName('AI').AsInteger := pOpombaAI;
  sqlWork.ExecSQL;

  sqlWork.Close;
  sqlWork.SQL.Clear;
  sqlWork.SQL.Text := 'INSERT INTO HIS_OPOMBE_TIP_VR (AI, TIP_ID) ' +
                      'SELECT :AINEW, TIP_ID FROM HIS_OPOMBE_TIP_VR '+
                      'WHERE AI = :AI';
  sqlWork.ParamByName('AINEW').AsInteger := cenAI;
  sqlWork.ParamByName('AI').AsInteger := pOpombaAI;
  sqlWork.ExecSQL;
  sqlWork.Close;

end;

procedure TdmROpombe.OsveziOpombe();
begin
  sqlHISOpomba.Close;
  sqlHISOpomba.Open();
end;

end.
