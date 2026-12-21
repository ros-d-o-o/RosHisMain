unit DataRecProdaja;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  NTable = class(TFDRDBMSDataSet);
type
  PoljeZasedenostiType = array[1..366] of byte;

type
  TdmRecProdaja = class(TDataModule)
    tblInverti_btf: TFDTable;
    tblInverti_db: TFDTable;
    tblInverti_dbKLJUCNO_POLJE: TFloatField;
    tblInverti_dbOBRAT_ID: TFloatField;
    tblInverti_dbTIP_PROSTOR_ID: TFloatField;
    tblInverti_dbPROSTOR_ID: TFloatField;
    tblInverti_dbDATUM: TDateTimeField;
    tblInverti_dbKAPACITETA: TFloatField;
    tblInverti_dbZASEDENO: TFloatField;
    tblInverti_dbKAPACITETA_L: TFloatField;
    tblInverti_dbZASEDENO_M: TFloatField;
    tblInverti_dbZASEDENO_Z: TFloatField;
    tblInverti_dbREZERVIRANO: TFloatField;
    tblInverti_dbREZERVIRANO_M: TFloatField;
    tblInverti_dbREZERVIRANO_Z: TFloatField;
    tblInverti_dbPOTRJENO: TFloatField;
    tblInverti_dbPOTRJENO_M: TFloatField;
    tblInverti_dbPOTRJENO_Z: TFloatField;
    tblInverti_dbZAKUPLJENO: TFloatField;
    tblRezervacija: TFDTable;
    tblRezervacija_dol: TFDTable;
    tblInverti_btfOBRAT_ID: TSmallintField;
    tblInverti_btfSKUPINA_ID: TSmallintField;
    tblInverti_btfTIP_PROSTOR_ID: TSmallintField;
    tblInverti_btfPROSTOR_ID: TSmallintField;
    tblInverti_btfLETO: TSmallintField;
    tblInverti_btfKAPACITETA: TSmallintField;
    tblInverti_btfZASEDENO: TStringField;
    tblInverti_btfKAPACITETA_L: TSmallintField;
    tblInverti_btfZASEDENO_LM: TStringField;
    tblInverti_btfZASEDENO_LZ: TStringField;
    tblInverti_btfZASEDENO_ZAKUP: TStringField;
    tblRezervacijaOBRAT_ID: TSmallintField;
    tblRezervacijaODJAVA: TWordField;
    tblRezervacijaREZERVACIJA_ID: TIntegerField;
    tblRezervacijaSTATUS: TWordField;
    tblRezervacijaDATUM: TDateField;
    tblRezervacijaPARTNER_ID: TIntegerField;
    tblRezervacijaPOGODBA_ID: TIntegerField;
    tblRezervacijaOSEBA: TStringField;
    tblRezervacijaNASLOV: TStringField;
    tblRezervacijaPOSTA: TStringField;
    tblRezervacijaSPREJEL: TSmallintField;
    tblRezervacijaOPOMBA: TStringField;
    tblRezervacijaSPOL: TWordField;
    tblRezervacijaSIFRANT: TWordField;
    tblRezervacijaRECEPTOR_ID: TSmallintField;
    tblRezervacijaOPCIJA_ODG: TDateField;
    tblRezervacijaBRUTO_NETO: TWordField;
    tblRezervacijaPROVIZIJA: TFloatField;
    tblRezervacijaPROMOC_PROV: TFloatField;
    tblRezervacija_dolODJAVA: TWordField;
    tblRezervacija_dolREZERVACIJA_ID: TIntegerField;
    tblRezervacija_dolDOLOCILO_ID: TSmallintField;
    tblRezervacija_dolOBRAT_ID: TSmallintField;
    tblRezervacija_dolDATUM_ZAC: TDateField;
    tblRezervacija_dolDATUM_KON: TDateField;
    tblRezervacija_dolPARTNER_ID: TIntegerField;
    tblRezervacija_dolOSEBA: TStringField;
    tblRezervacija_dolVRSTA_PROSTORA: TWordField;
    tblRezervacija_dolTIP_PROSTORA: TSmallintField;
    tblRezervacija_dolKOLIKO_SOB: TWordField;
    tblRezervacija_dolTIP_OBROK_P: TWordField;
    tblRezervacija_dolTIP_OBROK_O: TWordField;
    tblRezervacija_dolOPOMBA_1: TStringField;
    tblRezervacija_dolSTORITEV_ID: TSmallintField;
    tblRezervacija_dolSIFRANT: TWordField;
    tblRezervacija_dolKORISTI_OSEB: TWordField;
    tblRezervacija_dolPROSTOR_ID: TSmallintField;
    tblRezervacija_dolAG_POPUST: TFloatField;
    tblRezervacija_dolVALUTA_ID_POP: TSmallintField;
    tblRezervacija_dolRECEPCTOR_ID: TSmallintField;
    tblRezervacija_dolKOLIKO_OSEB: TWordField;
    tblRezervacija_dolTIP_GOSTA_ID: TWordField;
    tblRezervacija_dolOPOMBA_2: TStringField;
    tblRezervacija_dolPOPUST_PROC: TFloatField;
    tblRezervacija_dolPOPUST_ZNES: TFloatField;
    tblRezervacija_dolPOGODBA_ID: TIntegerField;
    tblRezervacija_dolAKONTACIJA: TFloatField;
    tblRezervacija_dolDATUM_AKONT: TDateField;
    tblRezervacija_dolVALUTA_ID_AKONT: TSmallintField;
    tblRezervacija_dolTAKSA_ID: TSmallintField;
    tblRezervacija_dolZASEDA_LEZ: TWordField;
    tblRezervacija_dolREZERVA: TStringField;
    procedure dmRecProdajaCreate(Sender: TObject);
  private
    { Private declarations }
    MejniDatum : TDateTime;
    TekoceLeto : Integer;
    TekocaVrsta,TekociTip : Integer;

    Kapaciteta,Kapaciteta_L : Integer;
    Polje_Zasedeno_Sob,Polje_Zasedeno_Oseb, Polje_Zasedeno_Curr,
    Polje_Zasedeno_T,Polje_Zasedeno_M_T, Polje_Zasedeno_Z_T,
    Polje_Zakup,Polje_Rezervirano,Polje_Potrjeno : PoljeZasedenostiType;

    procedure DolociPotrjeneRezervacije(Soba_oseba,Obrat : integer; DatumOd,DatumDo : TDateTime);

  public
    { Public declarations }
    procedure PripraviPodatkeZaGraf(Soba_oseba,Obrat : integer; DatumOd,DatumDo : TDateTime);
    procedure ObdelajPodatkeZaPlahto(Obrat:Integer;DatumOd,DatumDo:TDateTime);
  end;

