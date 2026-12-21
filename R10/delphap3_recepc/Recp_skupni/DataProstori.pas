unit DataProstori;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmProstori = class(TDataModule)
    sqlMaxDatumInvr: TFDQuery;
    sqlInverti: TFDQuery;
    sqlInverti_tip: TFDQuery;
    sqlInvr_insert: TFDQuery;
    sqlInvr_update: TFDQuery;
    sqlStatusSobe: TFDQuery;
    sqlKategorijaTipa: TFDQuery;
    sqlKategorijaTipaKATEGORIJA_ID: TFloatField;
    sqlNazivTipa: TFDQuery;
    sqlNazivTipaNAZIV: TStringField;
    sqlInvertKred: TFDQuery;
    sqlRezerv_doloc: TFDQuery;
    sqlRezerv_dolocREZERVACIJA_ID: TFloatField;
    sqlRezerv_dolocDOLOCILO_ID: TFloatField;
    sqlRezerv_dolocDATUM_ZAC: TDateTimeField;
    sqlRezerv_dolocDATUM_KON: TDateTimeField;
    sqlRezerv_dolocVRSTA_PROSTORA: TFloatField;
    sqlRezerv_dolocTIP_PROSTORA: TFloatField;
    sqlRezerv_dolocSTATUS: TStringField;
    sqlRezerv_dolocKOLIKO_SOB: TFloatField;
    sqlRezerv_dolocKOLIKO_OSEB: TFloatField;
    sqlRezerv_dolocKORISTI_OSEB: TFloatField;
    sqlRezerv_dolocALI_ZASEDA_LEZ: TStringField;
    sqlRezerv_dolocSPOL: TStringField;
    sqlRezerv_dolocPARTNER_ID: TFloatField;
    sqlZakupi: TFDQuery;
    sqlZakupiPOGODBA_ID: TFloatField;
    sqlZakupiOBRAT_ID: TFloatField;
    sqlZakupiTIP_PROSTOR_ID: TFloatField;
    sqlZakupiDATUM_OD: TDateTimeField;
    sqlZakupiDATUM_DO: TDateTimeField;
    sqlZakupiPARTNER_ID: TFloatField;
    sqlZakupiSTEVILO: TFloatField;
    sqlZakupiOPCIJA: TFloatField;
    sqlOcenaAlotma: TFDQuery;
    sqlOcenaAlotmaPOGODBA_ID: TFloatField;
    sqlOcenaAlotmaOBRAT_ID: TFloatField;
    sqlOcenaAlotmaTIP_PROSTOR_ID: TFloatField;
    sqlOcenaAlotmaDATUM_OD: TDateTimeField;
    sqlOcenaAlotmaDATUM_DO: TDateTimeField;
    sqlOcenaAlotmaPARTNER_ID: TFloatField;
    sqlOcenaAlotmaSTEVILO: TFloatField;
    sqlZakup: TFDQuery;
    sqlZakupKOLIKO: TFloatField;
    sqlRezerv_prostor: TFDQuery;
    sqlRezerv_prostorVRSTA_PROSTORA: TFloatField;
    sqlRezerv_prostorTIP_PROSTOR_ID: TFloatField;
    sqlRezerv_prostorPROSTOR_ID: TFloatField;
    sqlRezerv_prostorKOLIKO_OSEB: TFloatField;
    sqlRezerv_prostorKORISTI_OSEB: TFloatField;
    sqlInvr_Zased: TFDQuery;
    sqlInvr_ZasedKLJUCNO_POLJE: TFloatField;
    sqlInvr_ZasedDATUM: TDateTimeField;
    sqlInvr_ZasedKAPACITETA: TFloatField;
    sqlInvr_ZasedKAPACITETA_L: TFloatField;
    sqlInvr_ZasedZASEDENO: TFloatField;
    sqlInvr_ZasedZASEDENO_M: TFloatField;
    sqlInvr_ZasedZASEDENO_Z: TFloatField;
    sqlInvr_ZasedREZERVIRANO: TFloatField;
    sqlInvr_ZasedREZERVIRANO_M: TFloatField;
    sqlInvr_ZasedREZERVIRANO_Z: TFloatField;
    sqlInvr_ZasedPOTRJENO: TFloatField;
    sqlInvr_ZasedPOTRJENO_M: TFloatField;
    sqlInvr_ZasedPOTRJENO_Z: TFloatField;
    sqlInvertiKLJUCNO_POLJE: TFloatField;
    sqlInvertiDATUM: TDateTimeField;
    sqlInvertiZASEDENO: TFloatField;
    sqlInvertiZASEDENO_M: TFloatField;
    sqlInvertiZASEDENO_Z: TFloatField;
    sqlInverti_tipKLJUCNO_POLJE: TFloatField;
    sqlInverti_tipDATUM: TDateTimeField;
    sqlInverti_tipZASEDENO: TFloatField;
    sqlInverti_tipZASEDENO_M: TFloatField;
    sqlInverti_tipZASEDENO_Z: TFloatField;
    sqlZased_obrat: TFDQuery;
    sqlZakupPog: TFDQuery;
    sqlZakupPogKOLIKO: TFloatField;
    sqlZakupPogKOLIKO_Z: TFloatField;
    sqlZakupPog_AllTP: TFDQuery;
    sqlZakupPogKOLIKO_ZT: TFloatField;
    sqlInvr_updateST: TFDQuery;
    sqlZased_obrat_Prebukiranje_old: TFDQuery;
    sqlZased_obrat_OVERBOOKING_old: TFDQuery;
    sqlZased_obratDATUM: TDateTimeField;
    sqlZased_obratKAPACITETA: TFloatField;
    sqlZased_obratUSED: TFloatField;
    sqlZased_obratUSED_Z: TFloatField;
    sqlZased_obratPROCENT: TFloatField;
    sqlZased_obratKOLIKO_S: TFloatField;
    sqlZased_obratTEKST: TStringField;
    tblProstor: TFDQuery;
    sqlInverti_obrat: TFDQuery;
    sqlInverti_obratTIP_PROSTOR_ID: TFloatField;
    sqlInverti_obratPROSTOR_ID: TFloatField;
    sqlInvr_sobatip: TFDQuery;
    tblInvr_polni: TFDQuery;
    sqlNeuporabne: TFDQuery;
    sqlNeuporabneOBRAT_ID: TFloatField;
    sqlNeuporabneTIP_PROSTOR_ID: TFloatField;
    sqlNeuporabnePROSTOR_ID: TFloatField;
    sqlNeuporabneSTATUS_PROSTOR: TFloatField;
    sqlNeuporabneSTATUS_Z: TFloatField;
    sqlNeuporabneSTATUS_N: TFloatField;
    sqlNeuporabneDAT_NEUPORAB_OD: TDateTimeField;
    sqlNeuporabneDAT_NEUPORAB_DO: TDateTimeField;
    tblInvr_polniKLJUCNO_POLJE: TFloatField;
    tblInvr_polniKAPACITETA: TFloatField;
    tblInvr_polniKAPACITETA_L: TFloatField;
    procedure dmProstoriCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    MejniDatum : TDateTime;
  end;

const
  Polno = 999;     { vrednost polne zasedenosti }
  LEZIprm = false;

var
  dmProstori: TdmProstori;

  function KategorijaTipaProstora(Obrat,Vrsta,Tip : LongInt) : LongInt;
  function NazivTipaProstora(Obrat,Vrsta,Tip : LongInt) : string;
  function PostaviKljucnoPolje(Obrat, Tip, Soba : LongInt; Datum : TDateTime) : Extended;
  function PodatkiObstajajo(Kljuc_Od,Kljuc_Do : Extended;
                            Obrat, Tip, Soba : LongInt;
                            DatumOd, DatumDo : TDateTime) : boolean;

  {------ obdelava invertov -------------------}
  function Invert_Zasedi(Obrat, Vrsta, Tip, Soba : LongInt;
                         DatumOd, DatumDo : TDateTime;
                         Operacija, KolikoR,KolikoP, M_Z : LongInt) : boolean;

  function Invert_Zasedi_ST(Obrat, Vrsta, Tip, Soba : LongInt;
                            DatumOd, DatumDo : TDateTime;
                            Operacija, Koliko, M_Z : LongInt) : boolean;

  procedure ObdelajZased_obrat(Obrat,Tip,TipG  : LongInt;
                               DatumOd,DatumDo : TDateTime;
                               Koliko : LongInt;
                               var Kapaciteta : LongInt;
                               var Zasedeno : boolean);
  function Invert_Prosto(Obrat, Vrsta, Tip, Soba, TipG : LongInt;
                         DatumOd, DatumDo : TDateTime;
                         Operacija, Koliko, M_Z : LongInt;
                         var Napaka, Prosto_L : LongInt) : boolean; overload;
  function Invert_Prosto(Obrat, Vrsta, Tip, Soba, TipG : LongInt;
                         DatumOd, DatumDo : TDateTime;
                         Operacija, Koliko, M_Z : LongInt;
                         var Napaka, Prosto_L : LongInt; dovoliPrebukiranje: Boolean) : boolean; overload;


  function Zakup_Prosto(Obrat, Tip, Pog : LongInt;
                        DatumOd, DatumDo : TDateTime;
                        Koliko : LongInt; Pozor : boolean) : integer;

  function Invert_KontrolaProsto(Obrat, Vrsta, Tip, Soba : LongInt;
                                 DatumOd, DatumDo : TDateTime;
                                 Operacija, Koliko, M_Z : LongInt;
                                 var Napaka, Prosto_L : LongInt) : boolean;

  procedure PostaviStatusSobe(Obrat, Vrsta, Soba, Status : LongInt; Odjava : boolean);


  {------ obdelava invertov kreditorjev -------------------}
  function InvertKred_Zasedi(Obrat, Podrocje,Pogodba,Dokument,Dolocilo, Tip, Partner : LongInt;
                             DatumOd, DatumDo : TDateTime;
                             Oznaka : string;
                             KolikoS,KolikoO : LongInt) : boolean;

  function InvertKred_ZasediZakup(Obrat, Podrocje,Dokument,Dolocilo, Tip, Partner : LongInt;
                                  DatumOd, DatumDo,DatumOpcija : TDateTime;
                                  Oznaka : string;
                                  KolikoS,KolikoO : LongInt) : boolean;

  function InvertKred_ZasediOcenoAlotma(Obrat, Podrocje,Dokument,Dolocilo, Tip, Partner : LongInt;
                                        DatumOd, DatumDo : TDateTime;
                                        Oznaka : string;
                                        KolikoS,KolikoO : LongInt) : boolean;

 (* procedure NapolniInverteKreditorjev(Tekoci_Obrat : Integer); *)

implementation

uses
  OdjavaGlob, IniFiles, AppGlob, DataSQL, Global_params, UnitPrevod,
  UnitKonvertSQL, RecpGlob, DataKartPrij, DataKronologija, UnitListeREC;

{$R *.DFM}

procedure TdmProstori.dmProstoriCreate(Sender: TObject);
begin
  if MejniDatum_prm <> 0 then
    MejniDatum := EncodeDate(MejniDatum_prm, 01, 01)
  else
    MejniDatum := EncodeDate(2010, 01, 01);
//    MejniDatum := EncodeDate(1990, 01, 01);
  sqlInverti.Prepare;
  sqlInverti_tip.Prepare;

  if ObdelajZakupBrezChechTP_prm then
    sqlZakupPog.SQL.Text := sqlZakupPog_allTP.SQL.Text;
end;

function KategorijaTipaProstora(Obrat,Vrsta,Tip : LongInt) : LongInt;
begin
  Result := 0;
  with dmProstori do begin
    sqlKategorijaTipa.Close;
    sqlKategorijaTipa.paramByName('Vrsta').AsInteger:=Vrsta;
    sqlKategorijaTipa.paramByName('Tip').AsInteger:=Tip;
    sqlKategorijaTipa.Open;

    if (not (sqlKategorijaTipa.BOF AND sqlKategorijaTipa.EOF)) then
      Result := sqlKategorijaTipaKATEGORIJA_ID.AsInteger;

    sqlKategorijaTipa.Close;
  end;
end;


