unit DataPremestitve;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DBClient, Provider, Db, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPremestitve = class(TDataModule)
    sqlPTT_Sobe: TFDQuery;
    sqlPTT_SobeSTORITEV: TStringField;
    sqlPTT_SobeDAT_ZAC: TDateTimeField;
    sqlPTT_SobeCENA: TFloatField;
    sqlPTT_SobeZNESEK: TFloatField;
    sqlPTT_SobeOZNAKA: TStringField;
    sqlPTT_SobeCENIK_AI: TFloatField;
    sqlPTT_SobeIMEGOSTA: TStringField;
    sqlPTT_SobeOblika: TStringField;
    sqlPTT_SobeDatumDo: TStringField;
    sqlPrenosNPL: TFDQuery;
    sqlPrenosNPLSTORITEV: TStringField;
    sqlPrenosNPLDAT_ZAC: TDateTimeField;
    sqlPrenosNPLKOLICINA: TFloatField;
    sqlPrenosNPLCena: TFloatField;
    sqlPrenosNPLZnesek: TFloatField;
    sqlPrenosNPLOznaka: TStringField;
    sqlPrenosNPLPRIJAVA_ID: TFloatField;
    sqlPrenosNPLOBRAT_ID: TFloatField;
    sqlPrenosNPLIMEGOSTA: TStringField;
    sqlPrenosNPLVRSTA_STORITVE: TFloatField;
    sqlPrenosNPLSTORITEV_ID: TFloatField;
    sqlPrenosNPLCENA_SIT: TFloatField;
    sqlPrenosNPLCENA_VLT: TFloatField;
    sqlPrenosNPLVALUTA_ID: TFloatField;
    sqlPrenosNPLPREMESTITEV_ID: TFloatField;
    sqlPrenosNPLGOST_ID: TFloatField;
    sqlPrenosNPLCENIK_AI: TFloatField;
    sqlPrenosNPLPOGODBA_ID: TFloatField;
    sqlPrenosNPLOBLIKA_STORITVE: TFloatField;
    sqlPrenosNPLOblika: TStringField;
    sqlPrenosNPLDAT_KON: TDateTimeField;
    sqlPrenosNPLDatumDo: TStringField;
    sqlPrenosNPLKoliko: TFloatField;
    dsPrenosNPL: TDataSource;
    sqlPrenosDS: TFDQuery;
    sqlPrenosDSSTORITEV: TStringField;
    sqlPrenosDSDAT_ZAC: TDateTimeField;
    sqlPrenosDSKOLICINA: TFloatField;
    sqlPrenosDSCena: TFloatField;
    sqlPrenosDSZnesek: TFloatField;
    sqlPrenosDSOznaka: TStringField;
    sqlPrenosDSIMEGOSTA: TStringField;
    sqlPrenosDSVRSTA_STORITVE: TFloatField;
    sqlPrenosDSSTORITEV_ID: TFloatField;
    sqlPrenosDSCENA_SIT: TFloatField;
    sqlPrenosDSCENA_VLT: TFloatField;
    sqlPrenosDSVALUTA_ID: TFloatField;
    sqlPrenosDSPRIJAVA_ID: TFloatField;
    sqlPrenosDSPREMESTITEV_ID: TFloatField;
    sqlPrenosDSGOST_ID: TFloatField;
    sqlPrenosDSOBRAT_ID: TFloatField;
    sqlPrenosDSCENIK_AI: TFloatField;
    sqlPrenosDSPOGODBA_ID: TFloatField;
    sqlPrenosDSOBLIKA_STORITVE: TFloatField;
    sqlPrenosDSOblika: TStringField;
    sqlPrenosDSDAT_KON: TDateTimeField;
    sqlPrenosDSDatumDo: TStringField;
    sqlPrenosDSKoliko: TFloatField;
    sqlPrenosREZ_osn: TFDQuery;
    sqlPrenosREZ_osnCena: TFloatField;
    sqlPrenosREZ_osnCenik_ai: TIntegerField;
    sqlPrenosREZ_osnOblika: TStringField;
    sqlPrenosREZ_osnOznaka: TStringField;
    sqlPrenosREZ_osnKoliko: TFloatField;
    sqlPrenosREZ_osnIMEGOSTA: TStringField;
    sqlPrenosREZ_osnVRSTA_STORITVE: TFloatField;
    sqlPrenosREZ_osnSTORITEV_ID: TFloatField;
    sqlPrenosREZ_osnSTORITEV: TStringField;
    sqlPrenosREZ_osnKOLICINA: TFloatField;
    sqlPrenosREZ_osnCENA_VLT: TFloatField;
    sqlPrenosREZ_osnVALUTA_ID: TFloatField;
    sqlPrenosREZ_osnOBLIKA_STORITVE: TFloatField;
    sqlPrenosREZ_osnCEN_AI: TFloatField;
    sqlPrenosREZ_osnPOGODBA_ID: TFloatField;
    sqlPrenosREZ_osnPREMESTITEV_ID: TFloatField;
    sqlTaksa: TFDQuery;
    sqlTaksaSTORITEV_ID: TFloatField;
    sqlTaksaLETO_OD: TFloatField;
    sqlTaksaLETO_DO: TFloatField;
    sqlTaksaCENASTORITVE: TFloatField;
    sqlTaksaOPROSCEN: TFloatField;
    sqlPrenosRez: TClientDataSet;
    sqlPrenosRezCena: TFloatField;
    sqlPrenosRezCenik_ai: TIntegerField;
    sqlPrenosRezOblika: TStringField;
    sqlPrenosRezOznaka: TStringField;
    sqlPrenosRezKoliko: TFloatField;
    sqlPrenosRezIMEGOSTA: TStringField;
    sqlPrenosRezVRSTA_STORITVE: TFloatField;
    sqlPrenosRezSTORITEV_ID: TFloatField;
    sqlPrenosRezSTORITEV: TStringField;
    sqlPrenosRezKOLICINA: TFloatField;
    sqlPrenosRezCENA_VLT: TFloatField;
    sqlPrenosRezVALUTA_ID: TFloatField;
    sqlPrenosRezOBLIKA_STORITVE: TFloatField;
    sqlPrenosRezCEN_AI: TFloatField;
    sqlPrenosRezPOGODBA_ID: TFloatField;
    sqlPrenosRezPREMESTITEV_ID: TFloatField;
    Query1: TFDQuery;
    dsPrenosREZ: TDataSource;
    sqlPTT_SobeVALUTA_ID: TFloatField;
    sqlPTT_SobeKOLIKO: TFloatField;
    sqlPrenosREZ_osnOBRAT_ID: TFloatField;
    sqlPrenosREZ_osnAG_POPUST_ODS: TFloatField;
    sqlPrenosRezOBRAT_ID: TFloatField;
    sqlPrenosRezAG_POPUST_ODS: TFloatField;
    sqlPrenosREZ_osnNAC_OBR_STORITEV: TFloatField;
    sqlPrenosRezNAC_OBR_STORITEV: TFloatField;
    sqlPrenosREZ_osnKOL_ORG: TFloatField;
    sqlPrenosRezKOL_ORG: TFloatField;
    ProvPrenos: TDataSetProvider;
    sqlTT_osn: TFDQuery;
    sqlTT_Bivanje: TFDQuery;
    sqlPrenosREZ_osnDATUM: TDateTimeField;
    sqlPrenosREZ_osnOBROKI: TStringField;
    sqlPrenosREZ_osnKUHINJA_ID: TFloatField;
    sqlPrenosREZ_osnKUHINJA_ID_K: TFloatField;
    sqlPrenosREZ_osnKUHINJA_ID_V: TFloatField;
    sqlPrenosRezDATUM: TDateTimeField;
    sqlPrenosRezOBROKI: TStringField;
    sqlPrenosRezKUHINJA_ID: TFloatField;
    sqlPrenosRezKUHINJA_ID_K: TFloatField;
    sqlPrenosRezKUHINJA_ID_V: TFloatField;
    sqlPrenosREZ_osnDATUM_DO: TDateTimeField;
    sqlPrenosRezDATUM_DO: TDateTimeField;
    sqlInsert_Akcija_kupini: TFDQuery;
    sqlAkcija_kupini: TFDQuery;
    sqlAkcija_kupiniAKCIJA_ID: TFloatField;
    sqlAkcija_kupiniPRIJAVA_ID: TFloatField;
    sqlAkcija_kupiniSKUPINA_ID: TFloatField;
    sqlAkcija_kupiniDATUM_OD: TDateTimeField;
    sqlAkcija_kupiniDATUM_DO: TDateTimeField;
    sqlAkcija_kupiniDAT_ZAC: TDateTimeField;
    sqlAkcija_kupiniKOL_NOC: TFloatField;
    sqlAkcija_kupiniKOLICINA: TFloatField;
    sqlAkcija_kupiniPER_STAY: TFloatField;
    sqlAkcija_kupiniNAZIV: TStringField;
    sqlInsert_Kupon: TFDQuery;
    sqlAkcija_kupini_old: TFDQuery;
    sqlPrenosREZ_osn_mssql: TFDQuery;
    procedure sqlPrenosNPLCalcFields(DataSet: TDataSet);
    procedure sqlPrenosDSCalcFields(DataSet: TDataSet);
    procedure sqlPrenosREZ_osnCalcFields(DataSet: TDataSet);
    procedure sqlPrenosRezCalcFields(DataSet: TDataSet);
    procedure sqlPrenosRezNewRecord(DataSet: TDataSet);
    procedure sqlPrenosRezBeforePost(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    KontrolaInsert : boolean;
  public
    { Public declarations }
    PrijavaPrenos : Integer;
    Dieta,DietaID,Flambe : Integer;
    procedure PolniRez;
    function NaTretjiDan(dolzina_paketa : integer) : integer;
    procedure ZapisiVPremestitve(NaDan,Vrsta,TipPr,ProstorId,Jezik,PogodbaId,
                                 VrstaStoritve,StoritevId,CenikAi:LongInt;
                                 CenaZaVnos:double;Kolicina,izpisdane:Integer;
                                 stat:string;Datum,Konec:TDateTime;
                                 NacObrac,Oblika,PopustId:integer;PopustOds:Double;
                                 AgPopId:Integer;AgPopOds:Double;
                                 Valuta:Integer; Obrok,Prijavljen:string; OsnCenAi,StrMesto : LongInt;
                                 Dat_Pl : TDateTime; Id_Pl, Zap_Pl : Integer;
                                 SM_Z,SM_K,SM_V : integer); overload;
    procedure ZapisiVPremestitve(NaDan,Vrsta,TipPr,ProstorId,Jezik,PogodbaId,
                                 VrstaStoritve,StoritevId,CenikAi:LongInt;
                                 CenaZaVnos:double;Kolicina,izpisdane:Integer;
                                 stat:string;Datum,Konec:TDateTime;
                                 NacObrac,Oblika,PopustId:integer;PopustOds:Double;
                                 AgPopId:Integer;AgPopOds:Double;
                                 Valuta:Integer; Obrok,Prijavljen:string; OsnCenAi,StrMesto : LongInt;
                                 Dat_Pl : TDateTime; Id_Pl, Zap_Pl : Integer;
                                 SM_Z,SM_K,SM_V : integer; opomba : string); overload;
    function ZapisiVPremestitvePoDnevih(Vrsta,TipPr,ProstorId,Jezik,PogodbaId,
                                            VrstaStoritve,StoritevId,CenikAi:LongInt;
                                            CenaZaVnos:double;Kolicina,izpisdane:Integer;
                                            stat:string;Datum,Konec:TDateTime;
                                            NacObrac,Oblika,PopustId:Integer;PopustOds:Double;
                                            AgPopId:Integer;AgPopOds:Double;
                                            Valuta:Integer; Obrok,Prijavljen:string; OsnCenAi,StrMesto : LongInt;
                                            Dat_Pl : TDateTime; Id_Pl, Zap_Pl : Integer;
                                            Rez_id, Dol_id : integer;
                                            Fiks_Cena : string; Fiks_Cena_VR, Korekcija_cene_VR : double) : boolean;
    function IndeksOdObrokov(Obroki : string) : Integer;
    function ObrokiOdIndeksa(Ind : integer) : string;
    procedure ObdelajAkcija_kuponi(ID, Prijava_id : integer;
                                   Dat_od, Dat_do : TDateTime;
                                   AkcijaId : integer);
  end;

var
  dmPremestitve: TdmPremestitve;

implementation

uses
  Globals, UnitListeREC, DataStor_Cenik, Global_params, DataSQL, Appglob;

{$R *.DFM}

Procedure TDmPremestitve.PolniRez;
var
  i : LongInt;
begin
  try
    KontrolaInsert := false;
    sqlPrenosREZSTORITEV.ReadOnly := false;
    sqlPrenosREZKOLICINA.ReadOnly := false;
    sqlPrenosREZKOL_ORG.ReadOnly := false;
    sqlPrenosREZ.Close;
    sqlPrenosREZ.FieldDefs:=sqlPrenosREZ_osn.FieldDefs;
    sqlPrenosREZ.CreateDataSet;
  //  sqlPrenosREZ.active:=true;
    while not sqlPrenosREZ_osn.EOF do begin
      sqlPrenosREZ.AutoCalcFields := false;
      sqlPrenosREZ.insert;

      for i:=0 to sqlPrenosREZ.fieldcount-1 do
        sqlPrenosREZ.fields[i] := sqlPrenosREZ_osn.fields[i];

      {move(sqlPrenosREZ_osn.ActiveBuffer[0],sqlPrenosREZ.ActiveBuffer[0],sqlPrenosREZ_osn.RecordSize);}
      sqlPrenosREZ.AutoCalcFields := true;
      sqlPrenosREZ.post;
      sqlPrenosREZ_osn.Next;
    end;

    sqlPrenosREZSTORITEV.ReadOnly := true;
    sqlPrenosREZKOL_ORG.ReadOnly := true;
//    sqlPrenosREZKOLICINA.ReadOnly := true;
    sqlPrenosREZ.First;
    KontrolaInsert := true;
  except
  end;
end;

procedure TdmPremestitve.DataModuleCreate(Sender: TObject);
begin
  if MsSql then
    sqlPrenosREZ_osn.SQL.Text := sqlPrenosREZ_osn_mssql.SQL.Text;
end;

function TDmPremestitve.IndeksOdObrokov(Obroki : string) : Integer;
begin
  if Obroki = '100' then
    Result := 1
  else if Obroki = '110' then
    Result := 2
  else if Obroki = '101' then
    Result := 3
  else if Obroki = '111' then
    Result := 4
  else if Obroki = '211' then
    Result := 5
  else
    Result := 0
end;

function TDmPremestitve.ObrokiOdIndeksa(Ind : integer) : string;
begin
  case Ind of
    1 : Result := '100';
    2 : Result := '110';
    3 : Result := '101';
    4 : Result := '111';
    5 : Result := '211';
    else Result := '000';
  end;
end;

function TDmPremestitve.NaTretjiDan(dolzina_paketa : integer) : integer;
begin
  if ZdrPrviDan_prm then
    Result := 0
  else if dolzina_paketa > 3 then
    Result := 3
  else
    Result := dolzina_paketa;
end;

procedure TDmPremestitve.ZapisiVPremestitve(NaDan,Vrsta,TipPr,ProstorId,Jezik,PogodbaId,
                                            VrstaStoritve,StoritevId,CenikAi:LongInt;
                                            CenaZaVnos:double;Kolicina,izpisdane:Integer;
                                            stat:string;Datum,Konec:TDateTime;
                                            NacObrac,Oblika,PopustId:Integer;PopustOds:Double;
                                            AgPopId:Integer;AgPopOds:Double;
                                            Valuta:Integer; Obrok,Prijavljen:string; OsnCenAi,StrMesto : LongInt;
                                            Dat_Pl : TDateTime; Id_Pl, Zap_Pl : Integer;
                                            SM_Z,SM_K,SM_V : integer);
begin
  ZapisiVPremestitve(NaDan,Vrsta,TipPr,ProstorId,Jezik,PogodbaId,
                                            VrstaStoritve,StoritevId,CenikAi,
                                            CenaZaVnos,Kolicina,izpisdane,
                                            stat,Datum,Konec,
                                            NacObrac,Oblika,PopustId,PopustOds,
                                            AgPopId,AgPopOds,
                                            Valuta, Obrok,Prijavljen, OsnCenAi,StrMesto,
                                            Dat_Pl, Id_Pl, Zap_Pl,
                                            SM_Z,SM_K,SM_V, '');
end;

procedure TDmPremestitve.ZapisiVPremestitve(NaDan,Vrsta,TipPr,ProstorId,Jezik,PogodbaId,
                                            VrstaStoritve,StoritevId,CenikAi:LongInt;
                                            CenaZaVnos:double;Kolicina,izpisdane:Integer;
                                            stat:string;Datum,Konec:TDateTime;
                                            NacObrac,Oblika,PopustId:Integer;PopustOds:Double;
                                            AgPopId:Integer;AgPopOds:Double;
                                            Valuta:Integer; Obrok,Prijavljen:string; OsnCenAi,StrMesto : LongInt;
                                            Dat_Pl : TDateTime; Id_Pl, Zap_Pl : Integer;
                                            SM_Z,SM_K,SM_V : integer; Opomba : string);
var Dnevi,Celi,Ostanek:integer;
    TrenutnaKolicina:integer;
    Cena1,cena2:double;
    Datum1,Datum2:TDateTime;

  procedure KliciZapis;
  var
    Cena : Double;
  begin
    if Odbitek_prm AND (CenaZaVnos=0) AND (VrstaStoritve>4) then begin
      Cena := CenaOdbitkaNaDan(Globals.TekociObrat,OsnCenAi,VrstaStoritve,StoritevId,Valuta,Datum1);

      if AgPopOds<>0 then
        Cena := Cena - (Cena*AgPopOds/100);


      if PopustOds<>0 then
        Cena := Cena - (Cena*PopustOds/100);
    end
    else
      Cena := CenaZaVnos;

    if Valuta=VodilnaValuta_prm then begin
      cena1:=Cena; cena2:=0;
    end
    else begin
      cena1:=0; cena2:=Cena;
    end;
    TekocaPremestitev:=TekocaPremestitev+1;
    if Id_Pl<>0 then
      ZapisVPremestitevPlac(TekocaPrijava,TekocaPremestitev,Globals.TekociObrat,Vrsta,TipPr,ProstorId,
                        stat,datum1,datum2,vrstastoritve,storitevId,CenikAi,cena1,cena2,
                        jezik,Valuta,PopustId,PopustOds,0,AgPopOds,TrenutnaKolicina,
                        izpisdane,NacObrac,Oblika,PogodbaId,StrMesto,TekocaOseba, Obrok,Prijavljen,
                        Dat_Pl,Id_Pl,Zap_Pl, SM_Z,SM_K,SM_V, Opomba)
    else
      ZapisVPremestitev(TekocaPrijava,TekocaPremestitev,Globals.TekociObrat,Vrsta,TipPr,ProstorId,
                        stat,datum1,datum2,vrstastoritve,storitevId,CenikAi,cena1,cena2,
                        jezik,Valuta,PopustId,PopustOds,0,AgPopOds,TrenutnaKolicina,
                        izpisdane,NacObrac,Oblika,PogodbaId,StrMesto,TekocaOseba, Obrok,Prijavljen, SM_Z,SM_K,SM_V, Opomba);
  end;

begin
  if (kolicina>1)and(nadan>=0) then begin
    Datum := Int(Datum);
    Dnevi:=Trunc(Konec)-Trunc(Datum);
    Celi:=kolicina div dnevi;
    Ostanek:=kolicina mod dnevi;
    while (dnevi>0)and((ostanek>0)or(celi>0)) do begin
      datum:=datum+1;
      Datum1:=Datum;
      if Datum1<Now then
        Datum2:=Now
      else
        Datum2:=Datum1;
      if Ostanek>0 then begin
        TrenutnaKolicina:=celi+1;
        ostanek:=ostanek-1;
      end else TrenutnaKolicina:=celi;
      Dnevi:=Dnevi-1;
      kliciZapis;
    end;
  end else
    if (VrstaStoritve in [5,6,7,10,11,12]) AND (Oblika=0) then begin    {Storitev je dodatna ali zdravstvena!}

      if (VrstaStoritve in [6,7,10,11,12]) AND (NaDan=3) AND ZdrPrviDan_prm then
        NaDan := 0;

      {if (VrstaStoritve in [6,7]) AND (NaDan=3) AND ZdrPrviDan_prm then begin
        Datum1 := Date+1
      end
      else begin }
        if NaDan<0 then begin
          NaDan:=0;
        end else begin
          Datum:=int(datum);
          if NaDan<1 Then NaDan:=1;

          if Odbitek_prm AND (CenaZaVnos=0) AND ((Datum+NaDan)>konec) then
            Exit;

          while ((Datum+NaDan)>konec)and(NaDan>1) do NaDan:=NaDan-1;
        end;
        Datum1 := Datum+NaDan;
      {end;}
      if (Datum1<Now) OR (konec<Now) then
        Datum2:=Now
      else
        Datum2 := Datum1;
      TrenutnaKolicina := Kolicina;
      kliciZapis;
    end else begin
      TrenutnaKolicina := Kolicina;
      Datum1 := Datum;
      Datum2 := Konec;
      kliciZapis;
    end;
end;

function TDmPremestitve.ZapisiVPremestitvePoDnevih(Vrsta,TipPr,ProstorId,Jezik,PogodbaId,
                                            VrstaStoritve,StoritevId,CenikAi:LongInt;
                                            CenaZaVnos:double;Kolicina,izpisdane:Integer;
                                            stat:string;Datum,Konec:TDateTime;
                                            NacObrac,Oblika,PopustId:Integer;PopustOds:Double;
                                            AgPopId:Integer;AgPopOds:Double;
                                            Valuta:Integer; Obrok,Prijavljen:string; OsnCenAi,StrMesto : LongInt;
                                            Dat_Pl : TDateTime; Id_Pl, Zap_Pl : Integer;
                                            Rez_id, Dol_id : integer;
                                            Fiks_Cena : string; Fiks_Cena_VR, Korekcija_cene_VR : double) : boolean;

  function JeStoritevIzRez : boolean;
  begin
    Result := true;

//    if (CenaZaVnos=0) and (AgPopOds=100) then
//      Result := false
//
//    else begin
      dmSQL.Query('select RS.STORITEV_ID, RS.POGODBA_ID, RS.OBROKI, VC.ZZZS '+
                   ' from REZERV_STORITVE_DNEVNI RS '+
                        ' left outer join VRSTA_CENIKA VC on VC.CENIK_ID = RS.POGODBA_ID '+
                  ' where RS.REZERVACIJA_ID = '+IntToStr(Rez_id) +
                    ' and RS.DOLOCILO_ID = '+IntToStr(Dol_id) +
                    ' and RS.VRSTA_STORITVE = 3' +
                    ' and RS.DATUM = '+FormatSQLDate(Datum), 'dbRecepc');

      if not dmSQL.Prazno then begin
        Result := (StoritevId = dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger) and
                  (dmSQL.SQL.FieldByName('ZZZS').AsInteger <> 1);

        if Result and (dmSQL.SQL.FieldByName('OBROKI').AsString=Obrok) then
          Obrok := '';

      end;
  end;


  procedure PreveriKUHINJA_ID;
  var
    dmSQLtmp : TdmSql;
    SM_Z,SM_K,SM_V : integer;

    procedure PodajObroke_SM(S_Ai : Integer);
    begin
      SM_Z := 0;
      SM_K := 0;
      SM_V := 0;
  //    if VrstaStor=3 then begin
        dmStor_cenik.sqlObroki_SM.Close;
        dmStor_cenik.sqlObroki_SM.ParamByName('Cenik_ai').AsInteger := S_ai;
        dmStor_cenik.sqlObroki_SM.Open;
        if not (dmStor_cenik.sqlObroki_SM.Eof AND dmStor_cenik.sqlObroki_SM.Bof) then begin
          SM_Z := dmStor_cenik.sqlObroki_SMKUHINJA_ID.AsInteger;
          SM_K := dmStor_cenik.sqlObroki_SMKUHINJA_ID_K.AsInteger;
          SM_V := dmStor_cenik.sqlObroki_SMKUHINJA_ID_V.AsInteger;
        end;
        dmStor_cenik.sqlObroki_SM.Close;
  //    end;
    end;

  begin
    dmSQLtmp:=TdmSql.Create(nil);
    dmSQLtmp.Query('select distinct PRIJAVA_ID, CENIK_AI, OBROKI, KUHINJA_ID,KUHINJA_ID_K, KUHINJA_ID_V  '+
                    ' from PREMESTITEV '+
                   ' where OBROKI <> ''000'''+
                     ' and (coalesce(KUHINJA_ID,0)=0 or '+
                          ' coalesce(KUHINJA_ID_K,0)=0 or '+
                          ' coalesce(KUHINJA_ID_V,0)=0) '+
                     ' and VRSTA_STORITVE=3 '+
                     ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava),'DBRECEPC');

    if not dmSQLtmp.SQL.Eof then begin
      while (not dmSQLtmp.SQL.Eof) do begin

        PodajObroke_SM(dmSQLtmp.SQL.FieldByName('CENIK_AI').AsInteger);

        dmsql.Exec('update PREMESTITEV set KUHINJA_ID = '+IntToStr(SM_Z)+
                                        ', KUHINJA_ID_K = '+IntToStr(SM_K)+
                                        ', KUHINJA_ID_V = '+IntToStr(SM_V)+
                    ' where OBROKI <> ''000'''+
                     ' and (coalesce(KUHINJA_ID,0)=0 or '+
                          ' coalesce(KUHINJA_ID_K,0)=0 or '+
                          ' coalesce(KUHINJA_ID_V,0)=0) '+
                      ' and VRSTA_STORITVE = 3 '+
                      ' and CENIK_AI = '+IntToStr(dmSQLtmp.SQL.FieldByName('CENIK_AI').AsInteger)+
                      ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava), 'dbRecepc');

        dmSQLtmp.SQL.Next;
      end;
    end;

    dmSQLtmp.Free;
    dmSQLtmp:=Nil;
  end;

