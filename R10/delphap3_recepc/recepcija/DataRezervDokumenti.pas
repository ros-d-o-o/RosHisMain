unit DataRezervDokumenti;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Wwdatsrc, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, FireDAC.Stan.StorageBin, System.Generics.Collections,System.RegularExpressions,
  System.UITypes;


type TEmailNaslovi = class
    ID: Integer;
    Email: string;
    Naziv: string;
    IsPrejemnik: Boolean;
    IsPosiljatelj: Boolean;
    IsReplyTo: Boolean;
    IsBcc:Boolean;
    PosiljateljSort: Byte;
    ReplyToSort: Byte;
    BccSort: Byte;
    INIAktivno: Boolean;
  end;

type
  TPotrdiSprememboEvent = function(const ASporocilo: string): Boolean of object;

type
  TdmRezervDokumenti = class(TDataModule)
    sqlRezDok: TFDQuery;
    sqlRezPoslano: TFDQuery;
    sqlRezPoslanoDok: TFDQuery;
    dsRezDok: TDataSource;
    dsRezPoslano: TDataSource;
    dsRezPoslanoDok: TDataSource;
    sqlRezDokPredloga: TFDQuery;
    dsRezDokPredloga: TDataSource;
    sqlRezDokDOKUMENT_AI: TFloatField;
    sqlRezDokREZERVACIJA_ID: TFloatField;
    sqlRezDokTIP_DOKUMENT: TStringField;
    sqlRezDokPOT_DOKUMENT: TStringField;
    sqlRezDokVERZIJA: TStringField;
    sqlRezDokOSEBA_ID: TFloatField;
    sqlRezDokDATUM_DOKUMENTA: TDateTimeField;
    sqlRezDokDATUM_POSLAN: TDateTimeField;
    sqlRezDokVSEBINA: TMemoField;
    sqlRezDokSTATUS: TFloatField;
    sqlRezDokOSEBA_NAZIV: TStringField;
    sqlRezDokSTATUS_NAZIV: TStringField;
    sqlRezPoslanoREZERV_POSILJ_DOK_AI: TFloatField;
    sqlRezPoslanoREZERVACIJA_ID: TFloatField;
    sqlRezPoslanoDATUM_POSLAN: TDateTimeField;
    sqlRezPoslanoOSEBA_ID: TFloatField;
    sqlRezPoslanoNASLOV_PREJEMNIK: TStringField;
    sqlRezPoslanoNASLOV_POSILJATELJ: TStringField;
    sqlRezPoslanoNASLOV_REPLYTO: TStringField;
    sqlRezPoslanoSUBJECT: TStringField;
    sqlRezPoslanoSPOROCILO: TMemoField;
    sqlRezPoslanoSTATUS: TFloatField;
    sqlRezPoslanoOSEBA_NAZIV: TStringField;
    sqlRezPoslanoSTATUS_NAZIV: TStringField;
    sqlJS: TFDQuery;
    dsJS: TDataSource;
    sqlJSJEZIKOVNA_SKUPINA: TFloatField;
    sqlJSNAZIV: TStringField;
    sqlJSISO_OZNAKA: TStringField;
    sqlRezPoslanoJEZIKOVNA_SKUPINA: TFloatField;
    sqlRezDokJEZIKOVNA_SKUPINA: TFloatField;
    sqlRezPoslanoDokREZERV_POSILJ_DOK_AI: TFloatField;
    sqlRezPoslanoDokVRSTA_DOKUMENTA: TFloatField;
    sqlRezPoslanoDokDOKUMENT_ID: TFloatField;
    sqlRezPoslanoDokPOT_DOKUMENT: TStringField;
    sqlRezPoslanoDokVSEBINA_DOKUMENTA: TBlobField;
    sqlRezPoslanoDokVRSTA_DOKUMENTA_NAZIV: TStringField;
    sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI: TFloatField;
    sqlRezDokPredlogaVRSTA_PREDLOGE: TFloatField;
    sqlRezDokPredlogaTIP: TFloatField;
    sqlRezDokPredlogaJEZIKOVNA_SKUPINA: TFloatField;
    sqlRezDokPredlogaNAZIV: TStringField;
    sqlRezDokPredlogaVELJA_OD: TDateTimeField;
    sqlRezDokPredlogaVELJA_DO: TDateTimeField;
    sqlRezDokPredlogaNASLOV_REPLYTO: TStringField;
    sqlRezDokPredlogaSUBJECT: TStringField;
    sqlRezDokPredlogaVSEBINA: TMemoField;
    sqlRezDokPredlogaPOT_DOKUMENT: TStringField;
    sqlRezDokPredlogaV_UPORABI: TFloatField;
    sqlRezDokPriloga: TFDQuery;
    dsRezDokPriloga: TDataSource;
    sqlRezDokPrilogaREZERV_DOK_PREDLOGA_AI: TFloatField;
    sqlRezDokPrilogaVRSTA_PREDLOGE: TFloatField;
    sqlRezDokPrilogaTIP: TFloatField;
    sqlRezDokPrilogaJEZIKOVNA_SKUPINA: TFloatField;
    sqlRezDokPrilogaNAZIV: TStringField;
    sqlRezDokPrilogaVELJA_OD: TDateTimeField;
    sqlRezDokPrilogaVELJA_DO: TDateTimeField;
    sqlRezDokPrilogaPOT_DOKUMENT: TStringField;
    sqlRezDokPrilogaV_UPORABI: TFloatField;
    sqlNastPredlogeDokumentov: TFDQuery;
    dsNastPredlogeDokumentov: TDataSource;
    sqlNastPredlogeEmailov: TFDQuery;
    dsNastPredlogeEmailov: TDataSource;
    sqlNastPriloge: TFDQuery;
    dsNastPriloge: TDataSource;
    memTipPredlogeDokumentov: TFDMemTable;
    dsTipPredlogeDokumentov: TDataSource;
    sqlNastPredlogeDokumentovREZERV_DOK_PREDLOGA_AI: TFloatField;
    sqlNastPredlogeDokumentovVRSTA_PREDLOGE: TFloatField;
    sqlNastPredlogeDokumentovTIP: TFloatField;
    sqlNastPredlogeDokumentovJEZIKOVNA_SKUPINA: TFloatField;
    sqlNastPredlogeDokumentovNAZIV: TStringField;
    sqlNastPredlogeDokumentovVELJA_OD: TDateTimeField;
    sqlNastPredlogeDokumentovVELJA_DO: TDateTimeField;
    sqlNastPredlogeDokumentovVSEBINA: TMemoField;
    sqlNastPredlogeDokumentovV_UPORABI: TFloatField;
    sqlNastPredlogeEmailovREZERV_DOK_PREDLOGA_AI: TFloatField;
    sqlNastPredlogeEmailovVRSTA_PREDLOGE: TFloatField;
    sqlNastPredlogeEmailovTIP: TFloatField;
    sqlNastPredlogeEmailovJEZIKOVNA_SKUPINA: TFloatField;
    sqlNastPredlogeEmailovNAZIV: TStringField;
    sqlNastPredlogeEmailovVELJA_OD: TDateTimeField;
    sqlNastPredlogeEmailovVELJA_DO: TDateTimeField;
    sqlNastPredlogeEmailovNASLOV_REPLYTO: TStringField;
    sqlNastPredlogeEmailovSUBJECT: TStringField;
    sqlNastPredlogeEmailovVSEBINA: TMemoField;
    sqlNastPredlogeEmailovPOT_DOKUMENT: TStringField;
    sqlNastPredlogeEmailovV_UPORABI: TFloatField;
    sqlNastPrilogeREZERV_DOK_PREDLOGA_AI: TFloatField;
    sqlNastPrilogeVRSTA_PREDLOGE: TFloatField;
    sqlNastPrilogeTIP: TFloatField;
    sqlNastPrilogeJEZIKOVNA_SKUPINA: TFloatField;
    sqlNastPrilogeNAZIV: TStringField;
    sqlNastPrilogeVELJA_OD: TDateTimeField;
    sqlNastPrilogeVELJA_DO: TDateTimeField;
    sqlNastPrilogeNASLOV_REPLYTO: TStringField;
    sqlNastPrilogeSUBJECT: TStringField;
    sqlNastPrilogeVSEBINA: TMemoField;
    sqlNastPrilogePOT_DOKUMENT: TStringField;
    sqlNastPrilogeV_UPORABI: TFloatField;
    sqlSM: TFDQuery;
    dsSM: TDataSource;
    sqlSMOBRAT_ID: TFloatField;
    sqlSMDESTINACIJA: TStringField;
    sqlSMOBRAT: TStringField;
    sqlRezDokPredlogaISO_OZNAKA: TStringField;
    memTipPosiljanja: TFDMemTable;
    dsTipPosiljanja: TDataSource;
    sqlRezPoslanoTIP_POSILJANJA: TFloatField;
    sqlRezPoslanoDATUM_KREIRANJA: TDateTimeField;
    sqlRezDokTIP_DOKUMENT_NAZIV: TStringField;
    sqlRezDokPredlogaSORT: TFloatField;
    sqlNastPredlogeDokumentovNASLOV_REPLYTO: TStringField;
    sqlNastPredlogeDokumentovSUBJECT: TStringField;
    sqlNastPredlogeDokumentovPOT_DOKUMENT: TStringField;
    sqlNastPredlogeDokumentovSORT: TFloatField;
    sqlNastPredlogeEmailovSORT: TFloatField;
    sqlNastPrilogeSORT: TFloatField;
    sqlRezDokPredlogaNASLOV_SENDER: TStringField;
    sqlNastPredlogeEmailovNASLOV_SENDER: TStringField;
    sqlRezPoslanoNASLOV_SKP: TStringField;
    sqlRezDokPOGODBA_ID: TFloatField;
    sqlRezPoslanoPOGODBA_ID: TFloatField;
    sqlRezDokMICEGL_AI: TFloatField;
    sqlRezPoslanoMICEGL_AI: TFloatField;
    sqlTipPriloge: TFDQuery;
    dsTipPriloge: TDataSource;
    sqlTipPrilogeTIP_ID: TFloatField;
    sqlTipPrilogeTIP_NAZIV: TStringField;
    sqlDestinacije: TFDQuery;
    dsDestinacije: TDataSource;
    sqlDestinacijeDESTINACIJA_ID: TFloatField;
    sqlDestinacijeFIRMA: TStringField;
    sqlDestinacijeNAZIV: TStringField;
    sqlPonudbaRez_html: TFDQuery;
    sqlPonTT_osn: TFDQuery;
    sqlPonudbaTT: TFDQuery;
    sqlPonudbaTTOBRAT_ID: TFloatField;
    sqlPonudbaTTDATUM_ZAC: TDateTimeField;
    sqlPonudbaTTDATUM_KON: TDateTimeField;
    sqlPonudbaTTSTOSEB: TFloatField;
    sqlPonudbaTTSTORITEV_ID: TFloatField;
    sqlPonudbaRez_html_osn: TFDQuery;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    FloatField4: TFloatField;
    FloatField5: TFloatField;
    FloatField6: TFloatField;
    FloatField7: TFloatField;
    FloatField8: TFloatField;
    sqlPonubdaDodatno: TFDQuery;
    sqlPonubdaDodatnoNAZIV: TStringField;
    sqlPonubdaDodatnoKOLICINA: TFloatField;
    sqlPonubdaDodatnoCENA: TFloatField;
    sqlPonubdaOpombe: TFDQuery;
    sqlPonubdaOpombeNAZIV: TStringField;
    sqlPonubdaOpombeKOLICINA: TFloatField;
    sqlPonubdaOpombeCENA: TFloatField;
    sqlPonubdaRez_html_osn_MsSql: TFDQuery;
    sqlPonudbaRez_html_prefix: TFDQuery;
    sqlPonudbaRez_html_prefix_MsSql: TFDQuery;
    sqlMicePlacniki: TFDQuery;
    dsMicePlacniki: TDataSource;
    sqlMicePlacnikiPLACNIK_ID: TFloatField;
    sqlMicePlacnikiPLACNIK_NAZIV: TStringField;
    sqlRezDokEVROCANJE_ID: TFloatField;
    sqlRezPlacniki: TFDQuery;
    dsRezPlacniki: TDataSource;
    sqlRezPlacnikiPLACNIK_ID: TFloatField;
    sqlRezPlacnikiPLACNIK_NAZIV: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure sqlNastPredlogeDokumentovBeforePost(DataSet: TDataSet);
    procedure sqlNastPredlogeEmailovBeforePost(DataSet: TDataSet);
    procedure sqlNastPrilogeBeforePost(DataSet: TDataSet);
  private
    FOnPotrdiSpremembo: TPotrdiSprememboEvent;

    { Private declarations }
