unit datagosti;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, system.Character,
  Dialogs, wwDialog, wwidlg, Wwintl, Db, Wwdatsrc, StrUtils,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmGosti = class(TDataModule)
    tblGosti: TFDQuery;
    tblGostiGOST_ID: TFloatField;
    tblGostiTIP_GOST: TStringField;
    tblGostiSTALNOST: TStringField;
    tblGostiNAZIV: TStringField;
    tblGostiSPOL: TStringField;
    tblGostiDAT_ROJSTVA: TDateTimeField;
    tblGostiEMSO: TStringField;
    tblGostiKRAJ_ROJSTVA: TStringField;
    tblGostiNAS_ULICA: TStringField;
    tblGostiNAS_POSTA: TStringField;
    tblGostiNAS_KRAJ: TStringField;
    tblGostiOBCINA_ID: TFloatField;
    tblGostiDRZAVA_ID: TFloatField;
    tblGostiPODJETJE: TStringField;
    tblGostiPOKLIC_ID: TStringField;
    tblGostiDEJAVNOST_ID: TStringField;
    tblGostiSTOPNJA_IZOB: TFloatField;
    tblGostiSTAN: TFloatField;
    tblGostiTIP_OS_DOK: TStringField;
    tblGostiID_OS_DOK: TStringField;
    tblGostiIZD_OS_DOK: TStringField;
    tblGostiDAT_IZD_OS_DOK: TDateTimeField;
    tblGostiDAT_VELJ_OS_DOK: TDateTimeField;
    tblGostiSPOROCILA: TStringField;
    tblGostiINTERES: TFloatField;
    tblGostiOPOMBA: TStringField;
    tblGostiSTEVILO_BIVANJ: TFloatField;
    tblGostiTEL: TStringField;
    tblGostiFAX: TStringField;
    tblGostiEMAIL: TStringField;
    tblGostiZZZSSTEV: TStringField;
    tblGostiTITULA: TStringField;
    tblGostiKREDIT_KARD: TStringField;
    tblGostiPRIPADNOST: TStringField;
    tblGostiPOPUST_ID: TFloatField;
    tblGostiODSTOTEK: TFloatField;
    tblGostiPRIIMEK: TStringField;
    tblGostiIME: TStringField;
    dsGosti: TwwDataSource;
    wwIntl1: TwwIntl;
    sqlVnesen: TFDQuery;
    sqlVnesenNAZIV: TStringField;
    sqlVnesenSTATUS: TStringField;
    sqlVnesenOZNAKA: TStringField;
    sqlVnesenNAS_KRAJ: TStringField;
    sqlVnesenNAS_ULICA: TStringField;
    sqlVnesenDAT_ROJSTVA: TDateTimeField;
    sqlVnesenOPOMBA: TStringField;
    sqlVnesenGOST_ID: TFloatField;
    sqlVnesenDRZAVA: TStringField;
    sqlVnesenDRZAVA_ID: TFloatField;
    sqlVnesenKRAJ_ROJSTVA: TStringField;
    sqlVnesenNAS_POSTA: TStringField;
    sqlVnesenPRIIMEK: TStringField;
    sqlVnesenIME: TStringField;
    sqlVnesenSPOL: TStringField;
    sqlVnesenTIP_OS_DOK: TStringField;
    sqlVnesenID_OS_DOK: TStringField;
    ldVnesen: TwwLookupDialog;
    tblStatusGosta: TFDQuery;
    tblGostiBONUS: TFloatField;
    tblGostiDRZAVLJAN_ID: TFloatField;
    dsStatusGosta: TwwDataSource;
    sqlScan: TFDQuery;
    sqlScanSCAN_AI: TFloatField;
    sqlScanSCAN_DATUM: TDateTimeField;
    sqlScanIME: TStringField;
    sqlScanPRIIMEK: TStringField;
    sqlScanNAZIV: TStringField;
    sqlScanDRZAVA_ID: TStringField;
    sqlScanSPOL: TStringField;
    sqlScanDAT_ROJSTVA: TDateTimeField;
    sqlScanKRAJ_ROJSTVA: TStringField;
    sqlScanTIP_OS_DOK: TStringField;
    sqlScanID_OS_DOK: TStringField;
    sqlScanDAT_IZD_OS_DOK: TDateTimeField;
    sqlScanDAT_VELJ_OS_DOK: TDateTimeField;
    dsScan: TDataSource;
    tblGostiOSEBA_ID_STAT: TFloatField;
    tblGostiDATUM_SPREMEMBE: TDateTimeField;
    tblGostiSPREJET_OBRAZEC: TStringField;
    tblGostiDATUM_OBRAZEC: TDateTimeField;
    tblGostiJEZIK_SK: TFloatField;
    tbl_JS: TFDQuery;
    ds_JS: TwwDataSource;
    tblGostiCRM: TFloatField;
    tblGostiNIVO_CLANSTVA: TFloatField;
    tblGostiSTANJE: TFloatField;
    sqlScanNAS_ULICA: TStringField;
    sqlScanNAS_KRAJ: TStringField;
    tblGostiKREDIT_KARD_2: TStringField;
    tblGostiOSEBA_ID_SPREMEMBE: TFloatField;
    tblGostiPARTNER_ID: TFloatField;
    tblGostiSPOROCILA_PREK: TStringField;
    tblGostiTIP_OBRAZEC: TStringField;
    tblGostiWRM: TStringField;
    tblGostiTEL_GSM: TStringField;
    sqlTipSpecifik: TFDQuery;
    dsTipSpecifik: TwwDataSource;
    sqlTipSLH: TFDQuery;
    dsTipSLH: TwwDataSource;
    tblGostiTIP_STALNOSTI_ID: TFloatField;
    tblGostiTIP_SPECIFIK_ID: TFloatField;
    tblGostiTIP_SLH_ID: TFloatField;
    sqlTipStalnosti: TFDQuery;
    dsTipStalnosti: TwwDataSource;
    tblGostiCRM_ID: TStringField;
    tblGostiOPOMBA2: TStringField;
    sqlGostObvescanja: TFDQuery;
    dsGostObvescanja: TDataSource;
    tblGostiDATUM_CLAN: TDateTimeField;
    tblGostiDATUM_VPISA: TDateTimeField;
    tblGostiDATUM_PREKLIC: TDateTimeField;
    sqlGostObvescanjaST_GOSTA: TFloatField;
    sqlGostObvescanjaIME_GOSTA: TStringField;
    sqlGostObvescanjaDATUM: TDateTimeField;
    sqlGostObvescanjaTIP_DOKUMENTA: TStringField;
    sqlGostObvescanjaSPOROCILA_PREK: TStringField;
    sqlGostObvescanjaPOSTA: TStringField;
    sqlGostObvescanjaE_MAIL: TStringField;
    sqlGostObvescanjaTELEFON: TStringField;
    sqlGostObvescanjaSMS: TStringField;
    sqlGostObvescanjaVRELCI: TStringField;
    sqlGostObvescanjaOSEBA: TStringField;
    sqlGO_mssql: TFDQuery;
    tblGostiTUJA_SIFRA: TStringField;
    tblGostiV_UPORABI: TFloatField;
    procedure tblGostiBeforeOpen(DataSet: TDataSet);
    procedure tblGostiNewRecord(DataSet: TDataSet);
    procedure tblGostiBeforeEdit(DataSet: TDataSet);
    procedure tblGostiBeforePost(DataSet: TDataSet);
    procedure dmGostiCreate(Sender: TObject);
    procedure tblGostiAfterPost(DataSet: TDataSet);
    procedure ldVnesenInitDialog(Dialog: TwwLookupDlg);
    procedure sqlScanNewRecord(DataSet: TDataSet);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
    Sporoc_old,SporocPrek_old : string;

    org_GOST_ID: double;
    org_TIP_GOST: String;
    org_STALNOST: String;
    org_NAZIV: String;
    org_SPOL: String;
    org_DAT_ROJSTVA: TDateTime;
    org_EMSO: String;
    org_KRAJ_ROJSTVA: String;
    org_NAS_ULICA: String;
    org_NAS_POSTA: String;
    org_NAS_KRAJ: String;
    org_OBCINA_ID: Integer;
    org_DRZAVA_ID: Integer;
    org_PODJETJE: String;
    org_POKLIC_ID: String;
    org_DEJAVNOST_ID: String;
    org_STOPNJA_IZOB: Integer;
    org_STAN: Integer;
    org_TIP_OS_DOK: String;
    org_ID_OS_DOK: String;
    org_IZD_OS_DOK: String;
    org_DAT_IZD_OS_DOK: TDateTime;
    org_DAT_VELJ_OS_DOK: TDateTime;
    org_SPOROCILA: String;
    org_SPOROCILA_PREK: String;
    org_INTERES: Integer;
    org_OPOMBA: String;
    org_STEVILO_BIVANJ: Integer;
    org_TEL: String;
    org_FAX: String;
    org_EMAIL: String;
    org_ZZZSSTEV: String;
    org_TITULA: String;
    org_KREDIT_KARD: String;
    org_PRIPADNOST: String;
    org_POPUST_ID: Integer;
    org_ODSTOTEK: Integer;
    org_PRIIMEK: String;
    org_IME: String;
    org_BONUS: Integer;
    org_DRZAVLJAN_ID: Integer;