begin
  Result := false;
// --- OBROKI iz sestave storitve ----
//     left outer join (
//        SELECT
//          C.CENIK_AI,
//          SUM(CASE STORITEV.TIP_OBROK WHEN 'Z' THEN 1 ELSE 0 END) ||
//          SUM(CASE STORITEV.TIP_OBROK WHEN 'K' THEN 1 ELSE 0 END) ||
//          SUM(CASE STORITEV.TIP_OBROK WHEN 'V' THEN 1 ELSE 0 END) AS OBROKI
//        FROM
//          CENIK C
//          INNER JOIN CENIK_SEST CS
//            ON CS.CENIK_AI = C.CENIK_AI
//              AND CS.VRSTA_STORITVE = 2
//          INNER JOIN STORITEV
//            ON STORITEV.STORITEV_ID = CS.STORITEV_ID
//              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE
//        GROUP BY C.CENIK_AI
//     ) OBROKI on OBROKI.CENIK_AI = CENIK_DNEVNI.CENIK_AI

  with dmStor_Cenik do begin
    if (VrstaStoritve=3) AND (Rez_id<>0) AND (Dol_id<>0) AND JeStoritevIzRez then begin

      sqlInsertPRIJ_REZERV.Close;
      sqlInsertPRIJ_REZERV.ParamByName('P_Id').AsInteger := TekocaPrijava;
      sqlInsertPRIJ_REZERV.ParamByName('Pr_Id').AsInteger := TekocaPremestitev;
      sqlInsertPRIJ_REZERV.ParamByName('VP_Id').AsInteger := Vrsta;
      sqlInsertPRIJ_REZERV.ParamByName('TP_Id').AsInteger := TipPr;
      sqlInsertPRIJ_REZERV.ParamByName('Prostor_Id').AsInteger := ProstorId;

      sqlInsertPRIJ_REZERV.ParamByName('PogId').AsInteger := PogodbaId;
      sqlInsertPRIJ_REZERV.ParamByName('ObrId').AsInteger := Globals.TekociObrat;
      sqlInsertPRIJ_REZERV.ParamByName('DatOd').AsDateTime := Trunc(Datum);
      sqlInsertPRIJ_REZERV.ParamByName('DatDo').AsDateTime := Trunc(Konec-1);
      sqlInsertPRIJ_REZERV.ParamByName('DatObr').AsDateTime := Trunc(DatumObracuna);

      sqlInsertPRIJ_REZERV.ParamByName('VS').AsInteger := VrstaStoritve;
      sqlInsertPRIJ_REZERV.ParamByName('Sid').AsInteger := StoritevId;
      sqlInsertPRIJ_REZERV.ParamByName('ValId').AsInteger := Valuta;

      sqlInsertPRIJ_REZERV.ParamByName('JS_Id').AsInteger := Jezik;
      sqlInsertPRIJ_REZERV.ParamByName('Pop_Id').AsInteger := PopustId;
      sqlInsertPRIJ_REZERV.ParamByName('Pop_ods').AsFloat := PopustOds;
      sqlInsertPRIJ_REZERV.ParamByName('Fiks_Cena').AsFloat := Fiks_Cena_VR;
      sqlInsertPRIJ_REZERV.ParamByName('Korekcija_cene').AsFloat := Korekcija_cene_VR;
      sqlInsertPRIJ_REZERV.ParamByName('PopAg_Id').AsInteger := AgPopId;
      sqlInsertPRIJ_REZERV.ParamByName('PopAg_ods').AsFloat := AgPopOds;
      sqlInsertPRIJ_REZERV.ParamByName('Prijavlen').AsString := Prijavljen;

      sqlInsertPRIJ_REZERV.ParamByName('Kol').AsInteger := Kolicina;
      sqlInsertPRIJ_REZERV.ParamByName('Izpis').AsInteger := izpisdane;
      sqlInsertPRIJ_REZERV.ParamByName('Nac_obr').AsInteger := NacObrac;
      sqlInsertPRIJ_REZERV.ParamByName('SM_Id').AsInteger := StrMesto;
      sqlInsertPRIJ_REZERV.ParamByName('Oblika').AsInteger := Oblika;
      sqlInsertPRIJ_REZERV.ParamByName('Obroki').AsString := Obrok;
      sqlInsertPRIJ_REZERV.ParamByName('Oseba_Id').AsInteger := TekocaOseba;

      sqlInsertPRIJ_REZERV.ParamByName('RezId').AsInteger := Rez_id;
      sqlInsertPRIJ_REZERV.ParamByName('DolId').AsInteger := Dol_id;
      sqlInsertPRIJ_REZERV.ParamByName('ProfilId').AsInteger := 1;


      sqlInsertPRIJ_REZERV.ExecSQL;

      if sqlInsertPRIJ_REZERV.RowsAffected < Trunc(Konec) - Trunc(Datum) then begin

        MessageDlg('Cenik je potekel!',mtError,[mbOk],0);
        if sqlInsertPRIJ_REZERV.RowsAffected > 0 then begin
    //    Podaljšaj iz zadnje premestitev_id

          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);

          sqlInsertPodaljsaj.Close;
          sqlInsertPodaljsaj.ParamByName('P_Id').AsInteger := TekocaPrijava;
          sqlInsertPodaljsaj.ParamByName('Pr_Id').AsInteger := TekocaPremestitev;
          sqlInsertPodaljsaj.ParamByName('Zap_Id').AsInteger := TekocaPremestitev;