//    var predlogaSQL: string;
    function GetPredlogaNextID: Integer;
  public
    { Public declarations }
    var
      AktivnaBlokirana:Integer;
      TekociObrat : Integer;
      prikazSamoZadnjihDok: Boolean;
      listEmailNaslovi: TObjectList<TEmailNaslovi>;
      jePosiljateljMedPrejemniki: Boolean;
      pVirDok: Integer;
      pMiceTipProstorID: Integer; // Variabla za mice, ki nam pove kateri ID je za tip storitve prostor
      delajKonverzijo: Boolean; // Flag da ne dela dva krat konverzije, ki se sproži ko se na gridu predlog spremeni fokus na recordu
    procedure PripraviPregledDokumentov(pRezID: Integer; pPrikazSamoZadnjih: Boolean); Overload;
    procedure PripraviPregledDokumentov(pRezID: Integer; pPrikazSamoZadnjih: Boolean; pPogID, pMiceGlID: Integer); Overload;
    procedure PripraviPregledPoslanihMailov(pRezID: Integer); Overload;
    procedure PripraviPregledPoslanihMailov(pRezID: Integer; pPogID, pMiceGlID: Integer); Overload;
    procedure PripraviPregledPoslanihPrilog(pMsgID: Integer);
    procedure PripraviPredloge(pVrstaPredloge: Integer; pTip: Integer; pJezikovnaSkupina: Integer; pRezervacijaID: Integer); Overload;
    procedure PripraviPredloge(pVrstaPredloge: Integer; pTip: Integer; pJezikovnaSkupina: Integer; pRezervacijaID: Integer; pPogodbaID: Integer; pMiceGlAi: Integer); Overload;
    procedure PripraviPriloge(pJezikovnaSkupina: Integer; pRezervacijaID: Integer); Overload;
    procedure PripraviPriloge(pJezikovnaSkupina: Integer; pRezervacijaID: Integer; pPogodbaID: Integer; pMiceGlAi: Integer); Overload;
    procedure PripraviJezikovneSkupine();

    procedure PripraviNastavitvePredlogeDok(pPrikaziVse: Integer);
    procedure PripraviNastavitvePredlogeEmail(pPrikaziVse: Integer);
    procedure PripraviNastavitvePriloge(pPrikaziVse: Integer; pTip:Integer);
    procedure ShraniObrat(pPredlogaID, pObrat: Integer; pSelected: Boolean);
    procedure BrisiDokumentacijoRezervacije(pRezervId, pObrat: Integer);  //
    procedure PripraviEmailNaslove(pEmailPredloga_ID: Integer);
    procedure VrniPosiljateljEmail (var pEmail, pNaziv: string);
    procedure VrniPosiljateljEmailObrat (pObratId: Integer;var pEmail, pNaziv: string);
    procedure VrniPrejemnikEmail (var pEmail, pNaziv: string);
    procedure VrniReplyToEmail (var pEmail, pNaziv: string);
    procedure VrniBccEmail (var pEmail, pNaziv: string);
    procedure Split(Delimiter: Char; Str: string; ListOfStrings: TStrings);
    function IsValidEmailRegEx(const EmailAddress: string): boolean;
    procedure FiltrirajNastavitve(pNastavitev: Integer);
    function VrniObrateIzStoritevKongresa(pMiceGlAi: Integer): string;
    function VrniDestinacijoIzGlaveKongresa(pMiceGlAi: Integer): string;
    function KopirajPredlogoDokumenta(pDataSet: TDataSet): Integer;
    procedure KopirajNastavitve(pIzPredlogaAi, pVPredlogaAi: Integer);

    // datamodul messagedlg - property, ki drži funkijo z vprašanjem na formi
    property OnPotrdiSpremembo: TPotrdiSprememboEvent read FOnPotrdiSpremembo write FOnPotrdiSpremembo;
  end;

var
  dmRezervDokumenti: TdmRezervDokumenti;

implementation

uses
  UnitListeREC, DataSQL, UnitKonvertSQL, DataAutoincBlokirane, DataKronologija,
  UnitPrevod, AppGlob, Global_params, DataCheckPTT;

var
  lastPrikazSamoZadnjih: Boolean;
  memSqlNastPredlogeDokumentov, memSqlNastPredlogeEmailov: string;
  lastVirDok: Integer;
  sqlRezDokInicializiran: Boolean;

{$R *.DFM}

procedure TdmRezervDokumenti.DataModuleCreate(Sender: TObject);
var s:string;
begin

  listEmailNaslovi := TObjectList<TEmailNaslovi>.Create(True);
  lastPrikazSamoZadnjih := False;
  lastVirDok := -1;
  sqlRezDokInicializiran := False;

  if MSSQL then
  begin
    sqlRezDokVSEBINA.BlobType := ftWideMemo;

    s := sqlJS.SQL.Text;
    sqlJS.SQL.Text := StringReplace(s,'FROM DUAL', '', [rfIgnoreCase, rfReplaceAll]);

    s := sqlTipPriloge.SQL.Text;
    sqlTipPriloge.SQL.Text := StringReplace(s,'FROM DUAL', '', [rfIgnoreCase, rfReplaceAll]);

//    s := sqlMicePlacniki.SQL.Text;
//    sqlMicePlacniki.SQL.Text := StringReplace(s,'FROM DUAL', '', [rfIgnoreCase, rfReplaceAll]);
//    sqlMicePlacniki.SQL.Text := StringReplace(s,'||', '+', [rfIgnoreCase, rfReplaceAll]);
    sqlMicePlacniki.SQL.Text := 'SELECT 0 AS PLACNIK_ID, ''Vsi plaèniki'' AS PLACNIK_NAZIV ' +
                                'UNION SELECT PLACNIK_ID, PARTNER.NAZIV + '' ('' + Cast(PLACNIK_ID as varchar) + '')'' AS PLACNIK_NAZIV FROM MICE_VR ' +
                                'LEFT JOIN PARTNER ON MICE_VR.PLACNIK_ID = PARTNER.PARTNER_ID WHERE MICE_VR.MICEGL_AI = :MICEGL_AI AND COALESCE(MICE_VR.PONUDBA_DANE,0) = 1';

    sqlRezPlacniki.SQL.Text := 'SELECT 0.0 AS PLACNIK_ID, ''Brez plaènika'' AS PLACNIK_NAZIV ' +
                                'UNION SELECT PLACNIK_ID, PLACNIK_NAZIV + '' ('' + Cast(PLACNIK_ID as varchar) + '')'' AS PLACNIK_NAZIV FROM ( ' +
                                    'SELECT PLACNIK_ID, PARTNER.NAZIV AS PLACNIK_NAZIV FROM ( ' +
                                        'SELECT RD.REZERVACIJA_ID, RD.DOLOCILO_ID, R.NAR_PARTNER_ID AS PLACNIK_REZ, RD.NAR_PARTNER_ID AS PLACNIK_DOL, (CASE WHEN RD.NAR_PARTNER_ID IS NULL OR RD.NAR_PARTNER_ID = 0 THEN R.NAR_PARTNER_ID ELSE RD.NAR_PARTNER_ID END) AS PLACNIK_ID, RD.VERZIJA ' +
                                        'FROM REZERV_DOLOCILA RD ' +
                                        'INNER JOIN REZERVACIJA R ON R.REZERVACIJA_ID = RD.REZERVACIJA_ID ' +
                                        'WHERE RD.REZERVACIJA_ID = :REZERVACIJA_ID ' +
                                        'AND ((:VERZIJA = ''*'' OR :VERZIJA IS NULL) OR RD.VERZIJA = :VERZIJA) ' +
                                        'UNION ' +
                                        'SELECT R.REZERVACIJA_ID, 0 AS DOLOCILO_ID, 0 AS PLACNIK_REZ, 0 AS PLACNIK_DOL, R.NAR_PARTNER_ID AS PLACNIK_ID, NULL AS VERZIJA ' +
                                        'FROM REZERVACIJA R ' +
                                        'WHERE R.REZERVACIJA_ID = :REZERVACIJA_ID' +
                                    ') X ' +
                                    'LEFT JOIN PARTNER ON X.PLACNIK_ID = PARTNER.PARTNER_ID ' +
                                    'WHERE PLACNIK_ID IS NOT NULL' +
                                ') PL';
  end else
  begin
    sqlRezDokVSEBINA.BlobType := ftOraClob;
  end;
  lastPrikazSamoZadnjih := False;
//  predlogaSQL := sqlRezDokPredloga.SQL.Text;
  memSqlNastPredlogeDokumentov := sqlNastPredlogeDokumentov.SQL.Text;
  memSqlNastPredlogeEmailov := sqlNastPredlogeEmailov.SQL.Text;

  sqlTipPriloge.Active := True;
  delajKonverzijo := True;
end;

procedure TdmRezervDokumenti.PripraviPregledDokumentov(pRezID: Integer; pPrikazSamoZadnjih: Boolean);
begin
  PripraviPregledDokumentov(pRezID, pPrikazSamoZadnjih, 0, 0);
end;

procedure TdmRezervDokumenti.PripraviPregledDokumentov(pRezID: Integer; pPrikazSamoZadnjih: Boolean; pPogID, pMiceGlID: Integer);
var
  sql: string;
  zamenjajSQL: Boolean;

