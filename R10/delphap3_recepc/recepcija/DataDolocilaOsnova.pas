unit DataDolocilaOsnova;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DATAOSNOVA, DB, Provider, DBClient, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

const
  CrkeStoritve = 'ZKVN';

type
  { element seznama zasedanj }
  TElSezZas = class
    Obrat   : Integer;
    DatumOd : TDateTime;
    DatumDo : TDateTime;
    Stevilo : Integer;
    SobeOK  : Boolean;
    constructor Create(Obr:Integer;DOd,DDo:TDateTime;Kol:Integer;S_OK:boolean);
  end;

  TdmDolocilaOsnova = class(TdmOsnova)
    tblDolocila: TClientDataset;
    tblDolocilaREZERVACIJA_ID: TFloatField;
    tblDolocilaDOLOCILO_ID: TFloatField;
    tblDolocilaOBRAT_ID: TFloatField;
    tblDolocilaDATUM_ZAC: TDateTimeField;
    tblDolocilaDATUM_KON: TDateTimeField;
    tblDolocilaPARTNER_ID: TFloatField;
    tblDolocilaPOGODBA_ID: TFloatField;
    tblDolocilaGOST_ID: TFloatField;
    tblDolocilaALI_ZASEDA_LEZ: TStringField;
    tblDolocilaVRSTA_PROSTORA: TFloatField;
    tblDolocilaTIP_PROSTORA: TFloatField;
    tblDolocilaTIP_OBROK_P: TStringField;
    tblDolocilaTIP_OBROK_O: TStringField;
    tblDolocilaTIP_GOST_ID: TFloatField;
    tblDolocilaPOPUST_ID: TFloatField;
    tblDolocilaPOPUST_PROC: TFloatField;
    tblDolocilaPOPUST_ZNES: TFloatField;
    tblDolocilaPOP_VALUTA_ID: TFloatField;
    tblDolocilaAKONTACIJA: TFloatField;
    tblDolocilaAKONT_VALUTA_ID: TFloatField;
    tblDolocilaDATUM_AKONT: TDateTimeField;
    tblDolocilaTIP_PLACILO_ID: TFloatField;
    tblDolocilaKOLIKO_SOB: TFloatField;
    tblDolocilaOSEBA_ID: TFloatField;
    tblDolocilaOPOMBA: TStringField;
    tblDolocilaNAZIV_OSEBA: TStringField;
    tblDolocilaKOLIKO_OSEB: TFloatField;
    tblDolocilaKORISTI_OSEB: TFloatField;
    tblDolocilaSTATUS: TStringField;
    tblDolocilaSPOL: TStringField;
    tblDolocilaTIP_PROGRAM_ID: TFloatField;
    tblDolocilaDRZAVA_ID: TFloatField;
    tblDolocilaOBROKI: TStringField;
    tblDolocilaDATUM_UPDATE: TDateTimeField;
    tblDolocilaOPOMBA_Z: TStringField;
    tblDolocilaURA_PRIHODA: TDateTimeField;
    tblDolocilaDIETA: TStringField;
    tblDolocilaFLAMBE: TStringField;
    tblDolocilaKOLIKO_OTROK: TFloatField;
    tblDolocilaTIP_PK_ID: TFloatField;
    tblDolocilaNAC_OBR_TT: TFloatField;
    tblDolocilaSTATUS_GOSTA: TStringField;
    tblDolocilaOSEBA_ID_STAT: TFloatField;
    tblDolocilaKOLIKO_OTROK_1: TFloatField;
    tblDolocilaPOPUST_ID_1: TFloatField;
    tblDolocilaPOPUST_PROC_1: TFloatField;
    tblDolocilaKOLIKO_OTROK_2: TFloatField;
    tblDolocilaPOPUST_ID_2: TFloatField;
    tblDolocilaPOPUST_PROC_2: TFloatField;
    tblDolocilaTEL: TStringField;
    tblDolocilaFAX: TStringField;
    tblDolocilaEMAIL: TStringField;
    tblDolocilaSTATUS_D: TStringField;
    tblDolocilaDAT_OPCIJA: TDateTimeField;
    tblDolocilaPROMO_KODA: TStringField;
    tblDolocilaPOPUST_ZNES_1: TFloatField;
    tblDolocilaPOPUST_ZNES_2: TFloatField;
    tblDolocilaDATUM_1: TDateTimeField;
    tblDolocilaDATUM_2: TDateTimeField;
    tblDolocilaDATUM_3: TDateTimeField;
    sqlDDolocila: TFDQuery;
    ProviderDolocila: TDataSetProvider;
    sqlDDolocilaREZERVACIJA_ID: TFloatField;
    sqlDDolocilaDOLOCILO_ID: TFloatField;
    sqlDDolocilaOBRAT_ID: TFloatField;
    sqlDDolocilaDATUM_ZAC: TDateTimeField;
    o: TDateTimeField;
    sqlDDolocilaPARTNER_ID: TFloatField;
    sqlDDolocilaPOGODBA_ID: TFloatField;
    sqlDDolocilaGOST_ID: TFloatField;
    sqlDDolocilaNAZIV_OSEBA: TStringField;
    sqlDDolocilaALI_ZASEDA_LEZ: TStringField;
    sqlDDolocilaVRSTA_PROSTORA: TFloatField;
    sqlDDolocilaTIP_PROSTORA: TFloatField;
    sqlDDolocilaKOLIKO_SOB: TFloatField;
    sqlDDolocilaKOLIKO_OSEB: TFloatField;
    sqlDDolocilaKORISTI_OSEB: TFloatField;
    sqlDDolocilaTIP_OBROK_P: TStringField;
    sqlDDolocilaTIP_OBROK_O: TStringField;
    sqlDDolocilaTIP_GOST_ID: TFloatField;
    sqlDDolocilaPOPUST_ID: TFloatField;
    sqlDDolocilaPOPUST_PROC: TFloatField;
    sqlDDolocilaPOPUST_ZNES: TFloatField;
    sqlDDolocilaPOP_VALUTA_ID: TFloatField;
    sqlDDolocilaAKONTACIJA: TFloatField;
    sqlDDolocilaAKONT_VALUTA_ID: TFloatField;
    sqlDDolocilaDATUM_AKONT: TDateTimeField;
    sqlDDolocilaTIP_PLACILO_ID: TFloatField;
    sqlDDolocilaOSEBA_ID: TFloatField;
    sqlDDolocilaOPOMBA: TStringField;
    sqlDDolocilaSTATUS: TStringField;
    sqlDDolocilaSPOL: TStringField;
    sqlDDolocilaDATUM_UPDATE: TDateTimeField;
    sqlDDolocilaTIP_PROGRAM_ID: TFloatField;
    sqlDDolocilaDRZAVA_ID: TFloatField;
    sqlDDolocilaOBROKI: TStringField;
    sqlDDolocilaOPOMBA_Z: TStringField;
    sqlDDolocilaURA_PRIHODA: TDateTimeField;
    sqlDDolocilaDIETA: TStringField;
    sqlDDolocilaFLAMBE: TStringField;
    sqlDDolocilaKOLIKO_OTROK: TFloatField;
    sqlDDolocilaTIP_PK_ID: TFloatField;
    sqlDDolocilaNAC_OBR_TT: TFloatField;
    sqlDDolocilaSTATUS_GOSTA: TStringField;
    sqlDDolocilaKORISTI_ZDR: TFloatField;
    sqlDDolocilaOSEBA_ID_STAT: TFloatField;
    sqlDDolocilaKOLIKO_OTROK_1: TFloatField;
    sqlDDolocilaPOPUST_ID_1: TFloatField;
    sqlDDolocilaPOPUST_PROC_1: TFloatField;
    sqlDDolocilaKOLIKO_OTROK_2: TFloatField;
    sqlDDolocilaPOPUST_ID_2: TFloatField;
    sqlDDolocilaPOPUST_PROC_2: TFloatField;
    sqlDDolocilaTEL: TStringField;
    sqlDDolocilaFAX: TStringField;
    sqlDDolocilaEMAIL: TStringField;
    sqlDDolocilaSTATUS_D: TStringField;
    sqlDDolocilaDAT_OPCIJA: TDateTimeField;
    sqlDDolocilaPROMO_KODA: TStringField;
    sqlDDolocilaPOPUST_ZNES_1: TFloatField;
    sqlDDolocilaPOPUST_ZNES_2: TFloatField;
    sqlDDolocilaDATUM_1: TDateTimeField;
    sqlDDolocilaDATUM_2: TDateTimeField;
    sqlDDolocilaDATUM_3: TDateTimeField;
    sqlDDolocilaOPOMBA2: TStringField;
    sqlDDolocilaOPOMBA_G: TStringField;
    sqlDDolocilaOPOMBA_Z2: TStringField;
    tblDolocilaOPOMBA2: TStringField;
    tblDolocilaOPOMBA_G: TStringField;
    tblDolocilaOPOMBA_Z2: TStringField;
    sqlDDolocilaNAC_OBR_PRIJAVNINA: TFloatField;
    tblDolocilaNAC_OBR_PRIJAVNINA: TFloatField;
    sqlDDolocilaSTAROST_1: TFloatField;
    sqlDDolocilaSTAROST_2: TFloatField;
    sqlDDolocilaSTAROST_3: TFloatField;
    tblDolocilaSTAROST_1: TFloatField;
    tblDolocilaSTAROST_2: TFloatField;
    tblDolocilaSTAROST_3: TFloatField;
    sqlDDolocilaVERZIJA: TStringField;
    tblDolocilaVERZIJA: TStringField;
    sqlDDolocilaNAR_PARTNER_ID: TFloatField;
    tblDolocilaNAR_PARTNER_ID: TFloatField;
    sqlDDolocilaDATUM_CREATE: TDateTimeField;
    tblDolocilaDATUM_CREATE: TDateTimeField;
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function  SteviloOseb:Integer;
    function  DolociloObstaja(Rez,Dol:Integer):Boolean;
    function  NovaSifra(Rezervacija:Integer):Integer;
    procedure PobrisiDolocilaRezervacije(Rezervacija:Integer);
    function  PodatkiZaGlavo(Rezervacija:Integer;
                             var ZaOsebo:string;
                             var ObdobjeOd,ObdobjeDo:TDateTime):Boolean;

    function  AliSobeProste(Zac,Kon:TDateTime;Koliko,Tip:Integer):Boolean;
    procedure ZasediSobe(Obrat:Integer;Zac,Kon:TDateTime;KolikoR,KolikoP,Tip,M_Z:Integer);
    procedure OdZasediSobe(Obrat:Integer;Zac,Kon:TDateTime;KolikoR,KolikoP,Tip,M_Z:Integer);
    function  DolociM_Z : Integer;
    function  PreveriPodatke(UpostevajSteviloOseb,Fokusiraj:Boolean):Boolean;

    function PreveriDatumOdDo(Fokusiraj:Boolean):Boolean;
    function PreveriOpcijoInDatum(Fokusiraj:boolean) : boolean;
    function PreveriPartnerja(Fokusiraj:Boolean):Boolean;
    function PreveriPlacnika(Fokusiraj:Boolean):Boolean;
    function PreveriGosta(Fokusiraj:Boolean):Boolean;
    function PreveriTipGosta(Fokusiraj:Boolean):Boolean;
    function PreveriTipGostaSkupina(Fokusiraj:Boolean):Boolean;
    function PreveriTipPrograma(Fokusiraj:Boolean):Boolean;
    function PreveriTipProdKanala(Fokusiraj:Boolean):Boolean;
    function PreveriTipProstora(Fokusiraj:Boolean):Boolean;
    function PreveriDrzavo(Fokusiraj:Boolean):Boolean;
    function PreveriSteviloSob(Fokusiraj:Boolean):Boolean;
    function PreveriSteviloOseb(UpostevajSteviloOseb,Fokusiraj:Boolean; ID:byte):Boolean;

    function DolociloJeStornirano:Boolean;
    function VsaDolociloSoStornirana(R_id : integer):Boolean;
  end;


