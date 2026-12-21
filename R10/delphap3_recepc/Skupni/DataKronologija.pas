unit DataKronologija;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, DataAIOsnovaSeq, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TdmKronologija = class(TdmAIOsnovaSeq)
    SQL_Kronologija: TFDQuery;
    SQL_kron_last: TFDQuery;
    SQL_kron_lastZADNJIAI: TFloatField;
    sqlGdprGost: TFDQuery;
    sqlGdprPartner: TFDQuery;
    sqlGdprOseba: TFDQuery;
    sqlGdprRezervacija: TFDQuery;
    sqlGdprRacun: TFDQuery;
    sqlGdprNapotnica: TFDQuery;
    procedure dmAICreate(Sender: TObject);
  private
    { Private declarations }
    function ZadnjaSifraKronologije : Integer;
  public
    { Public declarations }
    procedure VpisiKronologijo(Obrat,Oseba : LongInt; Datum : TDateTime;
                             Opis : String);
    procedure PostaviSifroKronologije;

    Function gdpr_gost( poseba_id:integer; pgostid:double; pvo:integer; pizvor, popis:string):Boolean;
    Function gdpr_partner( poseba_id, ppartnerid,pvo:integer;  pizvor, popis:string):Boolean;
    Function gdpr_rezervacija( poseba_id, prezervacijaid,pvo:integer;  pizvor, popis:string):Boolean;
    Function gdpr_oseba( poseba_id, pzaosebaid,pvo:integer;  pizvor, popis:string):Boolean;
    Function gdpr_racun( poseba_id, pracunid,pvo:integer;  pizvor, popis:string):Boolean;
    Function gdpr_napotnica( poseba_id, pnapotnicaid,pvo:integer;  pizvor, popis:string):Boolean;
  end;

var
  dmKronologija: TdmKronologija;

const
  c_gdrp_gost           = 'urejanje podatkov';
  c_gdrp_gost_vpogled   = 'vpogled podatkov';
  c_gdrp_prijava        = 'vpogled prijava gosta';
  c_gdrp_prijava_storno = 'storniranje prijave gosta';
  c_gdrp_racun_sestava  = 'vpogled izdelava raèuna';
  c_gdrp_racun_izpis    = 'vpogled tiskanje raèuna';
  c_gdrp_racun_obdelava = 'vpogled raèuna';
  c_gdrp_racun_storno   = 'storniranje raèuna';
  c_gdrp_cancel         = 'urejanje podatkov, prekinitev';


implementation

uses
  BazeROS, AppGlob, Global_params;

{$R *.DFM}

function TdmKronologija.ZadnjaSifraKronologije : Integer;
begin
  SQL_kron_last.Close;
  SQL_kron_last.Open;

  Result := SQL_kron_lastZADNJIAI.AsInteger;

  SQL_kron_last.Close;
end;

{--------------------------------------------------------------------}

procedure TdmKronologija.VpisiKronologijo(Obrat,Oseba : LongInt; Datum : TDateTime;
                           Opis : String);
begin
  with dmKronologija do begin
    try
      SQL_Kronologija.Close;

      if MSSQL then
        SQL_Kronologija.ParamByName('KRONOLOG_AI').AsInteger := NovaSifra('AIKRONOLOG')
      else
        SQL_Kronologija.ParamByName('KRONOLOG_AI').AsInteger := NovaSifra('KRONOLOG_AI');

      SQL_Kronologija.ParamByName('OBRAT_ID').AsInteger := Obrat;
      SQL_Kronologija.ParamByName('DATUM_URA').AsDateTime := Datum;
      SQL_Kronologija.ParamByName('OSEBA_ID').AsInteger := Oseba;
      SQL_Kronologija.ParamByName('OPIS_OPERACIJE').AsString:= Copy(Opis,1,200);
      SQL_Kronologija.ParamByName('PROJEKT_ID').AsInteger := KronProjektID_prm;

      SQL_Kronologija.execSQL;
    except
      ShowMessage('Napaka pri vpisovanju kronologije!');
      dmKronologija. PostaviSifroKronologije;
    end;
  end;
end;

procedure TdmKronologija.PostaviSifroKronologije;
begin
  with dmKronologija do begin
    if MSSQL then
      PopraviSifro('AIKRONOLOG', ZadnjaSifraKronologije)
    else
      PopraviSifro('KRONOLOG_AI', ZadnjaSifraKronologije);
  end;
end;

procedure TdmKronologija.dmAICreate(Sender: TObject);
begin
  inherited;
  dmKronologija.PostaviSifroKronologije;
end;


Function TdmKronologija.gdpr_gost( poseba_id:integer; pgostid:double; pvo:integer; pizvor, popis:string):Boolean;
begin
try
 result:=false;
 sqlGdprGost.ParamByName('POSEBA_ID').AsInteger:=poseba_id;