begin
  //zamenjajSQL := (lastPrikazSamoZadnjih <> pPrikazSamoZadnjih);
  zamenjajSQL := (not sqlRezDokInicializiran)
                 or (lastPrikazSamoZadnjih <> pPrikazSamoZadnjih)
                 or (lastVirDok <> pVirDok);

  if zamenjajSQL then
  begin
    sql := 'SELECT * FROM (' +
           'SELECT D.DOKUMENT_AI, D.REZERVACIJA_ID, D.TIP_DOKUMENT, D.POT_DOKUMENT, D.VERZIJA, D.OSEBA_ID, D.JEZIKOVNA_SKUPINA, D.DATUM_DOKUMENTA, D.DATUM_POSLAN, D.VSEBINA, D.STATUS, D.POGODBA_ID, D.MICEGL_AI, ' +
           ' D.EVROCANJE_ID, ' +
           ' O.NAZIV AS OSEBA_NAZIV, ' +
           'CASE D.STATUS  ' +
           ' WHEN 0 THEN ''Novo'' ' +
           ' WHEN 1 THEN ''Neposlan''  ' +
           ' WHEN 2 THEN ''Poslano'' ' +
           ' WHEN 3 THEN ''Ponovno poslano'' ' +
           ' WHEN 10 THEN ''Napaka pri pošiljanju'' ' +
           ' ELSE '''' ' +
           'END AS STATUS_NAZIV, ' +
           'CASE D.TIP_DOKUMENT ' +
           ' WHEN ''PON'' THEN ''Ponudba'' ' +
           ' WHEN ''POT'' THEN ''Potrditev'' ' +
           ' WHEN ''STO'' THEN ''Storno'' ' +
           ' WHEN ''OST'' THEN ''Ostalo'' ' +
           ' WHEN ''DOK'' THEN ''Dokument'' ' +
           ' WHEN ''PONMICE'' THEN ''Ponudba MICE'' ' +
           ' WHEN ''POTMICE'' THEN ''Potrditev MICE'' ' +
           ' WHEN ''STOMICE'' THEN ''Storno MICE'' ' +
           ' WHEN ''OSTMICE'' THEN ''Ostalo MICE'' ' +
           ' ELSE '''' ' +
           'END AS TIP_DOKUMENT_NAZIV ' +
           ' FROM REZERV_DOKUMENTI D ';

    if pPrikazSamoZadnjih then sql := sql +
           ' INNER JOIN ' +
           ' (SELECT MAX(DOKUMENT_AI) AS DOKUMENT_AI, TIP_DOKUMENT, JEZIKOVNA_SKUPINA ' +
           '    FROM REZERV_DOKUMENTI ' +
           '   WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND POGODBA_ID = :POGODBA_ID AND (0 = :MICEGL_AI OR MICEGL_AI = :MICEGL_AI)  AND TIP_DOKUMENT <> ''DOK'' ' +
           '   GROUP BY TIP_DOKUMENT, VERZIJA, JEZIKOVNA_SKUPINA ' +
           '  UNION ALL ' +
           '  SELECT DOKUMENT_AI AS DOKUMENT_AI, TIP_DOKUMENT, JEZIKOVNA_SKUPINA ' +
           '    FROM REZERV_DOKUMENTI ' +
           '   WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND POGODBA_ID = :POGODBA_ID AND (0 = :MICEGL_AI OR MICEGL_AI = :MICEGL_AI)  AND TIP_DOKUMENT = ''DOK'' ' +
           ' ) B ON B.DOKUMENT_AI = D.DOKUMENT_AI ';

    sql := sql +
          ' LEFT JOIN OSEBJE O ON O.OSEBA_ID = D.OSEBA_ID ' +
          ' WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND POGODBA_ID = :POGODBA_ID AND (0 = :MICEGL_AI OR MICEGL_AI = :MICEGL_AI) ';

    // Del, ki prikaže dokumente poslane na stari naèin - velja samo za rezervacije
    if pVirDok = 1 then
    sql := sql +
          ' UNION ALL ' +
          ' SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '''' AS TIP_DOKUMENT, POT_DOKUMENT_1, '''' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DAT_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS VSEBINA,' + ' 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVROCANJE_ID, '''' AS OSEBA_NAZIV, ''Poslano (stari naèin)'' AS STATUS_NAZIV, '''' AS TIP_DOKUMENT_NAZIV ' +
          ' FROM REZERVACIJA ' +
          ' WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_1 IS NOT NULL OR POT_DOKUMENT_1 <> '''') ' +
          ' UNION ALL ' +
          ' SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '''' AS TIP_DOKUMENT, POT_DOKUMENT_2, '''' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DAT_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS VSEBINA,' + ' 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVROCANJE_ID, '''' AS OSEBA_NAZIV, ''Poslano (stari naèin)'' AS STATUS_NAZIV, '''' AS TIP_DOKUMENT_NAZIV ' +
          ' FROM REZERVACIJA ' +
          ' WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_2 IS NOT NULL OR POT_DOKUMENT_2 <> '''') ' +
          ' UNION ALL ' +
          ' SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '''' AS TIP_DOKUMENT, POT_DOKUMENT_3, '''' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DAT_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS VSEBINA,' + ' 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVROCANJE_ID, '''' AS OSEBA_NAZIV, ''Poslano (stari naèin)'' AS STATUS_NAZIV, '''' AS TIP_DOKUMENT_NAZIV ' +
          ' FROM REZERVACIJA ' +
          ' WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_3 IS NOT NULL OR POT_DOKUMENT_3 <> '''') ' +
          ' UNION ALL ' +
          ' SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '''' AS TIP_DOKUMENT, POT_DOKUMENT_4, '''' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DAT_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS VSEBINA,' + ' 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVROCANJE_ID, '''' AS OSEBA_NAZIV, ''Poslano (stari naèin)'' AS STATUS_NAZIV, '''' AS TIP_DOKUMENT_NAZIV ' +
          ' FROM REZERVACIJA ' +
          ' WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_4 IS NOT NULL OR POT_DOKUMENT_4 <> '''') ' +
          ' UNION ALL ' +
          ' SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '''' AS TIP_DOKUMENT, POT_DOKUMENT_5, '''' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DAT_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS VSEBINA,' + ' 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVROCANJE_ID, '''' AS OSEBA_NAZIV, ''Poslano (stari naèin)'' AS STATUS_NAZIV, '''' AS TIP_DOKUMENT_NAZIV ' +
          ' FROM REZERVACIJA ' +
          ' WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_5 IS NOT NULL OR POT_DOKUMENT_5 <> '''') ' +
          ' UNION ALL ' +
          ' SELECT 0 AS DOKUMENT_AI, REZERVACIJA_ID, '''' AS TIP_DOKUMENT, POT_DOKUMENT_6, '''' AS VERZIJA, OSEBA_ID, 0 AS JEZIKOVNA_SKUPINA, DAT_REZERVACIJA AS DATUM_DOKUMENTA, NULL AS DATUM_POSLAN, NULL AS VSEBINA,' + ' 4 AS STATUS, 0 AS POGODBA_ID, 0 AS MICEGL_AI, 0 AS EVROCANJE_ID, '''' AS OSEBA_NAZIV, ''Poslano (stari naèin)'' AS STATUS_NAZIV, '''' AS TIP_DOKUMENT_NAZIV ' +
          ' FROM REZERVACIJA ' +
          ' WHERE REZERVACIJA_ID = :REZERVACIJA_ID AND (POT_DOKUMENT_6 IS NOT NULL OR POT_DOKUMENT_6 <> '''') ';

    sql := sql +
          ' ) X ' +
          ' ORDER BY DATUM_DOKUMENTA DESC';
  end;

  sqlRezDok.Close;
  if zamenjajSQL then
  begin
    sqlRezDok.SQL.Clear;
    sqlRezDok.SQL.Text := sql;

    //lastPrikazSamoZadnjih := pPrikazSamoZadnjih;
    lastPrikazSamoZadnjih := pPrikazSamoZadnjih;
    lastVirDok := pVirDok;
    sqlRezDokInicializiran := True;
  end;
  sqlRezDok.ParamByName('REZERVACIJA_ID').AsInteger := pRezID;
  sqlRezDok.ParamByName('POGODBA_ID').AsInteger := pPogID;
  sqlRezDok.ParamByName('MICEGL_AI').AsInteger := pMiceGlID;
  sqlRezDok.Active := True;
  prikazSamoZadnjihDok := pPrikazSamoZadnjih;
end;


procedure TdmRezervDokumenti.PripraviPregledPoslanihMailov(pRezID: Integer);
begin
  PripraviPregledPoslanihMailov(pRezID, 0, 0);
end;

procedure TdmRezervDokumenti.PripraviPregledPoslanihMailov(pRezID: Integer; pPogID, pMiceGlID: Integer);
begin
  sqlRezPoslano.Close;
  sqlRezPoslano.ParamByName('REZERVACIJA_ID').AsInteger := pRezID;
  sqlRezPoslano.ParamByName('POGODBA_ID').AsInteger := pPogID;
  sqlRezPoslano.ParamByName('MICEGL_AI').AsInteger := pMiceGlID;
  sqlRezPoslano.Active := True;
end;

procedure TdmRezervDokumenti.PripraviPregledPoslanihPrilog(pMsgID: Integer);
begin
  sqlRezPoslanoDok.Close;
  sqlRezPoslanoDok.ParamByName('REZERV_POSILJ_DOK_AI').AsInteger := pMsgID;
  sqlRezPoslanoDok.Active := True;
end;

procedure TdmRezervDokumenti.PripraviJezikovneSkupine();
begin
  sqlJS.Close;
  sqlJS.Active := True;
end;

procedure TdmRezervDokumenti.PripraviPredloge(pVrstaPredloge: Integer; pTip: Integer; pJezikovnaSkupina: Integer; pRezervacijaID: Integer);
begin
  PripraviPredloge(pVrstaPredloge, pTip, pJezikovnaSkupina, pRezervacijaID, 0, 0);
end;

procedure TdmRezervDokumenti.PripraviPredloge(pVrstaPredloge: Integer; pTip: Integer; pJezikovnaSkupina: Integer; pRezervacijaID: Integer; pPogodbaID: Integer; pMiceGlAi: Integer);
var
  sqlObr, obr: string;
begin
  // Èe gre za Pogodba -kongres ni omejitve glede obratov zto je drugi query
  if pVirDok = 1 then  //Rezervacija
  begin
    delajKonverzijo := False;
    sqlRezDokPredloga.SQL.Clear;
    sqlRezDokPredloga.SQL.Text :=  'SELECT PR.*, JS1.ISO_639_1 AS ISO_OZNAKA ' +
                                    'FROM REZERV_DOK_PREDLOGA PR ' +
                                    'LEFT JOIN JEZIKOVNA_SKUPINA JS1 ON PR.JEZIKOVNA_SKUPINA = JS1.JEZIKOVNA_SKUPINA ' +
                                    'WHERE PR.REZERV_DOK_PREDLOGA_AI IN ( ' +
                                    '    SELECT P.REZERV_DOK_PREDLOGA_AI ' +
                                    '    FROM REZERV_DOK_PREDLOGA P ' +
                                    '    INNER JOIN REZERV_DOK_PREDLOGA_OBR O ON P.REZERV_DOK_PREDLOGA_AI = O.REZERV_DOK_PREDLOGA_AI ' +
                                    '    LEFT JOIN JEZIKOVNA_SKUPINA JS ON P.JEZIKOVNA_SKUPINA = JS.JEZIKOVNA_SKUPINA ' +
                                    '    WHERE P.VRSTA_PREDLOGE = :VRSTA_PREDLOGE ' +
                                    '    AND (P.JEZIKOVNA_SKUPINA = 0 OR (P.JEZIKOVNA_SKUPINA = :JEZIKOVNA_SKUPINA OR 0 = :JEZIKOVNA_SKUPINA)) ' +
                                    '    AND (P.VELJA_OD <= :VELJA_OD OR P.VELJA_OD IS NULL) AND (P.VELJA_DO >= :VELJA_DO OR P.VELJA_DO IS NULL) ' +
                                    '    AND COALESCE(P.V_UPORABI, 0) <> 2 ' +
                                    '    AND ((O.OBRAT_ID IN ( SELECT OBRAT_ID FROM REZERVACIJA WHERE REZERVACIJA_ID = :REZERVACIJA_ID ' +
                                    '                          UNION ALL ' +
                                    '                          SELECT OBRAT_ID FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID = :REZERVACIJA_ID) AND :POGODBA_ID = 0) ' +
                                    '        ) ' +
                                    '    AND (:POGODBA_ID = 0) ' +
                                    '    AND (P.TIP = 0 OR P.TIP = :TIP OR 0 = :TIP) ' +
                                    ') ' +
                                    'ORDER BY PR.SORT ';
    delajKonverzijo := True;
  end else
  if pVirDok = 3 then  //Pogodba - kongres
  begin