var
  dmDolocilaOsnova: TdmDolocilaOsnova;

implementation

uses
  DataTipiProstorov, DataProstori, AppGlob, RecpWord, RecpGlob, DataPartner,
  DataGosti, DataSQL, DataGostiIzbira, Global_params, DataRezervacije,
  DataStor_Cenik, DialogDolocila, UnitKonvertSQL, UnitPrevod, UnitListeREC,
  StrFunc;

{$R *.DFM}

constructor TElSezZas.Create(Obr:Integer;DOd,DDo:TDateTime;Kol:Integer;S_OK:boolean);
begin
  Obrat   := Obr;
  DatumOd := DOd;
  DatumDo := DDo;
  Stevilo := Kol;
  SobeOK  := S_OK;
end;

function TdmDolocilaOsnova.SteviloOseb:Integer;
begin
  with dmTipiProstorov do
    if tblDolocilaALI_ZASEDA_LEZ.AsString = 'D' then
      Result := 1
    else
      Result := tblDolocilaKOLIKO_SOB.AsInteger*
                KapacitetaSobe(tblDolocilaVRSTA_PROSTORA.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger);
end;

function TdmDolocilaOsnova.DolociloObstaja(Rez,Dol:Integer):Boolean;
begin
  Result := tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID',
                VarArrayOf([Rez,Dol]),[]);