// if pgostid<>0 then
    sqlGdprGost.ParamByName('PGOST_ID').AsFloat:=pgostid;
 if pvo=0 then
    pvo:=1;
 sqlGdprGost.ParamByName('PVO').AsInteger:=pvo;
 sqlGdprGost.ParamByName('PIZVOR').AsString:=pizvor;
 sqlGdprGost.ParamByName('POPIS').AsString:=popis;
 sqlGdprGost.ExecSQL;
 if sqlGdprGost.RowsAffected>0 then
    result:=true;
except
end;
end;

function TdmKronologija.gdpr_partner( poseba_id, ppartnerid,pvo:integer; pizvor, popis:string):Boolean;
begin
try
 result:=false;
 sqlGdprPartner.ParamByName('POSEBA_ID').AsInteger:=poseba_id;
// if ppartnerid<>0 then
    sqlGdprPartner.ParamByName('PPARTNER_ID').AsInteger:=ppartnerid;
 if pvo=0 then
    pvo:=1;
 sqlGdprPartner.ParamByName('PVO').AsInteger:=pvo;
// if pizvor<>'' then
   sqlGdprPartner.ParamByName('PIZVOR').AsString:=pizvor;
// if popis<>'' then
   sqlGdprPartner.ParamByName('POPIS').AsString:=popis;
 sqlGdprPartner.ExecSQL;
 if sqlGdprPartner.RowsAffected>0 then
    result:=true;
except
end;
end;

function TdmKronologija.gdpr_rezervacija( poseba_id, prezervacijaid,pvo:integer;  pizvor, popis:string):Boolean;
begin
try
 result:=false;
 sqlGdprRezervacija.ParamByName('POSEBA_ID').AsInteger:=poseba_id;
// if prezervacijaid<>0 then
    sqlGdprRezervacija.ParamByName('PREZERVACIJA_ID').AsInteger:=prezervacijaid;
 if pvo=0 then
    pvo:=1;
 sqlGdprRezervacija.ParamByName('PVO').AsInteger:=pvo;
 sqlGdprRezervacija.ParamByName('PIZVOR').AsString:=pizvor;
 sqlGdprRezervacija.ParamByName('POPIS').AsString:=popis;
 sqlGdprRezervacija.ExecSQL;
 if sqlGdprRezervacija.RowsAffected>0 then
    result:=true;
except
end;
end;

function TdmKronologija.gdpr_oseba(poseba_id, pzaosebaid,pvo:integer;  pizvor, popis:string):Boolean;
begin
try
 result:=false;
 sqlGdprOseba.ParamByName('POSEBA_ID').AsInteger:=poseba_id;
// if pzaosebaid<>0 then
    sqlGdprOseba.ParamByName('PZAOSEBA_ID').AsInteger:=pzaosebaid;
 if pvo=0 then
    pvo:=1;
 sqlGdprOseba.ParamByName('PVO').AsInteger:=pvo;
 sqlGdprOseba.ParamByName('PIZVOR').AsString:=pizvor;
 sqlGdprOseba.ParamByName('POPIS').AsString:=popis;
 sqlGdprOseba.ExecSQL;
 if sqlGdprOseba.RowsAffected>0 then
    result:=true;
except
end;
end;

Function TdmKronologija.gdpr_racun( poseba_id, pracunid,pvo:integer;  pizvor, popis:string):Boolean;
begin
try
 result:=false;
 sqlGdprRacun.ParamByName('POSEBA_ID').AsInteger:=poseba_id;
// if pracunid<>0 then
    sqlGdprRacun.ParamByName('PRACUN_ID').AsInteger:=pracunid;
 if pvo=0 then
    pvo:=1;
 sqlGdprRacun.ParamByName('PVO').AsInteger:=pvo;
 sqlGdprRacun.ParamByName('PIZVOR').AsString:=pizvor;
 sqlGdprRacun.ParamByName('POPIS').AsString:=popis;
 sqlGdprRacun.ExecSQL;
 if sqlGdprRacun.RowsAffected>0 then
    result:=true;
except
end;
end;

Function TdmKronologija.gdpr_napotnica( poseba_id, pnapotnicaid,pvo:integer;  pizvor, popis:string):Boolean;
begin
try
 result:=false;
 sqlGdprNapotnica.ParamByName('POSEBA_ID').AsInteger:=poseba_id;
// if pnapotnicaid<>0 then
    sqlGdprNapotnica.ParamByName('PNAPOTNICA_ID').AsInteger:=pnapotnicaid;
 if pvo=0 then
    pvo:=1;
 sqlGdprNapotnica.ParamByName('PVO').AsInteger:=pvo;
 sqlGdprNapotnica.ParamByName('PIZVOR').AsString:=pizvor;
 sqlGdprNapotnica.ParamByName('POPIS').AsString:=popis;
 sqlGdprNapotnica.ExecSQL;
 if sqlGdprNapotnica.RowsAffected>0 then
    result:=true;
except
end;
end;



end.