//    org_OPOMBA2: TMemoField;
    org_OSEBA_ID_STAT: Integer;
    org_DATUM_SPREMEMBE: TDateTime;
    org_SPREJET_OBRAZEC: String;
    org_TIP_OBRAZEC : String;
    org_DATUM_OBRAZEC: TDateTime;
    org_DATUM_PREKLIC: TDateTime;
    org_JEZIK_SK: Integer;
    org_CRM: Integer;
    org_NIVO_CLANSTVA: Integer;
    org_STANJE: Integer;
    org_KREDIT_KARD_2: String;
    org_OSEBA_ID_SPREMEMBE: Integer;


    function ScanDokumentICAR(var G_Tip, G_Drava, G_Ime, G_Priim, G_Naziv, G_Naslov,G_Kraj, G_Spol, G_RojKraj, G_IdDok : string;
                              var G_RojDat, G_DatIzd, G_DatVelj : TDateTime) : boolean;
    function ScanDokumentDDT(var G_Tip, G_Drava, G_Ime, G_Priim, G_Naziv, G_Naslov,G_Kraj, G_Spol, G_RojKraj, G_IdDok : string;
                              var G_RojDat, G_DatIzd, G_DatVelj : TDateTime) : boolean;
   public
    aktivengost:double;
    ScanAI : LongInt;
    function GostObstaja(Gost:double):Boolean;
    function PrikaziGosta(var Naziv,Priimek,Ime:string;var st_gosta : double; var drzava_id:integer;
                          var naslov,kraj,rojen,opomba,spol,Dokum,tip_dok,id_dok:string;
                          var Dat_roj:TDateTime):Boolean;
    procedure PostaviSteviloBivanj(st_gosta : double; koliko : integer);

    procedure RazbijPiimekImeGosta(Naziv : string; var Priimek,Ime : string);

    function PocistiTekst(Naziv : string) : string;
    function PocistiEmail(email : string; var Ok : boolean) : string;
    function PocistiTelefon(tel : string; var Ok : boolean) : string;

    function ScanOsebnegaDokumenta(var G_Tip, G_Drava, G_Ime, G_Priim, G_Naziv, G_Naslov,G_Kraj, G_Spol, G_RojKraj, G_IdDok : string;
                                   var G_RojDat, G_DatIzd, G_DatVelj : TDateTime) : boolean;
  end;

var
  dmGosti: TdmGosti;

implementation

uses
  Globals, DataAIOsnovaSeqRCP, DataSQL, Global_params, UnitKonvertSQL, 
  DialogGosti, AppGlob, DataKronologija, StrFunc, UnitPrevod, UnitListeREC;

{$R *.DFM}

function TdmGosti.GostObstaja(Gost:double):Boolean;
begin
  Result := false;
  if Gost=0 then Exit;

  if tblgosti.state in [dsedit,dsinsert] then
    tblgosti.Cancel;

  aktivengost:=Gost;
  tblgosti.Close;
  tblgosti.Open;

  Result := tblGostiGOST_ID.Value = Gost;
end;

procedure TdmGosti.PostaviSteviloBivanj(st_gosta : double; koliko : integer);
var
  Stavek,NovaVrednost : string;
begin
  { decode(decode(S_B,null,k,S_B+k),-1,0, decode(S_B,null,k,S_B+k)) }

  NovaVrednost := 'decode(STEVILO_BIVANJ,null,'+IntToStr(koliko)+
                          ',STEVILO_BIVANJ+'+IntToStr(koliko)+')';
  Stavek := 'update GOST set STEVILO_BIVANJ=decode('+NovaVrednost+',-1,0,'+NovaVrednost+')'+
            ' where GOST_ID='+FloatToStr(st_gosta);
  Stavek := KonvertSQL.Prevedi_SQL(Stavek);

  dmsql.exec(Stavek,'DBRECEPC');
end;



procedure TdmGosti.tblGostiBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  tblGosti.ParamByName('TekociGost').AsFloat:=aktivenGost;
end;