end;

function TdmDolocilaOsnova.NovaSifra(Rezervacija:Integer):Integer;
begin
  with dmDolocilaOsnova do
    begin
      tblDolocila.Refresh;
//      tblDolocila.SetRange([Rezervacija],[Rezervacija]);
      if tblDolocila.EOF and tblDolocila.BOF then
        Result := 1
      else
        begin
          tblDolocila.Last;
          Result := tblDolocilaDOLOCILO_ID.AsInteger+1;
        end;
//      tblDolocila.CancelRange;
    end;
end;

procedure TdmDolocilaOsnova.PobrisiDolocilaRezervacije(Rezervacija:Integer);
begin
  tblDolocila.Refresh;
//  tblDolocila.SetRange([Rezervacija],[Rezervacija]);
  while not tblDolocila.EOF do
    tblDolocila.Delete;
//  tblDolocila.CancelRange;
end;

function TdmDolocilaOsnova.AliSobeProste(Zac,Kon:TDateTime;Koliko,Tip:Integer):Boolean;
var
  Napaka, Prosto_L, TipGost : LongInt;
begin
  if (tblDolocilaTIP_GOST_ID.AsInteger<>TG_Individual_prm) AND (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger<>0) AND
     (StatusPogodbe(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)='S') then begin  // Status='S' - serial --> se ne kontrolira overbooking
    TipGost := 0;
  end
  else
    TipGost := tblDolocilaTIP_GOST_ID.AsInteger;


  Result := Invert_Prosto(tblDolocilaOBRAT_ID.AsInteger,
                          tblDolocilaVRSTA_PROSTORA.AsInteger,
                          Tip,
                          0, { stevilka sobe ni podana }
                          TipGost, //tblDolocilaTIP_GOST_ID.AsInteger,
                          Zac,
                          Kon,
                          1, { operacija zasedanja }
                          Koliko,
                          DolociM_Z,
                          Napaka, Prosto_L);
//{$IFDEF DEBUG}
//      ShowMessage('Preverjanje tipa sobe ('+
//                  IntToStr(Tip)+') '+#13#10+
//                  'v obdobju '+FormatDateTime('dd.mm.yyyy',Zac)+
//                  ' do '+FormatDateTime('dd.mm.yyyy',Kon)+#13#10+
//                  'za sob '+IntToStr(Koliko)+' = '+IntToStr(Ord(Result)));
//{$ENDIF}
end;

function TdmDolocilaOsnova.DolociM_Z : Integer;
begin
  if tblDolocilaALI_ZASEDA_LEZ.AsString<>'D' then
    Result := $FF
  else if tblDolocilaSPOL.AsString = 'M' then
    Result := 0
  else
    Result := 1;
end;

procedure TdmDolocilaOsnova.ZasediSobe(Obrat:Integer;Zac,Kon:TDateTime;KolikoR,KolikoP,Tip,M_Z:Integer);
{var
  M_Z : Integer;}
