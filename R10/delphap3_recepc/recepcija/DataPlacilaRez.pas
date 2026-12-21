unit DataPlacilaRez;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPlacilaRez = class(TDataModule)
    sqlPlacila: TFDQuery;
    tblTipiPlacil: TFDQuery;
    tblTipiPlacilTIP_PLACILO_ID: TFloatField;
    tblTipiPlacilTIP_PLACILO: TStringField;
    tblTipiPlacilMETODA: TFloatField;
    tblTipiPlacilTIP_PARTNER: TFloatField;
    tblTipiPlacilZAVEZANEC: TFloatField;
    sqlPlacilaRACUN_ID: TFloatField;
    sqlPlacilaRACUN_ZAP: TFloatField;
    sqlPlacilaPOZICIJA: TFloatField;
    sqlPlacilaTIP_PLACILO_ID: TFloatField;
    sqlPlacilaPARTNER_ID: TFloatField;
    sqlPlacilaSTEVILKA: TStringField;
    sqlPlacilaZNESEK: TFloatField;
    sqlPlacilaNETO_ZNESEK: TFloatField;
    sqlPlacilaPROVIZIJA: TFloatField;
    sqlPlacilaSTATUS: TFloatField;
    sqlPlacilaDATUM_PLAC: TDateTimeField;
    sqlPlacilaOBRAT_ID: TFloatField;
    sqlPlacilaOSEBA_ID: TFloatField;
    sqlPlacilaREZERVACIJA_ID: TFloatField;
    sqlPlacilaDEVIZNI_ZNESEK: TFloatField;
    sqlPlacilaVALUTA_ID: TFloatField;
    sqlPlacilaDATUM_UPDATE: TDateTimeField;
    sqlPlacilaNaziv_placila: TStringField;
    sqlPlacilaValuta: TStringField;
    sqlPlacilaPartner: TStringField;
    dsPlacila: TDataSource;
    sqlPlacilaDEVIZNI_NETO_ZNESEK: TFloatField;
    sqlPlacilaPREJEMEK: TFloatField;
    tblTipiPlacilKNJ_SIFRA: TStringField;
    sqlPlacilaSTEVILKA_RACUNA_EMA: TFloatField;
    sqlPlacilaPOGODBA_ID: TFloatField;
    sqlPlacilaLIKVIDATOR: TFloatField;
    sqlPlacilaRACUN_AVANSI_ID: TFloatField;
    sqlPlacilaRCP_PLACILO_ID: TFloatField;
    sqlPlacilaZNESEK_1: TFloatField;
    tblTipiPlacilF_PLACILO: TStringField;
    sqlRacuni: TFDQuery;
    sqlRacuniRACUN_ID: TFloatField;
    sqlRacuniRACUN_ZAP: TFloatField;
    sqlRacuniHOTEL_PROST: TFloatField;
    sqlRacuniSTATUS: TFloatField;
    sqlRacuniPRIJAVA_ID: TFloatField;
    sqlRacuniGOST_ID: TFloatField;
    sqlRacuniOBRAT_ID: TFloatField;
    sqlRacuniOSEBA_ID: TFloatField;
    sqlRacuniDATUM_OD: TDateTimeField;
    sqlRacuniDATUM_DO: TDateTimeField;
    sqlRacuniDATUM_RACUNA: TDateTimeField;
    sqlRacuniPOPUST_ID_1: TFloatField;
    sqlRacuniPROC_POPUST_1: TFloatField;
    sqlRacuniVR_PROC_POPUST_1: TFloatField;
    sqlRacuniZNESEK_POPUST_1: TFloatField;
    sqlRacuniPOPUST_ID_2: TFloatField;
    sqlRacuniPROC_POPUST_2: TFloatField;
    sqlRacuniVR_PROC_POPUST_2: TFloatField;
    sqlRacuniZNESEK_POPUST_2: TFloatField;
    sqlRacuniPOPUST_ID_3: TFloatField;
    sqlRacuniPROC_POPUST_3: TFloatField;
    sqlRacuniVR_PROC_POPUST_3: TFloatField;
    sqlRacuniZNESEK_POPUST_3: TFloatField;
    sqlRacuniPOPUST_ID_4: TFloatField;
    sqlRacuniPROC_POPUST_4: TFloatField;
    sqlRacuniVR_PROC_POPUST_4: TFloatField;
    sqlRacuniZNESEK_POPUST_4: TFloatField;
    sqlRacuniVRED_DAJATEV: TFloatField;
    sqlRacuniSTARI_DOLG: TFloatField;
    sqlRacuniDOLG_RACUNA: TFloatField;
    sqlRacuniZNESEK_RACUNA: TFloatField;
    sqlRacuniTIP_PLACILO_ID: TFloatField;
    sqlRacuniPARTNER_ID: TFloatField;
    sqlRacuniNAZIV_GOST: TStringField;
    sqlRacuniDAVCNASTEVILKA: TFloatField;
    sqlRacuniNAZIV_PARTNER: TStringField;
    sqlRacuniNASLOV_PARTNER: TStringField;
    sqlRacuniKRAJ_PARTNER: TStringField;
    sqlRacuniF_STATUS: TStringField;
    sqlRacuniF_VEZA: TStringField;
    sqlRacuniSKUPINA_ID: TFloatField;
    sqlRacuniOPOMBA: TStringField;
    sqlRacuniDOKUMENT_ID: TStringField;
    sqlRacuniDAVCNAST: TStringField;
    sqlRacuniNOSILEC_ID: TFloatField;
    sqlRacuniROK_PLACILA: TFloatField;
    sqlRacuniVRSTA: TStringField;
    sqlRacuniNazivPopusta_1: TStringField;
    sqlRacuniNazivPopusta_2: TStringField;
    sqlRacuniNazivPopusta_3: TStringField;
    sqlRacuniNazivPopusta_4: TStringField;
    sqlRacuniIme_gost: TStringField;
    sqlRacuniNaziv_part: TStringField;
    sqlRacuniNaslov_part: TStringField;
    sqlRacuniKraj_part: TStringField;
    sqlRacuniIDST_part: TStringField;
    sqlRacuniDATUM_DDV: TDateTimeField;
    sqlRacuniF_POS_ID: TFloatField;
    sqlRacuniF_OZNAKA_DU: TStringField;
    sqlRacuniF_POSLOVNI_PROSTOR_ID: TFloatField;
    sqlRacuniF_PODPIS: TStringField;
    sqlRacuniF_STEVILKA_RACUNA: TFloatField;
    sqlRacuniFISKALIZACIJA: TFloatField;
    sqlPlacilaNazivOseba: TStringField;
    sqlPlacilaNazivPlacila: TStringField;
    procedure dmPlacilaRezCreate(Sender: TObject);
    procedure sqlPlacilaCalcFields(DataSet: TDataSet);
    procedure sqlPlacilaBeforePost(DataSet: TDataSet);
    procedure sqlPlacilaNewRecord(DataSet: TDataSet);
    procedure sqlPlacilaBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
    procedure ObdelajRacun(var StRac : LongInt);
  public
    { Public declarations }
    VezniRacunID : Integer;
    function NovaPozicijaPlacila(ID,Zap:Integer):Integer;
    procedure PobrisiPlacilaRezervacije(Rezervacija:Integer);
    function PreveriPartnerja:Boolean;
    function StornoPlacila : boolean;
    function FiskalDLL_Racun_OK(StRac:integer) : boolean;
  end;