var
  dmRecProdaja: TdmRecProdaja;

implementation

{$R *.DFM}
uses
  BtrCursor, BtrFDesc, DataPlahtaOsnova, AppGlob;



function DaysInMonth(Month,Year : Integer) : Integer;
const
  DaysPerMonth: array[1..12] of Integer =
    (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);	  { usual numbers of days }
begin
  Result := DaysPerMonth[Month];	                  { normally, just return number }
  if (Month = 2) and IsLeapYear(Year) then Inc(Result);   { plus 1 in leap February }
end;


function DayInYear(Datum: TDateTime): Integer;
var
  D,M,Y : word;
  I : Integer;
begin
  Result := 0;
  DecodeDate(Datum, Y,M,D);
  For I := 1 to M-1 do
    Result := Result + DaysInMonth(I,Y);
  Result := Result + D;
end;

function DateOfDay(Day, Year : Integer): TDateTime;
var
  M,D : word;
begin
  M:=0;
  repeat
    Inc(M);
    D := Day;
    Day := Day - DaysInMonth(M,Year);
  until Day<=0;

  Result := EncodeDate(Year,M,D);
end;

function PodajTekoceLeto(Datum : TDateTime) : Integer;
var
  D,M,Y : word;
begin
  DecodeDate(Datum, Y,M,D);
  Result := Y;