procedure TdmGosti.tblGostiNewRecord(DataSet: TDataSet);
begin
  inherited;
  ScanAI := 0;
  TekociGost  := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');
  aktivengost := TekociGost;

  tblGostiNAZIV.ReadOnly := false;
  tblGostiPRIIMEK.ReadOnly := false;
  tblGostiIME.ReadOnly := false;
  tblGostiSPOL.ReadOnly := false;
  tblGostiDAT_ROJSTVA.ReadOnly := false;
  tblGostiNAS_ULICA.ReadOnly := false;
  tblGostiNAS_POSTA.ReadOnly := false;
  tblGostiNAS_KRAJ.ReadOnly := false;

  tblGostiGost_id.AsFloat         := TekociGost;
  if Recepcija_prm='ZDR_DOM' then begin
    tblGostiStalnost.AsString         := '2';
    tblGostiSporocila.AsString        := 'N';
  end
  else if Recepcija_prm='DOBRNA' then begin
    tblGostiStalnost.AsString         := '1';
    tblGostiSporocila.AsString        := 'N';
  end
  else if Recepcija_prm='LARIX' then begin
    tblGostiStalnost.AsString         := '1';
    tblGostiSporocila.AsString        := '';
  end
  else begin
    tblGostiStalnost.AsString         := '1';
    tblGostiSporocila.AsString        := 'N';
  end;
  {tblGostiStalnost.AsString         := 'P';}
  tblGostiNaziv.AsString            := '';
  tblGostiPRIIMEK.AsString          := '';
  tblGostiIME.AsString              := '';

  if (Recepcija_prm='KAMP') OR (Recepcija_prm='GOLF') OR (Recepcija_prm='BLED_GHT') OR
     (Recepcija_prm='PALACE') then begin
    tblGostiTip_gost.AsString         := 'T';
    tblGostiSpol.AsString             := 'M';
    tblGostiDrzava_id.AsInteger       := 0;
  end
  else if (Recepcija_prm = 'HIT') OR (Recepcija_prm='LARIX') then begin
    tblGostiTip_gost.AsString         := 'T';
    tblGostiSpol.AsString             := 'M';
    tblGostiDrzava_id.AsInteger       := 0;
  end
  else begin
    tblGostiTip_gost.AsString         := 'D';
    tblGostiSpol.AsString             := 'M';
  end;

  if (Recepcija_prm='PALACE') AND Prevedi_prm AND (SIT_str='KN') then
    tblGostiTip_os_dok.Asstring       := ''
  else if (Recepcija_prm='KAMP') OR (Recepcija_prm='GOLF') OR (Recepcija_prm='BLED_GHT') OR
          (Recepcija_prm='PALACE') then begin
    if eTurizem_prm then
      tblGostiTip_os_dok.AsString := 'P'
    else
      tblGostiTip_os_dok.Asstring := 'PL';
  end
  else begin
    if eTurizem_prm then
      tblGostiTip_os_dok.AsString := 'I'
    else
      tblGostiTip_os_dok.Asstring := 'OI';
  end;


  {tblGostiDat_rojstva.Value         := date;}
  tblGostiKraj_rojstva.AsString     := '';
  tblGostiNas_ulica.AsString        := '';
  tblGostiNas_posta.AsString        := '';
  tblGostiNas_kraj.AsString         := '';
  tblGostiId_os_dok.AsString        := '';
  tblGostiIzd_os_dok.AsString       := '';
  if not Racun_IT_prm then
    tblGostiDat_izd_os_dok.value      := Date;
  {tblGostiDat_velj_os_dok.value     := Date; {StrToDate('31.12.1999');}
  tblGostiOpomba.AsString           := '';
  tblGostiObcina_id.AsInteger       := 0;
  tblGostiEMSO.AsString             := '';
  tblGostiPodjetje.AsString         := '';
  tblGostiPoklic_id.AsString        := '';
  tblGostiDejavnost_id.AsString     := '';
  tblGostiStopnja_izob.AsInteger    := 0;
  tblGostiStan.AsInteger            := 0;
  tblGostiInteres.AsInteger         := 0;
  tblGostiSTEVILO_BIVANJ.AsInteger  := 0;
  tblGostiV_UPORABI.AsInteger       := 1;

  tblGostiDATUM_VPISA.AsDateTime    := Now;

  tblGostiDRZAVLJAN_ID.AsInteger := tblGostiDRZAVA_ID.AsInteger;


  Sporoc_old := tblGostiSporocila.AsString;
  SporocPrek_old := tblGostiSPOROCILA_PREK.AsString;
  org_SPREJET_OBRAZEC := tblGostiSPREJET_OBRAZEC.AsString;
  org_DATUM_OBRAZEC 	:= tblGostiDATUM_OBRAZEC.AsDateTime;
  org_TIP_OBRAZEC     := tblGostiTIP_OBRAZEC.AsString;
  org_DATUM_PREKLIC 	:=  tblGostiDATUM_PREKLIC.AsDateTime;


end;


function TdmGosti.PrikaziGosta(var Naziv,Priimek,Ime:string;var st_gosta : double; var drzava_id:integer;
                               var naslov,kraj,rojen,opomba,spol,Dokum,tip_dok,id_dok:string;
                               var Dat_roj:TDateTime):Boolean;
var NazivG,PriimekG,ImeG,NaslovG,KrajG,RojenG,OpombaG,spo,DokumG,TipDok,IdDok:string;
    drz_id:integer;
    DatRoj:TDateTime;

  procedure PostaviPolja;
  begin
    sqlVnesenDRZAVA.Visible := false;

    if Recepcija_prm='GOLF' then begin
      sqlVnesenNAS_ULICA.Visible := false;
      sqlVnesenNAS_KRAJ.Visible := false;
      sqlVnesenDAT_ROJSTVA.Visible := false;
      sqlVnesenOPOMBA.Visible := false;
      sqlVnesenDRZAVA.Visible := true;
      sqlVnesenDRZAVA.DisplayLabel := 'Klub';

      sqlVnesenNAZIV.DisplayWidth := 40;
      sqlVnesenDRZAVA.DisplayWidth := 40;
    end;
  end;

begin
  result:=false;
  if naziv='' then begin
    if GostObstaja(st_gosta) then begin
      Naziv  :=tblGostiNaziv.asstring;
      Priimek:=tblGostiPriimek.AsString;
      Ime    :=tblGostiIme.AsString;
      st_gosta:=tblGostiGost_id.Value;
      drzava_id:=tblGostiDrzava_id.asinteger;
      naslov:=tblGostiNas_ulica.asstring;
      kraj:=tblGostiNas_posta.asstring+' '+tblGostiNas_kraj.asstring;
      rojen:=tblGostiDat_rojstva.asstring+' '+tblGostiKraj_rojstva.asstring;
      Opomba:=tblGostiOpomba.asstring;
      Spol:=tblGostiSpol.asstring;
      Dokum:=tblGostiTIP_OS_DOK.AsString+' '+tblGostiID_OS_DOK.AsString;

      tip_dok:=tblGostiTIP_OS_DOK.AsString;
      id_dok:=tblGostiID_OS_DOK.AsString;
      Dat_roj:=tblGostiDat_rojstva.AsDateTime;

      if (Recepcija_prm='HIT') AND eTurizem_prm then begin
        dmSql.query(KonvertSQL.Prevedi_SQL(
                  'SELECT KG.TIP_DOKUMENTA_AJPES, KG.STEVILKA_OS_DOK '+
                  'FROM IR.V_ROS_KNJIGA_GOSTOV KG WHERE KG.ID_GOSTA='+FloatToStr(st_gosta)),'DBRECEPC');
        if not dmSql.Prazno then begin
          tip_dok :=dmSql.sql.fieldbyname('TIP_DOKUMENTA_AJPES').asstring;
          id_dok  :=dmSql.sql.fieldbyname('STEVILKA_OS_DOK').asstring;
        end;
      end;

      result:=true;
    end;
  end
  else begin
    st_gosta:=0;

    if (ScanAi <> 0) then begin
//      IsciGoste_regexp_like(naziv);
//      if not dmSQL.Prazno then begin
        if ListaGostov_regexp_like(naziv, st_gosta,NazivG,NaslovG,KrajG,RojenG,OpombaG,drz_id,spo) then
          if PodatkiGosta2(st_gosta,NazivG,PriimekG,ImeG,NaslovG,KrajG,RojenG,OpombaG,drz_id,spo,DokumG,TipDok,IdDok,DatRoj) then begin
            Naziv  :=NazivG;
            Priimek:=PriimekG;
            Ime    :=ImeG;
            drzava_id:=Drz_id;
            naslov :=NaslovG;
            kraj   :=KrajG;
            rojen  :=RojenG;
            Opomba :=OpombaG;
            Spol   :=spo;
            Dokum  :=DokumG;
            tip_dok:=TipDok;
            id_dok :=IdDok;
            Dat_roj:=DatRoj;
            result:=true;
          end;
//      end;

    end

    else begin //if SAVA_Tocka_prm then begin

      dmSql.Query('select GOST.GOST_ID from GOST '+
                  ' where GOST.NAZIV like '''+DvaApostrofa(naziv)+'%''','DBRECEPC');
      if not dmSQL.Prazno then begin
        if ListaGostovNiz(naziv, st_gosta,NazivG,NaslovG,KrajG,RojenG,OpombaG,drz_id,spo) then
          if PodatkiGosta2(st_gosta,NazivG,PriimekG,ImeG,NaslovG,KrajG,RojenG,OpombaG,drz_id,spo,DokumG,TipDok,IdDok,DatRoj) then begin
            Naziv  :=NazivG;
            Priimek:=PriimekG;
            Ime    :=ImeG;
            drzava_id:=Drz_id;
            naslov :=NaslovG;
            kraj   :=KrajG;
            rojen  :=RojenG;
            Opomba :=OpombaG;
            Spol   :=spo;
            Dokum  :=DokumG;
            tip_dok:=TipDok;
            id_dok :=IdDok;
            Dat_roj:=DatRoj;

            if (Recepcija_prm='HIT') AND eTurizem_prm then begin
              dmSql.query(KonvertSQL.Prevedi_SQL(
                        'SELECT KG.TIP_DOKUMENTA_AJPES, KG.STEVILKA_OS_DOK '+
                        'FROM IR.V_ROS_KNJIGA_GOSTOV KG WHERE KG.ID_GOSTA='+FloatToStr(st_gosta)),'DBRECEPC');
              if not dmSql.Prazno then begin
                tip_dok :=dmSql.sql.fieldbyname('TIP_DOKUMENTA_AJPES').asstring;
                id_dok  :=dmSql.sql.fieldbyname('STEVILKA_OS_DOK').asstring;
              end;
            end;

            result:=true;
          end;
      end;

    end;
//    else begin
//      sqlVnesen.Close;
//      sqlVnesen.ParamByName('ime').AsString:=naziv;
//      sqlVnesen.Open;
//      if not((sqlVnesen.BOF)and(sqlVnesen.EOF)) then begin
//        PostaviPolja;
//        if ldVnesen.execute then begin
//          Naziv  :=sqlVnesenNaziv.asstring;
//          Priimek:=sqlVnesenPriimek.AsString;
//          Ime    :=sqlVnesenIme.AsString;
//          st_gosta:=sqlVnesenGost_id.Value;
//          drzava_id:=sqlVnesenDrzava_id.asinteger;
//          naslov:=sqlVnesenNas_ulica.asstring;
//          kraj:=sqlVnesenNas_posta.asstring+' '+sqlVnesenNas_kraj.asstring;
//          rojen:=sqlVnesenDat_rojstva.asstring+' '+sqlVnesenKraj_rojstva.asstring;
//          Opomba:=sqlVnesenOpomba.asstring;
//          Spol:=sqlVnesenSpol.asstring;
//          Dokum:=sqlVnesenTIP_OS_DOK.AsString+' '+sqlVnesenID_OS_DOK.AsString;
//
//          tip_dok:=sqlVnesenTIP_OS_DOK.AsString;
//          id_dok:=sqlVnesenID_OS_DOK.AsString;
//          Dat_roj:=sqlVnesenDat_rojstva.AsDateTime;
//
//          if (Recepcija_prm='HIT') AND eTurizem_prm then begin
//            dmSql.query(KonvertSQL.Prevedi_SQL(
//                      'SELECT KG.TIP_DOKUMENTA_AJPES, KG.STEVILKA_OS_DOK '+
//                      'FROM IR.V_ROS_KNJIGA_GOSTOV KG WHERE KG.ID_GOSTA='+FloatToStr(st_gosta)),'DBRECEPC');
//            if not dmSql.Prazno then begin
//              tip_dok :=dmSql.sql.fieldbyname('TIP_DOKUMENTA_AJPES').asstring;
//              id_dok  :=dmSql.sql.fieldbyname('STEVILKA_OS_DOK').asstring;
//            end;
//          end;
//
//          result:=true;
//        end;
//      end;
//      sqlVnesen.Close;
//    end;
  end;
end;

procedure TdmGosti.tblGostiBeforeEdit(DataSet: TDataSet);
begin
  inherited;

  Sporoc_old := tblGostiSporocila.AsString;
  SporocPrek_old := tblGostiSPOROCILA_PREK.AsString;

    org_GOST_ID 	:=  tblGostiGOST_ID.Value;
    org_TIP_GOST 	:=  tblGostiTIP_GOST.AsString;
    org_STALNOST 	:=  tblGostiSTALNOST.AsString;
    org_NAZIV 		:=  tblGostiNAZIV.AsString;
    org_SPOL 		:=  tblGostiSPOL.AsString;
    org_DAT_ROJSTVA 	:=  tblGostiDAT_ROJSTVA.AsDateTime;
    org_EMSO 		:=  tblGostiEMSO.AsString;
    org_KRAJ_ROJSTVA 	:=  tblGostiKRAJ_ROJSTVA.AsString;
    org_NAS_ULICA 	:=  tblGostiNAS_ULICA.AsString;
    org_NAS_POSTA 	:=  tblGostiNAS_POSTA.AsString;
    org_NAS_KRAJ 	:=  tblGostiNAS_KRAJ.AsString;
    org_OBCINA_ID 	:=  tblGostiOBCINA_ID.AsInteger;
    org_DRZAVA_ID 	:=  tblGostiDRZAVA_ID.AsInteger;
    org_PODJETJE 	:=  tblGostiPODJETJE.AsString;
    org_POKLIC_ID 	:=  tblGostiPOKLIC_ID.AsString;
    org_DEJAVNOST_ID 	:=  tblGostiDEJAVNOST_ID.AsString;
    org_STOPNJA_IZOB 	:=  tblGostiSTOPNJA_IZOB.AsInteger;
    org_STAN 		:=  tblGostiSTAN.AsInteger;
    org_TIP_OS_DOK 	:=  tblGostiTIP_OS_DOK.AsString;
    org_ID_OS_DOK 	:=  tblGostiID_OS_DOK.AsString;
    org_IZD_OS_DOK 	:=  tblGostiIZD_OS_DOK.AsString;
    org_DAT_IZD_OS_DOK :=  tblGostiDAT_IZD_OS_DOK.AsDateTime;
    org_DAT_VELJ_OS_DOK:=  tblGostiDAT_VELJ_OS_DOK.AsDateTime;
    org_SPOROCILA 	:=  tblGostiSPOROCILA.AsString;
    org_SPOROCILA_PREK 	:=  tblGostiSPOROCILA_PREK.AsString;
    org_INTERES 	:=  tblGostiINTERES.AsInteger;
    org_OPOMBA 	:=  tblGostiOPOMBA.AsString;
    org_STEVILO_BIVANJ :=  tblGostiSTEVILO_BIVANJ.AsInteger;
    org_TEL 		:=  tblGostiTEL.AsString;
    org_FAX 		:=  tblGostiFAX.AsString;
    org_EMAIL 		:=  tblGostiEMAIL.AsString;
    org_ZZZSSTEV 	:=  tblGostiZZZSSTEV.AsString;
    org_TITULA 	:=  tblGostiTITULA.AsString;
    org_KREDIT_KARD 	:=  tblGostiKREDIT_KARD.AsString;
    org_PRIPADNOST 	:=  tblGostiPRIPADNOST.AsString;
    org_POPUST_ID 	:=  tblGostiPOPUST_ID.AsInteger;
    org_ODSTOTEK 	:=  tblGostiODSTOTEK.AsInteger;
    org_PRIIMEK 	:=  tblGostiPRIIMEK.AsString;
    org_IME 		:=  tblGostiIME.AsString;
    org_BONUS 		:=  tblGostiBONUS.AsInteger;
    org_DRZAVLJAN_ID 	:=  tblGostiDRZAVLJAN_ID.AsInteger;
  //org_OPOMBA2: TMemoField;  tblGostiOPOMBA2: TMemoField;
    org_OSEBA_ID_STAT 	:=  tblGostiOSEBA_ID_STAT.AsInteger;
    org_DATUM_SPREMEMBE:=  tblGostiDATUM_SPREMEMBE.AsDateTime;
    org_SPREJET_OBRAZEC:=  tblGostiSPREJET_OBRAZEC.AsString;
    org_TIP_OBRAZEC    :=  tblGostiTIP_OBRAZEC.AsString;
    org_DATUM_OBRAZEC 	:=  tblGostiDATUM_OBRAZEC.AsDateTime;
    org_DATUM_PREKLIC   :=  tblGostiDATUM_PREKLIC.AsDateTime;
    org_JEZIK_SK 	:=  tblGostiJEZIK_SK.AsInteger;
    org_CRM 		:=  tblGostiCRM.AsInteger;
    org_NIVO_CLANSTVA 	:=  tblGostiNIVO_CLANSTVA.AsInteger;
    org_STANJE 	:=  tblGostiSTANJE.AsInteger;
    org_KREDIT_KARD_2 	:=  tblGostiKREDIT_KARD_2.AsString;
    org_OSEBA_ID_SPREMEMBE :=  tblGostiOSEBA_ID_SPREMEMBE.AsInteger;

  if KontrolaZZZS_prm then
    if Trim(tblGosti.FieldByName('ZZZSSTEV').AsString) <> '' then begin
      tblGostiNAZIV.ReadOnly := true;
      tblGostiPRIIMEK.ReadOnly := true;
      tblGostiIME.ReadOnly := true;
      tblGostiSPOL.ReadOnly := true;
      tblGostiDAT_ROJSTVA.ReadOnly := true;
      tblGostiNAS_ULICA.ReadOnly := true;
      tblGostiNAS_POSTA.ReadOnly := true;
      tblGostiNAS_KRAJ.ReadOnly := true;
    end
    else begin
      tblGostiNAZIV.ReadOnly := false;
      tblGostiPRIIMEK.ReadOnly := false;
      tblGostiIME.ReadOnly := false;
      tblGostiSPOL.ReadOnly := false;
      tblGostiDAT_ROJSTVA.ReadOnly := false;
      tblGostiNAS_ULICA.ReadOnly := false;
      tblGostiNAS_POSTA.ReadOnly := false;
      tblGostiNAS_KRAJ.ReadOnly := false;
    end;

  dmKronologija.gdpr_gost(TekocaOseba, tblGostiGOST_ID.AsFloat, 1, 'HIS', c_gdrp_gost_vpogled);
end;

procedure TdmGosti.RazbijPiimekImeGosta(Naziv : string; var Priimek,Ime : string);
var
  N,N1 : LongInt;
  P_I_gosta, SubIme : string;
begin
  P_I_gosta := Trim(Naziv);

  N := Pos(' ',P_I_gosta);
  if N > 0 then begin
    if N <= 4 then begin
      SubIme := Copy(P_I_gosta,N+1,Length(P_I_gosta)-N+1);
      N1 := Pos(' ',SubIme);
      if N1 > 0 then
        N := N + N1;
    end;
    Priimek := Copy(P_I_gosta,1,N-1);
    Ime     := Copy(P_I_gosta,N+1,Length(P_I_gosta)-N+1);
  end
  else  begin
    Priimek := P_I_gosta;
    Ime     := '';
  end;
end;

function TdmGosti.PocistiTekst(Naziv : string) : string;
var
  S : string;
  I : integer;
begin
  Result := Trim(Naziv);

  Result := Replace(Result,'.',' ',false);
  Result := Replace(Result,',',' ',false);
  Result := Replace(Result,';',' ',false);
  Result := Replace(Result,':',' ',false);
  //Result := Replace(Result,'-',' ',false);
  Result := Replace(Result,'_',' ',false);
  Result := Replace(Result,'*',' ',false);
  Result := Replace(Result,'+',' ',false);
  Result := Replace(Result,'?',' ',false);
  //Result := Replace(Result,'''',' ',false);
  Result := Replace(Result,'=',' ',false);
  Result := Replace(Result,')',' ',false);
  Result := Replace(Result,'(',' ',false);
  Result := Replace(Result,'&',' ',false);
  Result := Replace(Result,'$',' ',false);
  Result := Replace(Result,'#',' ',false);
  Result := Replace(Result,'"',' ',false);
  Result := Replace(Result,'¨',' ',false);
  Result := Replace(Result,'!',' ',false);
  Result := Replace(Result,'0',' ',false);
  Result := Replace(Result,'1',' ',false);
  Result := Replace(Result,'2',' ',false);
  Result := Replace(Result,'3',' ',false);
  Result := Replace(Result,'4',' ',false);
  Result := Replace(Result,'5',' ',false);
  Result := Replace(Result,'6',' ',false);
  Result := Replace(Result,'7',' ',false);
  Result := Replace(Result,'8',' ',false);
  Result := Replace(Result,'9',' ',false);
  I := 0;
  repeat
    S := Result;
    Result := Replace(Result,'  ',' ',false);
    Inc(I);
  until (S = Result) OR (I>10);


  Result := Trim(Result);
end;

// Igor 08.10.2013 >>
function TdmGosti.PocistiEmail(email : string; var Ok : boolean) : string;
var
  S : string;
  I,L : integer;
begin
  Ok := true;

  if email <> '' then begin
    S := Trim(email);
    S := Replace(S,' ','',false);
    S := Replace(S,'è','c',false);
    S := Replace(S,'š','s',false);
    S := Replace(S,'ž','z',false);
    S := Replace(S,'È','C',false);
    S := Replace(S,'Š','S',false);
    S := Replace(S,'Ž','Z',false);

    while Pos('@.',S)>0 do
      S := Replace(S,'@.','',false);

    while Pos('.@',S)>0 do
      S := Replace(S,'.@','',false);

    while Pos('..',S)>0 do
      S := Replace(S,'..','.',false);

    while Pos('@@',S)>0 do
      S := Replace(S,'@@','@',false);

    S := TrimS(S,'@');
    S := TrimS(S,'.');

    Result := S;

    L := Length(S);
    for I:=1 to L do begin
//      if S[I] in ['Ä','Á','É','Í','Ö','Ó','Õ','Ü','Ú','Û','È','Æ','Ð','Š','Ž', 'ä','á','é','í','ö','ó','õ','ü','ú','û','è','æ','ð','š','ž'] then
      if not (S[I] in ['0'..'9','A'..'Z','a'..'z','.','_','-','@']) then
        Ok := false;
    end;

    if not Ok then begin
      MessageDlg(PrevedenTekst('Uporabljeni so napaèni znaki!'),mtError,[mbOk],0);
      Exit;
    end;

    if Pos('@',S)=0 then begin
      MessageDlg(PrevedenTekst('Znak "@" ni zapisan!'),mtError,[mbOk],0);
      Ok := false;
      Exit;
    end
    else begin
      S := copy(S, Pos('@',S)+1, Length(S));

      if Pos('@',S)>0 then begin
        MessageDlg(PrevedenTekst('Znak "@" je veèkrat zapisan!'),mtError,[mbOk],0);
        Ok := false;
        Exit;
      end
      else if Pos('.',S)=0 then begin
        MessageDlg(PrevedenTekst('Znak "." ni zapisan!'),mtError,[mbOk],0);
        Ok := false;
        Exit;
      end;
    end;

  end;
end;
// Igor 08.10.2013 <<

function TdmGosti.PocistiTelefon(tel : string; var Ok : boolean) : string;
var
  S : string;
  poms:string;
  L,LR,i:integer;
begin
  Ok := true;

  if tel <> '' then begin
    S := Trim(tel);
    S := Replace(S,' ','',false);

    Result := S;

    if Pos('+',S)=1 then Delete(S,1,1);
    if Pos('+',S)=1 then Delete(S,1,1);


    L := Length(S);
    for I:=1 to L do begin
      if not (S[I] in ['0'..'9']) then
        Ok := false;
    end;

    if not Ok then begin
      MessageDlg(PrevedenTekst('Uporabljeni so napaèni znaki!'),mtError,[mbOk],0);
      Exit;
    end;

    if not (Result[1] in ['0','+']) then begin
      Ok := false;
      MessageDlg(PrevedenTekst('Zaèetni znaki omrežja ni vpisan!'),mtError,[mbOk],0);
      Exit;
    end;


    LR := Length(Result);
    if (Result[1] in ['0']) and (LR<9) then
      Ok := false
    else if ((Result[1] in ['+']) and (L<9)) then
      Ok := false
    else if (L<7)then
      Ok := false;


    if not Ok then begin
      MessageDlg(PrevedenTekst('Dolžina zapisa ni pravilna!'),mtError,[mbOk],0);
      Exit;
    end;

  end;

{
  poms := tel;
  for I := Low(poms) to High(poms) do begin
    if (poms[low(poms)]='+') or poms[low(poms)].IsNumber then
    else
      poms:=poms.Replace(poms[low(poms)],'');

    if (High(poms)=0) then
      Break;

    if (poms[low(poms)+1]='+') or (poms[low(poms)+1].IsNumber) then
    else
      poms:=poms.Replace(poms[low(poms)+1],'');
    if i>2 then begin
      if (i>low(poms)+1) and (poms[i].IsNumber) then
      else
        poms:=poms.Replace(poms[i],'');
    end;
  end;

  Ok := true;
  Result := poms;  }
end;


procedure TdmGosti.tblGostiBeforePost(DataSet: TDataSet);
var
  Stavek : string;

  function Spremenjen : boolean;
  begin
    Result := false;

    Result :=
            (org_GOST_ID 	<>  tblGostiGOST_ID.Value) OR
            (org_TIP_GOST 	<>  tblGostiTIP_GOST.AsString) OR
            (org_STALNOST 	<>  tblGostiSTALNOST.AsString) OR
            (org_NAZIV 		<>  tblGostiNAZIV.AsString) OR
            (org_SPOL 		<>  tblGostiSPOL.AsString) OR
            (org_DAT_ROJSTVA 	<>  tblGostiDAT_ROJSTVA.AsDateTime) OR
            (org_EMSO 		<>  tblGostiEMSO.AsString) OR
            (org_KRAJ_ROJSTVA 	<>  tblGostiKRAJ_ROJSTVA.AsString) OR
            (org_NAS_ULICA 	<>  tblGostiNAS_ULICA.AsString) OR
            (org_NAS_POSTA 	<>  tblGostiNAS_POSTA.AsString) OR
            (org_NAS_KRAJ 	<>  tblGostiNAS_KRAJ.AsString) OR
            (org_OBCINA_ID 	<>  tblGostiOBCINA_ID.AsInteger) OR
            (org_DRZAVA_ID 	<>  tblGostiDRZAVA_ID.AsInteger) OR
            (org_PODJETJE 	<>  tblGostiPODJETJE.AsString) OR
            (org_POKLIC_ID 	<>  tblGostiPOKLIC_ID.AsString) OR
            (org_DEJAVNOST_ID 	<>  tblGostiDEJAVNOST_ID.AsString) OR
            (org_STOPNJA_IZOB 	<>  tblGostiSTOPNJA_IZOB.AsInteger) OR
            (org_STAN 		<>  tblGostiSTAN.AsInteger) OR
            (org_TIP_OS_DOK 	<>  tblGostiTIP_OS_DOK.AsString) OR
            (org_ID_OS_DOK 	<>  tblGostiID_OS_DOK.AsString) OR
            (org_IZD_OS_DOK 	<>  tblGostiIZD_OS_DOK.AsString) OR
            (org_DAT_IZD_OS_DOK <>  tblGostiDAT_IZD_OS_DOK.AsDateTime) OR
            (org_DAT_VELJ_OS_DOK<>  tblGostiDAT_VELJ_OS_DOK.AsDateTime) OR
            (org_SPOROCILA 	<>  tblGostiSPOROCILA.AsString) OR
            (org_SPOROCILA_PREK 	<>  tblGostiSPOROCILA_PREK.AsString) OR
            (org_INTERES 	<>  tblGostiINTERES.AsInteger) OR
            (org_OPOMBA 	<>  tblGostiOPOMBA.AsString) OR
            (org_STEVILO_BIVANJ <>  tblGostiSTEVILO_BIVANJ.AsInteger) OR
            (org_TEL 		<>  tblGostiTEL.AsString) OR
            (org_FAX 		<>  tblGostiFAX.AsString) OR
            (org_EMAIL 		<>  tblGostiEMAIL.AsString) OR
            (org_ZZZSSTEV 	<>  tblGostiZZZSSTEV.AsString) OR
            (org_TITULA 	<>  tblGostiTITULA.AsString) OR
            (org_KREDIT_KARD 	<>  tblGostiKREDIT_KARD.AsString) OR
            (org_PRIPADNOST 	<>  tblGostiPRIPADNOST.AsString) OR
            (org_POPUST_ID 	<>  tblGostiPOPUST_ID.AsInteger) OR
            (org_ODSTOTEK 	<>  tblGostiODSTOTEK.AsInteger) OR
            (org_PRIIMEK 	<>  tblGostiPRIIMEK.AsString) OR
            (org_IME 		<>  tblGostiIME.AsString) OR
            (org_BONUS 		<>  tblGostiBONUS.AsInteger) OR
            (org_DRZAVLJAN_ID 	<>  tblGostiDRZAVLJAN_ID.AsInteger) OR
        //org_OPOMBA2: TMemoField;  tblGostiOPOMBA2: TMemoField;
            (org_OSEBA_ID_STAT 	<>  tblGostiOSEBA_ID_STAT.AsInteger) OR
            (org_DATUM_SPREMEMBE<>  tblGostiDATUM_SPREMEMBE.AsDateTime) OR
            (org_SPREJET_OBRAZEC<>  tblGostiSPREJET_OBRAZEC.AsString) OR
            (org_TIP_OBRAZEC    <>  tblGostiTIP_OBRAZEC.AsString) OR
            (org_DATUM_OBRAZEC 	<>  tblGostiDATUM_OBRAZEC.AsDateTime) OR
            (org_DATUM_PREKLIC 	<>  tblGostiDATUM_PREKLIC.AsDateTime) OR
            (org_JEZIK_SK 	<>  tblGostiJEZIK_SK.AsInteger) OR
            (org_CRM 		<>  tblGostiCRM.AsInteger) OR
            (org_NIVO_CLANSTVA 	<>  tblGostiNIVO_CLANSTVA.AsInteger) OR
            (org_STANJE 	<>  tblGostiSTANJE.AsInteger) OR
            (org_KREDIT_KARD_2 	<>  tblGostiKREDIT_KARD_2.AsString) OR
            (org_OSEBA_ID_SPREMEMBE <>  tblGostiOSEBA_ID_SPREMEMBE.AsInteger);
  end;

  function SpremebaObvescanja : boolean;
  begin
    Result := (SporocPrek_old <> tblGostiSPOROCILA_PREK.AsString) OR
              (org_SPREJET_OBRAZEC<>  tblGostiSPREJET_OBRAZEC.AsString) OR
              (org_DATUM_OBRAZEC 	<>  tblGostiDATUM_OBRAZEC.AsDateTime) OR
              (org_TIP_OBRAZEC    <>  tblGostiTIP_OBRAZEC.AsString) OR
              (org_DATUM_PREKLIC 	<>  tblGostiDATUM_PREKLIC.AsDateTime);

  end;

  procedure ZapisiObvescanje;
  var
    Tip : string;
  begin
    if (org_DATUM_PREKLIC <> tblGostiDATUM_PREKLIC.AsDateTime) AND
       (tblGostiDATUM_PREKLIC.AsString <> '30.12.1899') AND
       (dmGosti.tblGostiDATUM_PREKLIC.AsString <> '') then
      Tip := 'X' // preklic
    else
      Tip := tblGostiTIP_OBRAZEC.AsString;

    dmsql.Exec('insert into GOST_OBVESCANJA (GOST_ID, DATUM, TIP_OBRAZEC, SPOROCILA_PREK, OSEBA_ID) '+
               'values ('+FloatToStr(dmGosti.tblGostiGost_id.Value)+','+
                          FormatSQLDateTime(Now)+','+
                          #39+Tip+#39+','+
                          #39+tblGostiSPOROCILA_PREK.AsString+#39+','+
                          IntToStr(tblGostiOSEBA_ID_SPREMEMBE.AsInteger)+')', 'dbRecepc');
  end;

begin
  inherited;
  if ((not HIT_GOST_prm) AND (Recepcija_prm<>'BLED_GHT')) OR (tblGostiDRZAVLJAN_ID.AsInteger=0) then
    tblGostiDRZAVLJAN_ID.AsInteger := tblGostiDRZAVA_ID.AsInteger;

  if (tblGostiDRZAVA_ID.AsInteger=DrzavaDomaci_prm) OR
     ((not Prevedi_prm) AND (not PrevediAll_prm) AND (tblGostiDrzava_id.AsInteger=705)) then
    tblGostiTip_gost.AsString := 'D'
  else
    tblGostiTip_gost.AsString := 'T';

  if (tblGosti.State = dsInsert) OR Spremenjen then begin
    tblGostiDATUM_SPREMEMBE.AsDateTime := Now;
    tblGostiOSEBA_ID_SPREMEMBE.AsInteger := TekocaOseba;
  end;

  if tblGosti.State = dsInsert then
    Stavek := 'VPIS GOSTA          -G:'+FloatToStr(tblGostiGOST_ID.Value)+' -'+tblGostiNAZIV.AsString
  else
    Stavek := 'SPREMINJANJE GOSTA  -G:'+FloatToStr(tblGostiGOST_ID.Value)+' -'+tblGostiNAZIV.AsString;


  if Sporoc_old <> tblGostiSporocila.AsString then begin
    if tblGostiSporocila.AsString = 'D' then
      Stavek := Stavek + ' - Sporoèanje = DA ' + FormatDateTime('dd.mm.yyyy',tblGostiDAT_VELJ_OS_DOK.AsDateTime)
    else
      Stavek := Stavek + ' - Sporoèanje = NE';
  end;

  dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now, Stavek);

  dmKronologija.gdpr_gost(TekocaOseba, tblGostiGOST_ID.AsFloat, 1, 'HIS', c_gdrp_gost);


  if SpremebaObvescanja then
    ZapisiObvescanje;