//          sqlInsertPodaljsaj.ParamByName('DatOd').AsDateTime := Trunc(Datum);
          sqlInsertPodaljsaj.ParamByName('DatDo').AsDateTime := Trunc(Konec-1);
          sqlInsertPodaljsaj.ParamByName('DatObr').AsDateTime := Trunc(DatumObracuna);
          sqlInsertPodaljsaj.ParamByName('Oseba_Id').AsInteger := TekocaOseba;
          sqlInsertPodaljsaj.ParamByName('FiksCena').AsString := Fiks_Cena;
          sqlInsertPodaljsaj.ParamByName('Korekcija_cene').AsFloat := Korekcija_cene_VR;

          sqlInsertPodaljsaj.ExecSQL;
          Result := sqlInsertPodaljsaj.RowsAffected > 0;
        end
        else
          Result := false;
      end
      else
        Result := true;

    end
    else begin

      sqlInsertPRIJ_Dnevni.Close;
      sqlInsertPRIJ_Dnevni.ParamByName('P_Id').AsInteger := TekocaPrijava;
      sqlInsertPRIJ_Dnevni.ParamByName('Pr_Id').AsInteger := TekocaPremestitev;
      sqlInsertPRIJ_Dnevni.ParamByName('VP_Id').AsInteger := Vrsta;
      sqlInsertPRIJ_Dnevni.ParamByName('TP_Id').AsInteger := TipPr;
      sqlInsertPRIJ_Dnevni.ParamByName('Prostor_Id').AsInteger := ProstorId;

      sqlInsertPRIJ_Dnevni.ParamByName('PogId').AsInteger := PogodbaId;
      sqlInsertPRIJ_Dnevni.ParamByName('ObrId').AsInteger := Globals.TekociObrat;