//    obr := VrniObrateIzStoritevKongresa(pMiceGlAi);
    obr := VrniDestinacijoIzGlaveKongresa(pMiceGlAi);

//    grdVzorciDok_tv.OnFocusedRecordChanged := nil;
    delajKonverzijo := False;
    sqlRezDokPredloga.SQL.Clear;
    sqlRezDokPredloga.SQL.Text :=  'SELECT PR.*, JS1.ISO_639_1 AS ISO_OZNAKA ' +
                                    'FROM REZERV_DOK_PREDLOGA PR ' +
                                    'LEFT JOIN JEZIKOVNA_SKUPINA JS1 ON PR.JEZIKOVNA_SKUPINA = JS1.JEZIKOVNA_SKUPINA ' +
                                    'WHERE PR.REZERV_DOK_PREDLOGA_AI IN ( ' +
                                    '    SELECT P.REZERV_DOK_PREDLOGA_AI ' +
                                    '    FROM REZERV_DOK_PREDLOGA P ';
     if obr <> '' then  sqlRezDokPredloga.SQL.Append('    INNER JOIN REZERV_DOK_PREDLOGA_OBR O ON P.REZERV_DOK_PREDLOGA_AI = O.REZERV_DOK_PREDLOGA_AI ');
    sqlRezDokPredloga.SQL.Append('     LEFT JOIN JEZIKOVNA_SKUPINA JS ON P.JEZIKOVNA_SKUPINA = JS.JEZIKOVNA_SKUPINA ' +
                                    '    WHERE P.VRSTA_PREDLOGE = :VRSTA_PREDLOGE ' +
                                    '    AND (P.JEZIKOVNA_SKUPINA = 0 OR (P.JEZIKOVNA_SKUPINA = :JEZIKOVNA_SKUPINA OR 0 = :JEZIKOVNA_SKUPINA)) ' +
                                    '    AND (P.VELJA_OD <= :VELJA_OD OR P.VELJA_OD IS NULL) AND (P.VELJA_DO >= :VELJA_DO OR P.VELJA_DO IS NULL) ' +
                                    '    AND COALESCE(P.V_UPORABI, 0) <> 2 ');

     if obr <> '' then  sqlRezDokPredloga.SQL.Append( '    AND (O.OBRAT_ID IN (' + obr + ' )) ');

     sqlRezDokPredloga.SQL.Append('    AND (:REZERVACIJA_ID = 0) ' +
                                    '    AND (:POGODBA_ID > 0) ' +
                                    '    AND (P.TIP = 0 OR P.TIP = :TIP OR 0 = :TIP) ' +
                                    ') ' +
                                    'ORDER BY PR.SORT ');
     delajKonverzijo := True;
//     grdVzorciDok_tv.OnFocusedRecordChanged := grdVzorciDok_tvFocusedRecordChanged;
  end;


  sqlRezDokPredloga.Close;
  sqlRezDokPredloga.ParamByName('VRSTA_PREDLOGE').AsInteger := pVrstaPredloge;
  sqlRezDokPredloga.ParamByName('JEZIKOVNA_SKUPINA').AsInteger := pJezikovnaSkupina;
  // RezervacijaID potrebujemo, da lahko dobimo obrate iz glave in doloèil
  sqlRezDokPredloga.ParamByName('REZERVACIJA_ID').AsInteger := pRezervacijaID;
  // Pri kongresu ne gredamo na obrate
  sqlRezDokPredloga.ParamByName('POGODBA_ID').AsInteger := pPogodbaID;
  sqlRezDokPredloga.ParamByName('TIP').AsInteger := pTip;
  sqlRezDokPredloga.ParamByName('VELJA_OD').AsDate := Date;
  sqlRezDokPredloga.ParamByName('VELJA_DO').AsDate := Date;
  sqlRezDokPredloga.Active := True;
end;

procedure TdmRezervDokumenti.PripraviPriloge(pJezikovnaSkupina: Integer; pRezervacijaID: Integer);
begin
  PripraviPriloge(pJezikovnaSkupina, pRezervacijaID, 0, 0);
end;

procedure TdmRezervDokumenti.PripraviPriloge(pJezikovnaSkupina: Integer; pRezervacijaID: Integer; pPogodbaID: Integer; pMiceGlAi: Integer);
var
  obr: string;
begin
//  obr := VrniObrateIzStoritevKongresa(pMiceGlAi);
  obr := VrniDestinacijoIzGlaveKongresa(pMiceGlAi);
  sqlRezDokPriloga.Close;
  sqlRezDokPriloga.SQL.Text :=  'SELECT * ' +
                                'FROM REZERV_DOK_PREDLOGA PR ' +
                                'WHERE PR.REZERV_DOK_PREDLOGA_AI IN ( ' +
                                '    SELECT P.REZERV_DOK_PREDLOGA_AI ' +
                                '    FROM REZERV_DOK_PREDLOGA P ';
//  if (obr <> '') or (pRezervacijaID > 0)  then
    sqlRezDokPriloga.SQL.Append('    INNER JOIN REZERV_DOK_PREDLOGA_OBR O ON P.REZERV_DOK_PREDLOGA_AI = O.REZERV_DOK_PREDLOGA_AI ');

  sqlRezDokPriloga.SQL.Append('    WHERE P.VRSTA_PREDLOGE = :VRSTA_PREDLOGE ' +
                                '    AND (P.JEZIKOVNA_SKUPINA = 0 OR (P.JEZIKOVNA_SKUPINA = :JEZIKOVNA_SKUPINA OR 0 = :JEZIKOVNA_SKUPINA)) ' +
                                '    AND (P.VELJA_OD <= :VELJA_OD OR P.VELJA_OD IS NULL) AND (P.VELJA_DO >= :VELJA_DO OR P.VELJA_DO IS NULL) ' +
                                '    AND COALESCE(P.V_UPORABI, 0) <> 2 ' +
                                '    AND ((O.OBRAT_ID IN ( SELECT OBRAT_ID FROM REZERVACIJA WHERE REZERVACIJA_ID = :REZERVACIJA_ID ' +
                                '                          UNION ALL ' +
                                '                          SELECT OBRAT_ID FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID = :REZERVACIJA_ID) AND :POGODBA_ID = 0 AND TIP = 1) ' +
                                '                     OR (:POGODBA_ID > 0 AND :REZERVACIJA_ID = 0 AND TIP = 3 ');
  if (obr <> '') then sqlRezDokPriloga.SQL.Append('       AND O.OBRAT_ID IN (' + obr + ')');
  sqlRezDokPriloga.SQL.Append( '        )) ' +
                                ') ' +
                                'ORDER BY PR.SORT ');
  sqlRezDokPriloga.ParamByName('VRSTA_PREDLOGE').AsInteger := 3; // Priloga
  sqlRezDokPriloga.ParamByName('JEZIKOVNA_SKUPINA').AsInteger := pJezikovnaSkupina;
  sqlRezDokPriloga.ParamByName('VELJA_OD').AsDate := Date;
  sqlRezDokPriloga.ParamByName('VELJA_DO').AsDate := Date;
  // RezervacijaID potrebujemo, da lahko dobimo obrate iz glave in doloèil
  sqlRezDokPriloga.ParamByName('REZERVACIJA_ID').AsInteger := pRezervacijaID;
  // Pri kongresu ne gledamo na obrate
  sqlRezDokPriloga.ParamByName('POGODBA_ID').AsInteger := pPogodbaID;
  sqlRezDokPriloga.Active := True;
end;

procedure TdmRezervDokumenti.sqlNastPredlogeDokumentovBeforePost(DataSet: TDataSet);
var vsebOld: Variant;
begin
  // Kontrole podatkov èe je predloga aktivna
  if sqlNastPredlogeDokumentovV_UPORABI.AsInteger = 1 then
  begin
    if (sqlNastPredlogeDokumentovNAZIV.AsString = '') then
    begin
      raise Exception.Create('Naziv predloge dokumenta je obvezen!');
//      ShowMessage('Naziv predloge dokumenta je obvezen!');
//      Abort;
    end;
    if (sqlNastPredlogeDokumentovTIP.AsInteger = 0) then
    begin
      raise Exception.Create('Izberite tip predloge dokumenta!');
//      ShowMessage('Izberite tip predloge dokumenta!');
//      Abort;
    end;
    if (sqlNastPredlogeDokumentovVSEBINA.AsWideString = '') then
    begin
      raise Exception.Create('Vnesite HTML vsebino predloge dokumenta!');
//      ShowMessage('Vnesite HTML vsebino predloge dokumenta!');
//      Abort;
    end;

  end;

  // Dodatno opozorilo o spremembi predloge
  vsebOld := sqlNastPredlogeDokumentovVSEBINA.OldValue;
  if vsebOld = Null then vsebOld := '';
  if (vsebOld <> '') and (vsebOld <> sqlNastPredlogeDokumentovVSEBINA.Value) then
  begin
    //if (MessageDlg('Spremenili ste vsebino predloge dokumenta!' + sLineBreak + sLineBreak +'Ali ste preprièani, da jo želite shraniti?',mtConfirmation, mbYesNo, 0) = mrNo) then Abort;
    // datamodul messagedlg
    if Assigned(FOnPotrdiSpremembo) and
    (not FOnPotrdiSpremembo('Spremenili ste vsebino predloge dokumenta!' + sLineBreak + sLineBreak + 'Ali ste preprièani, da jo želite shraniti?')) then
    Abort;
  end;

  dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now, 'UREJANJE PREDLOGE DOKUMENTOV - PREDLOGA:'+ sqlNastPredlogeDokumentovNAZIV.AsString + ' PREDLOGA_AI:' + sqlNastPredlogeDokumentovREZERV_DOK_PREDLOGA_AI.AsString);

  // Dobimo naslednji ID predloge
  if sqlNastPredlogeDokumentov.State in [dsInsert]
    then sqlNastPredlogeDokumentovREZERV_DOK_PREDLOGA_AI.AsInteger := GetPredlogaNextID;
end;

procedure TdmRezervDokumenti.sqlNastPredlogeEmailovBeforePost(DataSet: TDataSet);
var vsebOld: Variant;
begin
  // Kontrole podatkov samo èe je aktiven
  if sqlNastPredlogeEmailovV_UPORABI.AsInteger = 1 then
  begin
    if (sqlNastPredlogeEmailovNAZIV.AsString = '') then
    begin
      raise Exception.Create('Naziv predloge e-sporoèila je obvezen!');
//      ShowMessage('Naziv predloge e-sporoèila je obvezen!');
//      Abort;
    end;
    if (sqlNastPredlogeEmailovSUBJECT.AsString = '') then
    begin
      raise Exception.Create('Zadeva E-sporèila je obvezna!');