end;

function PostaviKljucnoPolje(Obrat, Tip, Soba : LongInt; Datum : TDateTime) : Double;
begin
  if Soba < 0 then
    Soba := ABS(Soba) + 10000;

  if Datum > dmRecProdaja.MejniDatum then
    Datum := Int(Datum) - Int(dmRecProdaja.MejniDatum)
  else
    Datum := 0;

  Result := (Obrat * 100000000000.0) +
            (Tip   * 1000000000.0  ) +
            (Soba  * 10000.0       ) +
             Datum;
end;

function SestaviPoljeZasedenosti(ImePolje : string) : PoljeZasedenostiType;
var
  I : Integer;
  Znak : char;
  Buff : string;
  Polje : PoljeZasedenostiType;
begin
  with dmRecProdaja do begin

    TBtrCursor(tblInverti_btf.Handle).FileDesc.YU7 := False;
    SetLength(Buff,366);
    NTable(tblInverti_btf).GetFieldData(tblInverti_btf.FieldByName(ImePolje),PChar(Buff));
    SetLength(Buff,366);
    for I:=1 to 366 do begin
      Znak := Buff[I];
      Polje[I] := Ord(Znak);
    end;

    Result := Polje;
  end;
end;

{------------------------------------------------------------------------------}

procedure TdmRecProdaja.DolociPotrjeneRezervacije(Soba_oseba,Obrat : integer; DatumOd,DatumDo : TDateTime);
var
  Status : Integer;

  function JeVObdobju(D1,D2 : TDateTime) : boolean;
  begin
    Result := (D2 >= tblRezervacija_dol['DATUM_ZAC']) AND
              (D1 <  tblRezervacija_dol['DATUM_KON']);
  end;

  function StatusGlaveRezervacije(Rezervacija : Integer) : Integer;
  begin
    Result := 0;
    if tblRezervacija.Locate('REZERVACIJA_ID',Rezervacija,[]) then
      Result := tblRezervacija['STATUS'];
  end;

  procedure ObdelajPotrjene;
  var
    D : TDateTime;
    Day : Integer;
  begin
    D := DatumOd;

    while D < DatumDo do begin
      if JeVObdobju(D,D) then begin
        Day := DayInYear(D);
        if Soba_oseba =1 then
          Polje_Potrjeno[Day] := Polje_Potrjeno[Day] + tblRezervacija_dol['KOLIKO_SOB']
        else
          Polje_Potrjeno[Day] := Polje_Potrjeno[Day] + tblRezervacija_dol['KOLIKO_OSEB'];
      end;
      D := D + 1;
    end;
  end;

begin
  tblRezervacija_dol.IndexFieldNames := 'OBRAT_ID;DATUM_ZAC;REZERVACIJA_ID';
  tblRezervacija_dol.SetRange([Obrat,Date],[Obrat,DatumDo]);
  tblRezervacija_dol.First;

  while not tblRezervacija_dol.EOF do begin

    Status := StatusGlaveRezervacije(tblRezervacija_dol['REZERVACIJA_ID']);

    if JeVObdobju(DatumOd,DatumDo) AND
       (tblRezervacija_dol['VRSTA_PROSTORA']=TekocaVrsta) AND
       (tblRezervacija_dol['TIP_PROSTORA']=TekociTip) AND
       (tblRezervacija_dol['ODJAVA']<>3) AND (tblRezervacija_dol['ODJAVA']<>4) AND
       (Status<>6) then begin

      case Status of
        1, {potrjena}
        2  {pog-alotm} : ObdelajPotrjene;
      end;
    end;

    tblRezervacija_dol.Next;
  end;