//      sqlInsertPRIJ_Dnevni.ParamByName('ObrId_cenik').AsInteger := ----Globals.TekociObrat;
      sqlInsertPRIJ_Dnevni.ParamByName('DatOd').AsDateTime := Trunc(Datum);
      sqlInsertPRIJ_Dnevni.ParamByName('DatDo').AsDateTime := Trunc(Konec-1);
      sqlInsertPRIJ_Dnevni.ParamByName('DatObr').AsDateTime := Trunc(DatumObracuna);

      sqlInsertPRIJ_Dnevni.ParamByName('VS').AsInteger := VrstaStoritve;
      sqlInsertPRIJ_Dnevni.ParamByName('Sid').AsInteger := StoritevId;
      sqlInsertPRIJ_Dnevni.ParamByName('ValId').AsInteger := Valuta;

      sqlInsertPRIJ_Dnevni.ParamByName('JS_Id').AsInteger := Jezik;
      sqlInsertPRIJ_Dnevni.ParamByName('Pop_Id').AsInteger := PopustId;
      sqlInsertPRIJ_Dnevni.ParamByName('Pop_ods').AsFloat := PopustOds;
      sqlInsertPRIJ_Dnevni.ParamByName('Fiks_Cena').AsFloat := Fiks_Cena_VR;
      sqlInsertPRIJ_Dnevni.ParamByName('Korekcija_cene').AsFloat := Korekcija_cene_VR;

      sqlInsertPRIJ_Dnevni.ParamByName('PopAg_Id').AsInteger := AgPopId;
      sqlInsertPRIJ_Dnevni.ParamByName('PopAg_ods').AsFloat := AgPopOds;
      sqlInsertPRIJ_Dnevni.ParamByName('Prijavlen').AsString := Prijavljen;

      sqlInsertPRIJ_Dnevni.ParamByName('Kol').AsInteger := Kolicina;
      sqlInsertPRIJ_Dnevni.ParamByName('Izpis').AsInteger := izpisdane;
      sqlInsertPRIJ_Dnevni.ParamByName('Nac_obr').AsInteger := NacObrac;
      sqlInsertPRIJ_Dnevni.ParamByName('SM_Id').AsInteger := StrMesto;
      sqlInsertPRIJ_Dnevni.ParamByName('Oblika').AsInteger := Oblika;

      sqlInsertPRIJ_Dnevni.ParamByName('Obroki').AsString := Obrok;