//      ShowMessage('Zadeva E-sporèila je obvezna!');
//      Abort;
    end;
    if (sqlNastPredlogeEmailovVSEBINA.AsWideString = '') then
    begin
      raise Exception.Create('Vnesite HTML vsebino e-sporoèila!');
//      ShowMessage('Vnesite HTML vsebino e-sporoèila!');
//      Abort;
    end;
//    if (sqlNastPredlogeEmailov.State in [dsEdit]) and
//       (sqlNastPredlogeEmailovREZERV_DOK_PREDLOGA_AI.AsInteger > 0) and
//       (sqlNastPredlogeEmailovV_UPORABI.AsInteger = sqlNastPredlogeEmailovV_UPORABI.OldValue) then
//    begin
//      dmSQL.Query('SELECT OBRAT_ID FROM REZERV_DOK_PREDLOGA_OBR WHERE TIP_NAST = 0 AND REZERV_DOK_PREDLOGA_AI = ' + IntToStr(sqlNastPredlogeEmailovREZERV_DOK_PREDLOGA_AI.AsInteger), 'dbRecepc');
//      // Obvezno mora biti izbran vsaj en obrat
//      if dmSQL.Prazno then
//      begin
//        ShowMessage('Izbran mora biti vsaj en obrat!');
//        Abort;
//      end;
//    end;
  end;

  // Dodatno opozorilo o spremembi predloge
  vsebOld := sqlNastPredlogeEmailovVSEBINA.OldValue;
  if vsebOld = Null then vsebOld := '';
  if (vsebOld <> '') and (vsebOld <> sqlNastPredlogeEmailovVSEBINA.Value) then
  begin
    //if (MessageDlg('Spremenili ste vsebino predloge emaila!' + sLineBreak + sLineBreak +'Ali ste preprièani, da jo želite shraniti?',mtConfirmation, mbYesNo, 0) = mrNo) then Abort;
    // datamodul messagedlg odklop
    if Assigned(FOnPotrdiSpremembo) and
      (not FOnPotrdiSpremembo('Spremenili ste vsebino predloge emaila!' + sLineBreak + sLineBreak + 'Ali ste preprièani, da jo želite shraniti?')) then
      Abort;
  end;

  dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now, 'UREJANJE PREDLOGE EMAILOV - PREDLOGA:'+ sqlNastPredlogeEmailovNAZIV.AsString + ' PREDLOGA_AI:' + sqlNastPredlogeEmailovREZERV_DOK_PREDLOGA_AI.AsString);

  // Dobimo naslednji ID predloge
  if sqlNastPredlogeEmailov.State in [dsInsert]
    then sqlNastPredlogeEmailovREZERV_DOK_PREDLOGA_AI.AsInteger := GetPredlogaNextID;
end;

procedure TdmRezervDokumenti.sqlNastPrilogeBeforePost(DataSet: TDataSet);
begin
  // Kontrole podatkov
  if sqlNastPrilogeV_UPORABI.AsInteger = 1 then
  begin
    if (sqlNastPrilogeNAZIV.AsString = '') then
    begin
      raise Exception.Create('Naziv priloge je obvezen!');
//      ShowMessage('Naziv priloge je obvezen!');
//      Abort;
    end;
    if (sqlNastPrilogePOT_DOKUMENT.AsString = '') then
    begin
      raise Exception.Create('Pot do dokumenta priloge je obvezna!');
//      ShowMessage('Pot do dokumenta priloge je obvezna!');
//      Abort;
    end;
  end;

  dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now, 'UREJANJE PRILOGE:'+ sqlNastPrilogeNAZIV.AsString + ' PREDLOGA_AI:' + sqlNastPrilogeREZERV_DOK_PREDLOGA_AI.AsString);

  // Dobimo naslednji ID predloge
  if sqlNastPriloge.State in [dsInsert]
    then sqlNastPrilogeREZERV_DOK_PREDLOGA_AI.AsInteger := GetPredlogaNextID;
end;

procedure TdmRezervDokumenti.PripraviNastavitvePredlogeDok(pPrikaziVse: Integer);
begin
  sqlNastPredlogeDokumentov.Close;
  sqlNastPredlogeDokumentov.ParamByName('VELJA_OD').AsDate := Date;
  sqlNastPredlogeDokumentov.ParamByName('VELJA_DO').AsDate := Date;
  sqlNastPredlogeDokumentov.ParamByName('PRIKAZI_VSE').AsInteger := pPrikaziVse;
  sqlNastPredlogeDokumentov.Active := True;
end;


procedure TdmRezervDokumenti.PripraviNastavitvePredlogeEmail(pPrikaziVse: Integer);
begin
  sqlNastPredlogeEmailov.Close;
  sqlNastPredlogeEmailov.ParamByName('VELJA_OD').AsDate := Date;
  sqlNastPredlogeEmailov.ParamByName('VELJA_DO').AsDate := Date;
  sqlNastPredlogeEmailov.ParamByName('PRIKAZI_VSE').AsInteger := pPrikaziVse;
  sqlNastPredlogeEmailov.Active := True;
end;

procedure TdmRezervDokumenti.PripraviNastavitvePriloge(pPrikaziVse: Integer; pTip:Integer);
begin
  sqlNastPriloge.Close;
  sqlNastPriloge.ParamByName('VELJA_OD').AsDate := Date;
  sqlNastPriloge.ParamByName('VELJA_DO').AsDate := Date;
  sqlNastPriloge.ParamByName('PRIKAZI_VSE').AsInteger := pPrikaziVse;
  sqlNastPriloge.ParamByName('TIP').AsInteger := pTip;
  sqlNastPriloge.Active := True;
end;

// BRIŠEMO ALI DODAJAMO ZAPISE V TABELO REZERV_DOK_PREDLOGA_OBR
procedure TdmRezervDokumenti.ShraniObrat(pPredlogaID, pObrat: Integer; pSelected: Boolean);
var i: Integer;
begin
  // pObrat parameter je lahko obrat_id ali firma
  if pObrat > 0 then
  begin
    if pSelected then
    begin
      dmSQL.Query('SELECT OBRAT_ID FROM REZERV_DOK_PREDLOGA_OBR ' +
                  ' WHERE REZERV_DOK_PREDLOGA_AI = ' + IntToStr(pPredlogaID) + ' AND OBRAT_ID = ' + IntToStr(pObrat), 'dbRecepc');
      if dmSQL.Prazno then
      begin
        dmSQL.Exec('INSERT INTO REZERV_DOK_PREDLOGA_OBR (REZERV_DOK_PREDLOGA_AI, TIP_NAST, OBRAT_ID)' +
                  ' VALUES ('+ IntToStr(pPredlogaID) + ', 0, ' + IntToStr(pObrat) + ')', 'dbRecepc');
      end;

    end else
    begin
      dmSQL.Exec('DELETE FROM REZERV_DOK_PREDLOGA_OBR ' +
                  ' WHERE REZERV_DOK_PREDLOGA_AI = '+ IntToStr(pPredlogaID) + ' AND OBRAT_ID = ' + IntToStr(pObrat), 'dbRecepc');
    end;
  end;
end;

function TdmRezervDokumenti.GetPredlogaNextID: Integer;
var
  nextID: TFDQuery;
begin
  nextID := TFDQuery.Create(nil);
  try
    nextID.ConnectionName := 'DBRECEPC';
    //nextID.SQL.Text := 'SELECT (MAX(REZERV_DOK_PREDLOGA_AI) + 1) AS ID FROM REZERV_DOK_PREDLOGA'; // To vrne null èe ni nobenega zapisa ZL - 28.01.2025
    nextID.SQL.Text := 'SELECT (COALESCE(MAX(REZERV_DOK_PREDLOGA_AI),0) + 1) AS ID FROM REZERV_DOK_PREDLOGA';
    nextID.Active := True;
    Result := nextID.Fields[0].AsInteger;
  finally
    FreeAndNil(nextID);
  end;
end;

// BRIŠEMO ALI DODAJAMO ZAPISE V TABELO REZERV_DOK_PREDLOGA_OBR
procedure TdmRezervDokumenti.BrisiDokumentacijoRezervacije(pRezervId, pObrat: Integer);
var i: Integer;
begin
  if pRezervId = 0 then Exit;

  // Pobrišemo poslane kreirane pdf dokumente
  dmSQL.Query('SELECT REZERV_POSILJ_DOK_VR.POT_DOKUMENT FROM REZERV_POSILJ_DOK ' +
              'LEFT JOIN REZERV_POSILJ_DOK_VR ON REZERV_POSILJ_DOK.REZERV_POSILJ_DOK_AI = REZERV_POSILJ_DOK_VR.REZERV_POSILJ_DOK_AI ' +
              'WHERE REZERVACIJA_ID = ' + IntToStr(pRezervId) + ' AND REZERV_POSILJ_DOK.MICEGL_AI = 0', 'dbRecepc');
  while not dmSQL.SQL.Eof do
  begin
    if (dmSQL.SQL.Fields[0].AsString <> '') and FileExists(dmSQL.SQL.Fields[0].AsString) then
    begin
      dmKronologija.VpisiKronologijo(pObrat,AppGlob.Uporabnik,Now,
                         'BRISANJE DOKUMENTA REZERVACIJE - REZ:'+
                         IntToStr(pRezervId)+
                         ' - ' + dmSQL.SQL.Fields[0].AsString);
      try
        DeleteFile(dmSQL.SQL.Fields[0].AsString);
      except

      end;
    end;
    dmSQL.SQL.next;
  end;
  // Pobrišemo vse zapise poslanih dokumentov
  dmSQL.Exec('DELETE FROM REZERV_POSILJ_DOK_VR WHERE REZERV_POSILJ_DOK_AI IN ( ' +
              'SELECT REZERV_POSILJ_DOK_VR.REZERV_POSILJ_DOK_AI FROM REZERV_POSILJ_DOK ' +
              'LEFT JOIN REZERV_POSILJ_DOK_VR ON REZERV_POSILJ_DOK.REZERV_POSILJ_DOK_AI = REZERV_POSILJ_DOK_VR.REZERV_POSILJ_DOK_AI ' +
              'WHERE REZERVACIJA_ID = ' + IntToStr(pRezervId) + ' AND REZERV_POSILJ_DOK.MICEGL_AI = 0)', 'dbRecepc');

  // Pobrišemo vse zapise poslanih mailov
  dmSQL.Exec('DELETE FROM REZERV_POSILJ_DOK WHERE REZERVACIJA_ID = ' + IntToStr(pRezervId) + ' AND MICEGL_AI = 0', 'dbRecepc');

  // Pobrišemo vse zapise dokumentov
  dmSQL.Exec('DELETE FROM REZERV_DOKUMENTI WHERE REZERVACIJA_ID = ' + IntToStr(pRezervId) + ' AND MICEGL_AI = 0', 'dbRecepc');

  dmKronologija.VpisiKronologijo(pObrat,AppGlob.Uporabnik,Now,
                                 'BRISANJE CELOTNE DOKUMENTACIJE REZERVACIJE - REZ:'+
                                 IntToStr(pRezervId));

end;


procedure TdmRezervDokumenti.PripraviEmailNaslove(pEmailPredloga_ID: Integer);
var
  eml: TEmailNaslovi;
  prm: TStringList;
  i, j, c: Integer;
  s: Byte;
  isINI, flg: Boolean;
  nast, nastPart, p: string;
  nastList, nastPartList: TStringList;
begin