function NazivTipaProstora(Obrat,Vrsta,Tip : LongInt) : string;
begin
  Result := '';
  with dmProstori do begin
    sqlNazivTipa.Close;
    sqlNazivTipa.paramByName('Vrsta').AsInteger:=Vrsta;
    sqlNazivTipa.paramByName('Tip').AsInteger:=Tip;
    sqlNazivTipa.Open;

    if (not (sqlNazivTipa.BOF AND sqlNazivTipa.EOF)) then
      Result := sqlNazivTipaNAZIV.AsString;

    sqlNazivTipa.Close;
  end;
end;

{--------------------- obdelava invertov -------------------}

function PostaviKljucnoPolje(Obrat, Tip, Soba : LongInt; Datum : TDateTime) : Extended;
var
  Divid,I : integer;
begin
  if TP_TRI_Invert_prm then begin

    if Obrat > 99 then begin
      Divid := 1;
      for I := 2 to DigitInvert_prm do
        Divid := Divid * 10;

      Obrat := Obrat div Divid;

      Obrat := Obrat mod ModInvert_prm;
    end;


    if Soba < 0 then
      Soba := ABS(Soba) + 10000;

    if Datum > dmProstori.MejniDatum then
      Datum := Int(Datum) - Int(dmProstori.MejniDatum)
    else
      Datum := 0;

    Result := (Obrat * 1000000000000.0) +
              (Tip   * 1000000000.0   ) +
              (Soba  * 10000.0        ) +
               Datum;



  end
  else begin
    if (Recepcija_prm='BLED_GHT') AND NoviTP_prm then begin
      if Obrat < 200000 then
        Obrat := ((Obrat div 1000)*10) + (Obrat mod 10)
      else
        Obrat := Obrat div 100;
    end
    else if Obrat > 99 then begin
      Divid := 1;
      for I := 2 to DigitInvert_prm do
        Divid := Divid * 10;

      Obrat := Obrat div Divid;

      Obrat := Obrat mod ModInvert_prm;
    end;


    if Soba < 0 then
      Soba := ABS(Soba) + 10000;

    if Datum > dmProstori.MejniDatum then
      Datum := Int(Datum) - Int(dmProstori.MejniDatum)
    else
      Datum := 0;

    Result := (Obrat * 100000000000.0) +
              (Tip   * 1000000000.0  ) +
              (Soba  * 10000.0       ) +
               Datum;
  end;
end;

{-------------------------------------------------------------------------------------}

function PodatkiObstajajo(Kljuc_Od,Kljuc_Do : Extended;
                          Obrat, Tip, Soba : LongInt;
                          DatumOd, DatumDo : TDateTime) : boolean;
var
  Datum : TDateTime;
  I_dni,I : LongInt;
  KljucPolje : Extended;
  klj_do,klj_od:string[15];
  Kapaciteta,KapacitetaLezi : LongInt;
begin
  Result := false;
  with dmProstori do begin
    sqlMaxDatumInvr.Close;
    sqlMaxDatumInvr.ParamByName('Obrat').AsInteger:=Obrat;
    sqlMaxDatumInvr.ParamByName('Tip').AsInteger:=Tip;
    sqlMaxDatumInvr.ParamByName('Soba').AsInteger:=Soba;
    sqlMaxDatumInvr.ParamByName('Datum').AsDateTime:=DatumOd;
{    sqlMaxDatumInvr.sql.clear;
    sqlMaxDatumInvr.sql.add('select Max(DATUM) as MaxDatum from INVERTI ' +
                            ' where OBRAT_ID='+IntToStr(Obrat) +
                            ' AND TIP_PROSTOR_ID='+IntToStr(Tip) +
                            ' AND PROSTOR_ID='+IntToStr(Soba) +
                            ' AND DATUM<='+FormatSQLDate(DatumOd));}
    sqlMaxDatumInvr.Open;

    if (not (sqlMaxDatumInvr.BOF AND sqlMaxDatumInvr.EOF)) AND
        (sqlMaxDatumInvr['MaxDatum'] <> Null) then begin

      Datum := Int(sqlMaxDatumInvr['MaxDatum']);
      KljucPolje := PostaviKljucnoPolje(Obrat, Tip, Soba, Datum);
      {str(KljucPolje:13:0,klj_od);
      str(Kljuc_Do:13:0,klj_do);}

      sqlInvr_Zased.Close;
      sqlInvr_Zased.paramByName('KljOd').AsExtended:=KljucPolje;
      sqlInvr_Zased.paramByName('KljDo').AsExtended:=Kljuc_Do;
      sqlInvr_Zased.Open;

      if (not (sqlInvr_Zased.BOF AND sqlInvr_Zased.EOF)) AND
         (sqlInvr_Zased['KLJUCNO_POLJE'] <> Null) then begin

        Result := true;
        Datum := sqlInvr_ZasedDATUM.AsDateTime;
        KljucPolje := PostaviKljucnoPolje(Obrat, Tip, Soba, Datum);
        I_dni := Trunc(DatumDo) - Trunc(Datum);

        Kapaciteta := sqlInvr_ZasedKAPACITETA.AsInteger;
        KapacitetaLezi := sqlInvr_ZasedKAPACITETA_L.AsInteger;

        for I:=1 to I_dni do begin
          Datum := Datum + 1;
          KljucPolje := KljucPolje + 1;

          if not sqlInvr_Zased.Locate('KLJUCNO_POLJE',KljucPolje,[]) then begin
            try
              sqlInvr_insert.Close;
              sqlInvr_insert.ParamByName('KLJUCNO_POLJE').AsExtended := KljucPolje;
              sqlInvr_insert.ParamByName('OBRAT_ID').AsInteger := Obrat;
              sqlInvr_insert.ParamByName('TIP_PROSTOR_ID').AsInteger := Tip;
              sqlInvr_insert.ParamByName('PROSTOR_ID').AsInteger := Soba;
              sqlInvr_insert.ParamByName('DATUM').AsDateTime := Datum;
              sqlInvr_insert.ParamByName('KAPACITETA').AsInteger := Kapaciteta;
              sqlInvr_insert.ParamByName('KAPACITETA_L').AsInteger := KapacitetaLezi;
              sqlInvr_insert.execSQL;
              sqlInvr_insert.Close;
            except
            end;
          end;
        end;
      end;
      sqlInvr_Zased.Close;
    end;
    sqlMaxDatumInvr.Close;
  end;
end;

{-------------------------------------------------------------------------------------}

procedure zasedi(kolikoR,kolikoP:integer;kljuc_od,kljuc_do:Extended);
var klj_do,klj_od:string[15];
begin
  with dmProstori do begin
    str(kljuc_od:15:0,klj_od);
    str(kljuc_do:15:0,klj_do);

    sqlInvr_update.sql.clear;
{    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO=REZERVIRANO+'+IntToStr(kolikoR)+
                                            ', POTRJENO=POTRJENO+'+IntToStr(kolikoP)+
                          ' where KLJUCNO_POLJE>='+klj_od+' and KLJUCNO_POLJE<='+klj_do +
                                ' and REZERVIRANO<=999+'+IntToStr(-kolikoR) +
                                ' and POTRJENO<=999+'   +IntToStr(-kolikoP));}
    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO = REZERVIRANO + :kol_R '+
                                            ', POTRJENO = POTRJENO + :kol_P '+
                          ' where KLJUCNO_POLJE >= :klj_od and KLJUCNO_POLJE <= :klj_do '+
                                ' and REZERVIRANO <= 999 - :kol_R ' +
                                ' and POTRJENO <= 999 - :kol_P ');
    sqlInvr_update.ParamByName('klj_od').AsExtended := kljuc_od;
    sqlInvr_update.ParamByName('klj_do').AsExtended := kljuc_do;
    sqlInvr_update.ParamByName('kol_R').AsInteger := kolikoR;
    sqlInvr_update.ParamByName('kol_P').AsInteger := kolikoP;
    sqlInvr_update.execsql;
    sqlInvr_update.Close;
  end;
end;

procedure sprosti(kolikoR,kolikoP:integer;kljuc_od,kljuc_do:Extended);
var klj_do,klj_od:string[15];
begin
  with dmProstori do begin
    str(kljuc_od:15:0,klj_od);
    str(kljuc_do:15:0,klj_do);
    sqlInvr_update.sql.clear;
{    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO=REZERVIRANO+'+IntToStr(-kolikoR)+
                                            ', POTRJENO=POTRJENO+'+IntToStr(-kolikoP)+
                          ' where KLJUCNO_POLJE>='+klj_od+' and KLJUCNO_POLJE<='+klj_do +
                                ' and REZERVIRANO>='+IntToStr(kolikoR) +
                                ' and POTRJENO>='   +IntToStr(kolikoP));}
    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO = REZERVIRANO - :kol_R '+
                                            ', POTRJENO = POTRJENO - :kol_P '+
                          ' where KLJUCNO_POLJE >= :klj_od and KLJUCNO_POLJE <= :klj_do '+
                                ' and REZERVIRANO >= :kol_R ' +
                                ' and POTRJENO >= :kol_P ');
    sqlInvr_update.ParamByName('klj_od').AsExtended := kljuc_od;
    sqlInvr_update.ParamByName('klj_do').AsExtended := kljuc_do;
    sqlInvr_update.ParamByName('kol_R').AsInteger := kolikoR;
    sqlInvr_update.ParamByName('kol_P').AsInteger := kolikoP;
    sqlInvr_update.execsql;
    sqlInvr_update.Close;
  end;
end;

procedure zasedi_ml(kolikoR,kolikoP:integer;kljuc_od,kljuc_do:Extended);
var klj_do,klj_od:string[15];
begin
  with dmProstori do begin
    str(kljuc_od:15:0,klj_od);
    str(kljuc_do:15:0,klj_do);
    sqlInvr_update.sql.clear;
{    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO_M=REZERVIRANO_M+'+IntToStr(kolikoR)+
                                            ', POTRJENO_M=POTRJENO_M+'+IntToStr(kolikoP)+
                          ' where KLJUCNO_POLJE>='+klj_od+' and KLJUCNO_POLJE<='+klj_do +
                                ' and REZERVIRANO_M<=999+'+IntToStr(-kolikoR) +
                                ' and POTRJENO_M<=999+'   +IntToStr(-kolikoP));}
    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO_M = REZERVIRANO_M + :kol_R '+
                                            ', POTRJENO_M = POTRJENO_M + :kol_P '+
                          ' where KLJUCNO_POLJE >= :klj_od and KLJUCNO_POLJE <= :klj_do '+
                                ' and REZERVIRANO_M <= 999 - :kol_R ' +
                                ' and POTRJENO_M <= 999 - :kol_P ');
    sqlInvr_update.ParamByName('klj_od').AsExtended := kljuc_od;
    sqlInvr_update.ParamByName('klj_do').AsExtended := kljuc_do;
    sqlInvr_update.ParamByName('kol_R').AsInteger := kolikoR;
    sqlInvr_update.ParamByName('kol_P').AsInteger := kolikoP;
    sqlInvr_update.execsql;
    sqlInvr_update.Close;
  end;
end;

procedure zasedi_zl(kolikoR,kolikoP:integer;kljuc_od,kljuc_do:Extended);
var klj_do,klj_od:string[15];
begin
  with dmProstori do begin
    str(kljuc_od:15:0,klj_od);
    str(kljuc_do:15:0,klj_do);
    sqlInvr_update.sql.clear;
{    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO_Z=REZERVIRANO_Z+'+IntToStr(kolikoR)+
                                            ', POTRJENO_Z=POTRJENO_Z+'+IntToStr(kolikoP)+
                          ' where KLJUCNO_POLJE>='+klj_od+' and KLJUCNO_POLJE<='+klj_do +
                                ' and REZERVIRANO_Z<=999+'+IntToStr(-kolikoR) +
                                ' and POTRJENO_Z<=999+'   +IntToStr(-kolikoP));}
    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO_Z = REZERVIRANO_Z + :kol_R '+
                                            ', POTRJENO_Z = POTRJENO_Z + :kol_P '+
                          ' where KLJUCNO_POLJE >= :klj_od and KLJUCNO_POLJE <= :klj_do '+
                                ' and REZERVIRANO_Z <= 999 - :kol_R ' +
                                ' and POTRJENO_Z <= 999 - :kol_P ');
    sqlInvr_update.ParamByName('klj_od').AsExtended := kljuc_od;
    sqlInvr_update.ParamByName('klj_do').AsExtended := kljuc_do;
    sqlInvr_update.ParamByName('kol_R').AsInteger := kolikoR;
    sqlInvr_update.ParamByName('kol_P').AsInteger := kolikoP;
    sqlInvr_update.execsql;
    sqlInvr_update.Close;
  end;