end;

procedure TdmRecProdaja.PripraviPodatkeZaGraf(Soba_oseba,Obrat : integer; DatumOd,DatumDo : TDateTime);

  procedure ObdelajTekociTip;
  var
    I : integer;

    procedure ObdelajPodatkeInZapisi;
    var
      I,OdDay,DoDay : integer;
      Zasedeno_T,Rezervirano,Potrjeno : Integer;
      TekociDatum : TDateTime;
    begin
      OdDay := DayInYear(DatumOd);
      DoDay := DayInYear(DatumDo);

      for I:=OdDay to DoDay do begin

        if Soba_oseba=1 then begin
          Zasedeno_T := Polje_Zasedeno_T[I] +
                      ((Polje_Zasedeno_M_T[I] + Polje_Zasedeno_Z_T[I]) DIV Kapaciteta_L);
          if ((Polje_Zasedeno_M_T[I] + Polje_Zasedeno_Z_T[I]) MOD Kapaciteta_L) >0 then
            Inc(Zasedeno_T);

          Rezervirano := Zasedeno_T - Polje_Zasedeno_sob[I];
          if Rezervirano < 0 then
            Rezervirano := 0;

          Potrjeno    := Polje_Potrjeno[I];
          if Potrjeno > Rezervirano then
            Potrjeno := Rezervirano;
          Rezervirano := Rezervirano - Potrjeno;
        end
        else begin
          Zasedeno_T := (Polje_Zasedeno_T[I] * Kapaciteta_L) +
                        (Polje_Zasedeno_M_T[I] + Polje_Zasedeno_Z_T[I]);

          Rezervirano := Zasedeno_T - (Polje_Zasedeno_sob[I] * Kapaciteta_L);

          if Rezervirano < 0 then
            Rezervirano := 0;

          Potrjeno    := Polje_Potrjeno[I];   {!!!}
          if Potrjeno > Rezervirano then
            Potrjeno := Rezervirano;
          Rezervirano := Rezervirano - Potrjeno;
        end;

        TekociDatum := DateOfDay(I,TekoceLeto);

        tblInverti_db.Insert;
        tblInverti_db['KLJUCNO_POLJE']  := PostaviKljucnoPolje(Obrat,TekociTip+(50*TekocaVrsta),0,TekociDatum);
        tblInverti_db['OBRAT_ID']       := Obrat;
        tblInverti_db['TIP_PROSTOR_ID'] := TekociTip + (50*TekocaVrsta);
        tblInverti_db['PROSTOR_ID']     := 0;
        tblInverti_db['DATUM']          := TekociDatum;
        tblInverti_db['KAPACITETA_L']   := Kapaciteta_L;

        if Soba_oseba=1 then begin
          tblInverti_db['KAPACITETA']     := Kapaciteta;
          tblInverti_db['ZASEDENO']       := Polje_Zasedeno_sob[I];
          tblInverti_db['REZERVIRANO']    := Rezervirano;
          tblInverti_db['ZAKUPLJENO']     := Polje_Zakup[I];
        end
        else begin
          tblInverti_db['KAPACITETA']     := Kapaciteta * Kapaciteta_L;
          tblInverti_db['ZASEDENO']       := Polje_Zasedeno_oseb[I];
          tblInverti_db['REZERVIRANO']    := Rezervirano;
          tblInverti_db['ZAKUPLJENO']     := Polje_Zakup[I] * Kapaciteta_L;
        end;
        tblInverti_db['ZASEDENO_M']     := 0;
        tblInverti_db['ZASEDENO_Z']     := 0;
        tblInverti_db['REZERVIRANO_M']  := 0;
        tblInverti_db['REZERVIRANO_Z']  := 0;
        tblInverti_db['POTRJENO']       := Potrjeno;
        tblInverti_db['POTRJENO_M']     := 0;
        tblInverti_db['POTRJENO_Z']     := 0;

        tblInverti_db.Post;
      end;
    end;

  begin
    FillChar(Polje_Zasedeno_sob,SizeOf(Polje_Zasedeno_sob), 0);
    FillChar(Polje_Zasedeno_oseb,SizeOf(Polje_Zasedeno_oseb), 0);
    FillChar(Polje_Potrjeno,SizeOf(Polje_Potrjeno), 0);

    while not tblInverti_btf.EOF AND (tblInverti_btfOBRAT_ID.AsInteger = Obrat) AND
                                     (tblInverti_btfLETO.AsInteger = TekoceLeto) AND
                                     (tblInverti_btfSKUPINA_ID.AsInteger = TekocaVrsta) AND
                                     (tblInverti_btfTIP_PROSTOR_ID.AsInteger = TekociTip) do begin

      if tblInverti_btfPROSTOR_ID.AsInteger = 0 then begin
        Kapaciteta   := tblInverti_btfKAPACITETA.AsInteger;
        Kapaciteta_L := tblInverti_btfKAPACITETA_L.AsInteger;
        Polje_Zakup  := SestaviPoljeZasedenosti('ZASEDENO_ZAKUP');

        Polje_Zasedeno_T    := SestaviPoljeZasedenosti('ZASEDENO');
        Polje_Zasedeno_M_T  := SestaviPoljeZasedenosti('ZASEDENO_LM');
        Polje_Zasedeno_Z_T  := SestaviPoljeZasedenosti('ZASEDENO_LZ');
      end
      else begin
        Polje_Zasedeno_Curr    := SestaviPoljeZasedenosti('ZASEDENO');

        for I:=1 to 366 do begin
          if Polje_Zasedeno_Curr[I] > 0 then
            Polje_Zasedeno_sob[I] := Polje_Zasedeno_sob[I] + 1;

          Polje_Zasedeno_oseb[I] := Polje_Zasedeno_oseb[I] + Polje_Zasedeno_Curr[I];
        end;
      end;

      tblInverti_btf.Next;
    end;

    DolociPotrjeneRezervacije(Soba_oseba,Obrat, DatumOd,DatumDo);

    ObdelajPodatkeInZapisi;
  end;