//  if not Assigned(listEmailNaslovi) then listEmailNaslovi := TObjectList<TEmailNaslovi>.Create();
  listEmailNaslovi.Clear;

  // Zberemo vse email naslove:

  // Brez maila¸
  eml := TEmailNaslovi.Create;
  eml.ID := 0;
  eml.Naziv := '';
  eml.Email := '';
  eml.IsPosiljatelj := False;
  eml.IsPrejemnik := False;
  eml.IsReplyTo := False;
  eml.PosiljateljSort := 0;
  eml.ReplyToSort := 0;
  eml.IsBcc := False;
  eml.BccSort := 0;
  listEmailNaslovi.Add(eml);

  // BCC
  eml := TEmailNaslovi.Create;
  eml.ID := 8;
  eml.Naziv := '';
  eml.Email := Email_poslji_bcc_na_mail_prm;
  eml.IsPosiljatelj := False;
  eml.IsPrejemnik := False;
  eml.IsReplyTo := False;
  eml.PosiljateljSort := 0;
  eml.ReplyToSort := 0;
  eml.IsBcc := True;
  eml.BccSort := 0;
  listEmailNaslovi.Add(eml);

  // 1 = EMAIL_OSEBJE
  // 2 = EMAIL_OSEBJE_REPLYTO
  dmSQL.Query('SELECT NAZIV, EMAIL, REPLY_TO_EMAIL, REPLY_TO_EMAIL2 FROM OSEBJE WHERE OSEBA_ID = '+IntToStr(AppGlob.Uporabnik), 'dbRecepc');
  if not dmSQL.Prazno then
  begin
    if dmSQL.SQL.FieldByName('EMAIL').AsString <> '' then
    begin
      eml := TEmailNaslovi.Create;
      eml.ID := 1;
      eml.Naziv := dmSQL.SQL.FieldByName('NAZIV').AsString;
      eml.Email := dmSQL.SQL.FieldByName('EMAIL').AsString;
      eml.IsPosiljatelj := False;
      eml.IsPrejemnik := False;
      eml.IsReplyTo := False;
      eml.PosiljateljSort := 0;
      eml.ReplyToSort := 0;
      eml.IsBcc := False;
      eml.BccSort := 0;
      listEmailNaslovi.Add(eml);
    end;
    if dmSQL.SQL.FieldByName('REPLY_TO_EMAIL').AsString <> '' then
    begin
      eml := TEmailNaslovi.Create;
      eml.ID := 2;
      eml.Naziv := dmSQL.SQL.FieldByName('NAZIV').AsString;
      eml.Email := dmSQL.SQL.FieldByName('REPLY_TO_EMAIL').AsString;
      eml.IsPosiljatelj := False;
      eml.IsPrejemnik := False;
      eml.IsReplyTo := False;
      eml.PosiljateljSort := 0;
      eml.ReplyToSort := 0;
      eml.IsBcc := False;
      eml.BccSort := 0;
      listEmailNaslovi.Add(eml);
    end;
    if dmSQL.SQL.FieldByName('REPLY_TO_EMAIL2').AsString <> '' then
    begin
      eml := TEmailNaslovi.Create;
      eml.ID := 5;
      eml.Naziv := dmSQL.SQL.FieldByName('NAZIV').AsString;
      eml.Email := dmSQL.SQL.FieldByName('REPLY_TO_EMAIL2').AsString;
      eml.IsPosiljatelj := False;
      eml.IsPrejemnik := False;
      eml.IsReplyTo := False;
      eml.PosiljateljSort := 0;
      eml.ReplyToSort := 0;
      eml.IsBcc := False;
      eml.BccSort := 0;
      listEmailNaslovi.Add(eml);
    end;
  end;

  // 4 = EMAIL_INI_E_MAIL_NASLOV
  if EmailNaslov_prm <> '' then
  begin
    eml := TEmailNaslovi.Create;
    eml.ID := 4;
    eml.Naziv := EmailIme_prm;
    eml.Email := EmailNaslov_prm;
    eml.IsPosiljatelj := False;
    eml.IsPrejemnik := False;
    eml.IsReplyTo := False;
    eml.PosiljateljSort := 0;
    eml.ReplyToSort := 0;
    eml.IsBcc := False;
    eml.BccSort := 0;
    listEmailNaslovi.Add(eml);
  end;

  if pEmailPredloga_ID > 0 then
  begin
    dmSQL.Query('SELECT NASLOV_REPLYTO, NASLOV_SENDER FROM REZERV_DOK_PREDLOGA WHERE REZERV_DOK_PREDLOGA_AI = ' + IntToStr(pEmailPredloga_ID), 'dbRecepc');
    if not dmSQL.Prazno then
    begin
      // 3 = EMAIL_PREDLOGA_REPLAYTO
      if dmSQL.SQL.FieldByName('NASLOV_REPLYTO').AsString <> '' then
      begin
        eml := TEmailNaslovi.Create;
        eml.ID := 3;
        eml.Naziv := '';
        eml.Email := dmSQL.SQL.FieldByName('NASLOV_REPLYTO').AsString; // dmRezervDokumenti.sqlRezDokPredlogaNASLOV_REPLYTO.Text;
        eml.IsPosiljatelj := False;
        eml.IsPrejemnik := False;
        eml.IsReplyTo := False;
        eml.PosiljateljSort := 0;
        eml.ReplyToSort := 0;
        eml.IsBcc := False;
        eml.BccSort := 0;
        listEmailNaslovi.Add(eml);
      end;

      // 6 = EMAIL_PREDLOGA_POSILJATELJ
      if dmSQL.SQL.FieldByName('NASLOV_SENDER').AsString <> '' then
      begin
        eml := TEmailNaslovi.Create;
        eml.ID := 6;
        eml.Naziv := '';
        eml.Email := dmSQL.SQL.FieldByName('NASLOV_SENDER').AsString; // dmRezervDokumenti.sqlRezDokPredlogaNASLOV_SENDER.Text;
        eml.IsPosiljatelj := False;
        eml.IsPrejemnik := False;
        eml.IsReplyTo := False;
        eml.PosiljateljSort := 0;
        eml.ReplyToSort := 0;
        eml.IsBcc := False;
        eml.BccSort := 0;
        listEmailNaslovi.Add(eml);
      end;
    end;
  end;

  // 5 = STR_MESTO.EMAIL POŠILJATELJA
  eml := TEmailNaslovi.Create;
  eml.ID := 9;
  eml.Naziv := '';
  eml.Email := '';
  eml.IsPosiljatelj := False;
  eml.IsPrejemnik := False;
  eml.IsReplyTo := False;
  eml.PosiljateljSort := 0;
  eml.ReplyToSort := 0;
  eml.IsBcc := False;
  eml.BccSort := 0;
  listEmailNaslovi.Add(eml);

  // Preverimo èe ima nastavitev POŠILJATELJA v bazi
  dmSQL.Query('SELECT NASTAVITEV FROM REZERV_DOK_PREDLOGA_OBR WHERE TIP_NAST = 1 AND REZERV_DOK_PREDLOGA_AI = ' + IntToStr(pEmailPredloga_ID), 'dbRecepc');
  isINI := True;
  if not dmSQL.Prazno and (dmSQL.SQL.Fields[0].AsString <> '') then
  begin
    nast := dmSQL.SQL.Fields[0].AsString;
    nastList := TStringList.Create;
    try
      Split('|', nast, nastList);
      for i := 0 to nastList.Count - 1 do
      begin
        if (i = 0) then
        begin
          if (nastList[i] = 'FALSE') then isINI := False;
          Break;
        end;
      end;
    finally
      nastList.Free;
    end;
  end;

  if isINI then
  begin
    // Glede na nastavitve parametrov EMAIL_POSILJATELJ_PRIORITETA in EMAIL_REPLAY_TO_PRIORITETA
    // Nastavimo kam kateri email sodi in kateri je privzet
    if Email_Posiljatelj_prioriteta_prm <> '' then
    begin
      prm := TStringList.Create;
      try
        ExtractStrings([','], [], PChar(Trim(Email_Posiljatelj_prioriteta_prm)), prm);
        if prm.Count > 0 then
        begin
          s:= 0;
          for i := 0  to prm.Count - 1 do
          begin
            try
              c := StrToInt(prm[i]);
              for j := 0 to listEmailNaslovi.Count -1 do
              begin
                if listEmailNaslovi[j].ID = c then
                begin
                  listEmailNaslovi[j].IsPosiljatelj := True;
                  listEmailNaslovi[j].PosiljateljSort := s;
                  Inc(s);
                end;
              end;
            except

            end;
          end;
        end
      finally
        prm.Free;
      end;
    end;
  end else
  begin

    nast := dmSQL.SQL.Fields[0].AsString;
    nastList := TStringList.Create;
    try
      dmRezervDokumenti.Split('|', nast, nastList);
      s:= 0;
      for i := 0 to nastList.Count - 1 do
      begin
        if (i = 0) then
        begin
  //        if listEmailNaslovi[j].ID = 9 then begin
  //          listEmailNaslovi[j].IsPosiljatelj := True;
  //          listEmailNaslovi[j].PosiljateljSort := s;
  //          Inc(s);
  //        end;
  //        if (nastList[i] = 'TRUE') then isINI := True;
        end else
        begin
          nastPartList := TStringList.Create;
          try
            dmRezervDokumenti.Split(';', nastList[i], nastPartList);
            // Izbrana je custom nastavitev - preberemo iz nastavitve
            if (nastPartList.Count > 1) and (StrToInt(nastPartList[1]) = 1) then  // Aktiven
            begin
              c := StrToInt(nastPartList[0]);  // ID nastavitve
              for j := 0 to listEmailNaslovi.Count -1 do
              begin
                if listEmailNaslovi[j].ID = c then
                begin
                  listEmailNaslovi[j].IsPosiljatelj := True;
                  listEmailNaslovi[j].PosiljateljSort := s;
                  Inc(s);
                end;
              end;
            end;
          finally
            nastPartList.Free;
          end;
        end;
      end;
    finally
      nastList.Free;
    end;
  end;

  // Preverimo èe ima nastavitev REPLAY TO v bazi
  dmSQL.Query('SELECT NASTAVITEV FROM REZERV_DOK_PREDLOGA_OBR WHERE TIP_NAST = 2 AND REZERV_DOK_PREDLOGA_AI = ' + IntToStr(pEmailPredloga_ID), 'dbRecepc');
  isINI := True;
  if not dmSQL.Prazno and (dmSQL.SQL.Fields[0].AsString <> '') then
  begin
    nast := dmSQL.SQL.Fields[0].AsString;
    nastList := TStringList.Create;
    try
      Split('|', nast, nastList);
      for i := 0 to nastList.Count - 1 do
      begin
        if (i = 0) then
        begin
          if (nastList[i] = 'FALSE') then isINI := False;
          Break;
        end;
      end;
    finally
      nastList.Free;
    end;
  end;

  if isINI then
  begin
    if Email_ReplayTo_prioriteta_prm <> '' then
    begin
      prm := TStringList.Create;
      try
        ExtractStrings([','], [], PChar(Trim(Email_ReplayTo_prioriteta_prm)), prm);
        if prm.Count > 0 then
        begin
          s:= 0;
          for i := 0  to prm.Count - 1 do
          begin
            try
              c := StrToInt(prm[i]);
              for j := 0 to listEmailNaslovi.Count -1 do
              begin
                if listEmailNaslovi[j].ID = c then
                begin
                  listEmailNaslovi[j].IsReplyTo := True;
                  listEmailNaslovi[j].ReplyToSort := s;
                  Inc(s);
                end;
              end;
            except

            end;
          end;
        end
      finally
        prm.Free;
      end;
    end;
  end else
  begin
    nast := dmSQL.SQL.Fields[0].AsString;
    nastList := TStringList.Create;
    try
      dmRezervDokumenti.Split('|', nast, nastList);
      s:= 0;
      for i := 0 to nastList.Count - 1 do
      begin
        if (i = 0) then
        begin
  //        if (nastList[i] = 'TRUE') then isINI := True;
        end else
        begin
          nastPartList := TStringList.Create;
          try
            dmRezervDokumenti.Split(';', nastList[i], nastPartList);
            // Izbrana je custom nastavitev - preberemo iz nastavitve
            if (nastPartList.Count > 1) and  (StrToInt(nastPartList[1]) = 1) then  // Aktiven
            begin
              c := StrToInt(nastPartList[0]);  // ID nastavitve
              for j := 0 to listEmailNaslovi.Count -1 do
              begin
                if listEmailNaslovi[j].ID = c then
                begin
                  listEmailNaslovi[j].IsReplyTo := True;
                  listEmailNaslovi[j].ReplyToSort := s;
                  Inc(s);
                end;
              end;
            end;
          finally
            nastPartList.Free;
          end;
        end;
      end;
    finally
      nastList.Free;
    end;
  end;

  // Preverimo èe ima nastavitev PREJEMNIK TO v bazi
  eml := TEmailNaslovi.Create;
  eml.ID := 7;
  eml.Naziv := '';
  eml.Email := '';
  eml.IsPosiljatelj := False;
  eml.IsPrejemnik := False;
  eml.IsReplyTo := False;
  eml.PosiljateljSort := 0;
  eml.ReplyToSort := 0;
  listEmailNaslovi.Add(eml);
  // Nastavimo default
  jePosiljateljMedPrejemniki := False;

  dmSQL.Query('SELECT NASTAVITEV FROM REZERV_DOK_PREDLOGA_OBR WHERE TIP_NAST = 3 AND REZERV_DOK_PREDLOGA_AI = ' + IntToStr(pEmailPredloga_ID), 'dbRecepc');
  isINI := True;
  if not dmSQL.Prazno and (dmSQL.SQL.Fields[0].AsString <> '') then
  begin
    nast := dmSQL.SQL.Fields[0].AsString;
    nastList := TStringList.Create;
    try
      Split('|', nast, nastList);
      for i := 0 to nastList.Count - 1 do
      begin
        if (i = 0) then
        begin
          // Nastavitvi velja FALSE = prejemnik je mail v rezervacij ; 1 = pošlje kopijo tudi pošiljatelju
          nastPartList := TStringList.Create;
          try
            Split(';', nastList[i], nastPartList);
            if (nastPartList.Count > 1) and (nastPartList[0] = 'FALSE') or (nastPartList[0] = 'EMPTY') then isINI := False;
            if (nastPartList.Count > 1)
              then jePosiljateljMedPrejemniki := (nastPartList[1] = '1');
          finally
            nastPartList.Free;
          end;

          Break;
        end;
      end;
    finally
      nastList.Free;
    end;
  end;

  //Prejemnik je email v rezervaciji
  if isINI then
  begin
    // email prejemnika iz rezervacije bomo dobivali tam kjer klièemo to funkcijo. Ta bo vrnila '' èe pošiljatelj ni zapisan v nastavitvah.