end;


procedure TdmGosti.DataModuleDestroy(Sender: TObject);
begin
{ tblgosti.Close;
  tblStatusGosta.Close;
  tbl_JS.Close; }
end;

procedure TdmGosti.dmGostiCreate(Sender: TObject);
begin
  aktivengost:=0;
  tblgosti.Open;

  tblStatusGosta.Open;
  tbl_JS.Open;
  if Recepcija_prm='BLED_GHT' then begin
    sqlTipStalnosti.Open;
    sqlTipSpecifik.Open;
    sqlTipSLH.Open;
  end;

  if MsSql then
    sqlGostObvescanja.SQL.Text := sqlGO_mssql.SQL.Text

end;

procedure TdmGosti.tblGostiAfterPost(DataSet: TDataSet);
var
  P_id : LongInt;
begin
  dmSql.Query('select PRIJAVA_ID from PRIJAVA where PRIJAVLJEN=''D'' and '+
                    ' GOST_ID = '+FloatToStr(tblGostiGOST_ID.AsFloat),'DBRECEPC');
  if not dmSQL.Prazno then begin
    P_id := dmsql.sql.fieldbyname('PRIJAVA_ID').AsInteger;
    dmsql.exec('update KARTPRIJ set IMEGOSTA = ' + apo2(tblGostiNAZIV.AsString) +
               ' where PRIJAVA_ID='+IntToStr(P_id),'DBRECEPC');
  end;

  if (ScanAi <> 0) then begin
    dmsql.exec('delete from SCAN_GOST where SCAN_AI='+IntToStr(ScanAi),'DBRECEPC');
  end;
  ScanAi := 0;