end;

procedure sprosti_ml(kolikoR,kolikoP:integer;kljuc_od,kljuc_do:Extended);
var klj_do,klj_od:string[15];
begin
  with dmProstori do begin
    str(kljuc_od:15:0,klj_od);
    str(kljuc_do:15:0,klj_do);
    sqlInvr_update.sql.clear;
{    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO_M=REZERVIRANO_M+'+IntToStr(-kolikoR)+
                                            ', POTRJENO_M=POTRJENO_M+'+IntToStr(-kolikoP)+
                          ' where KLJUCNO_POLJE>='+klj_od+' and KLJUCNO_POLJE<='+klj_do +
                                ' and REZERVIRANO_M>='+IntToStr(kolikoR) +
                                ' and POTRJENO_M>='   +IntToStr(kolikoP));}
    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO_M = REZERVIRANO_M - :kol_R '+
                                            ', POTRJENO_M = POTRJENO_M - :kol_P '+
                          ' where KLJUCNO_POLJE >= :klj_od and KLJUCNO_POLJE <= :klj_do '+
                                ' and REZERVIRANO_M >= :kol_R ' +
                                ' and POTRJENO_M >= :kol_P ');
    sqlInvr_update.ParamByName('klj_od').AsExtended := kljuc_od;
    sqlInvr_update.ParamByName('klj_do').AsExtended := kljuc_do;
    sqlInvr_update.ParamByName('kol_R').AsInteger := kolikoR;
    sqlInvr_update.ParamByName('kol_P').AsInteger := kolikoP;
    sqlInvr_update.execsql;
    sqlInvr_update.Close;
  end;
end;

procedure sprosti_zl(kolikoR,kolikoP:integer;kljuc_od,kljuc_do:Extended);
var klj_do,klj_od:string[15];
begin
  with dmProstori do begin
    str(kljuc_od:15:0,klj_od);
    str(kljuc_do:15:0,klj_do);
    sqlInvr_update.sql.clear;
{    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO_Z=REZERVIRANO_Z+'+IntToStr(-kolikoR)+
                                            ', POTRJENO_Z=POTRJENO_Z+'+IntToStr(-kolikoP)+
                          ' where KLJUCNO_POLJE>='+klj_od+' and KLJUCNO_POLJE<='+klj_do +
                                ' and REZERVIRANO_Z>='+IntToStr(kolikoR) +
                                ' and POTRJENO_Z>='   +IntToStr(kolikoP));}
    sqlInvr_update.sql.add('update INVERTI set REZERVIRANO_Z = REZERVIRANO_Z - :kol_R '+
                                            ', POTRJENO_Z = POTRJENO_Z - :kol_P '+
                          ' where KLJUCNO_POLJE >= :klj_od and KLJUCNO_POLJE <= :klj_do '+
                                ' and REZERVIRANO_Z >= :kol_R ' +
                                ' and POTRJENO_Z >= :kol_P ');
    sqlInvr_update.ParamByName('klj_od').AsExtended := kljuc_od;
    sqlInvr_update.ParamByName('klj_do').AsExtended := kljuc_do;
    sqlInvr_update.ParamByName('kol_R').AsInteger := kolikoR;
    sqlInvr_update.ParamByName('kol_P').AsInteger := kolikoP;
    sqlInvr_update.execsql;
    sqlInvr_update.Close;
  end;
end;

{-------------------------------------------------------}

function Invert_Zasedi(Obrat, Vrsta, Tip, Soba : LongInt;
                       DatumOd, DatumDo : TDateTime;
                       Operacija, KolikoR,KolikoP, M_Z : LongInt) : boolean;
var
  Kljuc_Od,Kljuc_Do : Extended;
  Tekst : string;

  procedure klic_m(operacija,kolikoR,kolikoP:integer;kljuc_od,kljuc_do:Extended);
  begin
    if operacija=0 then sprosti_ml(kolikoR,kolikoP,kljuc_od,kljuc_do)
                   else zasedi_ml (kolikoR,kolikoP,kljuc_od,kljuc_do);
  end;
  procedure klic_z(operacija,kolikoR,kolikoP:integer;kljuc_od,kljuc_do:Extended);
  begin
    if operacija=0 then sprosti_zl(kolikoR,kolikoP,kljuc_od,kljuc_do)
                   else zasedi_zl (kolikoR,kolikoP,kljuc_od,kljuc_do);
  end;

  procedure PostaviInvert;
  var
    k_R,k_P : LongInt;
  begin
    if Soba = 0 then begin
      if M_Z=$FF then  { ???? }
        if operacija=0 then sprosti(kolikoR,kolikoP,kljuc_od,kljuc_do)
                       else zasedi (kolikoR,kolikoP,kljuc_od,kljuc_do)
      else
        if M_Z=0 then klic_M(operacija,kolikoR,kolikoP,kljuc_od,kljuc_do)
                 else klic_Z(operacija,kolikoR,kolikoP,kljuc_od,kljuc_do)
    end
    else begin
      if operacija=0 then sprosti(kolikoR,kolikoP,kljuc_od,kljuc_do)
                     else zasedi (kolikoR,kolikoP,kljuc_od,kljuc_do);

      if M_Z=$FF then begin
        if kolikoR>0 then       k_R := polno
        else if kolikoR<0 then  k_R := -polno
        else                    k_R := 0;

        if kolikoP>0 then       k_P := polno
        else if kolikoP<0 then  k_P := -polno
        else                    k_P := 0;

       {!!!  Briši _M, _Z samo v primeri sprostitve sobe;
             ko je samo delna sprostotev pusti 999 pri miru }

        klic_M(operacija,k_R,k_P,kljuc_od,kljuc_do);
        klic_Z(operacija,k_R,k_P,kljuc_od,kljuc_do);
      end
      else
        if M_Z=0 then klic_M(operacija,kolikoR,kolikoP,kljuc_od,kljuc_do)
                 else klic_Z(operacija,kolikoR,kolikoP,kljuc_od,kljuc_do)
    end;
  end;

begin
  Result := false;
  DatumOd := Int(DatumOd);
  DatumDo := Int(DatumDo) - 1;

  if DatumOd > DatumDo then begin Result:=true; Exit; end;

  Kljuc_Od := PostaviKljucnoPolje(Obrat, Tip, Soba, DatumOd);
  Kljuc_Do := PostaviKljucnoPolje(Obrat, Tip, Soba, DatumDo);

  if PodatkiObstajajo(Kljuc_Od,Kljuc_Do, Obrat,Tip,Soba,DatumOd,DatumDo) then
    PostaviInvert
  else begin
    Tekst := PrevedenTekst('Želene kapacitete ne obstajajo!') +
             '   ' +NazivSTR_MEST(Obrat)+
             ', Tip: '+IntToStr(Tip)+
             ', Soba: '+IntToStr(Soba)+
             ', ' + DateToStr(DatumOd) + ' - ' + DateToStr(DatumDo);

    if AvtomatskiObracun_prm then
      dmKronologija.VpisiKronologijo(Obrat,AppGlob.Uporabnik,Now, Tekst)
    else
      MessageDlg(Tekst,mterror, [mbOk], 0);
  end;
end;


{-----------------------------------------------------------------------------------}

function Invert_Zasedi_ST(Obrat, Vrsta, Tip, Soba : LongInt;
                          DatumOd, DatumDo : TDateTime;
                          Operacija, Koliko, M_Z : LongInt) : boolean;