begin
  TekoceLeto := PodajTekoceLeto(DatumOd);
  tblInverti_db.Active := false;
  tblInverti_db.EmptyTable;
  tblInverti_db.Active := true;

  tblInverti_btf.IndexFieldNames := 'OBRAT_ID;LETO;SKUPINA_ID;TIP_PROSTOR_ID;PROSTOR_ID';

  {if tblInverti_btf.Locate('OBRAT_ID;LETO;SKUPINA_ID;TIP_PROSTOR_ID;PROSTOR_ID',
                            VarArrayOf([Obrat,TekoceLeto,0,3,0]),[]) then}

  tblInverti_btf.FindNearest([Obrat,TekoceLeto,0,0,0]);

  while not tblInverti_btf.EOF AND (tblInverti_btfOBRAT_ID.AsInteger = Obrat) AND
                                   (tblInverti_btfLETO.AsInteger = TekoceLeto) do begin
    if tblInverti_btfSKUPINA_ID.AsInteger < 2 then begin
      TekocaVrsta := tblInverti_btfSKUPINA_ID.AsInteger;
      TekociTip  := tblInverti_btfTIP_PROSTOR_ID.AsInteger;

      ObdelajTekociTip;

    end
    else
      tblInverti_btf.Next;
  end;
end;

{------------------------------------------------------------------------------}