begin
  {M_Z := DolociM_Z;}
  Invert_Zasedi(Obrat,{tblDolocilaOBRAT_ID.AsInteger,}
                tblDolocilaVRSTA_PROSTORA.AsInteger,
                Tip,
                0, { stevilka sobe ni podana }
                Zac,
                Kon,
                1, { operacija zasedanja }
                KolikoR,KolikoP,
                M_Z);
//{$IFDEF DEBUG}
//      ShowMessage('Zasedba tipa sobe ('+
//                  IntToStr(Tip)+') '+#13#10+
//                  'v obdobju '+FormatDateTime('dd.mm.yyyy',Zac)+
//                  ' do '+FormatDateTime('dd.mm.yyyy',Kon)+#13#10+
//                  'za sob '+IntToStr(KolikoR)+'/'+IntToStr(KolikoP));
//{$ENDIF}
end;

procedure TdmDolocilaOsnova.OdZasediSobe(Obrat:Integer;Zac,Kon:TDateTime;KolikoR,KolikoP,Tip,M_Z:Integer);
{var
  M_Z : Integer;}
begin
  {M_Z := DolociM_Z;}
  Invert_Zasedi(Obrat,{tblDolocilaOBRAT_ID.AsInteger,}
                tblDolocilaVRSTA_PROSTORA.AsInteger,
                Tip,
                0, { stevilka sobe ni podana }
                Zac,
                Kon,
                0, { operacija odzasedanja }
                KolikoR,KolikoP,
                M_Z);
//{$IFDEF DEBUG}
//      ShowMessage('Sprošèanje tipa sobe ('+
//                  IntToStr(Tip)+') '+#13#10+
//                  'v obdobju '+FormatDateTime('dd.mm.yyyy',Zac)+
//                  ' do '+FormatDateTime('dd.mm.yyyy',Kon)+#13#10+
//                  'za sob '+IntToStr(KolikoR)+'/'+IntToStr(KolikoP));
//{$ENDIF}
end;

function TdmDolocilaOsnova.PreveriPodatke(UpostevajSteviloOseb,Fokusiraj:Boolean):Boolean;
begin
  Result := PreveriDatumOdDo(Fokusiraj) and
            PreveriGosta(Fokusiraj) and
            PreveriDrzavo(Fokusiraj) and
            PreveriTipGosta(Fokusiraj) and
            PreveriTipGostaSkupina(Fokusiraj) and
            PreveriTipPrograma(Fokusiraj) and
            PreveriTipProdKanala(Fokusiraj) and
            PreveriTipProstora(Fokusiraj) and
            PreveriPartnerja(Fokusiraj) and
            PreveriPlacnika(Fokusiraj) and
            PreveriSteviloSob(Fokusiraj) and
            PreveriSteviloOseb(UpostevajSteviloOseb,Fokusiraj,0) and
            PreveriOpcijoInDatum(Fokusiraj);
            {(not UpostevajSteviloOseb or PreveriSteviloOseb(Fokusiraj));}
end;

function TdmDolocilaOsnova.PreveriOpcijoInDatum(Fokusiraj:boolean) : boolean;

  function JeStatusOK(Status : string) : boolean;
  begin
    Result := Pos(Status, RezOpcijaMinDniStatusi_prm) > 0;
  end;

begin
  Result := true;
  if (tblDolocila.State in [dsInsert,dsEdit]) AND (OpcijaMinDni_prm <> 0) AND JeStatusOK(dmGlaveRezervacij.tblGlaveRezervacij['STATUS']) then begin
    if (tblDolocilaDATUM_ZAC.AsDateTime-OpcijaMinDni_prm < dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime) then begin
      if tblDolocilaDATUM_ZAC.AsDateTime-OpcijaMinDni_prm <=  dmGlaveRezervacij.tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime then begin
        MessageDlg(PrevedenTekst('Datum prihoda je manjši od minimalnega možnega datuma opcije. Vpis rezervacije ni dovoljeno!'), mtError,[mbOk],0);
        if Fokusiraj then
          tblDolocilaDATUM_ZAC.FocusControl;
        Result := false;
        Exit;
      end
      else if MessageDlg(PrevedenTekst('Datum prihoda je manjši od minimalnega možnega datuma opcije. Ali popravimo datum opcije?'), mtWarning, [mbYes, mbNo], 0) = mrYes then begin
        dmGlaveRezervacij.tblGlaveRezervacij.Edit;
        dmGlaveRezervacij.tblGlaveRezervacij['DAT_OPCIJA'] := tblDolocilaDATUM_ZAC.AsDateTime-OpcijaMinDni_prm;
        dmGlaveRezervacij.tblGlaveRezervacij.Post;
      end
      else begin
        if Fokusiraj then
          tblDolocilaDATUM_ZAC.FocusControl;
        Result := false;
        Exit;
      end;
    end;
  end;
end;


function TdmDolocilaOsnova.PreveriDatumOdDo(Fokusiraj:Boolean):Boolean;
begin
  {if (dmGlaveRezervacij.JeNapotnica) AND (tblDolocila.State<>dsInsert) then
    Result := true
  else}
    Result := EditPotekleRez_prm OR (tblDolocilaDATUM_ZAC.AsDateTime>=Date);
  if not Result then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Birani datum ne odgovara !')
      else
        SplosnaNapaka('Datum zaèetka mora biti veèji ali enak današnjemu datumu !');
      if Fokusiraj then
        tblDolocilaDATUM_ZAC.FocusControl;
    end
  else
    begin
      Result := tblDolocilaDATUM_KON.AsDateTime > tblDolocilaDATUM_ZAC.AsDateTime;

      if not Result then begin
          if Prevedi_prm then
            SplosnaNapaka('Birani datum ne odgovara !')
          else
            SplosnaNapaka('Datum zakljuèka mora biti veèji datumu zaèetka !');
          if Fokusiraj then
            tblDolocilaDATUM_KON.FocusControl;
      end;

    end;