//    dmSQL.Query('SELECT EMAIL FROM REZERVACIJA WHERE REZERVACIJA_ID = 2 AND REZERV_DOK_PREDLOGA_AI = ' + IntToStr(pEmailPredloga_ID), 'dbRecepc');
//    if Email_ReplayTo_prioriteta_prm <> '' then
//    begin
//      prm := TStringList.Create;
//      try
//        ExtractStrings([','], [], PChar(Trim(Email_ReplayTo_prioriteta_prm)), prm);
//        if prm.Count > 0 then
//        begin
//          s:= 0;
//          for i := 0  to prm.Count - 1 do
//          begin
//            try
//              c := StrToInt(prm[i]);
//              for j := 0 to listEmailNaslovi.Count -1 do
//              begin
//                if listEmailNaslovi[j].ID = 7 then
//                begin
//                  listEmailNaslovi[j].Email := '';
//                  listEmailNaslovi[j].IsReplyTo := True;
//                  listEmailNaslovi[j].ReplyToSort := s;
//                  Inc(s);
//                end;
//              end;
//            except
//
//            end;
//          end;
//        end
//      finally
//        prm.Free;
//      end;
//    end;
  end else
  begin
    nast := dmSQL.SQL.Fields[0].AsString;
    nastList := TStringList.Create;
    try
      dmRezervDokumenti.Split('|', nast, nastList);
      flg := False;
      for i := 0 to nastList.Count - 1 do
      begin
        if (i = 0) then
        begin
          //if (nastList[i] = 'TRUE') then isINI := True;
          if (nastList[i].Contains('EMPTY')) then
          begin
            for j := 0 to listEmailNaslovi.Count -1 do
            begin
              if listEmailNaslovi[j].ID = 7 then
              begin
                listEmailNaslovi[j].Email := 'EMPTY';
                listEmailNaslovi[j].IsPrejemnik := True;
                flg := True; // da ne gre iskat maile
                Break;
              end;
            end;
          end;
        end else
        begin
          if flg then Break; // Je že zgoraj našo

          for j := 0 to listEmailNaslovi.Count -1 do
          begin
            if listEmailNaslovi[j].ID = 7 then
            begin
              listEmailNaslovi[j].Email := nastList[i];
              listEmailNaslovi[j].IsPrejemnik := True;
              Break;
            end;
          end;
        end;
      end;
    finally
      nastList.Free;
    end;
  end;

  // Preverimo èe ima nastavitev BCC v bazi
  dmSQL.Query('SELECT NASTAVITEV FROM REZERV_DOK_PREDLOGA_OBR WHERE TIP_NAST = 4 AND REZERV_DOK_PREDLOGA_AI = ' + IntToStr(pEmailPredloga_ID), 'dbRecepc');
  isINI := True;
  if not dmSQL.Prazno and (dmSQL.SQL.Fields[0].AsString <> '') then
  begin
    nast := dmSQL.SQL.Fields[0].AsString;
    nastList := TStringList.Create;
    try
      Split('|', nast, nastList);
      for i := 0 to nastList.Count - 1 do
      begin
        if (i = 0) then
        begin
          if (nastList[i] = 'FALSE') then isINI := False;
          Break;
        end;
      end;
    finally
      nastList.Free;
    end;
  end;

  if isINI then
  begin
    if Email_bcc_prioriteta_prm <> '' then
    begin
      prm := TStringList.Create;
      try
        ExtractStrings([','], [], PChar(Trim(Email_bcc_prioriteta_prm)), prm);
        if prm.Count > 0 then
        begin
          s:= 0;
          for i := 0  to prm.Count - 1 do
          begin
            try
              c := StrToInt(prm[i]);
              for j := 0 to listEmailNaslovi.Count -1 do
              begin
                if listEmailNaslovi[j].ID = c then
                begin
                  listEmailNaslovi[j].IsBcc := True;
                  listEmailNaslovi[j].BccSort := s;
                  Inc(s);
                end;
              end;
            except

            end;
          end;
        end
      finally
        prm.Free;
      end;
    end;
  end else
  begin
    nast := dmSQL.SQL.Fields[0].AsString;
    nastList := TStringList.Create;
    try
      dmRezervDokumenti.Split('|', nast, nastList);
      s:= 0;
      for i := 0 to nastList.Count - 1 do
      begin
        if (i = 0) then
        begin
  //        if (nastList[i] = 'TRUE') then isINI := True;
        end else
        begin
          nastPartList := TStringList.Create;
          try
            dmRezervDokumenti.Split(';', nastList[i], nastPartList);
            // Izbrana je custom nastavitev - preberemo iz nastavitve
            if (nastPartList.Count > 1) and (StrToInt(nastPartList[1]) = 1) then  // Aktiven
            begin
              c := StrToInt(nastPartList[0]);  // ID nastavitve
              for j := 0 to listEmailNaslovi.Count -1 do
              begin
                if listEmailNaslovi[j].ID = c then
                begin
                  listEmailNaslovi[j].IsBcc := True;
                  listEmailNaslovi[j].BccSort := s;
                  Inc(s);
                end;
              end;
            end;
          finally
            nastPartList.Free;
          end;
        end;
      end;
    finally
      nastList.Free;
    end;
  end;

//  // Pošiljatelj - STR_MESTO.EMAIL
//  dmSQL.Query('SELECT EMAIL FROM STR_MESTO WHERE STR_MESTO_ID = ' + IntToStr(TekociObrat), 'dbRecepc');
//  isINI := True;
//  if not dmSQL.Prazno or (dmSQL.SQL.Fields[0].AsString <> '') then
//  begin
//    nast := dmSQL.SQL.Fields[0].AsString;
//    nastList := TStringList.Create;
//    Split('|', nast, nastList);
//    for i := 0 to nastList.Count - 1 do
//    begin
//      if (i = 0) then
//      begin
//        if (nastList[i] = 'FALSE') then isINI := False;
//        Break;
//      end;
//    end;
//  end;

end;



procedure TdmRezervDokumenti.VrniPosiljateljEmail (var pEmail, pNaziv: string);
var
  i: Byte;
begin
  pEmail := '';
  pNaziv := '';
  if Assigned(listEmailNaslovi) then
  begin
      for i := 0 to listEmailNaslovi.Count -1 do
      begin
        if listEmailNaslovi[i].IsPosiljatelj and (listEmailNaslovi[i].PosiljateljSort = 0) then
        begin
          pEmail := listEmailNaslovi[i].Email;
          pNaziv := listEmailNaslovi[i].Naziv;
          Break;
        end;
      end;
  end;
end;

procedure TdmRezervDokumenti.VrniPosiljateljEmailObrat (pObratId: Integer;var pEmail, pNaziv: string);
var
  i: Byte;
begin
  pEmail := '';
  pNaziv := '';
  if Assigned(listEmailNaslovi) then
  begin
      for i := 0 to listEmailNaslovi.Count -1 do
      begin
        if listEmailNaslovi[i].IsPosiljatelj and (listEmailNaslovi[i].PosiljateljSort = 0) then
        begin
          if listEmailNaslovi[i].ID = 9 then // email iz STR_MESTO.EMAIL
          begin
            dmSQL.Query('SELECT EMAIL FROM STR_MESTO WHERE STR_MESTO_ID = ' + IntToStr(pObratId), 'dbRecepc');
            if not dmSQL.Prazno then
            begin
              pEmail := dmSQL.SQL.Fields[0].AsString;
              pNaziv := '';
            end;
            Break;
          end else
          begin
            pEmail := listEmailNaslovi[i].Email;
            pNaziv := listEmailNaslovi[i].Naziv;
            Break;
          end;
        end;
      end;
  end;
end;

procedure TdmRezervDokumenti.VrniPrejemnikEmail (var pEmail, pNaziv: string);
var
  i: Byte;
begin
  pEmail := '';
  pNaziv := '';
  if Assigned(listEmailNaslovi) then
  begin
      for i := 0 to listEmailNaslovi.Count -1 do
      begin
        if listEmailNaslovi[i].IsPrejemnik and (listEmailNaslovi[i].PosiljateljSort = 0) then
        begin
          pEmail := listEmailNaslovi[i].Email;
          pNaziv := listEmailNaslovi[i].Naziv;
          Break;
        end;
      end;
  end;
