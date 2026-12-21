unit DataBlokirane;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Wwdatsrc, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmBlokirane = class(TDataModule)
    sqlBlokirane: TFDQuery;
    dsBlokirane: TwwDataSource;
    sqlBlok_lista: TFDQuery;
    dsBlok_lista: TwwDataSource;
    sqlBlokiraneOBRAT_ID: TFloatField;
    sqlBlokiraneVRSTA_PROSTORA: TFloatField;
    sqlBlokiraneTIP_PROSTOR_ID: TFloatField;
    sqlBlokiranePROSTOR_ID: TFloatField;
    sqlBlokiraneDATUM_ZAC: TDateTimeField;
    sqlBlokiraneDATUM_KON: TDateTimeField;
    sqlBlokiraneGOST_ID: TFloatField;
    sqlBlokiraneNAZIV_OSEBA: TStringField;
    sqlBlokiraneOPOMBA: TStringField;
    sqlBlokiraneBLOKIRANA_AI: TFloatField;
    sqlBlok_listaPROSTOR_ID: TFloatField;
    sqlBlok_listaDATUM_ZAC: TDateTimeField;
    sqlBlok_listaDATUM_KON: TDateTimeField;
    sqlBlok_listaBLOKIRANA_AI: TFloatField;
    sqlBlok_listaNAZIV_DOL: TStringField;
    sqlBlok_listaREZERVACIJA_ID: TFloatField;
    sqlBlok_listaOPOMBA: TStringField;
    sqlBlok_listaImeGosta: TStringField;
    sqlBlok_listaNAZIV_SOB: TStringField;
    sqlBlok_listaOpis: TStringField;
    sqlBlokiraneOBLIKA: TStringField;
    sqlBlokiraneSTATUS: TStringField;
    sqlBlokiraneOSEBA_ID: TFloatField;
    procedure sqlBlokiraneNewRecord(DataSet: TDataSet);
    procedure sqlBlokiraneBeforeOpen(DataSet: TDataSet);
    procedure sqlBlok_listaCalcFields(DataSet: TDataSet);
    procedure sqlBlokiraneBeforeDelete(DataSet: TDataSet);
    procedure sqlBlokiraneBeforePost(DataSet: TDataSet);
    procedure sqlBlokiraneAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    AktivnaBlokirana:Integer;
    TekociObrat : Integer;
  end;

var
  dmBlokirane: TdmBlokirane;

implementation

uses
  UnitListeREC, DataSQL, UnitKonvertSQL, DataAutoincBlokirane, DataKronologija, 
  UnitPrevod, AppGlob, Global_params, DataCheckPTT;

{$R *.DFM}

procedure TdmBlokirane.sqlBlokiraneNewRecord(DataSet: TDataSet);
begin
  sqlBlokirane['BLOKIRANA_AI'] :=  dmAIBlokirane.NovaSifra('BLOKIRANA_AI');
  sqlBlokirane['OBRAT_ID'] := TekociObrat;
  sqlBlokirane['VRSTA_PROSTORA'] := 0;
  sqlBlokirane['DATUM_ZAC'] := Date;
  sqlBlokirane['DATUM_KON'] := Date+1;
  sqlBlokirane['OBLIKA'] := 0;
end;

procedure TdmBlokirane.sqlBlokiraneBeforeOpen(DataSet: TDataSet);
begin
  sqlBlokirane.ParamByName('Blok').AsInteger := AktivnaBlokirana;
end;

procedure TdmBlokirane.sqlBlok_listaCalcFields(DataSet: TDataSet);
begin
  if Trim(sqlBlok_listaNAZIV_sob.AsString) = '' then
    sqlBlok_lista['ImeGosta'] := sqlBlok_listaNAZIV_dol.AsString
  else
    sqlBlok_lista['ImeGosta'] := sqlBlok_listaNAZIV_sob.AsString;


  if sqlBlok_listaREZERVACIJA_ID.AsInteger = -1 then
    sqlBlok_lista['Opis'] := PrevedenTekst('Premestitev')
  else if sqlBlok_listaREZERVACIJA_ID.AsInteger = -2 then
    sqlBlok_lista['Opis'] := PrevedenTekst('Blokirana')
  else
    sqlBlok_lista['Opis'] := PrevedenTekst('Rezervacija ')+IntToStr(sqlBlok_listaREZERVACIJA_ID.AsInteger);

end;

procedure TdmBlokirane.sqlBlokiraneAfterPost(DataSet: TDataSet);
begin
  if Facility then
    dmCheckPTT.ZapisiStatusSobeFacility(3, sqlBlokiraneOBRAT_ID.AsInteger,sqlBlokiranePROSTOR_ID.AsInteger,
                                           sqlBlokiraneDATUM_ZAC.AsDateTime,sqlBlokiraneDATUM_KON.AsDateTime, sqlBlokiraneNAZIV_OSEBA.AsString);
end;

procedure TdmBlokirane.sqlBlokiraneBeforeDelete(DataSet: TDataSet);
var
  tekst : string;
begin
  tekst := 'BRISANJE BLOKIRANE SOBE - BS:';

  dmKronologija.VpisiKronologijo(sqlBlokiraneOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     tekst+
                     IntToStr(sqlBlokiraneBLOKIRANA_AI.AsInteger)+
                     ' - Soba:' + IntToStr(sqlBlokiranePROSTOR_ID.AsInteger)+
                     ' - ' + sqlBlokiraneNAZIV_OSEBA.AsString+
                     '   ' + DateToStr(sqlBlokiraneDATUM_ZAC.AsDateTime)+
                     ' - ' + DateToStr(sqlBlokiraneDATUM_KON.AsDateTime));
  if Facility then
    dmCheckPTT.ZapisiStatusSobeFacility(0, sqlBlokiraneOBRAT_ID.AsInteger,sqlBlokiranePROSTOR_ID.AsInteger,
                                           sqlBlokiraneDATUM_ZAC.AsDateTime,sqlBlokiraneDATUM_KON.AsDateTime, sqlBlokiraneNAZIV_OSEBA.AsString);
end;

procedure TdmBlokirane.sqlBlokiraneBeforePost(DataSet: TDataSet);
var
  tekst : string;
begin
  sqlBlokirane['OSEBA_ID'] := AppGlob.Uporabnik;

  if sqlBlokirane.State=dsInsert then
    tekst := 'VPIS BLOKIRANE SOBE     - BS:'
  else
    tekst := 'SPREMEMBA BLOKIRANE SOBE- BS:';

  dmKronologija.VpisiKronologijo(sqlBlokiraneOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     tekst+
                     IntToStr(sqlBlokiraneBLOKIRANA_AI.AsInteger)+
                     ' - Soba:' + IntToStr(sqlBlokiranePROSTOR_ID.AsInteger)+
                     ' - ' + sqlBlokiraneNAZIV_OSEBA.AsString+
                     '   ' + DateToStr(sqlBlokiraneDATUM_ZAC.AsDateTime)+
                     ' - ' + DateToStr(sqlBlokiraneDATUM_KON.AsDateTime));
end;

end.