end;

function TdmDolocilaOsnova.PreveriPartnerja(Fokusiraj:Boolean):Boolean;
var
  pozor : boolean;
begin
  Result := tblDolocilaPARTNER_ID.AsInteger>0;
  if not Result then
    begin
      { partnerj je lahko prazen }
      Result := True;
    end
  else
    begin
      Result := dmPartner.PartnerObstaja(tblDolocilaPARTNER_ID.AsInteger, pozor);
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Agencija ili grupa ne postoji !')
        else
          SplosnaNapaka('Napaèna številka partnerja !');
        if Fokusiraj then
          tblDolocilaPARTNER_ID.FocusControl;
      end
      else if BlokadaPartnerPozor_prm AND pozor and (tblDolocila.State=dsInsert) then begin
        SplosnaNapaka('Partner je oznaèen z opozorilom. Izbira ni dovoljena !');
        if Fokusiraj then
          tblDolocilaPARTNER_ID.FocusControl;
        Result := false;
      end;

    end;
end;

function TdmDolocilaOsnova.PreveriPlacnika(Fokusiraj:Boolean):Boolean;
var
  pozor : boolean;
begin
  Result := tblDolocilaNAR_PARTNER_ID.AsInteger>0;
  if not Result then
    begin
      { partnerj je lahko prazen }
      Result := True;
    end
  else
    begin
      Result := dmPartner.PartnerObstaja(tblDolocilaNAR_PARTNER_ID.AsInteger, pozor);
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Agencija ili grupa ne postoji !')
        else
          SplosnaNapaka('Napaèna številka partnerja !');
        if Fokusiraj then
          tblDolocilaNAR_PARTNER_ID.FocusControl;
      end
      else if BlokadaPartnerPozor_prm AND pozor and (tblDolocila.State=dsInsert) then begin
        SplosnaNapaka('Partner je oznaèen z opozorilom. Izbira ni dovoljena !');
        if Fokusiraj then
          tblDolocilaNAR_PARTNER_ID.FocusControl;
        Result := false;
      end;

    end;
end;

function TdmDolocilaOsnova.PreveriGosta(Fokusiraj:Boolean):Boolean;
begin
  Result := Trim(tblDolocilaNAZIV_OSEBA.AsString)<>'';
  if not Result then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Gost nije upisan !')
      else
        SplosnaNapaka('Gost ni doloèen !');
      if Fokusiraj then
        tblDolocilaNAZIV_OSEBA.FocusControl;
    end;
end;

function TdmDolocilaOsnova.PreveriTipGosta(Fokusiraj:Boolean):Boolean;
var
  Tip : Integer;
  Stavek, D_T : string;