procedure TdmRecProdaja.ObdelajPodatkeZaPlahto(Obrat:Integer;DatumOd,DatumDo:TDateTime);

  procedure DolociKolicinoRezervacij;
  var
    I,Zasedeno_T : integer;
  begin
    while not tblInverti_btf.EOF do begin

      if tblInverti_btfPROSTOR_ID.AsInteger = 0 then begin
        Kapaciteta   := tblInverti_btfKAPACITETA.AsInteger;
        Kapaciteta_L := tblInverti_btfKAPACITETA_L.AsInteger;

        Polje_Zakup  := SestaviPoljeZasedenosti('ZASEDENO_ZAKUP');

        Polje_Zasedeno_T    := SestaviPoljeZasedenosti('ZASEDENO');
        Polje_Zasedeno_M_T  := SestaviPoljeZasedenosti('ZASEDENO_LM');
        Polje_Zasedeno_Z_T  := SestaviPoljeZasedenosti('ZASEDENO_LZ');
      end
      else begin
        Polje_Zasedeno_Curr    := SestaviPoljeZasedenosti('ZASEDENO');

        for I:=1 to 366 do begin
          if Polje_Zasedeno_Curr[I] > 0 then
            Polje_Zasedeno_sob[I] := Polje_Zasedeno_sob[I] + 1;
        end;
      end;

      tblInverti_btf.Next;
    end;

    for I:=1 to 366 do begin
      Zasedeno_T := Polje_Zasedeno_T[I] +
                  ((Polje_Zasedeno_M_T[I] + Polje_Zasedeno_Z_T[I]) DIV Kapaciteta_L);
      if ((Polje_Zasedeno_M_T[I] + Polje_Zasedeno_Z_T[I]) MOD Kapaciteta_L) > 0 then
        Inc(Zasedeno_T);

      if Zasedeno_T > Polje_Zasedeno_sob[I] then
        Polje_Rezervirano[I] := Zasedeno_T - Polje_Zasedeno_sob[I]
      else
        Polje_Rezervirano[I] := 0;
    end;
  end;

  procedure ObdelajPrepis;
  var
    Zasedeno,Rezervirano,Kapaciteta,Potrjeno,Zakupljeno : Integer;
    I,OdDay,DoDay : integer;
    TekociDatum : TDateTime;
  begin
    with dmPlahtaOsnova do begin

      Polje_Zasedeno_Curr := SestaviPoljeZasedenosti('ZASEDENO');

      Kapaciteta := tblInverti_btfKAPACITETA.AsInteger;

      OdDay := DayInYear(DatumOd);
      DoDay := DayInYear(DatumDo);

      for I:=OdDay to DoDay do begin

        TekociDatum := DateOfDay(I,TekoceLeto);

        tblPlahta.Insert;
        { osnovna polja prepisemo direktno }
        tblPlahta['DATUM'] := TekociDatum;
        tblPlahta['TIP_PROSTOR'] := tblInverti_btf['TIP_PROSTOR_ID'] + (50*TekocaVrsta);
        tblPlahta['PROSTOR_ID'] := IntToZeroStr(tblInverti_btf['TIP_PROSTOR_ID']+(50*TekocaVrsta),2)+'/'+
                                   IntToStr(tblInverti_btf['PROSTOR_ID']);
        { poberemo polja potrebna za obracun }
        Zasedeno := Polje_Zasedeno_curr[I];
        Zakupljeno := Polje_Zakup[I];
        Rezervirano := Polje_Rezervirano[I];
        Potrjeno    := Polje_Potrjeno[I];   {!!!}
        if Potrjeno > Rezervirano then
          Potrjeno := Rezervirano;
        Rezervirano := Rezervirano - Potrjeno;

        tblPlahtaKAPACITETA.AsInteger := Kapaciteta;
        tblPlahtaZASEDENO.AsInteger := Zasedeno;
        tblPlahtaPROSTO.AsInteger := Kapaciteta-Zasedeno;

        if Zasedeno>0 then
          tblPlahtaTIP_ZASEDENOSTI.AsInteger := 2
        else if Zakupljeno>0 then begin
          Dec(Polje_Zakup[I]);
          tblPlahtaTIP_ZASEDENOSTI.AsInteger := 7; { zakupljeno }
        end
        else if Potrjeno>0 then begin
          Dec(Polje_Potrjeno[I]);
          Dec(Polje_Rezervirano[I]);
          tblPlahtaTIP_ZASEDENOSTI.AsInteger := 6;
        end
        else if Rezervirano>0 then begin
          Dec(Polje_Rezervirano[I]);
          tblPlahtaTIP_ZASEDENOSTI.AsInteger := 3;
        end
        else
          tblPlahtaTIP_ZASEDENOSTI.AsInteger := 1;

        tblPlahta.Post;
      end;
    end;
  end;

  procedure PostaviVrednostiInPrepis;
  begin
    while not tblInverti_btf.EOF do begin

      if tblInverti_btfPROSTOR_ID.AsInteger <> 0 then
        ObdelajPrepis;

      tblInverti_btf.Next;
    end;
  end;

  procedure ObdelajTekociTip;
  begin
    FillChar(Polje_Zasedeno_sob,SizeOf(Polje_Zasedeno_sob), 0);
    FillChar(Polje_Potrjeno,SizeOf(Polje_Potrjeno), 0);

    tblInverti_btf.IndexFieldNames := 'OBRAT_ID;LETO;SKUPINA_ID;TIP_PROSTOR_ID;PROSTOR_ID';
    tblInverti_btf.SetRange([Obrat,TekoceLeto,TekocaVrsta,TekociTip],
                            [Obrat,TekoceLeto,TekocaVrsta,TekociTip]);
    tblInverti_btf.First;

    DolociKolicinoRezervacij;

    DolociPotrjeneRezervacije(1,Obrat, DatumOd,DatumDo);

    tblInverti_btf.First;
    PostaviVrednostiInPrepis;

    tblInverti_btf.CancelRange;
  end;

  procedure ObdelajNaslednjiTip;
  begin
    tblInverti_btf.IndexFieldNames := 'OBRAT_ID;LETO;SKUPINA_ID;TIP_PROSTOR_ID;PROSTOR_ID';
    tblInverti_btf.FindNearest([Obrat,TekoceLeto,TekocaVrsta,TekociTip+1,0]);
  end;

