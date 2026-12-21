unit DataPremestitve;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DBClient, Provider, BdeProv, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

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
    ProvPrenos: TProvider;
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
    procedure sqlPrenosNPLCalcFields(DataSet: TDataSet);
    procedure sqlPrenosDSCalcFields(DataSet: TDataSet);
    procedure sqlPrenosREZ_osnCalcFields(DataSet: TDataSet);
    procedure sqlPrenosRezCalcFields(DataSet: TDataSet);
    procedure sqlPrenosRezNewRecord(DataSet: TDataSet);
    procedure sqlPrenosRezBeforePost(DataSet: TDataSet);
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
                                 Valuta:Integer; Obrok,Prijavljen:string; OsnCenAi,StrMesto : LongInt);
    function IndeksOdObrokov(Obroki : string) : Integer;
    function ObrokiOdIndeksa(Ind : integer) : string;
  end;

var
  dmPremestitve: TdmPremestitve;

implementation

uses
  Globals, UnitListeREC, DataStor_Cenik, Global_params, DataSQL;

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
      sqlPrenosREZ.insert;

      for i:=0 to sqlPrenosREZ.fieldcount-1 do
        sqlPrenosREZ.fields[i] := sqlPrenosREZ_osn.fields[i];

      {move(sqlPrenosREZ_osn.ActiveBuffer[0],sqlPrenosREZ.ActiveBuffer[0],sqlPrenosREZ_osn.RecordSize);}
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
                                            Valuta:Integer; Obrok,Prijavljen:string; OsnCenAi,StrMesto : LongInt);
var Dnevi,Celi,Ostanek:integer;
    TrenutnaKolicina:integer;
    Cena1,cena2:double;
    Datum1,Datum2:TDateTime;

  procedure KliciZapis;
  var
    Cena : Double;
  begin
    if Odbitek_prm AND (CenaZaVnos=0) AND (VrstaStoritve>4) then begin
      Cena := CenaOdbitkaNaDan(TekociObrat,OsnCenAi,VrstaStoritve,StoritevId,Valuta,Datum1);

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
    ZapisVPremestitev(TekocaPrijava,TekocaPremestitev,TekociObrat,Vrsta,TipPr,ProstorId,
                      stat,datum1,datum2,vrstastoritve,storitevId,CenikAi,cena1,cena2,
                      jezik,Valuta,PopustId,PopustOds,0,AgPopOds,TrenutnaKolicina,
                      izpisdane,NacObrac,Oblika,PogodbaId,StrMesto,TekocaOseba, Obrok,Prijavljen);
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
    sqlPrenosREZ_osn['Cena'] := CenaStoritveNaDan(sqlPrenosREZ_osnPOGODBA_ID.AsInteger,TekociObrat,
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
begin
  inherited;

  if sqlPrenosREZCEN_AI.AsInteger <> 0 then begin
    sqlPrenosREZ['Cena'] := sqlPrenosREZCENA_VLT.AsFloat;
    sqlPrenosREZ['Cenik_ai'] := sqlPrenosREZCen_ai.AsInteger;
  end
  else begin
    sqlPrenosREZ['Cena'] := CenaStoritveNaDan(sqlPrenosREZPOGODBA_ID.AsInteger,TekociObrat,
                                   sqlPrenosREZVRSTA_STORITVE.AsInteger,
                                   sqlPrenosREZSTORITEV_ID.AsInteger,
                                   sqlPrenosREZVALUTA_ID.AsInteger,
                                   Date,C_ai);

    if (sqlPrenosREZVRSTA_STORITVE.AsInteger > Dajatve) AND
       (sqlPrenosREZCena.AsFloat = 0) AND
       (sqlPrenosREZCENA_VLT.AsFloat <> 0) then
      sqlPrenosREZ['Cena'] := sqlPrenosREZCENA_VLT.AsFloat;

    sqlPrenosREZ['Cenik_ai'] := C_ai;
  end;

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

end.