end;

procedure TdmGosti.ldVnesenInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.Caption := PrevedenTekst('Gostje');
end;

procedure TdmGosti.sqlScanNewRecord(DataSet: TDataSet);
begin
  sqlScan['SCAN_AI'] := dmAIOsnovaSeqRCP.NovaSifra('SCAN_AI');
  sqlScan['SCAN_DATUM'] := Now;
end;

function TdmGosti.ScanOsebnegaDokumenta(var G_Tip, G_Drava, G_Ime, G_Priim, G_Naziv, G_Naslov,G_Kraj, G_Spol, G_RojKraj, G_IdDok : string;
                                        var G_RojDat, G_DatIzd, G_DatVelj : TDateTime) : boolean;
begin
  if ScanTip_prm = 'ICAR' then
    Result := ScanDokumentICAR(G_Tip, G_Drava, G_Ime, G_Priim, G_Naziv, G_Naslov,G_Kraj, G_Spol, G_RojKraj, G_IdDok,
                               G_RojDat, G_DatIzd, G_DatVelj)
  else //if ScanTip_prm = 'FDriaScan' then  { FDriaScan - DDT}
    Result := ScanDokumentDDT(G_Tip, G_Drava, G_Ime, G_Priim, G_Naziv, G_Naslov,G_Kraj, G_Spol, G_RojKraj, G_IdDok,
                              G_RojDat, G_DatIzd, G_DatVelj);
