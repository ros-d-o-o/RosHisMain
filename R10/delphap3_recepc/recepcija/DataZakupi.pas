unit DataZakupi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataZakupiOsnova, Db;

type
  TdmZakupi = class(TdmZakupiOsnova)
    dsZakupi: TDataSource;
    tblZakupiOpistipa: TStringField;
    tblZakupiNazivobrata: TStringField;
    procedure tblZakupiNewRecord(DataSet: TDataSet);
    procedure tblZakupiCalcFields(DataSet: TDataSet);
    procedure tblZakupiBeforePost(DataSet: TDataSet);
    procedure tblZakupiBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmZakupi: TdmZakupi;

implementation

uses
  DataTipiProstorov, DataPogodbe, RecpGlob, DataKronologija, AppGlob;

{$R *.DFM}

procedure TdmZakupi.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  {Seznam.Add('Obrat=POGODBA_ID;OBRAT_ID;DATUM_OD;TIP_PROSTOR_ID');}
  Seznam.Add('Obrat,datum=POGODBA_ID;OBRAT_ID;DATUM_OD;TIP_PROSTOR_ID');
  Seznam.Add('Obrat,tip=POGODBA_ID;OBRAT_ID;TIP_PROSTOR_ID;DATUM_OD');
  Seznam.Add('Datum,obrat=POGODBA_ID;DATUM_OD;OBRAT_ID;TIP_PROSTOR_ID');
  Seznam.Add('Tip,obrat=POGODBA_ID;TIP_PROSTOR_ID;OBRAT_ID;DATUM_OD');
end;

procedure TdmZakupi.tblZakupiNewRecord(DataSet: TDataSet);
begin
  inherited;
  with dmPogodbe do
    begin
      tblZakupiPOGODBA_ID.AsInteger := TekociPrikaz;
      tblZakupiOBRAT_ID.AsInteger := TekociObrat;
      tblZakupiTIP_PROSTOR_ID.AsInteger := 0;
      tblZakupiDATUM_OD.AsDateTime := tblPogodbeDAT_VELJ_OD.AsDateTime;
      tblZakupiDATUM_DO.AsDateTime := tblPogodbeDAT_VELJ_DO.AsDateTime;
      tblZakupiPARTNER_ID.AsInteger := tblPogodbePOG_PARTNER_ID.AsInteger;
      tblZakupiSTEVILO.AsInteger := 1;
      tblZakupiOPCIJA.AsInteger := 0;
    end;
end;

procedure TdmZakupi.tblZakupiCalcFields(DataSet: TDataSet);
var
  Obrat : Integer;
begin
  Obrat := tblZakupiOBRAT_ID.AsInteger;
  if Obrat<0 then
    Obrat := 0;
  tblZakupiNazivobrata.AsString := NazivObrata(Obrat);
                                   {SeznamObratov[PozicijaObrata(Obrat)];}
end;

procedure TdmZakupi.tblZakupiBeforePost(DataSet: TDataSet);
var
  tekst : string;
begin
  if tblZakupi.State=dsInsert then
    tekst := 'VPIS ZAKUPA      - POG:'
  else
    tekst := 'SPREMEMBA ZAKUPA - POG:';

  dmKronologija.VpisiKronologijo(tblZakupiOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                   tekst+
                   IntToStr(tblZakupiPOGODBA_ID.AsInteger)+
                   ' tip:'+ IntToStr(tblZakupiTIP_PROSTOR_ID.AsInteger)+
                   ' sob:'+ IntToStr(tblZakupiSTEVILO.AsInteger)+
                   '   '  + DateToStr(tblZakupiDATUM_OD.AsDateTime)+
                   ' - '  + DateToStr(tblZakupiDATUM_DO.AsDateTime));
end;

procedure TdmZakupi.tblZakupiBeforeDelete(DataSet: TDataSet);
var
  tekst : string;
begin
  tekst := 'BRISANJE ZAKUPA  - POG:';

  dmKronologija.VpisiKronologijo(tblZakupiOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                   tekst+
                   IntToStr(tblZakupiPOGODBA_ID.AsInteger)+
                   ' tip:'+ IntToStr(tblZakupiTIP_PROSTOR_ID.AsInteger)+
                   ' sob:'+ IntToStr(tblZakupiSTEVILO.AsInteger)+
                   '   '  + DateToStr(tblZakupiDATUM_OD.AsDateTime)+
                   ' - '  + DateToStr(tblZakupiDATUM_DO.AsDateTime));
end;

end.