var
  dmPlacilaRez: TdmPlacilaRez;

implementation

uses
  DataValutaIzbira, DataSQL, DataPartner, DataRezervacije, UnitListeREC, 
  DataStor_Cenik, Global_params, AppGlob, DataDolocila, DataKronologija, 
  DataAI_Rac, UnitKonvertSQL, DataPogodbe, UnitPrevod, FormIzpisAvRacuna,
  StrFunc;

{$R *.DFM}

procedure TdmPlacilaRez.dmPlacilaRezCreate(Sender: TObject);
begin
  if OmejitevPlacilREZ_prm <> '' then
    tblTipiPlacil.SQL.Text := 'select TIP_PLACILO_ID, TIP_PLACILO, METODA, TIP_PARTNER, ZAVEZANEC, KNJ_SIFRA, coalesce(PLACILO.F_PLACILO,''T'') as F_PLACILO'+
                               ' from PLACILO '+
                              ' where ZAVEZANEC in (0,1) '+
                                ' and TIP_PLACILO_ID in (' + OmejitevPlacilREZ_prm + ') '+
                               ' order by TIP_PLACILO';
  tblTipiPlacil.Open;

  {if AvansJeRacun_prm then}
    sqlPlacila.SQL.Text := sqlPlacila.SQL.Text + ' and STATUS<>3';
end;

function TdmPlacilaRez.NovaPozicijaPlacila(ID,Zap:Integer):Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(POZICIJA) as POZICIJA from RACUNI_PLACILA'+
              ' where RACUN_ID='+IntToStr(ID)+
                ' and RACUN_ZAP='+IntToStr(Zap), 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

procedure TdmPlacilaRez.PobrisiPlacilaRezervacije(Rezervacija:Integer);
begin
  dmSQL.Exec('DELETE FROM RACUNI_PLACILA'#13+
             'WHERE REZERVACIJA_ID='+IntToStr(Rezervacija), 'dbRecepc');
end;

procedure TdmPlacilaRez.sqlPlacilaCalcFields(DataSet: TDataSet);
begin
  if sqlPlacila['TIP_PLACILO_ID'] <> NULL then begin
    dmSQL.Query('select TIP_PLACILO from PLACILO where TIP_PLACILO_ID='+IntToStr(sqlPlacila['TIP_PLACILO_ID']), 'dbRecepc');
    if not dmSQL.Prazno then
      sqlPlacilaNazivPlacila.AsString := dmSQL.SQL.FieldByName('TIP_PLACILO').AsString;
  end;

  if sqlPlacilaPARTNER_ID.AsInteger <> 0 then
    sqlPlacilaPartner.AsString := NazivPartnerja(sqlPlacilaPARTNER_ID.AsInteger);

  sqlPlacilaNazivOseba.AsString := NazivOsebja(sqlPlacilaOSEBA_ID.AsInteger);
end;

function IzracunNetoZneska(Partner:Integer;Osnova:Double):Double;
begin
  Result := (100-dmPartner.wstblPartnerPROVIZIJA.AsFloat)*Osnova/100;
end;


function TdmPlacilaRez.FiskalDLL_Racun_OK(StRac:integer) : boolean;
var
  OK : boolean;
  JIR_s, ZKI_s : string;
  Opis, Tekst1,Tekst2 : string;