end;


function TdmGosti.ScanDokumentICAR(var G_Tip, G_Drava, G_Ime, G_Priim, G_Naziv, G_Naslov,G_Kraj, G_Spol, G_RojKraj, G_IdDok : string;
                                   var G_RojDat, G_DatIzd, G_DatVelj : TDateTime) : boolean;

type Tinit = function(Driver: Integer; prikazi: boolean;casprikazavsekundah:integer): boolean; stdcall;
type TGETpodatek = function(naziv_polja: string): ShortString; stdcall;
type TGETdolzina = function: Integer; stdcall;
type TGETnazivizIndeksa = function(index: Integer): ShortString; stdcall;
type TGETpodatekizIndeksa = function(index: Integer): ShortString; stdcall;
type Tunici = function: boolean; stdcall;

var handle: Thandle;
  init: Tinit;
  GETpodatek: TgetPodatek;
  GETdolzina: TGETdolzina;
  GETnazivizIndeksa: TGETnazivizIndeksa;
  GETpodatekizIndeksa: TGETpodatekizIndeksa;
  unici: Tunici;
  i: Integer;

  D_Tip : string;
  D_Drava : string;
  D_Ime : string;
  D_Priim : string;
  D_Naziv : string;
  D_Spol : string;
  D_RojDat : TDateTime;
  D_RojKraj : string;
  D_IdDok : string;
  D_DatIzd : TDateTime;
  D_DatVelj : TDateTime;

