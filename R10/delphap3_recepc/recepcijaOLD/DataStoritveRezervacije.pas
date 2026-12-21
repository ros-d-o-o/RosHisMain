unit DataStoritveRezervacije;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmStoritveRezervacije = class(TDataModule)
    sqlStor_rez: TFDQuery;
    sqlStor_rezVRSTA_STORITVE: TFloatField;
    sqlStor_rezSTORITEV_ID: TFloatField;
    sqlStor_rezCENIK_AI: TFloatField;
    sqlStor_rezCENA: TFloatField;
    sqlStor_rezVALUTA_ID: TFloatField;
    sqlStor_rezPOGODBA_ID: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
    function BivanjeZeIzbrano(Nar,Dol:Integer):Boolean;
    function DajatevZeIzbrana(Nar,Dol:Integer):Boolean;
    function ZeIzbraniDveDajatvi(Nar,Dol:Integer):Boolean;
    procedure OpisBivanja(Nar,Dol,firma,JS:Integer; var Naziv : widestring; var Cena : Double; var Valuta : integer);
    procedure OpisDajatve(Nar,Dol:Integer; var Cena : Double);
    procedure PobrisiStoritveDolocila(Rez,Dol:Integer);
    function StoritevJeZeIzbrana(Nar,Dol,Vrsta,Storitev:Integer):Boolean;
  end;

var
  dmStoritveRezervacije: TdmStoritveRezervacije;

implementation

uses
  DataDolocila, DataImena, RecpGlob, DataSQL, DataRezervacije, AppGlob, 
  DataStor_Cenik, UnitListeREC, Global_params;

{$R *.DFM}

function TdmStoritveRezervacije.BivanjeZeIzbrano(Nar,Dol:Integer):Boolean;
begin
  sqlStor_rez.Close;
  sqlStor_rez.paramByName('Rez').AsInteger:=Nar;
  sqlStor_rez.paramByName('Dol').AsInteger:=Dol;
  sqlStor_rez.paramByName('Vrst').AsInteger:=3;
  sqlStor_rez.Open;

  Result := not (sqlStor_rez.EOF and sqlStor_rez.BOF);
end;

function TdmStoritveRezervacije.DajatevZeIzbrana(Nar,Dol:Integer):Boolean;
begin
  sqlStor_rez.Close;
  sqlStor_rez.paramByName('Rez').AsInteger:=Nar;
  sqlStor_rez.paramByName('Dol').AsInteger:=Dol;
  sqlStor_rez.paramByName('Vrst').AsInteger:=4;
  sqlStor_rez.Open;

  Result := not (sqlStor_rez.EOF and sqlStor_rez.BOF);
end;

function TdmStoritveRezervacije.ZeIzbraniDveDajatvi(Nar,Dol:Integer):Boolean;
begin
  dmSQL.Query('select Count(1) as CNT from REZERV_STORITVE ' +
               'where VRSTA_STORITVE = 4'+
                ' and REZERVACIJA_ID='+IntToStr(Nar)+
                ' and DOLOCILO_ID='+IntToStr(Dol),'dbRecepc');

  Result := (not dmSQL.Prazno) AND
            (dmSQL.SQL.FieldByName('CNT').AsInteger >= 2);

end;

procedure TdmStoritveRezervacije.OpisBivanja(Nar,Dol,firma,JS:Integer;
                                             var Naziv : widestring; var Cena : Double; var Valuta : integer);
var
  SifBivanje,Cenik_ai : LongInt;
  Naz_rac,Naz_rez : widestring;
begin
  if BivanjeZeIzbrano(Nar,Dol) then begin
    SifBivanje := sqlStor_rezSTORITEV_ID.AsInteger;

    Naz_rac:=''; Naz_rez:='';

    if JS>1 then
      PodajTujeNaziveStoritve(firma,JS,3,SifBivanje, Naz_rac,Naz_rez);

    if (Naz_rac='') AND (Naz_rez='') then
      Naziv := NazivStoritve(3,SifBivanje)
    else begin
       if Naz_rez='' then
         Naziv := Naz_rac
       else
         Naziv := Naz_rez;
    end;

    if PredponaNazivCenikov_prm AND (JS>1) AND (sqlStor_rezPOGODBA_ID.AsInteger<SKU_CENIK) then begin
      PodajTujeNaziveStoritve(firma,JS,92,sqlStor_rezPOGODBA_ID.AsInteger, Naz_rac,Naz_rez);

      if Naz_rez<>'' then
        Naziv := Naz_rez + ' '+ Naziv
      else if Naz_rac<>'' then
        Naziv := Naz_rac + ' '+ Naziv;
    end;

    if sqlStor_rezCENIK_AI.AsInteger <> 0 then begin
      Cena := sqlStor_rezCENA.AsFloat;
    end
    else
      Cena := CenaStoritveNaDan(sqlStor_rezPOGODBA_ID.AsInteger,
                                dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                sqlStor_rezVRSTA_STORITVE.AsInteger,
                                sqlStor_rezSTORITEV_ID.AsInteger,
                                sqlStor_rezVALUTA_ID.AsInteger,
                                dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime,Cenik_ai);

    Valuta := sqlStor_rezVALUTA_ID.AsInteger;

  end
  else begin
    Naziv := '';
    Cena := 0;
  end;
end;

procedure TdmStoritveRezervacije.OpisDajatve(Nar,Dol:Integer;
                                             var Cena : Double);
var
  Cenik_ai : LongInt;
begin
  if DajatevZeIzbrana(Nar,Dol) then begin

    if sqlStor_rezCENIK_AI.AsInteger <> 0 then begin
      Cena := sqlStor_rezCENA.AsFloat;
    end
    else
      Cena := CenaStoritveNaDan(sqlStor_rezPOGODBA_ID.AsInteger,
                                dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                sqlStor_rezVRSTA_STORITVE.AsInteger,
                                sqlStor_rezSTORITEV_ID.AsInteger,
                                sqlStor_rezVALUTA_ID.AsInteger,
                                dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime,Cenik_ai);

  end
  else begin
    Cena := 0;
  end;
end;

function TdmStoritveRezervacije.StoritevJeZeIzbrana(Nar,Dol,Vrsta,Storitev:Integer):Boolean;
begin
  dmSQL.Query('select STORITEV_ID from REZERV_STORITVE ' +
               'where VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and STORITEV_ID='+IntToStr(Storitev)+
                ' and REZERVACIJA_ID='+IntToStr(Nar)+
                ' and DOLOCILO_ID='+IntToStr(Dol),'dbRecepc');

  Result := (not dmSQL.Prazno);
end;

procedure TdmStoritveRezervacije.PobrisiStoritveDolocila(Rez,Dol:Integer);
begin
  dmSQL.Exec('DELETE FROM REZERV_STORITVE'#13+
             'WHERE REZERVACIJA_ID='+IntToStr(Rez)+
             ' AND DOLOCILO_ID='+IntToStr(Dol), 'dbRecepc');
end;

end.