begin
  result := true;
  sqlRacuni.Close;
  sqlRacuni.paramByName('Rac').AsInteger := StRac;
  sqlRacuni.Open;

  if (sqlRacuniRACUN_ID.AsInteger=StRac) AND (sqlRacuniFISKALIZACIJA.AsInteger=1) then begin

    OK := false;
    repeat
     try
        OK := Get_JIR(IntToStr(sqlRacuniF_POS_ID.AsInteger),
                      IntToStr(sqlRacuniF_POSLOVNI_PROSTOR_ID.AsInteger),
                      IntToStr(sqlRacuniRACUN_ID.AsInteger),
                      IntToStr(sqlRacuniRACUN_ZAP.AsInteger),
                      IntToStr(sqlRacuniF_STEVILKA_RACUNA.AsInteger),
                      FormatDateTime('dd.mm.yyyy',sqlRacuniDATUM_RACUNA.AsDateTime),
                      FormatDateTime('hh:nn:ss',sqlRacuniDATUM_RACUNA.AsDateTime),
                      FormatFloat('##,###,##0.00',sqlRacuniZNESEK_RACUNA.AsFloat),
                      JIR_s, ZKI_s);
        if OK then begin
          dmSQL.Exec('update RACUNI set F_OZNAKA_DU = '+#39+JIR_s+#39+
                                      ',F_PODPIS = '+#39+ZKI_s+#39+
                     ' where RACUN_ID='+IntToStr(sqlRacuniRACUN_ID.AsInteger)+
                       ' and RACUN_ZAP='+IntToStr(sqlRacuniRACUN_ZAP.AsInteger)+
                       ' and OBRAT_ID='+IntToStr(sqlRacuniOBRAT_ID.AsInteger), 'dbRecepc');
          dmKronologija.VpisiKronologijo(sqlRacuniOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                 'FISKALIZACIJA RAÈUNA       - R:'+
                 IntToStr(sqlRacuniRACUN_ID.AsInteger)+'/'+
                 IntToStr(sqlRacuniRACUN_ZAP.AsInteger)+
                 ' - DOKUMENT:'+sqlRacuniDOKUMENT_ID.AsString);
          Result := true;
        end
        else begin
          dmKronologija.VpisiKronologijo(sqlRacuniOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                 'NEUSPEŠNA FISKALIZACIJA RAÈUNA       - R:'+
                 IntToStr(sqlRacuniRACUN_ID.AsInteger)+'/'+
                 IntToStr(sqlRacuniRACUN_ZAP.AsInteger)+
                 ' - DOKUMENT:'+sqlRacuniDOKUMENT_ID.AsString);
          Result := false;
          if ErrorHalt_prm then
            OK := true;
        end;
      except
        on e:exception do begin
          if ZKI_s = '' then
            Opis := 'ZOI=x, '
          else
            Opis := 'ZOI=ok, ';

          if JIR_s = '' then
            Opis := Opis+'EOR=x, '
          else
            Opis := Opis+'EOR=ok ';

          Opis := Opis + e.message;

          dmKronologija.VpisiKronologijo(sqlRacuniOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                       'FISKALIZACIJA NAPAKA   - R:'+
                       IntToStr(sqlRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(sqlRacuniRACUN_ZAP.AsInteger)+
                       ' - DOKUMENT:'+sqlRacuniDOKUMENT_ID.AsString + ' '+ Opis);
        end;
      end;

      if not OK then begin
        if FiskalSI_prm then begin
          Tekst1 := 'FISKALIZACIJA RAÈUNA NI USPELA!';
          Tekst2 := 'Ponovi postopek?';
        end
        else begin
          Tekst1 := 'FISKALIZACIJA RAÈUNA NIJE USPJELA!';
          Tekst2 := 'Ponovi radnju?'
        end;
//            OK := MessageDlg(PrevedenTekst('Reta štampaè nije završio štampanja! Pripremi štampaè i ponovi radnju!'),mtWarning,[mbYes,mbNo],0)=mrNo;
        MessageDlg(PrevedenTekst(Tekst1),mtWarning,[mbOk],0);
        OK := MessageDlg(PrevedenTekst(Tekst2),mtConfirmation,[mbYes,mbNo],0)=mrNo;
      end;

    until OK;
  end;
end;


procedure TdmPlacilaRez.ObdelajRacun(var StRac : LongInt);
var
  Avans_str : string;
  R_D, Fiskaliziraj : integer;
  Sedaj : TDateTime;
  F_placilo : boolean;

  procedure VpisiRacun;
  var
    Dokument,NazivGost : string;
    Dokument_id, Partner,Placnik, Nosilec : Integer;
    DatOd,DatDo : TDateTime;
  begin
    DatOd := Date;
    DatDo := Date;

    try
      if sqlPlacilaZNESEK.AsFloat < 0 then
        dmsql.query(KonvertSQL.Prevedi_SQL(
                    'select DATUM_ZAC,DATUM_KON from REZERV_DOLOCILA '+
                    ' where OBRAT_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger) +
                      ' and nvl(STATUS,'''+' '+''')<>'''+'S''' +
                      ' and REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)),'dbRecepc')
      else
        dmsql.query(KonvertSQL.Prevedi_SQL(
                    'select DATUM_ZAC,DATUM_KON from REZERV_DOLOCILA '+
                    ' where OBRAT_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger) +
                      ' and DATUM_KON > '+FormatSQLDate(Date) +
                      ' and nvl(STATUS,'''+' '+''')<>'''+'S''' +
                      ' and REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)),'dbRecepc');

      if ( not dmsql.Prazno) then begin
        DatOd := dmSQL.sql.fieldbyname('DATUM_ZAC').AsDateTime;
        DatDo := dmSQL.sql.fieldbyname('DATUM_KON').AsDateTime;
      end;
    except
    end;


    if FiskalDLL_prm then
      Dokument_id := dmAI_Rac.NovaSifra_Obrat(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,0,'RACUN_DOKUM_ID')
    else
      Dokument_id := dmAI_Rac.NovaSifra_Obrat(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,1,'RACUN_DOKUM_ID');
    Dokument := 'A'+IntToStr(Dokument_id);

    if FiskalDLL_prm AND F_placilo then
      Fiskaliziraj := 1
    else
      Fiskaliziraj := 0;

    Partner := dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger;
    Placnik := sqlPlacilaPARTNER_ID.AsInteger;

    if dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
      dmsql.query('SELECT OSEBA_ID FROM POGODBA '+
                  ' WHERE POGODBA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger),'dbRecepc');
      if dmsql.Prazno OR (dmSQL.sql.fieldbyname('OSEBA_ID').AsInteger=0) then
        Nosilec := dmGlaveRezervacij.tblGlaveRezervacijOSEBA_ID.AsInteger
      else
        Nosilec := dmSQL.sql.fieldbyname('OSEBA_ID').AsInteger;
    end
    else
      Nosilec := dmGlaveRezervacij.tblGlaveRezervacijOSEBA_ID.AsInteger;

    NazivGost := Copy(dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString,1,30);


    if FiskalDLL_prm then begin
      if (sqlPlacilaZNESEK.AsFloat < 0) AND (VezniRacunID<>0) then begin   { dobropis }
        dmSQL.Exec('insert into RACUNI '+
                   '(RACUN_ID, RACUN_ZAP, VRSTA, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, '+
                    'OSEBA_ID, DATUM_OD, DATUM_DO, DATUM_RACUNA, DATUM_DDV, '+
                    'VR_PROC_POPUST_1, VR_PROC_POPUST_2, VR_PROC_POPUST_3, VR_PROC_POPUST_4, '+
                    'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, TIP_PLACILO_ID, '+
                    'PARTNER_ID, NAZIV_GOST, SKUPINA_ID, DOKUMENT_ID, NOSILEC_ID, DAVCNASTEVILKA, '+
                    'F_STEVILKA_RACUNA,F_POS_ID,F_POSLOVNI_PROSTOR_ID,FISKALIZACIJA) '+
                   'values ('+IntToStr(StRac)+','+
                              IntToStr(0)+','+
                              IntToStr(1)+','+
                              IntToStr(2)+','+
                              IntToStr(1)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+
                              IntToStr(AppGlob.Uporabnik)+','+
                              FormatSQLDate(DatOd)+','+
                              FormatSQLDate(DatDo)+','+
                              FormatSQLDateTime(Sedaj)+','+
                              FormatSQLDateTime(sqlPlacilaDATUM_UPDATE.AsDateTime)+','+
                              IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+
                              IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+
                              Avans_str+','+
                              IntToStr(R_D)+','+
                              IntToStr(Placnik)+','+
                              #39+DvaApostrofa(NazivGost)+#39+','+
                              IntToStr(Partner)+','+
                              #39+Dokument+#39+','+
                              IntToStr(Nosilec)+','+
                              IntToStr(VezniRacunID)+','+
                              IntToStr(Dokument_id)+','+
                              IntToStr(FiskalPOS_ID_prm)+','+
                              IntToStr(Fiskal_PoslP_ID)+','+
                              IntToStr(Fiskaliziraj)+')', 'dbRecepc');


        { update - vsi avansni raèuni }
        dmSQL.Exec('update RACUNI set DAVCNASTEVILKA='+IntToStr(StRac)+
                   ' where RACUN_ID in (select RACUNI_PLACILA.RACUN_ID '+
                                        ' from RACUNI_PLACILA, RACUNI '+
                                       ' where RACUNI.DAVCNASTEVILKA is null '+
                                         ' and RACUNI_PLACILA.RACUN_ID = RACUNI.RACUN_ID '+
                                         ' and RACUNI_PLACILA.RACUN_ZAP = RACUNI.RACUN_ZAP '+
                                         ' and RACUNI_PLACILA.STATUS <> 3 '+
                                         ' and RACUNI_PLACILA.REZERVACIJA_ID ='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+')', 'dbRecepc');


        { update - oznaèeni avansni raèun }
        {dmSQL.Exec('update RACUNI set DAVCNASTEVILKA='+IntToStr(StRac)+
                   ' where RACUN_ID='+IntToStr(VezniRacunID), 'dbRecepc');}

      end
      else
        dmSQL.Exec('insert into RACUNI '+
                   '(RACUN_ID, RACUN_ZAP, VRSTA, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, '+
                    'OSEBA_ID, DATUM_OD, DATUM_DO, DATUM_RACUNA, DATUM_DDV, '+
                    'VR_PROC_POPUST_1, VR_PROC_POPUST_2, VR_PROC_POPUST_3, VR_PROC_POPUST_4, '+
                    'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, TIP_PLACILO_ID, '+
                    'PARTNER_ID, NAZIV_GOST, SKUPINA_ID, DOKUMENT_ID, NOSILEC_ID, '+
                    'F_STEVILKA_RACUNA,F_POS_ID,F_POSLOVNI_PROSTOR_ID,FISKALIZACIJA) '+
                   'values ('+IntToStr(StRac)+','+
                              IntToStr(0)+','+
                              IntToStr(1)+','+
                              IntToStr(2)+','+
                              IntToStr(1)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+
                              IntToStr(AppGlob.Uporabnik)+','+
                              FormatSQLDate(DatOd)+','+
                              FormatSQLDate(DatDo)+','+
                              FormatSQLDateTime(Sedaj)+','+
                              FormatSQLDateTime(sqlPlacilaDATUM_UPDATE.AsDateTime)+','+
                              IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+
                              IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+
                              Avans_str+','+
                              IntToStr(R_D)+','+
                              IntToStr(Placnik)+','+
                              #39+DvaApostrofa(NazivGost)+#39+','+
                              IntToStr(Partner)+','+
                              #39+Dokument+#39+','+
                              IntToStr(Nosilec)+','+
                              IntToStr(Dokument_id)+','+
                              IntToStr(FiskalPOS_ID_prm)+','+
                              IntToStr(Fiskal_PoslP_ID)+','+
                              IntToStr(Fiskaliziraj)+')', 'dbRecepc');
    end
    else begin
      if (sqlPlacilaZNESEK.AsFloat < 0) AND (VezniRacunID<>0) then begin   { dobropis }
        dmSQL.Exec('insert into RACUNI '+
                   '(RACUN_ID, RACUN_ZAP, VRSTA, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, '+
                    'OSEBA_ID, DATUM_OD, DATUM_DO, DATUM_RACUNA, DATUM_DDV, '+
                    'VR_PROC_POPUST_1, VR_PROC_POPUST_2, VR_PROC_POPUST_3, VR_PROC_POPUST_4, '+
                    'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, TIP_PLACILO_ID, '+
                    'PARTNER_ID, NAZIV_GOST, SKUPINA_ID, DOKUMENT_ID, NOSILEC_ID, DAVCNASTEVILKA) '+
                   'values ('+IntToStr(StRac)+','+
                              IntToStr(0)+','+
                              IntToStr(1)+','+
                              IntToStr(2)+','+
                              IntToStr(1)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+
                              IntToStr(AppGlob.Uporabnik)+','+
                              FormatSQLDate(DatOd)+','+
                              FormatSQLDate(DatDo)+','+
                              FormatSQLDateTime(Sedaj)+','+
                              FormatSQLDateTime(sqlPlacilaDATUM_UPDATE.AsDateTime)+','+
                              IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+
                              IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+
                              Avans_str+','+
                              IntToStr(R_D)+','+
                              IntToStr(Placnik)+','+
                              #39+NazivGost+#39+','+
                              IntToStr(Partner)+','+
                              #39+Dokument+#39+','+
                              IntToStr(Nosilec)+','+
                              IntToStr(VezniRacunID)+')', 'dbRecepc');


        { update - vsi avansni raèuni }
        dmSQL.Exec('update RACUNI set DAVCNASTEVILKA='+IntToStr(StRac)+
                   ' where RACUN_ID in (select RACUNI_PLACILA.RACUN_ID '+
                                        ' from RACUNI_PLACILA, RACUNI '+
                                       ' where RACUNI.DAVCNASTEVILKA is null '+
                                         ' and RACUNI_PLACILA.RACUN_ID = RACUNI.RACUN_ID '+
                                         ' and RACUNI_PLACILA.RACUN_ZAP = RACUNI.RACUN_ZAP '+
                                         ' and RACUNI_PLACILA.STATUS <> 3 '+
                                         ' and RACUNI_PLACILA.REZERVACIJA_ID ='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+')', 'dbRecepc');


        { update - oznaèeni avansni raèun }
        {dmSQL.Exec('update RACUNI set DAVCNASTEVILKA='+IntToStr(StRac)+
                   ' where RACUN_ID='+IntToStr(VezniRacunID), 'dbRecepc');}

      end
      else
        dmSQL.Exec('insert into RACUNI '+
                   '(RACUN_ID, RACUN_ZAP, VRSTA, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, '+
                    'OSEBA_ID, DATUM_OD, DATUM_DO, DATUM_RACUNA, DATUM_DDV, '+
                    'VR_PROC_POPUST_1, VR_PROC_POPUST_2, VR_PROC_POPUST_3, VR_PROC_POPUST_4, '+
                    'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, TIP_PLACILO_ID, '+
                    'PARTNER_ID, NAZIV_GOST, SKUPINA_ID, DOKUMENT_ID, NOSILEC_ID) '+
                   'values ('+IntToStr(StRac)+','+
                              IntToStr(0)+','+
                              IntToStr(1)+','+
                              IntToStr(2)+','+
                              IntToStr(1)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+
                              IntToStr(AppGlob.Uporabnik)+','+
                              FormatSQLDate(DatOd)+','+
                              FormatSQLDate(DatDo)+','+
                              FormatSQLDateTime(Sedaj)+','+
                              FormatSQLDateTime(sqlPlacilaDATUM_UPDATE.AsDateTime)+','+
                              IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+
                              IntToStr(0)+','+IntToStr(0)+','+IntToStr(0)+','+
                              Avans_str+','+
                              IntToStr(R_D)+','+
                              IntToStr(Placnik)+','+
                              #39+DvaApostrofa(NazivGost)+#39+','+
                              IntToStr(Partner)+','+
                              #39+Dokument+#39+','+
                              IntToStr(Nosilec)+')', 'dbRecepc');
    end;
  end;

  procedure VpisiStoritev;
  var
    proc_str,av_str : string;
    Tarifa, Iti : integer;
    Procent : Double;
    dmSQL1:TdmSql;
  begin
    PodajTarifoInProcentStoritve(VrstaStor_avans_prm,StorId_avans_prm, Tarifa, Procent);

// Igor 05.07.2013 >>
    if (sqlPlacilaZNESEK.AsFloat < 0) AND (VezniRacunID<>0) then begin   { obropis }

      dmSQL1:=TdmSql.Create(self);

      dmSQL1.Query('select DAVEK_PROC, sum(ODPRTO) as ODPRTO '+
                   'from ( '+
                   'select RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RACUNI.DAVCNASTEVILKA, AK.DAVEK_PROC, '+
                   '       RACUNI.ZNESEK_RACUNA as VREDNOST, RACUNI.ZNESEK_RACUNA - AK.ZNESEK as IZKORISCENO, AK.ZNESEK as ODPRTO '+
                   'from RACUNI, RACUNI_PLACILA, '+
                   '     (select VEZA_ID, DAVEK_PROC, sum(KOLICINA*CENA_SIT) as ZNESEK from RACUN_STORITVE '+
                   '      where VEZA_ID is not null '+
                   '            and STATUS<>3 '+
                   '      group by VEZA_ID, DAVEK_PROC '+
                   '     ) AK '+
                   'where RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID '+
                   '  and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP '+
                   '  and RACUNI.RACUN_ID = AK.VEZA_ID '+
                   '  and RACUNI.VRSTA = 1 '+
                   '  and RACUNI.STATUS <> 3 '+
                   '  and RACUNI_PLACILA.REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger) +
                   ') '+
                   'group by DAVEK_PROC '+
                   'having sum(ODPRTO) <> 0', 'dbRecepc');

      if (sqlPlacilaZNESEK.AsFloat = -dmSQL1.SQL.FieldByName('ODPRTO').AsFloat) then begin
        if (Procent <> dmSQL1.SQL.FieldByName('DAVEK_PROC').AsFloat) then
          Procent := dmSQL1.SQL.FieldByName('DAVEK_PROC').AsFloat;

        str(Procent:13:2,proc_str);

        dmSQL.Exec('insert into RACUN_STORITVE '+
                   '(RACUN_ID,RACUN_ZAP,POZICIJA,VEZA_ID,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,OBRAT_ID,STATUS,TARIFA_ID,DAVEK_PROC,'+
                    'CENA_TAKSE,TIP_PLACILO_ID,VREDNOST_POPUSTA,CENIK_AI,DATUM,IZPIS_DANE) '+
                   'values ('+IntToStr(StRac)+','+
                              IntToStr(0)+','+
                              IntToStr(1)+','+
                              IntToStr(StRac)+','+
                              IntToStr(VrstaStor_avans_prm)+','+
                              IntToStr(StorId_avans_prm)+','+
                              Avans_str+','+'0'+','+'1'+','+
                              IntToStr(VodilnaValuta_prm)+','+
                              IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+'1'+','+
                              IntToStr(Tarifa)+','+
                              proc_str+','+
                              IntToStr(0)+','+
                              IntToStr(R_D)+','+
                              IntToStr(0)+','+
                              IntToStr(0)+','+
                              FormatSQLDate(Date)+','+
                              IntToStr(0)+')', 'dbRecepc');
      end
      else begin
        // Veè pozicij
        Iti := 1;
        while not dmSQL1.SQL.EOF do begin

          str(dmSQL1.SQL.FieldByName('DAVEK_PROC').AsFloat:13:2,proc_str);
          str(-dmSQL1.SQL.FieldByName('ODPRTO').AsFloat:13:2,av_str);


          dmSQL.Exec('insert into RACUN_STORITVE '+
                     '(RACUN_ID,RACUN_ZAP,POZICIJA,VEZA_ID,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,OBRAT_ID,STATUS,TARIFA_ID,DAVEK_PROC,'+
                      'CENA_TAKSE,TIP_PLACILO_ID,VREDNOST_POPUSTA,CENIK_AI,DATUM,IZPIS_DANE) '+
                     'values ('+IntToStr(StRac)+','+
                                IntToStr(0)+','+
                                IntToStr(Iti)+','+
                                IntToStr(StRac)+','+
                                IntToStr(VrstaStor_avans_prm)+','+
                                IntToStr(StorId_avans_prm)+','+
                                av_str+','+'0'+','+'1'+','+
                                IntToStr(VodilnaValuta_prm)+','+
                                IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+'1'+','+
                                IntToStr(Tarifa)+','+
                                proc_str+','+
                                IntToStr(0)+','+
                                IntToStr(R_D)+','+
                                IntToStr(0)+','+
                                IntToStr(0)+','+
                                FormatSQLDate(Date)+','+
                                IntToStr(0)+')', 'dbRecepc');

          dmSQL1.SQL.Next;
          Inc(Iti);
        end;
      end;

      dmSQL1.Free;
      dmSQL1:=Nil;

    end
    else begin
      str(Procent:13:2,proc_str);

      dmSQL.Exec('insert into RACUN_STORITVE '+
                 '(RACUN_ID,RACUN_ZAP,POZICIJA,VEZA_ID,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,OBRAT_ID,STATUS,TARIFA_ID,DAVEK_PROC,'+
                  'CENA_TAKSE,TIP_PLACILO_ID,VREDNOST_POPUSTA,CENIK_AI,DATUM,IZPIS_DANE) '+
                 'values ('+IntToStr(StRac)+','+
                            IntToStr(0)+','+
                            IntToStr(1)+','+
                            IntToStr(StRac)+','+
                            IntToStr(VrstaStor_avans_prm)+','+
                            IntToStr(StorId_avans_prm)+','+
                            Avans_str+','+'0'+','+'1'+','+
                            IntToStr(VodilnaValuta_prm)+','+
                            IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+'1'+','+
                            IntToStr(Tarifa)+','+
                            proc_str+','+
                            IntToStr(0)+','+
                            IntToStr(R_D)+','+
                            IntToStr(0)+','+
                            IntToStr(0)+','+
                            FormatSQLDate(Date)+','+
                            IntToStr(0)+')', 'dbRecepc');
    end;
// Igor 05.07.2013 >>

  end;

  procedure VpisiStoritevPremestitev;
  var
    Pozic : Integer;

    function NovaPozicija_gib(Prijava : Integer)  : Integer;
    begin
      Result := 1;
      dmSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
                  ' where PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
        Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
    end;

  begin
    Pozic := NovaPozicija_gib(0);

    dmSQL.Exec('insert into PREMESTITEV '+
                 '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                  'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                  'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,OSEBA_ID,RECEPTOR_ID,'+
                  'RACUN_ID_PLACILO,RACUN_ZAP_PLACILO,DAT_PLACILO) '+
                 'values ('+IntToStr(0)+','+
                            IntToStr(Pozic)+','+
                            IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+
                            #39+'N'+#39+',' + #39+'N'+#39+',' + '0' +','+
                            IntToStr(1)+','+
                            FormatSQLDateTime(Sedaj)+','+
                            FormatSQLDateTime(Sedaj)+','+
                           '0' +','+
                            IntToStr(VrstaStor_avans_prm)+','+
                            IntToStr(StorId_avans_prm)+','+
                            IntToStr(0)+','+
                            '1'+','+
                            IntToStr(VodilnaValuta_prm)+','+
                            Avans_str+','+
                           '0' +','+
                            IntToStr(AppGlob.Uporabnik)+','+
                            IntToStr(StRac)+','+
                            IntToStr(0)+','+
                            IntToStr(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger)+','+
                            FormatSQLDate(Date)+')', 'DBRECEPC')
  end;




begin
  if StRac=0 then begin   { novi racun }

    Sedaj := Now;
    StRac := dmAI_Rac.NovaSifra('RACUN_ID');
    str(sqlPlacilaZNESEK.AsFloat:13:2,Avans_str);

    R_D := tblTipiPlacilZAVEZANEC.AsInteger;
    F_placilo := tblTipiPlacilF_PLACILO.AsString <> 'T';

    VpisiRacun;
    VpisiStoritev;

    VpisiStoritevPremestitev;

  end;
end;


procedure TdmPlacilaRez.sqlPlacilaBeforePost(DataSet: TDataSet);
var
  ProcPop : double;
  StRac : LongInt;

  procedure ZapisiKronologijo;
  var
    tekst : string;
  begin
    if sqlPlacilaREZERVACIJA_ID.AsInteger = 0 then begin
      if sqlPlacila.State=dsInsert then
        tekst := 'VPIS PLAÈILA POGODBE  - POG:'
      else
        tekst := 'SPREMEMBA PLAÈILA POGODBE  - POG:';

      dmKronologija.VpisiKronologijo(sqlPlacilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                       tekst+
                       IntToStr(sqlPlacilaPOGODBA_ID.AsInteger)+
                       ' - '  +dmPogodbe.tblPogodbeKON_OSEBA.AsString+' - ' +
                       sqlPlacilaNaziv_Placila.Value+' '+
                       FormatFloat('###,###,##0.00',sqlPlacilaDEVIZNI_ZNESEK.AsFloat));
    end
    else begin
      if sqlPlacila.State=dsInsert then
        tekst := 'VPIS PLAÈILA REZERVACIJE  - REZ:'
      else
        tekst := 'SPREMEMBA PLAÈILA REZERVACIJE  - REZ:';

      dmKronologija.VpisiKronologijo(sqlPlacilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                       tekst+
                       IntToStr(sqlPlacilaREZERVACIJA_ID.AsInteger)+
                       ' - '  +dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+' - ' +
                       sqlPlacilaNaziv_Placila.Value+' '+
                       FormatFloat('###,###,##0.00',sqlPlacilaDEVIZNI_ZNESEK.AsFloat));
    end;
  end;

begin
  sqlPlacilaZNESEK.AsFloat := sqlPlacilaDEVIZNI_ZNESEK.AsFloat; { ???!!! }
//  sqlPlacilaZNESEK_1.AsFloat := sqlPlacilaDEVIZNI_ZNESEK.AsFloat; { ???!!! }

  if sqlPlacilaPARTNER_ID.AsInteger<>0 then begin
    ProcPop := dmDolocila.DolociProcentProvPartnerja;

    sqlPlacilaNETO_ZNESEK.AsFloat := sqlPlacilaZNESEK.AsFloat * (100-ProcPop) / 100;
    sqlPlacilaDEVIZNI_NETO_ZNESEK.AsFloat := sqlPlacilaDEVIZNI_ZNESEK.AsFloat * (100-ProcPop) / 100;
    sqlPlacilaPROVIZIJA.AsFloat := ProcPop;

    {sqlPlacilaNETO_ZNESEK.AsFloat :=
       IzracunNetoZneska(sqlPlacilaPARTNER_ID.AsInteger,sqlPlacilaZNESEK.AsFloat)}
  end
  else begin
    sqlPlacilaNETO_ZNESEK.AsFloat := sqlPlacilaZNESEK.AsFloat;
    sqlPlacilaDEVIZNI_NETO_ZNESEK.AsFloat := sqlPlacilaDEVIZNI_ZNESEK.AsFloat;
  end;

  if sqlPlacila.State = dsInsert then begin
    if AvansJeRacun_prm {AND (Int(sqlPlacilaDATUM_UPDATE.AsDateTime) < Date)} then
      sqlPlacilaDATUM_UPDATE.AsDateTime := Int(sqlPlacilaDATUM_UPDATE.AsDateTime) + EncodeTime(12,0,0,0);
  end;

  if AvansJeRacun_prm then begin
    sqlPlacila['STATUS'] := 1;
    sqlPlacila['PREJEMEK'] := null;
    sqlPlacilaDATUM_PLAC.AsDateTime := Now;

    if sqlPlacila.State=dsInsert then begin
      StRac := 0;
      ObdelajRacun(StRac);
      sqlPlacilaRACUN_ID.AsInteger := StRac;
      sqlPlacilaRACUN_ZAP.AsInteger := 0;
    end
    else begin
      StRac := sqlPlacilaRACUN_ID.AsInteger;
      ObdelajRacun(StRac);
    end;
  end

  else begin
    if ObdelajPrejemek_prm AND
       (sqlPlacilaTIP_PLACILO_ID.AsInteger <> AvansDNZ_prm) AND
       (sqlPlacilaTIP_PLACILO_ID.AsInteger <> AvansDB_prm) AND
       (sqlPlacilaTIP_PLACILO_ID.AsInteger <> AvansDZ_prm) then begin
      sqlPlacila['STATUS'] := 1;
      sqlPlacila['PREJEMEK'] := 1;
      sqlPlacilaDATUM_UPDATE.AsDateTime := Now;
      {sqlPlacilaDATUM_UPDATE.AsDateTime := Int(sqlPlacilaDATUM_UPDATE.AsDateTime) + EncodeTime(12,0,0,0);}
    end
    else if AvansDnevnaBlokada_prm OR Racun_Avansi_prm then begin
      sqlPlacila['STATUS'] := 1;
      sqlPlacila['PREJEMEK'] := null;
      sqlPlacilaDATUM_UPDATE.AsDateTime := Int(sqlPlacilaDATUM_UPDATE.AsDateTime) + EncodeTime(12,0,0,0);
    end
    else begin
      sqlPlacila['STATUS'] := 0;
      sqlPlacila['PREJEMEK'] := null;
      sqlPlacilaDATUM_UPDATE.AsDateTime := Int(sqlPlacilaDATUM_UPDATE.AsDateTime) + EncodeTime(12,0,0,0);
    end;
  end;

// Igor 18.12.2013 >>
  if sqlPlacila.State=dsInsert then
    sqlPlacilaPOZICIJA.AsInteger := NovaPozicijaPlacila(0,0);
// Igor 18.12.2013 <<

  ZapisiKronologijo;
end;

procedure TdmPlacilaRez.sqlPlacilaNewRecord(DataSet: TDataSet);
begin
  sqlPlacilaRACUN_ID.AsInteger := 0;
  sqlPlacilaRACUN_ZAP.AsInteger := 0;
  sqlPlacilaPOZICIJA.AsInteger := NovaPozicijaPlacila(0,0);
  sqlPlacilaPARTNER_ID.AsInteger := 0{dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger};
  sqlPlacilaTIP_PLACILO_ID.AsInteger := 1;
  sqlPlacilaDATUM_PLAC.AsDateTime := 0;
  sqlPlacilaDATUM_UPDATE.AsDateTime := Date;
  sqlPlacilaOBRAT_ID.AsInteger := dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger;
  sqlPlacilaOSEBA_ID.AsInteger := AppGlob.Uporabnik;
  sqlPlacilaZNESEK.AsFloat := 0;
  sqlPlacilaNETO_ZNESEK.AsFloat := 0;
  sqlPlacilaDEVIZNI_ZNESEK.AsFloat := 0;
  sqlPlacilaDEVIZNI_NETO_ZNESEK.AsFloat := 0;
  sqlPlacilaPROVIZIJA.AsFloat := 0;
  sqlPlacilaVALUTA_ID.AsInteger := VodilnaValuta_prm;

  VezniRacunID := 0;
end;

function TdmPlacilaRez.PreveriPartnerja:Boolean;
var
  pozor : boolean;
begin
  Result := sqlPlacilaPARTNER_ID.AsInteger>0;
  if not Result then
    begin
      { partnerj je lahko prazen }
      Result := True;
    end
  else
    begin
      Result := dmPartner.PartnerObstaja(sqlPlacilaPARTNER_ID.AsInteger, pozor);
      if not Result then
        begin
          if Prevedi_prm then
            SplosnaNapaka('Agencija ili grupa ne postoji !')
          else
            SplosnaNapaka('Napaèna številka partnerja !');
          sqlPlacilaPARTNER_ID.FocusControl;
        end
    end;
end;

procedure TdmPlacilaRez.sqlPlacilaBeforeDelete(DataSet: TDataSet);
var
  tekst,Znesek_str : string;
begin
  if sqlPlacilaREZERVACIJA_ID.AsInteger = 0 then begin
    tekst := 'BRISANJE PLAÈILA POGODBE  - POG:';

    dmKronologija.VpisiKronologijo(sqlPlacilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     tekst+
                     IntToStr(sqlPlacilaPOGODBA_ID.AsInteger)+
                     ' - '  +dmPogodbe.tblPogodbeKON_OSEBA.AsString+' - ' +
                     sqlPlacilaNaziv_Placila.Value+' '+
                     FormatFloat('###,###,##0.00',sqlPlacilaDEVIZNI_ZNESEK.AsFloat));
  end
  else begin
    tekst := 'BRISANJE PLAÈILA REZERVACIJE  - REZ:';

    dmKronologija.VpisiKronologijo(sqlPlacilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     tekst+
                     IntToStr(sqlPlacilaREZERVACIJA_ID.AsInteger)+
                     ' - '  +dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+' - ' +
                     sqlPlacilaNaziv_Placila.Value+' '+
                     FormatFloat('###,###,##0.00',sqlPlacilaDEVIZNI_ZNESEK.AsFloat));
  end;

  if Racun_Avansi_prm AND (sqlPlacilaRACUN_AVANSI_ID.AsInteger<>0) then begin
    if dmPlacilaRez.sqlPlacila['TIP_PLACILO_ID'] = AvansREC_prm then begin
      str(dmPlacilaRez.sqlPlacilaDEVIZNI_ZNESEK.AsFloat:13:2,Znesek_str);
      dmSQL.Exec('update RACUN_AVANSIGL set SALDO = SALDO + '+Znesek_str+' where RACUN_AVANSI_ID = '+IntToStr(sqlPlacilaRACUN_AVANSI_ID.AsInteger), 'DBRECEPC');
    end
    else begin
      dmSQL.Exec('delete RACUN_AVANSIGL where RACUN_AVANSI_ID = '+IntToStr(sqlPlacilaRACUN_AVANSI_ID.AsInteger), 'DBRECEPC');
      dmSQL.Exec('delete RACUN_AVANSIVR where RACUN_AVANSI_ID = '+IntToStr(sqlPlacilaRACUN_AVANSI_ID.AsInteger), 'DBRECEPC');
    end;
  end;

end;

function TdmPlacilaRez.StornoPlacila : boolean;
var
  tekst,Avans_str : string;

  procedure BrisiStoritevPrijave(Prijava, Vrsta, Storitev : LongInt;
                                 Kolicina,Cena : Double);
  var
    kol,cen : string;
  begin
    str(Kolicina:13:2,kol);
    str(Cena:13:2,cen);

    dmSQL.Exec('delete PREMESTITEV where KOLICINA='+kol+
                                   ' and CENA_SIT='+cen+
                                   ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                                   ' and STORITEV_ID='+IntToStr(Storitev)+
                                   ' and PRIJAVA_ID='+IntToStr(Prijava)+
                                   ' and PREMESTITEV_ID='+
                                      '(select Max(PREMESTITEV_ID) from PREMESTITEV '+
                                        'where KOLICINA='+kol+
                                         ' and CENA_SIT='+cen+
                                         ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                                         ' and STORITEV_ID='+IntToStr(Storitev)+
                                         ' and PRIJAVA_ID='+IntToStr(Prijava)+')', 'dbRecepc');
  end;

  function StVeznegaRacuna(StRac : Integer) : Integer;
  begin
    Result := 0;

    dmsql.query('select DAVCNASTEVILKA from RACUNI '+
                ' WHERE RACUN_ID = '+IntToStr(StRac),'dbRecepc');
    if (not dmsql.Prazno) AND (dmSQL.sql.fieldbyname('DAVCNASTEVILKA').AsInteger<>0) then
      Result := dmSQL.sql.fieldbyname('DAVCNASTEVILKA').AsInteger;

  end;


  procedure DnevniStorno_ProtiKnjizba(Rac_id, Rac_zap : LongInt);
  var
    R_S_id : LongInt;
    Dokum_id, F_STEVILKA_RACUNA : integer;
    Fiskalizacija : boolean;
    D_S_id : String;
    Sedaj : TDateTime;
    Tekst : string;
  begin

    sqlRacuni.Close;
    sqlRacuni.paramByName('Rac').AsInteger := Rac_id;
    sqlRacuni.Open;

    if (sqlRacuniRACUN_ID.AsInteger=Rac_id) AND
       ((FiskalDLL_prm AND (sqlRacuniFISKALIZACIJA.AsInteger=1)) OR
        (DnevniStorno_prm AND (sqlRacuniTIP_PLACILO_ID.AsInteger=0))) then begin

      R_S_id := NovaSifra('RACUN_ID');

      F_STEVILKA_RACUNA := 0;
      Dokum_id := dmAI_Rac.NovaSifra_Obrat(sqlRACUNIOBRAT_ID.AsInteger,0,'RACUN_DOKUM_ID');

      D_S_id := 'A'+IntToStr(Dokum_id);
      if FiskalDLL_prm then
        F_STEVILKA_RACUNA := Dokum_id;

      Fiskalizacija := (sqlRacuniFISKALIZACIJA.AsInteger = 1) AND (sqlRacuniF_PODPIS.AsString<>'');

      Sedaj := Now;

      if MSSql then
        dmSQL.Exec('insert into RACUNI (RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, OSEBA_ID, '+
                                       'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, DATUM_RACUNA, DATUM_DDV, '+
                                       'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1, '+
                                       'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2, '+
                                       'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3, '+
                                       'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4, '+
                                       'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, '+
                                       'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                       'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, '+
                                       'OPOMBA, DOKUMENT_ID, DAVCNAST, NOSILEC_ID, VRSTA, ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, '+
                                       'F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA, FISKALIZACIJA, STORNO_RACUN_ID, STORNO_RACUN_ZAP ) '+
                                       '(select '+IntToStr(R_S_id)+', RACUN_ZAP, HOTEL_PROST, 3, '+
                                              'PRIJAVA_ID, GOST_ID, OBRAT_ID, '+IntToStr(AppGlob.Uporabnik)+', '+
                                              'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, '+FormatSQLDateTime(Sedaj)+', '+FormatSQLDateTime(Sedaj)+', '+
                                              'POPUST_ID_1, PROC_POPUST_1, -VR_PROC_POPUST_1, -ZNESEK_POPUST_1, '+
                                              'POPUST_ID_2, PROC_POPUST_2, -VR_PROC_POPUST_2, -ZNESEK_POPUST_2, '+
                                              'POPUST_ID_3, PROC_POPUST_3, -VR_PROC_POPUST_3, -ZNESEK_POPUST_3, '+
                                              'POPUST_ID_4, PROC_POPUST_4, -VR_PROC_POPUST_4, -ZNESEK_POPUST_4, '+
                                              '-VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, -ZNESEK_RACUNA, '+
                                              'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                              'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, '+
                                              #39+Copy('Storno raèun po raèunu: '+IntToStr(Rac_id)+'/'+IntToStr(Rac_zap),1,150)+#39+', '+
                                              #39+D_S_id+#39+', DAVCNAST, NOSILEC_ID, VRSTA, '+
                                              'ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, '+
                                              'F_POS_ID, F_POSLOVNI_PROSTOR_ID, '+IntToStr(F_STEVILKA_RACUNA)+', FISKALIZACIJA, '+IntToStr(Rac_id)+', '+IntToStr(Rac_zap)+
                                       ' from RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc')
      else
        dmSQL.Exec('insert into RACUNI (RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOST_ID, OBRAT_ID, OSEBA_ID, '+
                                       'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, DATUM_RACUNA, DATUM_DDV, '+
                                       'POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPUST_1, '+
                                       'POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPUST_2, '+
                                       'POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPUST_3, '+
                                       'POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPUST_4, '+
                                       'VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, '+
                                       'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                       'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, '+
                                       'OPOMBA, DOKUMENT_ID, DAVCNAST, NOSILEC_ID, VRSTA, ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, '+
                                       'F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA, FISKALIZACIJA, STORNO_RACUN_ID, STORNO_RACUN_ZAP ) '+
                                       '(select '+IntToStr(R_S_id)+', RACUN_ZAP, HOTEL_PROST, 3, '+
                                              'PRIJAVA_ID, GOST_ID, OBRAT_ID, '+IntToStr(AppGlob.Uporabnik)+', '+
                                              'DATUM_OD, DATUM_DO, DATUM_OD_IZP, DATUM_DO_IZP, '+FormatSQLDateTime(Sedaj)+', '+FormatSQLDateTime(Sedaj)+', '+
                                              'POPUST_ID_1, PROC_POPUST_1, -VR_PROC_POPUST_1, -ZNESEK_POPUST_1, '+
                                              'POPUST_ID_2, PROC_POPUST_2, -VR_PROC_POPUST_2, -ZNESEK_POPUST_2, '+
                                              'POPUST_ID_3, PROC_POPUST_3, -VR_PROC_POPUST_3, -ZNESEK_POPUST_3, '+
                                              'POPUST_ID_4, PROC_POPUST_4, -VR_PROC_POPUST_4, -ZNESEK_POPUST_4, '+
                                              '-VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, -ZNESEK_RACUNA, '+
                                              'TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA, '+
                                              'NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, F_STATUS, F_VEZA, SKUPINA_ID, '+
                                              #39+Copy('Storno raèun po raèunu: '+IntToStr(Rac_id)+'/'+IntToStr(Rac_zap),1,150)+#39+', '+
                                              #39+D_S_id+#39+', DAVCNAST, NOSILEC_ID, VRSTA, '+
                                              'ROK_PLACILA, PROSTOR_ID, JEZIK_SK, VRSTA_PROMETA_ID, CRM_ID, '+
                                              'F_POS_ID, F_POSLOVNI_PROSTOR_ID, '+IntToStr(F_STEVILKA_RACUNA)+', FISKALIZACIJA, '+IntToStr(Rac_id)+', '+IntToStr(Rac_zap)+
                                       ' from RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                                                     ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');




      dmSQL.Exec('insert into RACUNI_PLACILA ( RACUN_ID, RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                              'PARTNER_ID, STEVILKA, ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                                              'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, REZERVACIJA_ID, POGODBA_ID, '+
                                              'DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                              'F_STATUS, F_VEZA, DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG ) '+
                                            '(select '+IntToStr(R_S_id)+', RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                                    'PARTNER_ID, STEVILKA,-ZNESEK, -NETO_ZNESEK, PROVIZIJA, '+
                                                    '3, '+FormatSQLDateTime(Sedaj)+', OBRAT_ID, '+IntToStr(AppGlob.Uporabnik)+', REZERVACIJA_ID, POGODBA_ID, '+
                                                    '-DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                                    'F_STATUS, F_VEZA, -DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ, VRSTA_REKLAME, STR_MESTO, LIKVIDATOR, STAT_NALOG '+
                                             ' from RACUNI_PLACILA where RACUN_ID='+IntToStr(Rac_id)+
                                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');


      dmSQL.Exec('insert into RACUN_STORITVE ( RACUN_ID, RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                              'CENA_SIT, CENA_VLT, CENA_ORG, KOLICINA, VALUTA_ID, CENA_TAKSE, OBRAT_ID, '+
                                              'STATUS, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, VREDNOST_POPUSTA, KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, '+
                                              'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID ) '+
                                            '(select '+IntToStr(R_S_id)+', RACUN_ZAP, POZICIJA, VRSTA_STORITVE, STORITEV_ID, '+
                                                    'CENA_SIT, CENA_VLT, CENA_ORG, -KOLICINA, VALUTA_ID, CENA_TAKSE, OBRAT_ID, '+
                                                    '3, TIP_PLACILO_ID, TARIFA_ID, DAVEK_PROC, -VREDNOST_POPUSTA, -KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE, '+
                                                    'CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,PRIJAVA_ID, STR_MESTO_ID, BON_ID '+
                                             ' from RACUN_STORITVE where RACUN_ID='+IntToStr(Rac_id)+
                                                                   ' and RACUN_ZAP='+IntToStr(Rac_zap)+')', 'dbRecepc');



      dmKronologija.VpisiKronologijo(sqlRACUNIOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                       'DNEVNI STORNO RAÈUNA - R:'+
                       IntToStr(Rac_id)+'/'+
                       IntToStr(Rac_zap)+
                       ' PROTIKNJIŽBA - R:'+IntToStr(R_S_id)+
                       ' - '  +sqlRACUNINAZIV_GOST.AsString);


      // FISKALIZACIJA
      if FiskalDLL_prm AND Fiskalizacija then begin

        if FiskalDLL_Racun_OK(R_S_id) then begin
          try
            if frmIzpisAvRacuna = nil then begin
              frmIzpisAvRacuna:=TfrmIzpisAvRacuna.create(self);
            end;

            frmIzpisAvRacuna.IzpisAvansnegaRacuna(R_S_id, Rac_zap,
                                                  dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger,
                                                  dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger,
                                                  true);

          finally
            frmIzpisAvRacuna.Free;
            frmIzpisAvRacuna:=Nil;
          end;
        end;
      end;

    end;
  end;


begin
  Result := true;

  if not KontrolaFisk(sqlPlacilaOBRAT_ID.AsInteger) then begin
    Result := false;
    Exit;
  end;

  DnevniStorno_ProtiKnjizba(sqlPlacilaRACUN_ID.AsInteger, 0);

  tekst := 'STORNO PLAÈILA REZERVACIJE  - REZ:';

  dmKronologija.VpisiKronologijo(sqlPlacilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                   tekst+
                   IntToStr(sqlPlacilaREZERVACIJA_ID.AsInteger)+
                   ' - '  +dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+' - ' +
                   sqlPlacilaNaziv_Placila.Value+' '+
                   FormatFloat('###,###,##0.00',sqlPlacilaDEVIZNI_ZNESEK.AsFloat));

  VezniRacunID := 0;
  if (sqlPlacilaDEVIZNI_ZNESEK.AsFloat < 0) then
    VezniRacunID := StVeznegaRacuna(sqlPlacilaRACUN_ID.AsInteger);

  BrisiStoritevPrijave(0, VrstaStor_avans_prm, StorId_avans_prm, 1, sqlPlacilaZNESEK.AsFloat);
  str(sqlPlacilaZNESEK.AsFloat:16:5,Avans_str);

  dmSQL.Exec('update RACUNI_PLACILA set STATUS = 3 '+
                                  ' where RACUN_ID='+IntToStr(sqlPlacilaRACUN_ID.AsInteger)+
                                    ' and RACUN_ZAP='+IntToStr(0)+
                                    ' and ZNESEK='+Avans_str, 'dbRecepc');

  dmSQL.Exec('update RACUN_STORITVE set STATUS = 3 '+
                                  ' where RACUN_ID='+IntToStr(sqlPlacilaRACUN_ID.AsInteger)+
                                    ' and RACUN_ZAP='+IntToStr(0)+
                                    ' and CENA_SIT='+Avans_str, 'dbRecepc');

  dmSQL.Exec('update RACUNI set STATUS = 3 '+
                          ' where RACUN_ID='+IntToStr(sqlPlacilaRACUN_ID.AsInteger)+
                            ' and RACUN_ZAP='+IntToStr(0)+
                            ' and ZNESEK_RACUNA='+Avans_str, 'dbRecepc');


  if VezniRacunID <> 0 then
    dmSQL.Exec('update RACUNI set DAVCNASTEVILKA=null'+
               ' where RACUN_ID='+IntToStr(VezniRacunID), 'dbRecepc');


end;


end.