begin
  Result := false;
  Handle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName) + 'ICAR_DLL.dll'));
  if Handle <> 0 then begin
    @GETpodatek := GetProcAddress(Handle, 'GETpodatek');
    @GETdolzina := GetProcAddress(Handle, 'GETdolzina');
    @GETnazivizIndeksa := GetProcAddress(Handle, 'GETnazivizIndeksa');
    @GETpodatekizIndeksa := GetProcAddress(Handle, 'GETpodatekizIndeksa');
    @init := GetProcAddress(Handle, 'init');
    @unici := GetProcAddress(Handle, 'unici');
  end;

  {
     //možni gonilniki za icar
       0:
        setPropertyNumber(ICAR_ACQ_DEVICE, ICAR_ICARBOX_250_DEVICE);
      1:
        setPropertyNumber(ICAR_ACQ_DEVICE, ICAR_ICARBOX_250_VIU_DEVICE);
      2:
        setPropertyNumber(ICAR_ACQ_DEVICE, ICAR_ICARBOX_240_B_DEVICE);
      3:
        setPropertyNumber(ICAR_ACQ_DEVICE, ICAR_TWAIN_DEVICE);
      4:
        setPropertyNumber(ICAR_ACQ_DEVICE, ICAR_VIRTUAL_FOLDER_DEVICE);
      5:  begin

      init(driver,prikazisliko,dolzinaprikazaslike);
  }

  init(ScanDriver_prm, ScanPrikazi_prm<>0, ScanPrikazi_prm);
  for i := 0 to GETdolzina-1 do begin

    if Length(GETpodatek('NAME')) <> 0 then
      D_Ime := GETpodatek('NAME');

    if Length(GETpodatek('SURNAME')) <> 0 then
      D_Priim := GETpodatek('SURNAME');

    if Length(GETpodatek('NAZIV')) <> 0 then
      D_Naziv := GETpodatek('NAZIV');

    if Length(GETpodatek('NATIONALITY')) <> 0 then
      D_Drava := GETpodatek('NATIONALITY');

    if Length(GETpodatek('SEX')) <> 0 then
      D_Spol := GETpodatek('SEX');

    if Length(GETpodatek('BIRTHDATE')) <> 0 then
      D_RojDat := StrToDate(GETpodatek('BIRTHDATE'));

    if Length(GETpodatek('BIRTHPLACE')) <> 0 then
      D_RojKraj := GETpodatek('BIRTHPLACE');

    if Length(GETpodatek('TYPE')) <> 0 then
      D_Tip := GETpodatek('TYPE');

    if Length(GETpodatek('DOC_NUMBER')) <> 0 then
      D_IdDok := GETpodatek('DOC_NUMBER');

    if Length(GETpodatek('EXPEDITION_DATE')) <> 0 then
      D_DatIzd := StrToDate(GETpodatek('EXPEDITION_DATE'));

    if Length(GETpodatek('EXPIRY')) <> 0 then
      D_DatVelj := StrToDate(GETpodatek('EXPIRY'));


    Result := true;
  end;


  G_Tip := D_Tip;
  G_Drava := D_Drava;
  G_Ime := D_Ime;
  G_Priim := D_Priim;
  G_Naziv := D_Naziv;
  G_Naslov := '';
  G_Kraj := '';
  G_Spol := D_Spol;
  G_RojDat := D_RojDat;
  G_RojKraj := D_RojKraj;
  G_IdDok := D_IdDok;
  G_DatIzd := D_DatIzd;
  G_DatVelj := D_DatVelj;