begin
  with dmPlahtaOsnova do begin
    TekoceLeto := PodajTekoceLeto(DatumOd);
    TekocaVrsta := -1;
    TekociTip := -1;

    { izpraznimo tabelo }
    tblPlahta.EmptyTable;
    tblPlahta.IndexFieldNames := 'TIP_ZASEDENOSTI;DATUM;TIP_PROSTOR;PROSTOR_ID';

    tblInverti_btf.IndexFieldNames := 'OBRAT_ID;LETO;SKUPINA_ID;TIP_PROSTOR_ID;PROSTOR_ID';
    tblInverti_btf.FindNearest([Obrat,TekoceLeto,0,0,0]);

    while not tblInverti_btf.EOF AND (tblInverti_btfOBRAT_ID.AsInteger = Obrat) AND
                                     (tblInverti_btfLETO.AsInteger = TekoceLeto) AND
                                     ((tblInverti_btfSKUPINA_ID.AsInteger <> TekocaVrsta) OR
                                      (tblInverti_btfTIP_PROSTOR_ID.AsInteger <> TekociTip)) do begin
      if tblInverti_btfSKUPINA_ID.AsInteger < 2 then begin
        TekocaVrsta := tblInverti_btfSKUPINA_ID.AsInteger;
        TekociTip  := tblInverti_btfTIP_PROSTOR_ID.AsInteger;

        ObdelajTekociTip;
        ObdelajNaslednjiTip;
      end
      else
        tblInverti_btf.Next;
    end;

  end;
end;

{------------------------------------------------------------------------------}

procedure TdmRecProdaja.dmRecProdajaCreate(Sender: TObject);
begin
  tblInverti_btf.Open;
  tblRezervacija.Open;
  tblRezervacija_dol.Open;

  MejniDatum := EncodeDate(1990, 01, 01);
end;

end.