var
  Tip_S,Tip_T : Integer;
  Kljuc_Od_S,Kljuc_Do_S, Kljuc_Od_T,Kljuc_Do_T : Extended;
  OK : boolean;
  Tekst : string;

  procedure ZapisiV_LOG;
  var
    AsciiFile:TextFile;
    FileName,Vrstica : string;
  begin
    try
      FileName := ExeFilePath + 'RECP_LOG_'+IntToStr(Obrat)+'.TXT';

      if not FileExists(FileName) then begin
        AssignFile(AsciiFile,FileName);
        Rewrite(AsciiFile);
        system.Reset(AsciiFile);
        system.Append(AsciiFile);
        Write(AsciiFile,'[ZASEDA]');
        Flush(AsciiFile);
        CloseFile(AsciiFile);
      end;

      with TIniFile.Create(FileName) do begin
        WriteString('ZASEDA', Pad(IntToStr(Soba),10),
                              'Error');
        Free;
      end;

    except
    end;
    {lPrijava_M,M_Gost,lSoba_M,lDatumOd_M,lDatumDo_M,Duplikat,M_Hotel,lAccess}
  end;


  procedure SetZasedeno(Operacija, Koliko, M_Z : LongInt);
  begin
    with dmProstori do
      if Operacija > 0 then Begin        { povecanje }
        if sqlInverti['ZASEDENO'] >= Polno-Koliko then
          sqlInverti['ZASEDENO'] := Polno
        else
          sqlInverti['ZASEDENO'] := sqlInverti['ZASEDENO'] + Koliko;
      end
      else begin                         { znizanje }
        if Koliko >= sqlInverti['ZASEDENO'] then
          sqlInverti['ZASEDENO'] := 0
        else
          sqlInverti['ZASEDENO'] := sqlInverti['ZASEDENO'] - Koliko;
      end;
  end;

  procedure SetZasedeno_L(Operacija, Koliko, M_Z : LongInt);
  begin
    with dmProstori do
      if Operacija > 0 then begin        { povecanje }
        if M_Z=0 then begin
          if sqlInverti['ZASEDENO_M'] >= Polno-Koliko then
            sqlInverti['ZASEDENO_M'] := Polno
          else
            sqlInverti['ZASEDENO_M'] := sqlInverti['ZASEDENO_M'] + Koliko;
        end
        else if M_Z=1 then begin
          if sqlInverti['ZASEDENO_Z'] >= Polno-Koliko then
            sqlInverti['ZASEDENO_Z'] := Polno
          else
            sqlInverti['ZASEDENO_Z'] := sqlInverti['ZASEDENO_Z'] + Koliko;
        end
        else if M_Z=$FF then begin
          sqlInverti['ZASEDENO_M'] := Polno;
          sqlInverti['ZASEDENO_Z'] := Polno;
        end;
      end

      else begin                         { znizanje }
        if M_Z=0 then begin
          if Koliko >= sqlInverti['ZASEDENO_M'] then
            sqlInverti['ZASEDENO_M'] := 0
          else if sqlInverti['ZASEDENO_M']<>Polno then
            sqlInverti['ZASEDENO_M'] := sqlInverti['ZASEDENO_M'] - Koliko;
        end
        else if M_Z=1 then begin
          if Koliko >= sqlInverti['ZASEDENO_Z'] then
            sqlInverti['ZASEDENO_Z'] := 0
          else if sqlInverti['ZASEDENO_Z']<>Polno then
            sqlInverti['ZASEDENO_Z'] := sqlInverti['ZASEDENO_Z'] - Koliko;
        end
        else if (M_Z=$FF) AND (sqlInverti['ZASEDENO']=0) then begin
          sqlInverti['ZASEDENO_M'] := 0;
          sqlInverti['ZASEDENO_Z'] := 0;
        end;
      end;
  end;

  procedure SetZasedenoTip;
  begin
    with dmProstori do
      if Operacija > 0 then begin               { povecanje }
        if sqlInverti.FieldByName('ZASEDENO').AsInteger = 0 then begin   { soba prazna }

          if (M_Z=$FF) then begin
            if (sqlInverti_tip.FieldByName('ZASEDENO').AsInteger<Polno) then
              sqlInverti_tip.FieldByName('ZASEDENO').AsExtended := sqlInverti_tip['ZASEDENO'] + 1;
          end
          else if (M_Z=0) then
            sqlInverti_tip.FieldByName('ZASEDENO_M').AsExtended := sqlInverti_tip['ZASEDENO_M'] + Koliko
          else if (M_Z=1) then
            sqlInverti_tip.FieldByName('ZASEDENO_Z').AsExtended := sqlInverti_tip['ZASEDENO_Z'] + Koliko;
        end

        else if sqlInverti['ZASEDENO'] <> 0 then begin   { soba ni prazna }
          if (M_Z=$FF) then begin
            if ((sqlInverti['ZASEDENO_M']<>0) AND (sqlInverti['ZASEDENO_M']<>Polno)) OR
               ((sqlInverti['ZASEDENO_Z']<>0) AND (sqlInverti['ZASEDENO_Z']<>Polno)) then begin
                                                          { sobo ze zaseda M ali Z }

              if (sqlInverti['ZASEDENO_M']<>0) AND (sqlInverti['ZASEDENO_M']<>Polno) then begin
                if sqlInverti['ZASEDENO_M'] >= sqlInverti_tip['ZASEDENO_M'] then
                  sqlInverti_tip.FieldByName('ZASEDENO_M').AsExtended := 0        { znizamo M tipa }
                else
                  sqlInverti_tip.FieldByName('ZASEDENO_M').AsExtended := sqlInverti_tip['ZASEDENO_M'] - sqlInverti['ZASEDENO_M'];
              end;

              if (sqlInverti['ZASEDENO_Z']<>0) AND (sqlInverti['ZASEDENO_Z']<>Polno) then begin
                if sqlInverti['ZASEDENO_Z'] >= sqlInverti_tip['ZASEDENO_Z'] then
                  sqlInverti_tip.FieldByName('ZASEDENO_Z').AsExtended := 0        { znizamo Z tipa }
                else
                  sqlInverti_tip.FieldByName('ZASEDENO_Z').AsExtended := sqlInverti_tip['ZASEDENO_Z'] - sqlInverti['ZASEDENO_Z'];
              end;

              if (sqlInverti_tip['ZASEDENO']<Polno) then   { povecamo zased. tipa }
                sqlInverti_tip.FieldByName('ZASEDENO').AsExtended := sqlInverti_tip['ZASEDENO'] + 1;
            end;
          end
          else if (M_Z=0) then begin
            if (sqlInverti['ZASEDENO_M']<>Polno) AND (sqlInverti['ZASEDENO_Z']<>Polno) then
              sqlInverti_tip.FieldByName('ZASEDENO_M').AsExtended := sqlInverti_tip['ZASEDENO_M'] + Koliko;   { povecamo M tipa }
          end
          else if (M_Z=1) then begin
            if (sqlInverti['ZASEDENO_M']<>Polno) AND (sqlInverti['ZASEDENO_Z']<>Polno) then
              sqlInverti_tip.FieldByName('ZASEDENO_Z').AsExtended := sqlInverti_tip['ZASEDENO_Z'] + Koliko;   { povecamo Z tipa }
          end;
        end;
      end

      else begin                                { znizanje }
        if sqlInverti['ZASEDENO'] = 0 then begin         { soba je spraznjena }
          if ((sqlInverti['ZASEDENO_M']=Polno) OR (sqlInverti['ZASEDENO_Z']=Polno)) then begin
            if (sqlInverti_tip['ZASEDENO']>0) then            { znizamo zased. tipa }
              sqlInverti_tip.FieldByName('ZASEDENO').AsExtended := sqlInverti_tip['ZASEDENO'] - 1;
          end
          else if (M_Z=0) then begin
            if Koliko >= sqlInverti_tip['ZASEDENO_M'] then
              sqlInverti_tip.FieldByName('ZASEDENO_M').AsExtended := 0               { znizamo M tipa }
            else
              sqlInverti_tip.FieldByName('ZASEDENO_M').AsExtended := sqlInverti_tip['ZASEDENO_M'] - Koliko;
          end
          else if (M_Z=1) then begin
            if Koliko >= sqlInverti_tip['ZASEDENO_Z'] then
              sqlInverti_tip.FieldByName('ZASEDENO_Z').AsExtended := 0               { znizamo Z tipa }
            else
              sqlInverti_tip.FieldByName('ZASEDENO_Z').AsExtended := sqlInverti_tip['ZASEDENO_Z'] - Koliko;
          end;
        end

        else if sqlInverti['ZASEDENO'] <> 0 then begin   { soba ni spraznjena }
          if (M_Z=0) then begin
            if (sqlInverti['ZASEDENO_M']<>Polno) AND (sqlInverti['ZASEDENO_Z']<>Polno) then begin
              if Koliko >= sqlInverti_tip['ZASEDENO_M'] then
                sqlInverti_tip.FieldByName('ZASEDENO_M').AsExtended := 0             { znizamo M tipa }
              else
                sqlInverti_tip.FieldByName('ZASEDENO_M').AsExtended := sqlInverti_tip['ZASEDENO_M'] - Koliko;
            end;
          end
          else if (M_Z=1) then begin
            if (sqlInverti['ZASEDENO_M']<>Polno) AND (sqlInverti['ZASEDENO_Z']<>Polno) then begin
              if Koliko >= sqlInverti_tip['ZASEDENO_Z'] then
                sqlInverti_tip.FieldByName('ZASEDENO_Z').AsExtended := 0             { znizamo Z tipa }
              else
                sqlInverti_tip.FieldByName('ZASEDENO_Z').AsExtended := sqlInverti_tip['ZASEDENO_Z'] - Koliko;
            end;
          end;
        end;
      end;
  end;

  procedure PostaviInSpremeniTip;
  var
    KljucPolje : Extended;
//    curQuery : TFDQuery;
  begin
//    curQuery := TFDQuery.Create(nil);
//    curQuery.ConnectionName := 'DBRECEPC';
//    curQuery.SQL.Text := 'UPDATE INVERTI SET ZASEDENO=:ZASEDENO, ZASEDENO_M = :ZASEDENO_M, ZASEDENO_Z = :ZASEDENO_Z WHERE KLJUCNO_POLJE=:KLJUCNO_POLJE';

    with dmProstori do begin
      KljucPolje := PostaviKljucnoPolje(Obrat, Tip_T, 0, sqlInverti['DATUM']);
      if sqlInverti_tip.Locate('KLJUCNO_POLJE',KljucPolje,[]) then begin
        //sqlInverti_tip.Edit;
        SetZasedenoTip;

        sqlInvr_updateST.ParamByName('KLJUCNO_POLJE').AsExtended := sqlInverti_tip.FieldByName('KLJUCNO_POLJE').AsExtended;
        sqlInvr_updateST.ParamByName('Z').AsInteger := sqlInverti_tip.FieldByName('ZASEDENO').AsInteger;
        sqlInvr_updateST.ParamByName('Z_M').AsInteger := sqlInverti_tip.FieldByName('ZASEDENO_M').AsInteger;
        sqlInvr_updateST.ParamByName('Z_Z').AsInteger := sqlInverti_tip.FieldByName('ZASEDENO_Z').AsInteger;
        sqlInvr_updateST.ExecSQL;
        sqlInvr_updateST.Close;
        //rowA := curQuery.RowsAffected;

        //sqlInverti_tip.Post;
      end;
    end;
  end;

  procedure PostaviInvert;
//  var curQuery : TFDQuery;
  begin
//    curQuery := TFDQuery.Create(nil);
//    curQuery.ConnectionName := 'DBRECEPC';
//    curQuery.SQL.Text := 'UPDATE INVERTI SET ZASEDENO=:Z, ZASEDENO_M=:Z_M, ZASEDENO_Z=:Z_Z WHERE KLJUCNO_POLJE=:KLJUCNO_POLJE';
    try
      with dmProstori do
        if Operacija > 0 then begin
          PostaviInSpremeniTip;

          //sqlInverti.Edit;
          SetZasedeno(Operacija,Koliko,M_Z);
          SetZasedeno_L(Operacija,Koliko,M_Z);

          sqlInvr_updateST.ParamByName('KLJUCNO_POLJE').AsExtended := sqlInverti.FieldByName('KLJUCNO_POLJE').AsExtended;
          sqlInvr_updateST.ParamByName('Z').AsInteger := sqlInverti.FieldByName('ZASEDENO').AsInteger;
          sqlInvr_updateST.ParamByName('Z_M').AsInteger := sqlInverti.FieldByName('ZASEDENO_M').AsInteger;
          sqlInvr_updateST.ParamByName('Z_Z').AsInteger := sqlInverti.FieldByName('ZASEDENO_Z').AsInteger;
          sqlInvr_updateST.ExecSQL;
          sqlInvr_updateST.Close;
          //sqlInverti.Post;
        end
        else begin
          //sqlInverti.Edit;
          SetZasedeno(Operacija,Koliko,M_Z);
          //sqlInverti.Post;

//          sqlInvr_updateST.ParamByName('KLJUCNO_POLJE').AsExtended := sqlInverti.FieldByName('KLJUCNO_POLJE').AsExtended;
//          sqlInvr_updateST.ParamByName('Z').AsInteger := sqlInverti.FieldByName('ZASEDENO').AsInteger;
//          sqlInvr_updateST.ParamByName('Z_M').AsInteger := sqlInverti.FieldByName('ZASEDENO_M').AsInteger;
//          sqlInvr_updateST.ParamByName('Z_Z').AsInteger := sqlInverti.FieldByName('ZASEDENO_Z').AsInteger;
//          sqlInvr_updateST.ExecSQL;
//          sqlInvr_updateST.Close;
//          curQuery.ParamByName('Z').AsExtended := sqlInverti.FieldByName('ZASEDENO').AsExtended;
//          curQuery.ParamByName('Z_M').AsExtended := sqlInverti.FieldByName('ZASEDENO_M').AsExtended;
//          curQuery.ParamByName('Z_Z').AsExtended := sqlInverti.FieldByName('ZASEDENO_Z').AsExtended;
//          curQuery.ParamByName('KLJUCNO_POLJE').AsExtended := sqlInverti.FieldByName('KLJUCNO_POLJE').AsExtended;
//          curQuery.ExecSQL;

          PostaviInSpremeniTip;

          //sqlInverti.Edit;
          SetZasedeno_L(Operacija,Koliko,M_Z);

          sqlInvr_updateST.ParamByName('KLJUCNO_POLJE').AsExtended := sqlInverti.FieldByName('KLJUCNO_POLJE').AsExtended;
          sqlInvr_updateST.ParamByName('Z').AsInteger := sqlInverti.FieldByName('ZASEDENO').AsInteger;
          sqlInvr_updateST.ParamByName('Z_M').AsInteger := sqlInverti.FieldByName('ZASEDENO_M').AsInteger;
          sqlInvr_updateST.ParamByName('Z_Z').AsInteger := sqlInverti.FieldByName('ZASEDENO_Z').AsInteger;
          sqlInvr_updateST.ExecSQL;
          sqlInvr_updateST.Close;