(*
  Result := true;
  G_Tip := 'OI';
  G_Drava := 'SVN';
  G_Ime := 'Ime';
  G_Priim := 'Priim';
  G_Naziv := 'Naziv';
  G_Spol := 'M';
  G_RojDat := Date-100;
  G_RojKraj := 'RojKraj';
  G_IdDok := 'IdDok';
  G_DatIzd := Date;
  G_DatVelj := Date;
*)

  unici;
  FreeLibrary(Handle);
end;

function TdmGosti.ScanDokumentDDT(var G_Tip, G_Drava, G_Ime, G_Priim, G_Naziv, G_Naslov,G_Kraj, G_Spol, G_RojKraj, G_IdDok : string;
                                   var G_RojDat, G_DatIzd, G_DatVelj : TDateTime) : boolean;

type
  Ttipslike = (tsOseba, tsZadaj, tsSpredaj);
  Tunici = procedure;
  Tinit= procedure(port,ip:ShortString);
  Tscan=function:boolean;
  Tgetstpodatkov = function: Integer;
  TgetSlika = function(tip: Ttipslike): Tpicture;
  Tgetnaziv = function(index: Integer): ShortString;
  Tgetpodatek = function(ime: ShortString): ShortString;
  Tgetpodatekindex = function(index: Integer): ShortString;


var
  nit:THandle;
  i,j:Integer;
  scan:Tscan;
  getstpodatkov:Tgetstpodatkov;
  getSlika:TgetSlika;
  getnaziv:Tgetnaziv;
  getpodatek:Tgetpodatek;
  getpodatekindex:Tgetpodatekindex;
  unici:Tunici;
  init:Tinit;
  i1,i2,i3:Tpicture;

  D_Tip : string;
  D_Drava : string;
  D_Ime : string;
  D_Priim : string;
  D_Naziv : string;
  D_Naslov : string;
  D_Kraj : string;
  D_Spol : string;
  D_RojDat : TDateTime;
  D_RojKraj : string;
  D_IdDok : string;
  D_DatIzd : TDateTime;
  D_DatVelj : TDateTime;
  Datum : string;
begin
  Result := false;

  nit:=LoadLibrary(Pchar(ExtractFilePath(Application.ExeName)+'DDT.dll'));
  if nit>0 then begin
    @init:= GetProcAddress (nit,'init');
    @scan:= GetProcAddress (nit,'scan');
    @unici:=GetProcAddress(nit,'unici');
    @getstpodatkov:=GetProcAddress (nit,'getstpodatkov');
    @getSlika:=GetProcAddress(nit,'getSlika');
    @getnaziv:=GetProcAddress(nit,'getnaziv');
    @getpodatek:=GetProcAddress (nit,'getpodatek');
    @getpodatekindex:=GetProcAddress (nit,'getpodatekindex');
  end;


  init(Scan_port_prm,Scan_IP_prm);

  scan;

  j:= getstpodatkov;

  D_Priim := '';
  D_Ime := '';

  for i := 0 to j-1 do begin

    if Length(GETpodatek('FIRSTNAME')) <> 0 then
      D_Ime := GETpodatek('FIRSTNAME');

    if Length(GETpodatek('LASTNAME')) <> 0 then
      D_Priim := GETpodatek('LASTNAME');

//    if Length(GETpodatek('NATIONALITY')) <> 0 then
//      D_Drava := GETpodatek('NATIONALITY');

    if DrzISO_prm = 'ISO_A2' then begin
      if Length(GETpodatek('ISO_A2')) <> 0 then
        D_Drava := GETpodatek('ISO_A2');
    end
    else begin
      if Length(GETpodatek('ISO_A3')) <> 0 then
        D_Drava := GETpodatek('ISO_A3');
    end;


    if Length(GETpodatek('ADDRESS')) <> 0 then
      D_Naslov := GETpodatek('ADDRESS');

    if Length(GETpodatek('CITY')) <> 0 then
      D_Kraj := GETpodatek('CITY');


    if Length(GETpodatek('GENDER')) <> 0 then
      D_Spol := GETpodatek('GENDER');

    if Length(GETpodatek('BIRTHDATE')) <> 0 then begin
      Datum := GETpodatek('BIRTHDATE');
      D_RojDat := EncodeDate( StrToInt(copy(Datum,1,4)), StrToInt(copy(Datum,6,2)), StrToInt(copy(Datum,9,2)));
    end;

    if Length(GETpodatek('PLACEOFBIRTH')) <> 0 then
      D_RojKraj := GETpodatek('PLACEOFBIRTH');

    if Length(GETpodatek('_DOCUMENTTYPE')) <> 0 then
      D_Tip := GETpodatek('_DOCUMENTTYPE');

    if Length(GETpodatek('IDNUMBER')) <> 0 then
      D_IdDok := GETpodatek('IDNUMBER');

    if Length(GETpodatek('ISSUEDATE ')) <> 0 then begin
      Datum := GETpodatek('ISSUEDATE');
      D_DatIzd := EncodeDate( StrToInt(copy(Datum,1,4)), StrToInt(copy(Datum,6,2)), StrToInt(copy(Datum,9,2)));
    end;

    if Length(GETpodatek('EXPIRYDATE')) <> 0 then begin
      Datum := GETpodatek('EXPIRYDATE');
      D_DatVelj := EncodeDate( StrToInt(copy(Datum,1,4)), StrToInt(copy(Datum,6,2)), StrToInt(copy(Datum,9,2)));
    end;

    Result := true;
  end;

  D_Naziv := D_Priim + ' ' + D_Ime;


  G_Tip := D_Tip;
  G_Drava := D_Drava;
  G_Ime := D_Ime;
  G_Priim := D_Priim;
  G_Naziv := D_Naziv;
  G_Naslov := D_Naslov;
  G_Kraj := D_Kraj;
  G_Spol := D_Spol;
  G_RojDat := D_RojDat;
  G_RojKraj := D_RojKraj;
  G_IdDok := D_IdDok;
  G_DatIzd := D_DatIzd;
  G_DatVelj := D_DatVelj;

  unici;
  Freelibrary(nit);
end;


end.