end;

procedure TdmRezervDokumenti.VrniReplyToEmail (var pEmail, pNaziv: string);
var
  i: Byte;
begin
  pEmail := '';
  pNaziv := '';
  if Assigned(listEmailNaslovi) then
    begin
      for i := 0 to listEmailNaslovi.Count -1 do
      begin
        if listEmailNaslovi[i].IsReplyTo and (listEmailNaslovi[i].ReplyToSort = 0) then
        begin
          pEmail := listEmailNaslovi[i].Email;
          pNaziv := listEmailNaslovi[i].Naziv;
          Break;
        end;
      end;
    end;
end;

procedure TdmRezervDokumenti.VrniBccEmail (var pEmail, pNaziv: string);
var
  i: Byte;
begin
  pEmail := '';
  pNaziv := '';
  if Assigned(listEmailNaslovi) then
    begin
      for i := 0 to listEmailNaslovi.Count -1 do
      begin
        if listEmailNaslovi[i].IsBcc and (listEmailNaslovi[i].BccSort = 0) then
        begin
          pEmail := listEmailNaslovi[i].Email;
          pNaziv := listEmailNaslovi[i].Naziv;
          Break;
        end;
      end;
    end;
end;

procedure TdmRezervDokumenti.Split(Delimiter: Char; Str: string; ListOfStrings: TStrings);
begin
   ListOfStrings.Clear;
   ListOfStrings.Delimiter       := Delimiter;
   ListOfStrings.StrictDelimiter := True; // Requires D2006 or newer.
   ListOfStrings.DelimitedText   := Str;
end;

function TdmRezervDokumenti.IsValidEmailRegEx(const EmailAddress: string): boolean;
const
  EMAIL_REGEX = '^((?>[a-zA-Z\d!#$%&''*+\-/=?^_`{|}~]+\x20*|"((?=[\x01-\x7f])'
               +'[^"\\]|\\[\x01-\x7f])*"\x20*)*(?<angle><))?((?!\.)'
               +'(?>\.?[a-zA-Z\d!#$%&''*+\-/=?^_`{|}~]+)+|"((?=[\x01-\x7f])'
               +'[^"\\]|\\[\x01-\x7f])*")@(((?!-)[a-zA-Z\d\-]+(?<!-)\.)+[a-zA-Z]'
               +'{2,}|\[(((?(?<!\[)\.)(25[0-5]|2[0-4]\d|[01]?\d?\d))'
               +'{4}|[a-zA-Z\d\-]*[a-zA-Z\d]:((?=[\x01-\x7f])[^\\\[\]]|\\'
               +'[\x01-\x7f])+)\])(?(angle)>)$';
begin
  Result := TRegEx.IsMatch(EmailAddress, EMAIL_REGEX);
end;

procedure TdmRezervDokumenti.FiltrirajNastavitve(pNastavitev: Integer);
var
  sql: string;
begin
  // Nastavi filter v queryjih
  if pNastavitev = 0 then  // Prikaz vsega
  begin
     sqlNastPredlogeDokumentov.SQL.Text := memSqlNastPredlogeDokumentov;
     sqlNastPredlogeEmailov.SQL.Text := memSqlNastPredlogeEmailov;
  end else
  if pNastavitev = 1 then  // Prikaz nastavitev za rezervacije
  begin
    sql := memSqlNastPredlogeDokumentov;
    sql := StringReplace(sql, '--AND TIP IN (0)', 'AND TIP IN (1,2,4,5)', [rfReplaceAll]);
    sqlNastPredlogeDokumentov.SQL.Text := sql;

    sql := memSqlNastPredlogeEmailov;
    sql := StringReplace(sql, '--AND TIP IN (0)', 'AND TIP IN (1,2,4,5)', [rfReplaceAll]);
    sqlNastPredlogeEmailov.SQL.Text := sql;
  end else
  if pNastavitev = 2 then  // Prikaz nastavitev za raèun
  begin
    sql := memSqlNastPredlogeDokumentov;
    sql := StringReplace(sql, '--AND TIP IN (0)', 'AND TIP IN (0)', [rfReplaceAll]);       // Raèun nima dokumentov
    sqlNastPredlogeDokumentov.SQL.Text := sql;

    sql := memSqlNastPredlogeEmailov;
    sql := StringReplace(sql, '--AND TIP IN (0)', 'AND TIP IN (6,7)', [rfReplaceAll]);
    sqlNastPredlogeEmailov.SQL.Text := sql;
  end else
  if pNastavitev = 3 then  // Prikaz nastavitev za kongres
  begin
    sql := memSqlNastPredlogeDokumentov;
    sql := StringReplace(sql, '--AND TIP IN (0)', 'AND TIP IN (12,11,14,15) ', [rfReplaceAll]);
    sqlNastPredlogeDokumentov.SQL.Text := sql;

    sql := memSqlNastPredlogeEmailov;
    sql := StringReplace(sql, '--AND TIP IN (0)', 'AND TIP IN (12,11,14,15) ', [rfReplaceAll]);
    sqlNastPredlogeEmailov.SQL.Text := sql;
  end;

  memTipPredlogeDokumentov.Filtered := False;
  memTipPosiljanja.Filtered := False;
  if pNastavitev > 0 then
  begin
    memTipPredlogeDokumentov.Filter := 'ZA_VIR = ' + IntToStr(pNastavitev) + ' OR ZA_VIR = 0' ;
    memTipPredlogeDokumentov.Filtered := True;
    memTipPosiljanja.Filter := 'ZA_VIR = ' + IntToStr(pNastavitev) + ' OR ZA_VIR = 0' ;
    memTipPosiljanja.Filtered := True;
  end;
end;

function TdmRezervDokumenti.VrniObrateIzStoritevKongresa(pMiceGlAi: Integer): string;
var
  sql: string;
  sqlObr, obr: string;
begin
  obr := '';
  if pMiceGlAi > 0 then
  begin
//    // Poskusim ugotovit katere obrate imamo med storitvami kongresa (za enkrat vse)
//    // Tukaj je test, èe je definirana globalna variabla MICE_TipStoritveZaProstor_prm, ker v recepciji je ni
//    sqlObr := 'SELECT DISTINCT STRM_ID FROM MICE_VR WHERE MICEGL_AI = ' + IntToStr(pMiceGlAi);
//    // Omejimo stroškovna mesta samo na storitve, ki so tipa prostor ???
//    if pMiceTipProstorID > 0 then sqlObr := sqlObr + ' AND MICE_TIP_ID = ' + IntToStr(pMiceTipProstorID);

    sqlObr := 'SELECT DISTINCT STRM_ID FROM MICE_VR ' +
              'INNER JOIN MICE_TIP ON MICE_TIP.MICE_TIP_ID = MICE_VR.MICE_TIP_ID ' +
              'WHERE MICE_VR.MICEGL_AI = ' + IntToStr(pMiceGlAi) + ' AND MICE_TIP.TIP=1 ';

    dmSQL.Query(sqlObr, 'dbRecepc');
    if not dmSQL.Prazno then
    begin
      while not dmSQL.SQL.Eof do
      begin
        if obr <> '' then obr := obr + ',';
        obr := obr + dmSQL.SQL.Fields[0].AsString;
        dmSQL.SQL.Next;
      end;
    end;
  end;
  Result := obr;
end;

function TdmRezervDokumenti.VrniDestinacijoIzGlaveKongresa(pMiceGlAi: Integer): string;
var
  sql: string;
  sqlObr, obr: string;
begin
  obr := '';
  if pMiceGlAi > 0 then
  begin
    // Dobimo izbrano destinacijo iz pogodbe od glave kongresa
    sqlObr := 'SELECT POGODBA.OCE_STRM_ID, DESTINACIJE.FIRMA FROM MICE_GL ' +
              'LEFT JOIN POGODBA ON MICE_GL.POGODBA_ID = POGODBA.POGODBA_ID ' +
              'LEFT JOIN DESTINACIJE ON POGODBA.OCE_STRM_ID = DESTINACIJE.DESTINACIJA_ID ' +
              'WHERE MICEGL_AI = ' + IntToStr(pMiceGlAi);

    dmSQL.Query(sqlObr, 'dbRecepc');

    if not dmSQL.Prazno then
    begin
      // Omejimo na pogodbeno destinacijo, èe je nastavljena
      if dmSQL.SQL.Fields[0].AsInteger > 0 then obr :=  dmSQL.SQL.Fields[0].AsString
      else
      begin
        // Èe je pogodba nastavljena na vse destinacije jih omejimo samo na tiste , ki so nastavljene v ini parametru
        if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
        begin
          obr := UrejanjeSamoDolocenihDestinacijSeznam_prm;
        end;
      end;
    end;
  end;
  Result := obr;
end;

// Dela samo na tabeli REZERV_DOK_PREDLOGA
function TdmRezervDokumenti.KopirajPredlogoDokumenta(pDataSet: TDataSet): Integer;
var varCopyData: Variant;
    i, fldcnt: Integer;
    gl_ai_vir, gl_ai: Integer;
    novNaziv: string;
begin
  gl_ai := 0;
  gl_ai_vir := 0;
  fldcnt := 0;
  fldcnt := pDataSet.FieldCount;
  Result := 0;
  varCopyData := VarArrayCreate([0, fldcnt - 1], varVariant);

  for i := 0 to fldcnt - 1 do
  begin
    if pDataSet.Fields[i].FieldName = 'REZERV_DOK_PREDLOGA_AI' then
    begin
      varCopyData[i] := -1; // REZERV_DOK_PREDLOGA_AI se nastavi pri postu èe gre za insert
      gl_ai_vir := pDataSet.Fields[i].Value;
    end
    //else if pDataSet.Fields[i].FieldName = 'NAZIV' then varCopyData[i] := 'Kopija ' +pDataSet.Fields[i].Value
    else if pDataSet.Fields[i].FieldName = 'NAZIV' then
    begin
      novNaziv := 'Kopija ' + pDataSet.Fields[i].AsString;
      if pDataSet.Fields[i].Size > 0 then
        novNaziv := Copy(novNaziv, 1, pDataSet.Fields[i].Size);
      varCopyData[i] := novNaziv;
    end
    else varCopyData[i] := pDataSet.Fields[i].Value;
  end;
  pDataSet.Append;

  for i := 0 to fldcnt - 1 do
    pDataSet.Fields[i].Value := varCopyData[i];

  pDataSet.Post;
  gl_ai := pDataSet.FieldByName('REZERV_DOK_PREDLOGA_AI').AsInteger;

  if  gl_ai > 0 then KopirajNastavitve(gl_ai_vir, gl_ai);
  Result := gl_ai;

end;

procedure TdmRezervDokumenti.KopirajNastavitve(pIzPredlogaAi, pVPredlogaAi: Integer);
begin
  dmSQL.Exec('INSERT INTO REZERV_DOK_PREDLOGA_OBR (REZERV_DOK_PREDLOGA_AI, OBRAT_ID, TIP_NAST, NASTAVITEV) ' +
              'SELECT ' + IntToStr(pVPredlogaAi) + ', OBRAT_ID, TIP_NAST, NASTAVITEV FROM REZERV_DOK_PREDLOGA_OBR WHERE REZERV_DOK_PREDLOGA_AI = ' + IntToStr(pIzPredlogaAi) , 'dbRecepc');
end;

end.