//          curQuery.ParamByName('Z').AsExtended := sqlInverti.FieldByName('ZASEDENO').AsExtended;
//          curQuery.ParamByName('Z_M').AsExtended := sqlInverti.FieldByName('ZASEDENO_M').AsExtended;
//          curQuery.ParamByName('Z_Z').AsExtended := sqlInverti.FieldByName('ZASEDENO_Z').AsExtended;
//          curQuery.ParamByName('KLJUCNO_POLJE').AsExtended := sqlInverti.FieldByName('KLJUCNO_POLJE').AsExtended;
//          curQuery.ExecSQL;
          //sqlInverti.Post;
        end;
    except
      {ZapisiV_LOG;}
    end;
  end;

  procedure OdpriSobo;
  var
    klj_do,klj_od:string[15];
  begin
    with dmProstori do begin
      {str(Kljuc_Od_S:13:0,klj_od);
      str(Kljuc_Do_S:13:0,klj_do);}

      sqlInverti.Close;
      sqlInverti.paramByName('KljOd').AsExtended:=Kljuc_Od_S;
      sqlInverti.paramByName('KljDo').AsExtended:=Kljuc_Do_S;
      sqlInverti.Open;
    end;
  end;

  procedure OdpriTip;
  var
    klj_do,klj_od:string[15];
  begin
    with dmProstori do begin
      {str(Kljuc_Od_T:13:0,klj_od);
      str(Kljuc_Do_T:13:0,klj_do);}

      sqlInverti_tip.Close;
      sqlInverti_tip.paramByName('KljOd').AsExtended:=Kljuc_Od_T;
      sqlInverti_tip.paramByName('KljDo').AsExtended:=Kljuc_Do_T;
      sqlInverti_tip.Open;
    end;
  end;

  function IzlociSoboIzZasedenosti(Soba : LongInt) : boolean;
  begin
    Result := false;

    try
      dmSQL.Query('select OBRACUN_SOBE from PROSTOR '+
                  'where VRSTA_PROSTORA=0'+
                   ' and OBRAT_ID='+IntToStr(Obrat) +
                   ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('OBRACUN_SOBE').AsString <> '';             { soba je oznaèena za obraèun }

      if Result then begin
        Result := false;
        dmSQL.Query('select * from ZAKUP '+
                    'where OBRAT_ID='+IntToStr(Obrat) +
                     ' and PROSTOR_ID='+IntToStr(Soba)+
                     ' and DATUM_OD <= '+FormatSQLDate(DatumOd)+
                     ' and DATUM_DO > '+FormatSQLDate(DatumOd), 'dbRecepc');
        if not dmSQL.Prazno then
          if (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = Soba) then
            Result := true;                                                        { soba je v zakupu - izloèi }
      end;
    except
    end;
  end;

begin
  Result := false;
  DatumOd := Int(DatumOd);
  DatumDo := Int(DatumDo) - 1;

  if DatumOd > DatumDo then begin Result:=true; Exit; end;

  Tip_S := Tip;
  Tip_T := Tip;

  if (TP_najem_prm<>0) AND IzlociSoboIzZasedenosti(Soba) then
    Tip_T := Tip_T + TP_najem_prm;

  Kljuc_Od_S := PostaviKljucnoPolje(Obrat, Tip_S, Soba, DatumOd);
  Kljuc_Do_S := PostaviKljucnoPolje(Obrat, Tip_S, Soba, DatumDo);

  Kljuc_Od_T := PostaviKljucnoPolje(Obrat, Tip_T, 0, DatumOd);
  Kljuc_Do_T := PostaviKljucnoPolje(Obrat, Tip_T, 0, DatumDo);

  with dmProstori do begin
    OK := PodatkiObstajajo(Kljuc_Od_S,Kljuc_Do_S,Obrat,Tip_S,Soba,DatumOd,DatumDo);
    if OK then
      OK := PodatkiObstajajo(Kljuc_Od_T,Kljuc_Do_T,Obrat,Tip_T,0,DatumOd,DatumDo);

    if OK then begin
      Result := true;

      OdpriSobo;
      OdpriTip;

      while not sqlInverti.EOF do begin

        PostaviInvert;

        sqlInverti.Next;
      end;
      sqlInverti.Close;
      sqlInverti_tip.Close;
    end
    else begin
      Tekst := PrevedenTekst('Želene kapacitete ne obstajajo!') +
               '   ' +NazivSTR_MEST(Obrat)+
               ', Tip: '+IntToStr(Tip)+
               ', Soba: '+IntToStr(Soba)+
               ', ' + DateToStr(DatumOd) + ' - ' + DateToStr(DatumDo);

      if AvtomatskiObracun_prm then
        dmKronologija.VpisiKronologijo(Obrat,AppGlob.Uporabnik,Now, Tekst)
      else
        MessageDlg(Tekst,mterror, [mbOk], 0);
    end;
  end;
end;

{-------------------------------------------------------}

procedure ObdelajZased_obrat(Obrat,Tip,TipG  : LongInt;
                             DatumOd,DatumDo : TDateTime;
                             Koliko : LongInt;
                             var Kapaciteta : LongInt;
                             var Zasedeno : boolean);
var
  Pozor : boolean;

  procedure PrikaziPozor;
  var
    Tekst : string;
    O, TP, TG, D, Z, R : string;
    NacObrac,vrstacenik:integer;
  begin
    O  := 'Obrat: '+{IntToStr(Obrat)+' '+}NazivSTR_MEST(Obrat)+' ';
    TP := 'Tip prostor: '+IntToStr(Tip)+' ';
    TG := 'Tip gosta: '+IntToStr(TipG)+' '+NazivTipaGosta(TipG, NacObrac,vrstacenik)+' ';
    D  := 'Datum ' +DateToStr(dmProstori.sqlZased_obrat['DATUM'])+' ';
    Z  := 'Rezervirane kapacitete: '+IntToStr(dmProstori.sqlZased_obratKOLIKO_S.AsInteger + Koliko)+' ';
    R  := 'Razpoložljive kapacitete: '+IntToStr(dmProstori.sqlZased_obratPROCENT.AsInteger);
//    Z  := 'Želeno: '+IntToStr(dmProstori.sqlZased_obrat['USED'] + Koliko)+' ';
//    R  := 'Razpoložljivo: '+IntToStr(dmProstori.sqlZased_obrat['KORIG_KAP']);

    Tekst := 'PREBUKIRANJE! ' + O + {TP +} TG + D + Z + R;
    dmKronologija.VpisiKronologijo(Obrat,AppGlob.Uporabnik,Now, Tekst);

    if dmProstori.sqlZased_obratTEKST.AsString<>'' then
      Tekst := dmProstori.sqlZased_obratTEKST.AsString
    else
      Tekst := 'V želenem obdobju so kapacitete prebukirane!';

    Tekst := Tekst + #13#10#13#10 +
             O  + #13#10 +
//             TP + #13#10 +
             TG + #13#10 +
             D  + #13#10#13#10 +
             Z  + #13#10 +
             R;
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
  end;


begin
//        sqlZased_obrat.Close;
//        sqlZased_obrat.paramByName('Obrat').AsInteger := Obrat;
//        sqlZased_obrat.paramByName('Datum').AsDateTime := DatumOd;
//        sqlZased_obrat.paramByName('DatumDo').AsDateTime := DatumDo;
//        //sqlZased_obrat.ParamByName('TipP').AsInteger := 0 {Tip};
//        sqlZased_obrat.ParamByName('TP').AsInteger := Tip;
//        sqlZased_obrat.ParamByName('TG').AsInteger := TipG; // Tip_TIP_GOSTA_ID
//        sqlZased_obrat.ParamByName('Zakup_prm').AsInteger := Ord(ObdelajZakup_prm);
//        sqlZased_obrat.Open;

  with dmProstori do begin
    sqlZased_obrat.Close;
    sqlZased_obrat.paramByName('Obrat').AsInteger := Obrat;
    sqlZased_obrat.paramByName('DOd').AsDateTime := DatumOd;
    sqlZased_obrat.paramByName('DDo').AsDateTime := DatumDo;
    sqlZased_obrat.paramByName('Danes').AsDateTime := Date;
    sqlZased_obrat.ParamByName('Zakup_prm').AsInteger := Ord(false); //  19.06.2019 Ord(ObdelajZakup_prm);
    sqlZased_obrat.Open;

    Pozor := false;
    Zasedeno := false;
    Kapaciteta := sqlZased_obratKAPACITETA.AsInteger;

    while (not sqlZased_obrat.EOF) AND (not Zasedeno) do begin

//      if sqlZased_obrat['USED'] > MaxUsed then
//        MaxUsed := sqlZased_obrat['USED'];

      if not Zasedeno then
        Zasedeno := (sqlZased_obrat['USED']+Koliko > sqlZased_obrat['KAPACITETA']);


      //if not Zasedeno then begin      // 19.06.2019 opozorilo je vedno, tudi ko so kapacitete zasedene
//            Zasedeno := sqlZased_obratKOLIKO_S.AsInteger + Koliko > sqlZased_obratPROCENT.AsInteger ;
        if (sqlZased_obratKOLIKO_S.AsInteger + Koliko > sqlZased_obratPROCENT.AsInteger) AND (not Pozor) then begin
          PrikaziPozor;
          Pozor := true;
        end;

      //end;

      sqlZased_obrat.Next;
    end;

    sqlZased_obrat.Close;
  end;
end;

function Invert_Prosto(Obrat, Vrsta, Tip, Soba, TipG : LongInt;
                       DatumOd, DatumDo : TDateTime;
                       Operacija, Koliko, M_Z : LongInt;
                       var Napaka, Prosto_L : LongInt) : boolean;
begin
  Result := Invert_Prosto(Obrat, Vrsta, Tip, Soba, TipG,
                          DatumOd, DatumDo,
                          Operacija, Koliko, M_Z,
                          Napaka, Prosto_L, True);
end;

function Invert_Prosto(Obrat, Vrsta, Tip, Soba, TipG : LongInt;
                       DatumOd, DatumDo : TDateTime;
                       Operacija, Koliko, M_Z : LongInt;
                       var Napaka, Prosto_L : LongInt; dovoliPrebukiranje: Boolean) : boolean;
var
  Kljuc_Od,Kljuc_Do : Extended;
  Zasedeno,SobaUsed,ZasedM_Z, Pozor : boolean;
  MaxUsed, Kapaciteta : LongInt;
  Tekst : string;

  procedure KontrolirajZasedenost;
  var
    Used,Used_L : LongInt;
  begin
    with dmProstori do
      if (Soba<>0) OR (not LEZIprm) then begin  {zasedenost sobe; ni lezisc}

        Used := sqlInvr_Zased['ZASEDENO']+sqlInvr_Zased['REZERVIRANO']+sqlInvr_Zased['POTRJENO'];

        if Used > MaxUsed then
          MaxUsed := Used;

        if not Zasedeno then
          Zasedeno := (Used+Koliko > sqlInvr_Zased['KAPACITETA']);

      end

      else begin                                {zasedenost tipa}
        Used   := sqlInvr_Zased['ZASEDENO'] +
                  ((sqlInvr_Zased['ZASEDENO_M']+sqlInvr_Zased['ZASEDENO_Z']) DIV sqlInvr_Zased['KAPACITETA_L']) +
                  sqlInvr_Zased['REZERVIRANO'] +
                  ((sqlInvr_Zased['REZERVIRANO_M']+sqlInvr_Zased['REZERVIRANO_Z']) DIV sqlInvr_Zased['KAPACITETA_L']) +
                  sqlInvr_Zased['POTRJENO'] +
                  ((sqlInvr_Zased['POTRJENO_M']+sqlInvr_Zased['POTRJENO_Z']) DIV sqlInvr_Zased['KAPACITETA_L']);

        Used_L := ((sqlInvr_Zased['ZASEDENO_M']+sqlInvr_Zased['ZASEDENO_Z']) MOD sqlInvr_Zased['KAPACITETA_L']) +
                  ((sqlInvr_Zased['REZERVIRANO_M']+sqlInvr_Zased['REZERVIRANO_Z']) MOD sqlInvr_Zased['KAPACITETA_L']) +
                  ((sqlInvr_Zased['POTRJENO_M']+sqlInvr_Zased['POTRJENO_Z']) MOD sqlInvr_Zased['KAPACITETA_L']);

        if (Used_L>0) AND (Used<(sqlInvr_Zased['KAPACITETA']-1)) then begin
          Inc(Used);
          Used_L:=0;
        end;

        if Used > MaxUsed then
          MaxUsed := Used;

        if (sqlInvr_Zased['KAPACITETA_L']-Used_L) < Prosto_L then
          Prosto_L := sqlInvr_Zased['KAPACITETA_L']-Used_L;


        if not Zasedeno then
          Zasedeno := (Used+Koliko > sqlInvr_Zased['KAPACITETA']);
      end;
  end;

  procedure OdpriSobo;
  var
    klj_do,klj_od:string[15];
  begin
    with dmProstori do begin
      str(Kljuc_Od:15:0,klj_od);
      str(Kljuc_Do:15:0,klj_do);

      sqlInvr_Zased.Close;
      sqlInvr_Zased.paramByName('KljOd').AsExtended:=Kljuc_Od;
      sqlInvr_Zased.paramByName('KljDo').AsExtended:=Kljuc_Do;
      sqlInvr_Zased.Open;
    end;
  end;

  procedure PreveriZakupe(TipP : integer);
  var
    Zakup : LongInt;
  begin
    with dmProstori do
      try
        sqlZakup.Close;
        sqlZakup.paramByName('Obrat').AsInteger := Obrat;
        sqlZakup.ParamByName('TipP_inv').AsInteger := Tip;
        sqlZakup.ParamByName('TipP').AsInteger := TipP;
        sqlZakup.paramByName('Datum').AsDateTime := DatumOd;
        sqlZakup.paramByName('DatumDo').AsDateTime := DatumDo;
        sqlZakup.Open;

        if not (sqlZakup.EOF AND sqlZakup.BOF) then begin
          Zakup := sqlZakupKOLIKO.AsInteger;
          MaxUsed := MaxUsed + Zakup;

          Zasedeno := (MaxUsed+Koliko > sqlInvr_Zased['KAPACITETA']);
        end;
        sqlZakup.Close;
      except
      end;
  end;

begin
  Result := false;
  Pozor := false;
  Zasedeno := false;
  Napaka := 0;
  SobaUsed := false;
  MaxUsed := 0;
  Prosto_L := 0;
  DatumOd := Int(DatumOd);
  DatumDo := Int(DatumDo) - 1;

  if DatumOd > DatumDo then begin Result:=true; Exit; end;

  Kljuc_Od := PostaviKljucnoPolje(Obrat, Tip, Soba, DatumOd);
  Kljuc_Do := PostaviKljucnoPolje(Obrat, Tip, Soba, DatumDo);

  with dmProstori do
    if PodatkiObstajajo(Kljuc_Od,Kljuc_Do,Obrat,Tip,Soba,DatumOd,DatumDo) then begin

      if (Soba = 0) AND ProsteKapaciteteObrat_prm AND (TipG <> 0) AND (TipG <> TG_Individual_prm) AND (not JeRazbij) then begin

        ObdelajZased_obrat(Obrat,Tip,TipG,DatumOd,DatumDo,Koliko, Kapaciteta,Zasedeno);

      end
      else begin
        OdpriSobo;

        Kapaciteta := sqlInvr_ZasedKAPACITETA.AsInteger;
        Prosto_L := sqlInvr_ZasedKAPACITETA_L.AsInteger;

        while (not sqlInvr_Zased.EOF) AND (not Zasedeno) do begin

          KontrolirajZasedenost;
          if not SobaUsed then
            SobaUsed := (Soba <> 0) AND
                        ((sqlInvr_Zased['ZASEDENO'] > 0) OR
                         (sqlInvr_Zased['REZERVIRANO'] > 0) OR
                         (sqlInvr_Zased['POTRJENO'] > 0));         {je ze v sobi}

          sqlInvr_Zased.Next;
        end;

        if (not Zasedeno) AND (Soba = 0) AND (ObdelajZakup_prm) then
          PreveriZakupe(Tip);

//      !!! PreveriBlokiraneSobe  16.01.2026!!!

        if (not Zasedeno) AND (Soba = 0) AND (StopPrebukiranRez_prm<>0) then begin
          if (StopPrebukiranRez_prm > 100) AND Glob_PrebukiranjeRez then
            Zasedeno := (MaxUsed+Koliko) > (sqlInvr_Zased['KAPACITETA'] * StopPrebukiranRez_prm / 100)
          else if (StopPrebukiranRez_prm < 100) AND (not Glob_PrebukiranjeRez) then
            Zasedeno := (MaxUsed+Koliko) > (sqlInvr_Zased['KAPACITETA'] * StopPrebukiranRez_prm / 100);
        end;
      end;

      if Zasedeno then begin
        Napaka := 2;

//        if (Soba = 0) AND ProsteKapaciteteObrat_prm AND (not JeRazbij) then begin
//          Result := true;
//        end
//
//        else
        if Soba <> 0 then 
        begin

          if Prevedi_prm then
            Result := SporociloPotrdi_1(PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je puno zauzeta. Dali èeš dodati na dodatni ležaj?'))
          else begin
            if Recepcija_prm='HIT' then begin
              if Operacija=0 then
                Result := not SporociloPotrdi_1(PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je polno rezervirana ( FIZIÈNA REZERVACIJA ).   PREKINI PRISELITEV NA DODATNO LEŽIŠÈE?'))
              else
                Result := not SporociloPotrdi_1(PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je polno zasedena ali rezervirana. PREKINI PRISELITEV NA DODATNO LEŽIŠÈE?'));
            end
            else begin
              if dovoliPrebukiranje then
              begin
                if Operacija=0 then
                  Result := SporociloPotrdi_1(PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je polno rezervirana ( FIZIÈNA REZERVACIJA ).   PRISELITEV NA DODATNO LEŽIŠÈE?'))
                else
                  Result := SporociloPotrdi_1(PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je polno zasedena ali rezervirana. PRISELITEV NA DODATNO LEŽIŠÈE?'));
              end;
            end;
          end;
        end

        else begin
          if AppGlob.PrivilegijGlob_S_OK AND Glob_PrebukiranjeRez then 
          begin
            if dovoliPrebukiranje then
            begin
              if Koliko > Kapaciteta then begin
                {if Prevedi_prm then
                  SplosnaNapaka('Željene kapacitete ne postoje!')
                else
                  SplosnaNapaka('Želeno število kapacitet ne obstaja!');
                Result := false;}

                if Prevedi_prm then
                  Result := SporociloPotrdi('Željene kapacitete ne postoje! PREBUKIRANJE?')
                else
                  Result := SporociloPotrdi('Želeno število kapacitet ne obstaja! PREBUKIRANJE?');
              end
              else begin
                if Prevedi_prm then
                  Result := SporociloPotrdi('Kapacitete su zauzete! PREBUKIRANJE?')
                else
                  Result := SporociloPotrdi('V želenem obdobju so kapacitete zasedene ali rezervirane! PREBUKIRANJE?');
              end;
            end;
          end
          else begin
            Result := false;
            if Prevedi_prm then
              SplosnaNapaka('Kapacitete su zauzete! PREBUKIRANJE NIJE DOZVOLJENO!')
            else
              SplosnaNapaka('V želenem obdobju so kapacitete zasedene ali rezervirane! PREBUKIRANJE NI DOVOLJENO!');
          end;
        end;
      end

      else if (not Zasedeno) AND SobaUsed then begin
        Napaka := 1;                     { je ze v sobi - priselitev }
        if Prevedi_prm then
          Result := SporociloPotrdi_1(PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je delomièno zauzeta. PRISELJAVANJE?'))
        else begin
          if Recepcija_prm='HIT' then begin
            if Operacija=0 then
              Result := not SporociloPotrdi_1(PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je delno rezervirana ( FIZIÈNA REZERVACIJA ).   PREKINI PRISELITEV?'))
            else
              Result := not SporociloPotrdi_1(PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je delno zasedena ali rezervirana. PREKINI PRISELITEV?'));
          end
          else begin
            if dovoliPrebukiranje then
            begin
              if Operacija=0 then
                Result := SporociloPotrdi_1(PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je delno rezervirana ( FIZIÈNA REZERVACIJA ).   PRISELITEV?'))
              else
                Result := SporociloPotrdi_1(PrevedenTekst('Soba ')+IntToStr(Soba)+PrevedenTekst(' je delno zasedena ali rezervirana. PRISELITEV?'));
            end;
          end;
        end;
      end

      else
        Result := true;

      sqlInvr_Zased.Close;
    end
    else begin
      Tekst := PrevedenTekst('Želene kapacitete ne obstajajo!') +
               '   ' +NazivSTR_MEST(Obrat)+
               ', Tip: '+IntToStr(Tip)+
               ', Soba: '+IntToStr(Soba)+
               ', ' + DateToStr(DatumOd) + ' - ' + DateToStr(DatumDo);

      if AvtomatskiObracun_prm then
        dmKronologija.VpisiKronologijo(Obrat,AppGlob.Uporabnik,Now, Tekst)
      else
        MessageDlg(Tekst,mterror, [mbOk], 0);
    end;
end;


function Zakup_Prosto(Obrat, Tip, Pog : LongInt;
                      DatumOd, DatumDo : TDateTime;
                      Koliko : LongInt; Pozor : boolean) : integer;
begin
  Result := 0;
  with dmProstori do
    try
      sqlZakupPog.Close;
      sqlZakupPog.paramByName('Obrat').AsInteger := Obrat;
      sqlZakupPog.ParamByName('TipP').AsInteger := Tip;
      sqlZakupPog.paramByName('Datum').AsDateTime := DatumOd;
      sqlZakupPog.paramByName('DatumDo').AsDateTime := DatumDo-1;
      sqlZakupPog.paramByName('Pog').AsInteger := Pog;
      sqlZakupPog.Open;

      if (not (sqlZakupPog.EOF AND sqlZakupPog.BOF)) AND  (sqlZakupPogKOLIKO_Z.AsInteger<>0) then begin

        if (Koliko > sqlZakupPogKOLIKO.AsInteger) OR (sqlZakupPogKOLIKO_ZT.AsInteger=0) then begin
          if (not AppGlob.PrivilegijGlob_S_OK) OR
             (StopPrebukiranZakup_prm AND (Pozor OR (sqlZakupPogKOLIKO_ZT.AsInteger=0))) then begin
            if Prevedi_prm then
              SplosnaNapaka('Zakupi su zauzeti! PREBUKIRANJE NIJE DOZVOLJENO!')
            else
              SplosnaNapaka('Presežena je vrednost zakupa! PREBUKIRANJE NI DOVOLJENO!');
            Result := 2;  { presežen zakup - prebukiranje }
          end
          else begin
            if SporociloPotrdi('Presežena je vrednost zakupa! PREBUKIRANJE?') then
              Result := 1  { presežen zakup - napaka }
            else
              Result := 2;  { presežen zakup - prebukiranje }
          end;

      (*    if AppGlob.PrivilegijGlob_S_OK AND ((not StopPrebukiranZakup_prm) OR (not Pozor) OR (sqlZakupPogKOLIKO_ZT.AsInteger>0)) then begin
            if SporociloPotrdi('Presežena je vrednost zakupa! PREBUKIRANJE?') then
              Result := 1  { presežen zakup - napaka }
            else
              Result := 2;  { presežen zakup - prebukiranje }
          end
          else begin
            if Prevedi_prm then
              SplosnaNapaka('Zakupi su zauzeti! PREBUKIRANJE NIJE DOZVOLJENO!')
            else
              SplosnaNapaka('Presežena je vrednost zakupa! PREBUKIRANJE NI DOVOLJENO!');
            Result := 2;  { presežen zakup - prebukiranje }
          end;  *)

        end
        else
          Result := 1;  { še razpoložljiv zakup }
      end;
      sqlZakupPog.Close;
    except
    end;
end;

{-------------------------------------------------------}

function Invert_KontrolaProsto(Obrat, Vrsta, Tip, Soba : LongInt;
                               DatumOd, DatumDo : TDateTime;
                               Operacija, Koliko, M_Z : LongInt;
                               var Napaka, Prosto_L : LongInt) : boolean;
var
  Kljuc_Od,Kljuc_Do : Extended;
  Zasedeno,SobaUsed,ZasedM_Z : boolean;

  procedure KontrolirajZasedenost;
  var
    Used,Used_L : LongInt;
  begin
    with dmProstori do
      if (Soba<>0) OR (not LEZIprm) then begin  {zasedenost sobe; ni lezisc}
        if not Zasedeno then
          Zasedeno := (sqlInvr_Zased['ZASEDENO']{+sqlInvr_Zased['REZERVIRANO']+sqlInvr_Zased['POTRJENO']}+Koliko >
                       sqlInvr_Zased['KAPACITETA']);
      end

      else begin                                {zasedenost tipa}
        Used   := sqlInvr_Zased['ZASEDENO'] +
                  ((sqlInvr_Zased['ZASEDENO_M']+sqlInvr_Zased['ZASEDENO_Z']) DIV sqlInvr_Zased['KAPACITETA_L']) {+
                  sqlInvr_Zased['REZERVIRANO'] +
                  ((sqlInvr_Zased['REZERVIRANO_M']+sqlInvr_Zased['REZERVIRANO_Z']) DIV sqlInvr_Zased['KAPACITETA_L']) +
                  sqlInvr_Zased['POTRJENO'] +
                  ((sqlInvr_Zased['POTRJENO_M']+sqlInvr_Zased['POTRJENO_Z']) DIV sqlInvr_Zased['KAPACITETA_L'])};

        Used_L := ((sqlInvr_Zased['ZASEDENO_M']+sqlInvr_Zased['ZASEDENO_Z']) MOD sqlInvr_Zased['KAPACITETA_L']) {+
                  ((sqlInvr_Zased['REZERVIRANO_M']+sqlInvr_Zased['REZERVIRANO_Z']) MOD sqlInvr_Zased['KAPACITETA_L']) +
                  ((sqlInvr_Zased['POTRJENO_M']+sqlInvr_Zased['POTRJENO_Z']) MOD sqlInvr_Zased['KAPACITETA_L'])};

        if (Used_L>0) AND (Used<(sqlInvr_Zased['KAPACITETA']-1)) then begin
          Inc(Used);
          Used_L:=0;
        end;

        if (sqlInvr_Zased['KAPACITETA_L']-Used_L) < Prosto_L then
          Prosto_L := sqlInvr_Zased['KAPACITETA_L']-Used_L;


        if not Zasedeno then
          Zasedeno := (Used+Koliko > sqlInvr_Zased['KAPACITETA']);
      end;
  end;

  procedure OdpriSobo;
  var
    klj_do,klj_od:string[15];
  begin
    with dmProstori do begin
      str(Kljuc_Od:15:0,klj_od);
      str(Kljuc_Do:15:0,klj_do);

      sqlInvr_Zased.Close;
      sqlInvr_Zased.paramByName('KljOd').AsExtended:=Kljuc_Od;
      sqlInvr_Zased.paramByName('KljDo').AsExtended:=Kljuc_Do;
      sqlInvr_Zased.Open;
    end;
  end;

begin
  Result := false;
  Zasedeno := false;
  Napaka := 0;
  SobaUsed := false;
  Prosto_L := 0;
  DatumOd := Int(DatumOd);
  DatumDo := Int(DatumDo) - 1;

  if DatumOd > DatumDo then begin Result:=true; Exit; end;

  Kljuc_Od := PostaviKljucnoPolje(Obrat, Tip, Soba, DatumOd);
  Kljuc_Do := PostaviKljucnoPolje(Obrat, Tip, Soba, DatumDo);

  with dmProstori do
    if PodatkiObstajajo(Kljuc_Od,Kljuc_Do,Obrat,Tip,Soba,DatumOd,DatumDo) then begin

      OdpriSobo;

      Prosto_L := sqlInvr_ZasedKAPACITETA_L.AsInteger;

      while (not sqlInvr_Zased.EOF) AND (not Zasedeno) do begin

        KontrolirajZasedenost;
        if not SobaUsed then
          SobaUsed := (Soba <> 0) AND
                      ((sqlInvr_Zased['ZASEDENO'] > 0) {OR
                       (sqlInvr_Zased['REZERVIRANO'] > 0) OR
                       (sqlInvr_Zased['POTRJENO'] > 0)});         {je ze v sobi}

        sqlInvr_Zased.Next;
      end;

      if Zasedeno then begin
        Napaka := 2;
      end

      else if (not Zasedeno) AND SobaUsed then begin
        Napaka := 1;                     { je ze v sobi - priselitev }
      end

      else
        Result := true;

      sqlInvr_Zased.Close;
    end;
end;

{-------------------------------------------------------}

procedure PostaviStatusSobe(Obrat, Vrsta, Soba, Status : LongInt; Odjava : boolean);
var sqlStatusQuery : TFDQuery;
begin
  with dmProstori do begin
    try
      if Odjava AND (Status=StatusSobeOdjava_prm) AND ((CheckPTT_prm=2) OR PYTVStatusSobe) then begin
        dmSQL.Query('select STATUS from TELPRIJ '+
                    'where OPERACIJA=99'+
                     ' and OBRAT_ID='+IntToStr(Obrat)+
                     ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
        if not dmSQL.Prazno then begin
          Status := dmSQL.SQL.FieldByName('STATUS').AsInteger;
          dmSQL.Exec('delete from TELPRIJ '+
                     'where OPERACIJA=99'+
                      ' and OBRAT_ID='+IntToStr(Obrat)+
                      ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
        end;
      end;
    except
    end;

    try
      sqlStatusQuery := TFDQuery.Create(nil);
      sqlStatusQuery.ConnectionName := 'DBRECEPC';

      if Zasedena_StatusSobe_prm AND (Status=1) then   { zasedi }
      begin
        sqlStatusQuery.sql.add(KonvertSQL.Prevedi_SQL(
                              'update PROSTOR set STATUS_PROSTOR = 1 ' +
                                               ', STATUS_Z = decode(STATUS_PROSTOR,0,1,STATUS_Z) ' +
                             ' where OBRAT_ID = '+ IntToStr(Obrat) + ' and ' +
                                    'VRSTA_PROSTORA = '+ IntToStr(Vrsta) + ' and ' +
                                    'PROSTOR_ID = '+ IntToStr(Soba)))
      end
      else
      begin
        sqlStatusQuery.sql.add('update PROSTOR set STATUS_PROSTOR = ' + IntToStr(Status) +
                                               ', STATUS_Z = ' + IntToStr(Status) +
                             ' where OBRAT_ID = '+ IntToStr(Obrat) + ' and ' +
                                    'VRSTA_PROSTORA = '+ IntToStr(Vrsta) + ' and ' +
                                    'PROSTOR_ID = '+ IntToStr(Soba));
      end;

      sqlStatusQuery.ExecSQL;
      sqlStatusQuery.Close;
      sqlStatusQuery.Free;

      if (Status=StatusSobeOdjava_prm) then
        OdjavaSobe_Kartice(Obrat, Soba);
    except
    end;
  end;
end;


{-------------------------------------------------------------------------------------}
{--------------------- obdelava invertov kreditorjev -------------------}

function PostaviKljucnoPolje_Kred(Podrocje, Dokument, Dolocilo : LongInt; Datum : TDateTime) : Double;
begin
  if Datum > dmProstori.MejniDatum then
    Datum := Int(Datum) - Int(dmProstori.MejniDatum)
  else
    Datum := 0;

  Result := (Podrocje * 10000000000000.0) +
            (Dokument * 1000000.0       ) +
            (Dolocilo * 10000.0         ) +
             Datum;
end;

{-------------------------------------------------------------------------------------}

function InvertKred_Zasedi(Obrat, Podrocje,Pogodba,Dokument,Dolocilo, Tip, Partner : LongInt;
                           DatumOd, DatumDo : TDateTime;
                           Oznaka : string;
                           KolikoS,KolikoO : LongInt) : boolean;
var
  Datum : TDateTime;
  I_dni,I : LongInt;
  KljucPolje : Double;
  Stavek, KljucStr : string;

  procedure ZmanjsajZakup;
  var
    Podrocje : LongInt;
    KljucPolje_od,KljucPolje_do : Double;
    KljucStr_od,KljucStr_do : string;
  begin
    Podrocje := 0;
    if Obrat > 9 then
      Podrocje := (Obrat mod 10) * 10 + Podrocje
    else
      Podrocje := Obrat * 10 + Podrocje;

    KljucPolje_od := PostaviKljucnoPolje_Kred(Podrocje, Pogodba, Tip, DatumOd);
    KljucPolje_do := PostaviKljucnoPolje_Kred(Podrocje, Pogodba, Tip, DatumDo-1);
    str(KljucPolje_od:15:0,KljucStr_od);
    str(KljucPolje_do:15:0,KljucStr_do);

    with dmProstori do begin
      try
        Stavek := 'update INVERT_KRED set KOLIKO_S='+
                  'decode(sign(KOLIKO_S-'+IntToStr(KolikoS)+'),1,KOLIKO_S-'+IntToStr(KolikoS)+',0) '+
                  'where KLJUCNO_POLJE>=' + KljucStr_od +
                   ' and KLJUCNO_POLJE<=' + KljucStr_do;

        sqlInvertKred.close;
        sqlInvertKred.sql.clear;
        sqlInvertKred.sql.add(Stavek);
        sqlInvertKred.execSQL;
      except
      end;
    end;
  end;

begin
  Result := false;

  if Pogodba<>0 then
    ZmanjsajZakup;

  Datum := DatumOd;
  KljucPolje := PostaviKljucnoPolje_Kred(Podrocje, Dokument, Dolocilo, Datum);
  I_dni := Trunc(DatumDo) - Trunc(DatumOd);

  for I:=1 to I_dni do begin

    with dmProstori do begin
      try
        str(KljucPolje:15:0,KljucStr);

        Stavek := 'insert into INVERT_KRED ' +
                             '(KLJUCNO_POLJE,OBRAT_ID,PARTNER_ID,TIP_PROSTOR_ID,'+
                              'OZNAKA,DATUM,KOLIKO_S,KOLIKO_O) ' +
                  'values ('+KljucStr+',' +
                             IntToStr(Obrat)+','+
                             IntToStr(Partner)+','+
                             IntToStr(Tip)+','+
                             #39+Oznaka+#39+',' +
                             FormatSQLDate(Datum)+',' +
                             IntToStr(KolikoS)+','+
                             IntToStr(KolikoO)+')';

        sqlInvertKred.close;
        sqlInvertKred.sql.clear;
        sqlInvertKred.sql.add(Stavek);
        sqlInvertKred.execSQL;
      except
      end;
    end;

    Datum := Datum + 1;
    KljucPolje := KljucPolje + 1;
  end;

  Result := true;
end;

function InvertKred_ZasediZakup(Obrat, Podrocje,Dokument,Dolocilo, Tip, Partner : LongInt;
                                DatumOd, DatumDo,DatumOpcija : TDateTime;
                                Oznaka : string;
                                KolikoS,KolikoO : LongInt) : boolean;
var
  Datum : TDateTime;
  I_dni,I : LongInt;
  K_S,K_O,K_Z : LongInt;
  KljucPolje : Double;
  Stavek, KljucStr : string;
begin
  Result := false;

  if Obrat > 9 then
    Podrocje := (Obrat mod 10) * 10 + Podrocje
  else
    Podrocje := Obrat * 10 + Podrocje;

  K_S := 0;
  K_O := 0;
  K_Z := KolikoS;

  Datum := DatumOd;
  KljucPolje := PostaviKljucnoPolje_Kred(Podrocje, Dokument, Dolocilo, Datum);
  I_dni := Trunc(DatumDo) - Trunc(DatumOd);

  for I:=1 to I_dni do begin

    with dmProstori do begin
      try
        str(KljucPolje:15:0,KljucStr);

        if DatumOpcija <= Datum then begin
          K_S := KolikoS;
          K_O := KolikoO;
        end
        else begin
          K_S := 0;
          K_O := 0;
        end;


        Stavek := 'insert into INVERT_KRED ' +
                             '(KLJUCNO_POLJE,OBRAT_ID,PARTNER_ID,TIP_PROSTOR_ID,'+
                              'OZNAKA,DATUM,KOLIKO_S,KOLIKO_O,ZAKUP) ' +
                  'values ('+KljucStr+',' +
                             IntToStr(Obrat)+','+
                             IntToStr(Partner)+','+
                             IntToStr(Tip)+','+
                             #39+Oznaka+#39+',' +
                             FormatSQLDate(Datum)+',' +
                             IntToStr(K_S)+','+
                             IntToStr(K_O)+','+
                             IntToStr(K_Z)+')';

        sqlInvertKred.close;
        sqlInvertKred.sql.clear;
        sqlInvertKred.sql.add(Stavek);
        sqlInvertKred.execSQL;
      except
      end;
    end;

    Datum := Datum + 1;
    KljucPolje := KljucPolje + 1;
  end;

  Result := true;
end;

function InvertKred_ZasediOcenoAlotma(Obrat, Podrocje,Dokument,Dolocilo, Tip, Partner : LongInt;
                                      DatumOd, DatumDo : TDateTime;
                                      Oznaka : string;
                                      KolikoS,KolikoO : LongInt) : boolean;
var
  Datum : TDateTime;
  I_dni,I : LongInt;
  KljucPolje : Double;
  Stavek, KljucStr : string;
begin
  Result := false;

  if Obrat > 9 then
    Podrocje := (Obrat mod 10) * 10 + Podrocje
  else
    Podrocje := Obrat * 10 + Podrocje;

  Datum := DatumOd;
  KljucPolje := PostaviKljucnoPolje_Kred(Podrocje, Dokument, Dolocilo, Datum);
  I_dni := Trunc(DatumDo) - Trunc(DatumOd);

  for I:=1 to I_dni do begin

    with dmProstori do begin
      try
        str(KljucPolje:15:0,KljucStr);

        Stavek := 'insert into INVERT_KRED ' +
                             '(KLJUCNO_POLJE,OBRAT_ID,PARTNER_ID,TIP_PROSTOR_ID,'+
                              'OZNAKA,DATUM,KOLIKO_S,KOLIKO_O) ' +
                  'values ('+KljucStr+',' +
                             IntToStr(Obrat)+','+
                             IntToStr(Partner)+','+
                             IntToStr(Tip)+','+
                             #39+Oznaka+#39+',' +
                             FormatSQLDate(Datum)+',' +
                             IntToStr(KolikoS)+','+
                             IntToStr(KolikoO)+')';

        sqlInvertKred.close;
        sqlInvertKred.sql.clear;
        sqlInvertKred.sql.add(Stavek);
        sqlInvertKred.execSQL;
      except
      end;
    end;

    Datum := Datum + 1;
    KljucPolje := KljucPolje + 1;
  end;

  Result := true;
end;

(*procedure NapolniInverteKreditorjev(Tekoci_Obrat : Integer);
var
  StatusRez : String;
  PogodbaRez : Integer;
  ZacetniDatum : TDateTime;

  procedure PodajStatusRezervacije(Rez : Integer; var Status : string; var Pogodba : integer);
  begin
    Status := 'N';
    Pogodba := 0;

    dmSQL.Query('select STATUS,POGODBA_ID from REZERVACIJA'+
                ' where REZERVACIJA_ID='+IntToStr(Rez), 'dbRecepc');

    if (not dmSQL.Prazno) then begin
      Status := dmSQL.SQL.FieldByName('STATUS').AsString;
      Pogodba := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
    end;
  end;

  procedure NapolniRezervacije;
  var
    DatumZac,DatumKon : TDateTime;
    KolikoS,KolikoO, M_Z : LongInt;
    NoShow_Sobe,NoShow_Osebe : LongInt;
    Oznaka : string;

    procedure Doloci_NoShow_Sobe;
    var
      modul,koristi_sob : Double;
    begin
      with dmProstori do begin
        NoShow_Osebe := sqlRezerv_dolocKOLIKO_OSEB.AsInteger -
                         sqlRezerv_dolocKORISTI_OSEB.AsInteger;

        if sqlRezerv_dolocALI_ZASEDA_LEZ.Value = 'D' then begin    { rez. lezisc }
          NoShow_Sobe := sqlRezerv_dolocKOLIKO_OSEB.AsInteger -
                         sqlRezerv_dolocKORISTI_OSEB.AsInteger;
        end

        else begin
          if sqlRezerv_dolocKORISTI_OSEB.AsInteger = 0 then        { nekorisceno }
            NoShow_Sobe := sqlRezerv_dolocKOLIKO_SOB.AsInteger

          else begin                                               { delno nekorisceno }
            if sqlRezerv_dolocKOLIKO_SOB.AsInteger <> 0 then
              modul := sqlRezerv_dolocKOLIKO_OSEB.AsInteger / sqlRezerv_dolocKOLIKO_SOB.AsInteger
            else
              modul := 0;


            if Frac(modul) > 0 then
              modul := Int(modul) + 1;

            if modul <> 0 then
              koristi_sob := sqlRezerv_dolocKORISTI_OSEB.AsInteger / modul
            else
              koristi_sob := 0;

            if Frac(koristi_sob) > 0 then
              koristi_sob := Int(koristi_sob) + 1;

            if Trunc(koristi_sob) < sqlRezerv_dolocKOLIKO_SOB.AsInteger then
              NoShow_Sobe := sqlRezerv_dolocKOLIKO_SOB.AsInteger - Trunc(koristi_sob)
            else
              NoShow_Sobe := 0;
          end;
        end;
      end;
    end;

    procedure NapolniTipProstora;
    var
      Pogodba : LongInt;
    begin
      with dmProstori do begin
        M_Z := $FF;
        if sqlRezerv_dolocALI_ZASEDA_LEZ.Value = 'D' then begin
          if sqlRezerv_dolocSPOL.Value = 'M' then
            M_Z := 0
          else
            M_Z := 1;
        end;

        Pogodba := 0;
        if PogodbaRez<>0 then begin
          Pogodba := PogodbaRez;
          Oznaka := 'A';
          {if (tblRezerv_glavaSTATUS.AsString = 'P') or
             (tblRezerv_glavaSTATUS.AsString = 'A') then
            Oznaka := 'A-P'
          else
            Oznaka := 'A-n';}
        end
        else if StatusRez = 'P' then
          Oznaka := 'P'
        else
          Oznaka := 'n';

        KolikoS := NoShow_Sobe;
        KolikoO := NoShow_Osebe;

        if sqlRezerv_doloc['DATUM_ZAC'] > ZacetniDatum then
          DatumZac := sqlRezerv_doloc['DATUM_ZAC']
        else
          DatumZac := ZacetniDatum;

        DatumKon := sqlRezerv_doloc['DATUM_KON'];

        InvertKred_Zasedi(Tekoci_Obrat, 1, Pogodba,
                          sqlRezerv_dolocREZERVACIJA_ID.AsInteger,
                          sqlRezerv_dolocDOLOCILO_ID.AsInteger,
                          sqlRezerv_dolocTIP_PROSTORA.AsInteger,
                          sqlRezerv_dolocPARTNER_ID.AsInteger,
                          DatumZac, DatumKon, Oznaka,
                          KolikoS,KolikoO);

      end;
    end;

  begin
    with dmProstori do begin
      {dmBazeROS.dbRecepcija.StartTransaction;}

      sqlRezerv_doloc.Close;
      sqlRezerv_doloc.SQL.Text := 'select REZERVACIJA_ID,DOLOCILO_ID,DATUM_ZAC,DATUM_KON,'+
                                         'PARTNER_ID,VRSTA_PROSTORA,TIP_PROSTORA,'+
                                         'STATUS,KOLIKO_SOB,KOLIKO_OSEB,KORISTI_OSEB,ALI_ZASEDA_LEZ,SPOL '+
                                  'from REZERV_DOLOCILA '+
                                  'where OBRAT_ID=:Obrat AND '+
                                        'DATUM_KON>:Datum';
      sqlRezerv_doloc.paramByName('Obrat').AsInteger:=Tekoci_Obrat;
      sqlRezerv_doloc.paramByName('Datum').AsDateTime:=ZacetniDatum;
      sqlRezerv_doloc.Open;

      while not sqlRezerv_doloc.EOF do begin

        if (sqlRezerv_dolocSTATUS.AsString <> 'S') then begin

          PodajStatusRezervacije(sqlRezerv_dolocREZERVACIJA_ID.AsInteger, StatusRez,PogodbaRez);

          NoShow_Sobe := 0;
          NoShow_Osebe := 0;
          Doloci_NoShow_Sobe;

          if NoShow_Sobe <> 0 then begin
            NapolniTipProstora;
          end;
        end;

        sqlRezerv_doloc.Next;
      end;

      {dmBazeROS.dbRecepcija.Commit;}
    end;
  end;

  procedure NapolniZakupe;
  var
    DatumZac,DatumKon,DatumZacOpcija : TDateTime;
    KolikoS,KolikoO : LongInt;
    Oznaka : string;

    procedure NapolniTipProstora;

    begin
      with dmProstori do begin
        KolikoS := sqlZakupiSTEVILO.AsInteger;
        KolikoO := sqlZakupiSTEVILO.AsInteger * 2;

        Oznaka := ' Z';

        if sqlZakupi['DATUM_OD'] > ZacetniDatum then
          DatumZac := sqlZakupi['DATUM_OD']
        else
          DatumZac := ZacetniDatum;

        if sqlZakupi['DATUM_OD'] > ZacetniDatum + sqlZakupiOPCIJA.AsInteger  then
          DatumZacOpcija := sqlZakupi['DATUM_OD']
        else
          DatumZacOpcija := ZacetniDatum + sqlZakupiOPCIJA.AsInteger;

        DatumKon := sqlZakupi['DATUM_DO']+1;

        InvertKred_ZasediZakup(Tekoci_Obrat, 0,
                               sqlZakupiPOGODBA_ID.AsInteger, sqlZakupiTIP_PROSTOR_ID.AsInteger,
                               sqlZakupiTIP_PROSTOR_ID.AsInteger,
                               sqlZakupiPARTNER_ID.AsInteger,
                               DatumZac, DatumKon, DatumZacOpcija,Oznaka,
                               KolikoS,KolikoO);

      end;
    end;

  begin
    with dmProstori do begin
      {dmBazeROS.dbRecepcija.StartTransaction;}

      sqlZakupi.Close;
      sqlZakupi.paramByName('Obrat').AsInteger:=Tekoci_Obrat;
      sqlZakupi.paramByName('Datum').AsDateTime:=ZacetniDatum;
      sqlZakupi.Open;

      while not sqlZakupi.EOF do begin

        NapolniTipProstora;

        sqlZakupi.Next;
      end;

      {dmBazeROS.dbRecepcija.Commit;}
    end;
  end;

  procedure NapolniOceneAlotma;
  var
    DatumZac,DatumKon : TDateTime;
    KolikoS,KolikoO : LongInt;
    Oznaka : string;

    procedure NapolniTipProstora;

    begin
      with dmProstori do begin
        KolikoS := sqlOcenaAlotmaSTEVILO.AsInteger;
        KolikoO := sqlOcenaAlotmaSTEVILO.AsInteger * 2;

        Oznaka := ' OA';

        if sqlOcenaAlotma['DATUM_OD'] > ZacetniDatum then
          DatumZac := sqlOcenaAlotma['DATUM_OD']
        else
          DatumZac := ZacetniDatum;

        DatumKon := sqlOcenaAlotma['DATUM_DO']+1;

        InvertKred_ZasediOcenoAlotma(Tekoci_Obrat, 2,
                                     sqlOcenaAlotmaPOGODBA_ID.AsInteger, sqlOcenaAlotmaTIP_PROSTOR_ID.AsInteger,
                                     sqlOcenaAlotmaTIP_PROSTOR_ID.AsInteger,
                                     sqlOcenaAlotmaPARTNER_ID.AsInteger,
                                     DatumZac, DatumKon, Oznaka,
                                     KolikoS,KolikoO);

      end;
    end;

  begin
    with dmProstori do begin
      {dmBazeROS.dbRecepcija.StartTransaction;}

      sqlOcenaAlotma.Close;
      sqlOcenaAlotma.paramByName('Obrat').AsInteger:=Tekoci_Obrat;
      sqlOcenaAlotma.paramByName('Datum').AsDateTime:=ZacetniDatum;
      sqlOcenaAlotma.Open;

      while not sqlOcenaAlotma.EOF do begin

        NapolniTipProstora;

        sqlOcenaAlotma.Next;
      end;

      {dmBazeROS.dbRecepcija.Commit;}
    end;
  end;

var
  D1,D2 : TDateTime;
  I : Integer;
begin
  ZacetniDatum := Date;

  D1 := ZacetniDatum;
  D2 := D1+30;

  for I:=1 to 10 do begin
    dmSQL.Exec('delete from INVERT_KRED '+
                'where DATUM>='+FormatSQLDate(D1)+
                 ' and DATUM<='+FormatSQLDate(D2)+
                 ' and OBRAT_ID='+IntToStr(Tekoci_Obrat), 'dbRecepc');
    if not MSSql then begin
      dmSQL.Exec('COMMIT', 'dbRecepc');
    end;

    D1 := D2;
    D2 := D1+30;
  end;

  dmSQL.Exec('delete from INVERT_KRED '+
              'where DATUM>='+FormatSQLDate(ZacetniDatum)+
               ' and OBRAT_ID='+IntToStr(Tekoci_Obrat), 'dbRecepc');
  if not MSSql then begin
    dmSQL.Exec('COMMIT', 'dbRecepc');
  end;

  NapolniZakupe;
  NapolniOceneAlotma;
  NapolniRezervacije;

end;  *)


end.