//          sqlUpdateRS_Dnevni.ParamByName('SM_Z').AsInteger := SM_Z;
//          sqlUpdateRS_Dnevni.ParamByName('SM_K').AsInteger := SM_K;
//          sqlUpdateRS_Dnevni.ParamByName('SM_V').AsInteger := SM_V;

      sqlInsertPRIJ_Dnevni.ParamByName('Oseba_Id').AsInteger := TekocaOseba;

      sqlInsertPRIJ_Dnevni.ExecSQL;

      if sqlInsertPRIJ_Dnevni.RowsAffected < Trunc(Konec) - Trunc(Datum) then begin

        MessageDlg('Cenik je potekel!',mtError,[mbOk],0);

        if sqlInsertPRIJ_Dnevni.RowsAffected > 0 then begin
    //    Podaljšaj iz zadnje premestitev_id

          TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);

          sqlInsertPodaljsaj.Close;
          sqlInsertPodaljsaj.ParamByName('P_Id').AsInteger := TekocaPrijava;
          sqlInsertPodaljsaj.ParamByName('Pr_Id').AsInteger := TekocaPremestitev;
          sqlInsertPodaljsaj.ParamByName('Zap_Id').AsInteger := TekocaPremestitev;
//          sqlInsertPodaljsaj.ParamByName('DatOd').AsDateTime := Trunc(Datum);
          sqlInsertPodaljsaj.ParamByName('DatDo').AsDateTime := Trunc(Konec-1);
          sqlInsertPodaljsaj.ParamByName('DatObr').AsDateTime := Trunc(DatumObracuna);
          sqlInsertPodaljsaj.ParamByName('Oseba_Id').AsInteger := TekocaOseba;
          sqlInsertPodaljsaj.ParamByName('FiksCena').AsString := Fiks_Cena;
          sqlInsertPodaljsaj.ParamByName('Korekcija_cene').AsFloat := Korekcija_cene_VR;

          sqlInsertPodaljsaj.ExecSQL;
          Result := sqlInsertPodaljsaj.RowsAffected > 0;
        end
        else
          Result := false;
      end
      else
        Result := true;
    end;

    if VrstaStoritve=3 then
      PreveriKUHINJA_ID;

    // Prijava za nazaj in današnji odhod
    if Trunc(Konec) = DatumObracuna then
      dmsql.exec('UPDATE PREMESTITEV SET STATUS = '+#39+'A'+#39+
                 ' WHERE DAT_KON='+FormatSQLDate(Konec) +
                   ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');


    TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
  end;
end;



procedure TdmPremestitve.sqlPrenosNPLCalcFields(DataSet: TDataSet);
begin
  inherited;

  if sqlPrenosNPLVALUTA_ID.AsInteger = VodilnaValuta_prm then
    sqlPrenosNPL['Cena'] := sqlPrenosNPLCENA_SIT.AsFloat
  else
    sqlPrenosNPL['Cena'] := sqlPrenosNPLCENA_VLT.AsFloat;

  sqlPrenosNPLZnesek.AsFloat := sqlPrenosNPLKOLICINA.AsFloat * sqlPrenosNPLCena.AsFloat;

  sqlPrenosNPL['Oznaka'] := OznakaValute(sqlPrenosNPLVALUTA_ID.AsInteger);

  if sqlPrenosNPLOBLIKA_STORITVE.AsInteger = 1 then begin
    sqlPrenosNPL['Oblika'] := 'trajajoèa';
    sqlPrenosNPLKoliko.AsFloat := Int(sqlPrenosNPLDAT_KON.AsDateTime) - Int(sqlPrenosNPLDAT_ZAC.AsDateTime);
    sqlPrenosNPL['DatumDo'] := DateToStr(sqlPrenosNPLDAT_KON.AsDateTime);
  end
  else begin
    sqlPrenosNPL['Oblika'] := 'kolièinska';
    sqlPrenosNPLKoliko.AsFloat := sqlPrenosNPLKOLICINA.AsFloat;
    sqlPrenosNPL['DatumDo'] := '';
  end;
end;

procedure TdmPremestitve.sqlPrenosDSCalcFields(DataSet: TDataSet);
begin
  inherited;

  if sqlPrenosDSVALUTA_ID.AsInteger = VodilnaValuta_prm then
    sqlPrenosDS['Cena'] := sqlPrenosDSCENA_SIT.AsFloat
  else
    sqlPrenosDS['Cena'] := sqlPrenosDSCENA_VLT.AsFloat;

  sqlPrenosDSZnesek.AsFloat := sqlPrenosDSKOLICINA.AsFloat * sqlPrenosDSCena.AsFloat;

  sqlPrenosDS['Oznaka'] := OznakaValute(sqlPrenosDSVALUTA_ID.AsInteger);

  if sqlPrenosDSOBLIKA_STORITVE.AsInteger = 1 then begin
    sqlPrenosDS['Oblika'] := 'trajajoèa';
    sqlPrenosDSKoliko.AsFloat := Int(sqlPrenosDSDAT_KON.AsDateTime) - Int(sqlPrenosDSDAT_ZAC.AsDateTime);
    sqlPrenosDS['DatumDo'] := DateToStr(sqlPrenosDSDAT_KON.AsDateTime);
  end
  else begin
    sqlPrenosDS['Oblika'] := 'kolièinska';
    sqlPrenosDSKoliko.AsFloat := sqlPrenosDSKOLICINA.AsFloat;
    sqlPrenosDS['DatumDo'] := '';
  end;
end;

procedure TdmPremestitve.sqlPrenosREZ_osnCalcFields(DataSet: TDataSet);
var
  C_ai : LongInt;
begin
  inherited;

{  if sqlPrenosREZ_osnCEN_AI.AsInteger <> 0 then begin
    sqlPrenosREZ_osn['Cena'] := sqlPrenosREZ_osnCENA_VLT.AsFloat;
    sqlPrenosREZ_osn['Cenik_ai'] := sqlPrenosREZ_osnCen_ai.AsInteger;
  end
  else begin
    sqlPrenosREZ_osn['Cena'] := CenaStoritveNaDan(sqlPrenosREZ_osnPOGODBA_ID.AsInteger,Globals.TekociObrat,
                                   sqlPrenosREZ_osnVRSTA_STORITVE.AsInteger,
                                   sqlPrenosREZ_osnSTORITEV_ID.AsInteger,
                                   sqlPrenosREZ_osnVALUTA_ID.AsInteger,
                                   Date,C_ai);
    sqlPrenosREZ_osn['Cenik_ai'] := C_ai;
  end;

  if sqlPrenosREZ_osnOBLIKA_STORITVE.AsInteger = 1 then
    sqlPrenosREZ_osn['Oblika'] := 'trajajoèa'
  else begin
    sqlPrenosREZ_osn['Oblika'] := 'kolièinska';
    sqlPrenosREZ_osn['Koliko'] := sqlPrenosREZ_osnKOLICINA.AsInteger;
  end;

  sqlPrenosREZ_osn['Oznaka'] := OznakaValute(sqlPrenosREZ_osnVALUTA_ID.AsInteger); }
end;

procedure TdmPremestitve.sqlPrenosRezCalcFields(DataSet: TDataSet);
var
  C_ai : LongInt;
  Cena : Double;
begin
  inherited;

  sqlPrenosREZ['Cena'] := sqlPrenosREZCENA_VLT.AsFloat;

  if sqlPrenosREZCEN_AI.AsInteger <> 0 then begin
    sqlPrenosREZ['Cenik_ai'] := sqlPrenosREZCen_ai.AsInteger;
  end
  else begin
    Cena := CenaStoritveNaDan(sqlPrenosREZPOGODBA_ID.AsInteger,Globals.TekociObrat,
                              sqlPrenosREZVRSTA_STORITVE.AsInteger,
                              sqlPrenosREZSTORITEV_ID.AsInteger,
                              sqlPrenosREZVALUTA_ID.AsInteger,
                              Date,C_ai);

    sqlPrenosREZ['Cenik_ai'] := C_ai;
  end;

//  if sqlPrenosREZCEN_AI.AsInteger <> 0 then begin
//    sqlPrenosREZ['Cena'] := sqlPrenosREZCENA_VLT.AsFloat;
//    sqlPrenosREZ['Cenik_ai'] := sqlPrenosREZCen_ai.AsInteger;
//  end
//  else begin
//    sqlPrenosREZ['Cena'] := CenaStoritveNaDan(sqlPrenosREZPOGODBA_ID.AsInteger,Globals.TekociObrat,
//                                   sqlPrenosREZVRSTA_STORITVE.AsInteger,
//                                   sqlPrenosREZSTORITEV_ID.AsInteger,
//                                   sqlPrenosREZVALUTA_ID.AsInteger,
//                                   Date,C_ai);
//
//    if (sqlPrenosREZVRSTA_STORITVE.AsInteger > Dajatve) AND
//       (sqlPrenosREZCena.AsFloat = 0) AND
//       (sqlPrenosREZCENA_VLT.AsFloat <> 0) then
//      sqlPrenosREZ['Cena'] := sqlPrenosREZCENA_VLT.AsFloat;
//
//    sqlPrenosREZ['Cenik_ai'] := C_ai;
//  end;

  if sqlPrenosREZOBLIKA_STORITVE.AsInteger = 1 then begin
    sqlPrenosREZ['Oblika'] := 'trajajoèa';
    sqlPrenosREZ['Koliko'] := sqlPrenosREZKOLICINA.AsInteger;

    if sqlPrenosREZVRSTA_STORITVE.AsInteger = Paketi then
      sqlPrenosREZ['Cena'] := sqlPrenosREZCENA_VLT.AsFloat * trunc(int(TekociOdhod)-int(TekociPrihod));

  end
  else begin
    sqlPrenosREZ['Oblika'] := 'kolièinska';
    sqlPrenosREZ['Koliko'] := sqlPrenosREZKOLICINA.AsInteger;
  end;

  sqlPrenosREZ['Oznaka'] := OznakaValute(sqlPrenosREZVALUTA_ID.AsInteger);
end;

procedure TdmPremestitve.sqlPrenosRezNewRecord(DataSet: TDataSet);
begin
  inherited;
  if KontrolaInsert then
    DataSet.Cancel;
end;


procedure TdmPremestitve.sqlPrenosRezBeforePost(DataSet: TDataSet);
begin
  if sqlPrenosREZKOLICINA.AsInteger > sqlPrenosREZKOL_ORG.AsInteger then
    sqlPrenosREZKOLICINA.AsInteger := sqlPrenosREZKOL_ORG.AsInteger;

end;

procedure TdmPremestitve.ObdelajAkcija_kuponi(ID, Prijava_id : integer;
                                              Dat_od, Dat_do : TDateTime;
                                              AkcijaId : integer);

  procedure ZapisiAkcija_kuponi;
  var
    I : integer;
  begin

    sqlAkcija_kupini.Close;
    sqlAkcija_kupini.paramByName('P_ID').AsInteger := Prijava_id;
    sqlAkcija_kupini.paramByName('A_ID').AsInteger := AkcijaId;
    sqlAkcija_kupini.Open;

    while (not sqlAkcija_kupini.Eof) do begin

      if (ID=0) OR
         ((ID<>0) and (sqlAkcija_kupiniDAT_ZAC.AsDateTime >= Int(Dat_od)) and (sqlAkcija_kupiniDAT_ZAC.AsDateTime < Int(Dat_do)) ) then begin

        for I := 1 to ABS(sqlAkcija_kupiniKOLICINA.AsInteger) do begin
          sqlInsert_Kupon.Close;
          sqlInsert_Kupon.ParamByName('AKCIJA_ID').AsInteger := sqlAkcija_kupiniAKCIJA_ID.AsInteger;
          sqlInsert_Kupon.ParamByName('PRIJAVA_ID').AsInteger := sqlAkcija_kupiniPRIJAVA_ID.AsInteger;
          sqlInsert_Kupon.ParamByName('SKUPINA_ID').AsInteger := sqlAkcija_kupiniSKUPINA_ID.AsInteger;
          sqlInsert_Kupon.ParamByName('DATUM_OD').AsDateTime := sqlAkcija_kupiniDATUM_OD.AsDateTime;
          sqlInsert_Kupon.ParamByName('DATUM_DO').AsDateTime := sqlAkcija_kupiniDATUM_DO.AsDateTime;
          sqlInsert_Kupon.ParamByName('DATUM').AsDateTime := sqlAkcija_kupiniDAT_ZAC.AsDateTime;
          sqlInsert_Kupon.ExecSQL;
    //          Result := sqlInsert_Kupon.RowsAffected > 0;
        end;

      end;

      sqlAkcija_kupini.Next;
    end;

    sqlAkcija_kupini.Close;
  end;


begin
//    sqlInsert_Akcija_kupini.Close;
//    sqlInsert_Akcija_kupini.ParamByName('Prijava_id').AsInteger := Prijava_id;
////    sqleTur_Insert_KG.ParamByName('Now').AsDateTime := Now;
//    sqlInsert_Akcija_kupini.ExecSQL;

  case ID of
    0 : begin  { prijava novega gosta }
          ZapisiAkcija_kuponi;
        end;
    1 : begin  { sprememba prijave gosta }
          dmsql.exec('DELETE FROM AKCIJA_KUPONI '+
                     ' WHERE STATUS is null '+
                       ' and DATUM >= '+FormatSQLDate(Int(Dat_od)) +
                       ' and DATUM < '+FormatSQLDate(Int(Dat_do)) +
                       ' and PRIJAVA_ID = '+IntToStr(Prijava_id),'DBRECEPC');

          ZapisiAkcija_kuponi;

        end;
    2 : begin  { krajsanje bivanja }
          dmsql.exec('DELETE FROM AKCIJA_KUPONI '+
                     ' WHERE STATUS is null '+
                       ' and DATUM >= '+FormatSQLDate(Int(Dat_do)) +
                       ' and PRIJAVA_ID = '+IntToStr(Prijava_id),'DBRECEPC');

          dmsql.exec('UPDATE AKCIJA_KUPONI set DATUM_DO = '+FormatSQLDate(Int(Dat_do)) +
                     ' WHERE STATUS is null and PRIJAVA_ID = '+IntToStr(Prijava_id),'DBRECEPC');

        end;
    3 : begin  { podaljsanje bivanja }
          dmsql.exec('UPDATE AKCIJA_KUPONI set DATUM_DO = '+FormatSQLDate(Int(Dat_do)) +
                     ' WHERE STATUS is null and PRIJAVA_ID = '+IntToStr(Prijava_id),'DBRECEPC');

          ZapisiAkcija_kuponi;
        end;
    4 : begin  { storno prijave gosta }
          dmsql.exec('DELETE FROM AKCIJA_KUPONI '+
                     ' WHERE STATUS is null and (0 = '+IntToStr(AkcijaId)+' OR AKCIJA_ID = '+IntToStr(AkcijaId)+') '+
                       ' and PRIJAVA_ID = '+IntToStr(Prijava_id),'DBRECEPC');

        end;
  end;


//  Spremeni veljavnost
//update AKCIJA_KUPONI set DATUM_DO=
//where PRIJAVA_ID=376128


end;

end.