begin
  Tip := tblDolocilaTIP_GOST_ID.AsInteger;
  Result := Tip<>0;
  if not Result then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Tip gosta nije upisan !')
      else
        SplosnaNapaka('Tip gosta ni doloèen !');
      if Fokusiraj then begin
        tblDolocilaTIP_GOST_ID.FocusControl;
        dlgDolocila.cpStatNivoji.Expand;    //.Collapsed
      end;
    end
  else begin
    if OmejiTabetaTG_TP_PK_prm then begin

      Stavek := 'select distinct TIP_GOST_ID '+
                  'from ('+StavekTabetaTG_TP_PK+') T '+
                 'where TIP_GOST_ID='+IntToStr(Tip);
      Stavek := StrFunc.Replace(Stavek, ':Obrat', IntToStr(tblDolocilaOBRAT_ID.AsInteger), False);

    end
    else if (tblDolocilaDRZAVA_ID.AsInteger<>0) AND OmejiTG_Drz_prm then begin
      if tblDolocilaDRZAVA_ID.AsInteger=DrzavaDomaci_prm then
        D_T := 'D'
      else
        D_T := 'T';
      Stavek := 'SELECT TIP_GOST_ID FROM TIP_GOST WHERE NVL(NEAKTIVNO,0)<>1 AND coalesce(D_T,'''+D_T+''') = '''+D_T+''' AND TIP_GOST_ID='+IntToStr(Tip);
    end
    else
      Stavek := 'SELECT TIP_GOST_ID FROM TIP_GOST WHERE NVL(NEAKTIVNO,0)<>1 AND TIP_GOST_ID='+IntToStr(Tip);


    dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek),'DBRECEPC');
    if dmSQL.Prazno then begin
      if Prevedi_prm then
        SplosnaNapaka('Tip gosta ne postoji !')
      else
        SplosnaNapaka('Napaèen tip gosta !');
      Result := false;
      if Fokusiraj then begin
        tblDolocilaTIP_GOST_ID.FocusControl;
        dlgDolocila.cpStatNivoji.Expand;
      end;
    end;
  end;
end;

function TdmDolocilaOsnova.PreveriTipGostaSkupina(Fokusiraj:Boolean):Boolean;
begin
  Result := true;

  if (Recepcija_prm='DELFIN') AND Fokusiraj AND (tblDolocilaTIP_GOST_ID.AsInteger=5) AND (tblDolocilaPARTNER_ID.AsInteger=0) then begin
    Result := false;
    if Prevedi_prm then
      SplosnaNapaka('Partner ni podan !')
    else
      SplosnaNapaka('Partner ni podan !');
    tblDolocilaPARTNER_ID.FocusControl;
  end;
end;

function TdmDolocilaOsnova.PreveriTipPrograma(Fokusiraj:Boolean):Boolean;
var
  Tip : Integer;
  Stavek : string;
begin
  Result := true;
  if not TipPrograma_prm then Exit;

  Tip := tblDolocilaTIP_PROGRAM_ID.AsInteger;
  Result := Tip<>0;
  if not Result then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Tip programa nije upisan !')
      else
        SplosnaNapaka('Tip programa ni doloèen !');
      if Fokusiraj then begin
        tblDolocilaTIP_PROGRAM_ID.FocusControl;
        dlgDolocila.cpStatNivoji.Expand;
//        if dlgDolocila.edTipProgram.CanFocus then
//          dlgDolocila.edTipProgram.setfocus;
      end;
    end
  else begin
    if OmejiTabetaTG_TP_PK_prm then begin

      Stavek := 'select distinct TIP_PROGRAM_ID '+
                  'from ('+StavekTabetaTG_TP_PK+') T '+
                 'where TIP_GOST_ID='+IntToStr(tblDolocilaTIP_GOST_ID.AsInteger)+
                  ' and TIP_PROGRAM_ID='+IntToStr(Tip);
      Stavek := StrFunc.Replace(Stavek, ':Obrat', IntToStr(tblDolocilaOBRAT_ID.AsInteger), False);

    end
    else if OmejiTG_TP_PK_prm then
      Stavek := 'SELECT TP.TIP_PROGRAM_ID '+
                 ' FROM TIP_PROGRAM TP, TIP_GOST_TIP_PROGRAM TGTP '+
                ' WHERE NVL(TP.NEAKTIVNO,0)<>1 '+
                  ' and TP.TIP_PROGRAM_ID = TGTP.TIP_PROGRAM_ID '+
                  ' and TGTP.TIP_GOST_ID = '+IntToStr(tblDolocilaTIP_GOST_ID.AsInteger)+
                  ' and TP.TIP_PROGRAM_ID='+IntToStr(Tip)
    else
      Stavek := 'SELECT TIP_PROGRAM_ID FROM TIP_PROGRAM '+
                'WHERE NVL(NEAKTIVNO,0)<>1 AND TIP_PROGRAM_ID='+IntToStr(Tip);

    dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek),'DBRECEPC');
    if dmSQL.Prazno then begin
      if Prevedi_prm then
        SplosnaNapaka('Tip programa ne postoji !')
      else
        SplosnaNapaka('Napaèen tip programa !');
      Result := false;
      if Fokusiraj then begin
        tblDolocilaTIP_PROGRAM_ID.FocusControl;
        dlgDolocila.cpStatNivoji.Expand;
//        if dlgDolocila.edTipProgram.CanFocus then
//          dlgDolocila.edTipProgram.setfocus;
      end;
    end;
  end;
end;

function TdmDolocilaOsnova.PreveriTipProdKanala(Fokusiraj:Boolean):Boolean;
var
  Tip : Integer;
  Stavek : string;
begin
  Result := true;
  if not TipProdKanal_prm then Exit;

  Tip := tblDolocilaTIP_PK_ID.AsInteger;
  Result := (Recepcija_prm='CATEZ') OR (Tip<>0);
  if not Result then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Prodajni kanal nije upisan !')
      else
        SplosnaNapaka('Prodajni kanal ni doloèen !');
      if Fokusiraj then begin
        tblDolocilaTIP_PK_ID.FocusControl;
        dlgDolocila.cpStatNivoji.Expand;
      end;
    end
  else begin
    if OmejiTabetaTG_TP_PK_prm then begin

      Stavek := 'select distinct TIP_PK_ID '+
                  'from ('+StavekTabetaTG_TP_PK+') T '+
                 'where TIP_GOST_ID='+IntToStr(tblDolocilaTIP_GOST_ID.AsInteger)+
                  ' and TIP_PROGRAM_ID='+IntToStr(tblDolocilaTIP_PROGRAM_ID.AsInteger) +
                  ' and TIP_PK_ID='+IntToStr(Tip);
      Stavek := StrFunc.Replace(Stavek, ':Obrat', IntToStr(tblDolocilaOBRAT_ID.AsInteger), False);

    end
    else if OmejiTG_TP_PK_prm AND Omeji_TP_PK_prm then
      Stavek := 'SELECT PK.NAZIV '+
                 ' FROM TIP_PRODKANAL PK, TIP_GOST_TIP_PRODKANAL TGPK, TIP_PROGRAM_TIP_PRODKANAL TPPK '+
                ' WHERE NVL(PK.NEAKTIVNO,0)<>1 '+
                  ' and PK.TIP_PK_ID = TGPK.TIP_PK_ID '+
                  ' and TGPK.TIP_GOST_ID = '+IntToStr(tblDolocilaTIP_GOST_ID.AsInteger) +
                  ' and PK.TIP_PK_ID = TPPK.TIP_PK_ID '+
                  ' and TPPK.TIP_PROGRAM_ID = '+IntToStr(tblDolocilaTIP_PROGRAM_ID.AsInteger) +
                  ' and PK.TIP_PK_ID='+IntToStr(Tip)
    else if OmejiTG_TP_PK_prm then
      Stavek := 'SELECT PK.TIP_PK_ID '+
                 ' FROM TIP_PRODKANAL PK, TIP_GOST_TIP_PRODKANAL TGPK '+
                ' WHERE NVL(PK.NEAKTIVNO,0)<>1 '+
                  ' and PK.TIP_PK_ID = TGPK.TIP_PK_ID '+
                  ' and TGPK.TIP_GOST_ID = '+IntToStr(tblDolocilaTIP_GOST_ID.AsInteger)+
                  ' and PK.TIP_PK_ID='+IntToStr(Tip)
    else
      Stavek := 'SELECT TIP_PK_ID FROM TIP_PRODKANAL '+
                'WHERE NVL(NEAKTIVNO,0)<>1 AND TIP_PK_ID='+IntToStr(Tip);

    dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek),'DBRECEPC');
    if dmSQL.Prazno then begin
      if Prevedi_prm then
        SplosnaNapaka('Prodajni kanal ne postoji !')
      else
        SplosnaNapaka('Napaèen prodajni kanal !');
      Result := false;
      if Fokusiraj then begin
        tblDolocilaTIP_PK_ID.FocusControl;
        dlgDolocila.cpStatNivoji.Expand;
      end;
    end;
  end;
end;

function TdmDolocilaOsnova.PreveriTipProstora(Fokusiraj:Boolean):Boolean;
var
  V_P,Tip,Obrat : Integer;
begin
  V_P := tblDolocilaVRSTA_PROSTORA.AsInteger;
  Tip := tblDolocilaTIP_PROSTORA.AsInteger;
  Obrat := tblDolocilaOBRAT_ID.AsInteger;
  Result := Tip<>0;
  if not Result then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Tip sobe nije upisan !')
      else
        SplosnaNapaka('Tip prostora ni doloèen !');
      if Fokusiraj then
        tblDolocilaTIP_PROSTORA.FocusControl;
    end
  else
    begin
      dmSQL.Query('SELECT TIP_PROSTOR_ID FROM PROSTOR '+
                  'WHERE TIP_PROSTOR_ID='+IntToStr(Tip)+
                   ' and VRSTA_PROSTORA='+IntToStr(V_P)+
                   ' and OBRAT_ID='+IntToStr(Obrat),
                  'DBRECEPC');
{      dmSQL.Query('SELECT TIP_PROSTOR_ID FROM TIP_PROSTOR '+
                  'WHERE TIP_PROSTOR_ID='+IntToStr(Tip),
                  Tabela.ConnectionName);}
      if dmSQL.Prazno then
        begin
          if Prevedi_prm then
            SplosnaNapaka('Tip sobe ne postoji !')
          else
            SplosnaNapaka('Napaèen tip prostora !');
          Result := false;
          if Fokusiraj then
            tblDolocilaTIP_PROSTORA.FocusControl;
        end;
    end;
end;

function TdmDolocilaOsnova.PreveriDrzavo(Fokusiraj:Boolean):Boolean;
var
  Tip : Integer;
begin
  Tip := tblDolocilaDRZAVA_ID.AsInteger;
  Result := Tip<>0;
  if not Result then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Drzava nije upisana !')
      else
        SplosnaNapaka('Država ni doloèena !');
      if Fokusiraj then
        tblDolocilaDRZAVA_ID.FocusControl;
    end
  else
    begin
      dmSQL.Query('SELECT DRZAVA_ID FROM DRZAVA '+
                  'WHERE DRZAVA_ID='+IntToStr(Tip),
                  'DBRECEPC');
      if dmSQL.Prazno then
        begin
          if Prevedi_prm then
            SplosnaNapaka('Drzava ne postoji !')
          else
            SplosnaNapaka('Napaèna država !');
          Result := false;
          if Fokusiraj then
            tblDolocilaDRZAVA_ID.FocusControl;
        end;
    end;
end;

function TdmDolocilaOsnova.PreveriSteviloSob(Fokusiraj:Boolean):Boolean;
begin
  Result := tblDolocilaKOLIKO_SOB.AsInteger>0;
  if not Result then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Broj soba nije upisan !')
      else
        SplosnaNapaka('Število sob ni doloèeno !');
      if Fokusiraj then
        tblDolocilaKOLIKO_SOB.FocusControl;
    end;
end;

function TdmDolocilaOsnova.PreveriSteviloOseb(UpostevajSteviloOseb,Fokusiraj:Boolean; ID:byte):Boolean;
var
  Oseb,Sob,Kapaciteta : Integer;
  Tekst : string;
begin
  Oseb := tblDolocilaKOLIKO_OSEB.AsInteger;
  Sob := tblDolocilaKOLIKO_SOB.AsInteger;
  Result := Oseb>=0;
  if not Result then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Broj osoba je pogrešan !')
      else
        SplosnaNapaka('Število oseb je napaèno !');
      if Fokusiraj then
        case ID of
          1 : dlgDolocila.edOtrok_1.SetFocus;
          2 : dlgDolocila.edOtrok_2.SetFocus;
          3 : dlgDolocila.edOtrok_3.SetFocus;
          4 : dlgDolocila.edOtrok.SetFocus;
          else dlgDolocila.editOseb.SetFocus;
        end;
        {tblDolocilaKOLIKO_OSEB.FocusControl;}
      Exit;
    end;
  Result := Oseb>0;
  if not Result then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Broj osoba nije upisan !')
      else
        SplosnaNapaka('Število oseb ni doloèeno !');
      if Fokusiraj then  Begin
        case ID of
          1 : dlgDolocila.edOtrok_1.SetFocus;
          2 : dlgDolocila.edOtrok_2.SetFocus;
          3 : dlgDolocila.edOtrok_3.SetFocus;
          4 : dlgDolocila.edOtrok.SetFocus;
          else dlgDolocila.editOseb.SetFocus;
        end;
      End;
        {tblDolocilaKOLIKO_OSEB.FocusControl;}
      Exit;
    end;
  Result := Oseb>=Sob;
  if not Result then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Broj osoba je manji od broj soba !')
      else
        SplosnaNapaka('Število oseb je manjše kot število sob !');
      if Fokusiraj then
        case ID of
          1 : dlgDolocila.edOtrok_1.SetFocus;
          2 : dlgDolocila.edOtrok_2.SetFocus;
          3 : dlgDolocila.edOtrok_3.SetFocus;
          4 : dlgDolocila.edOtrok.SetFocus;
          else dlgDolocila.editOseb.SetFocus;
        end;
        {tblDolocilaKOLIKO_OSEB.FocusControl;}
    end

    else if UpostevajSteviloOseb then
    begin
      Kapaciteta := tblDolocilaKOLIKO_SOB.AsInteger*
                    dmTipiProstorov.KapacitetaSobe(tblDolocilaVRSTA_PROSTORA.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger);
      Result := tblDolocilaKOLIKO_OSEB.AsInteger<=Kapaciteta+3;    // Sava 07.01.2021 - število oseb se ne upošteva oz. toleranca +3 osebe
      if not Result then
        begin
          if Prevedi_prm then
            Tekst := 'Broj osoba je preveliko ! Želiš nastavit ?'
          else
            Tekst := 'Število oseb je preveliko ! Želiš nadaljevati ?';

          if MessageDlg(PrevedenTekst(Tekst), mtWarning, [mbYes, mbNo], 0) = mrYes then
            Result := True
          else if Fokusiraj then
            case ID of
              1 : dlgDolocila.edOtrok_1.SetFocus;
              2 : dlgDolocila.edOtrok_2.SetFocus;
              3 : dlgDolocila.edOtrok_3.SetFocus;
              4 : dlgDolocila.edOtrok.SetFocus;
              else dlgDolocila.editOseb.SetFocus;
            end;
            {tblDolocilaKOLIKO_OSEB.FocusControl;}
        end;
    end;
end;

function TdmDolocilaOsnova.PodatkiZaGlavo(Rezervacija:Integer;
                                     var ZaOsebo:string;
                                     var ObdobjeOd,ObdobjeDo:TDateTime):Boolean;
begin
  with dmDolocilaOsnova do
    begin
      Result := tblDolocila.Locate('REZERVACIJA_ID',Rezervacija,[]);
      if Result then
        begin
          ZaOsebo   := tblDolocilaNAZIV_OSEBA.AsString;
          ObdobjeOd := tblDolocilaDATUM_ZAC.AsDateTime;
          ObdobjeDo := tblDolocilaDATUM_KON.AsDateTime;
        end
      else
        begin
          ZaOsebo   := '';
          ObdobjeOd := 0;
          ObdobjeDo := 0;
        end;
    end;
end;

function TdmDolocilaOsnova.DolociloJeStornirano:Boolean;
begin
  Result := tblDolocilaSTATUS.AsString = 'S';
end;

// Igor 01.10.2013 >>
function TdmDolocilaOsnova.VsaDolociloSoStornirana(R_id : integer):Boolean;
begin
  dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select DOLOCILO_ID from REZERV_DOLOCILA '+
                  'where nvl(STATUS,'''+' '+''')<>'''+'S''' +
                   ' and REZERVACIJA_ID='+IntToStr(R_id)), 'dbRecepc');
  Result := not ((not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger <> 0));
end;
// Igor 01.10.2013 <<

procedure TdmDolocilaOsnova.dmOsnovaCreate(Sender: TObject);
var SingleField : TSingleField;
begin
//  tblDolocila.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }

{  try
    dmSql.Query('SELECT OPOMBA_Z FROM REZERV_DOLOCILA','DBRECEPC');
    if not dmSQL.PRAZNO then begin

      dmSql.Query('SELECT DIETA FROM REZERV_DOLOCILA','DBRECEPC');
      if not dmSQL.PRAZNO THEN Begin
        inherited;
        EXIT;
      end;
    end;
  except
  end;

  TRY
    if oracle then
      dmsql.exec('ALTER TABLE REZERV_DOLOCILA ADD (OPOMBA_Z varchar2(150) null, URA_PRIHODA date null)','DBRECEPC');
    if MSSQL then
      dmsql.exec('ALTER TABLE REZERV_DOLOCILA ADD OPOMBA_Z varchar(150) null, URA_PRIHODA datetime null','DBRECEPC');
  except
  end;

  TRY
    if oracle then
      dmsql.exec('ALTER TABLE REZERV_DOLOCILA ADD (DIETA varchar2(1) null, FLAMBE varchar2(1) null)','DBRECEPC');
    if MSSQL then
      dmsql.exec('ALTER TABLE REZERV_DOLOCILA ADD DIETA varchar(1) null, FLAMBE varchar(1) null','DBRECEPC');
  except
  end;   }

  if(MsSQL) then
  begin
    //Odstranitev problematiènega
    if(Assigned(sqlDDolocila.FieldByName('KORISTI_ZDR'))) then sqlDDolocila.FieldByName('KORISTI_ZDR').Destroy;

    //Dodajanje novih
    SingleField := TSingleField.Create(nil);
    SingleField.Name := 'sqlDDolocilaKORISTI_ZDR';
    SingleField.ProviderFlags := [pfInUpdate];
    SingleField.FieldName := 'KORISTI_ZDR';
    sqlDDolocila.Fields.Add(SingleField);
  end;

  inherited;
end;

end.


