unit DataStoritve;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataStoritveOsnova, DB, Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmStoritve = class(TdmStoritveOsnova)
    dsStoritve: TDataSource;
    tblStoritveTujnaziv: TStringField;
    sqlTarifa: TFDQuery;
    tblStoritveNazivTarife: TStringField;
    tblStoritveProcentTarife: TFloatField;
    tblStoritveNazivKriterija: TStringField;
    tblStoritveTujnazivrezervacija: TStringField;
    sqlVrstePop: TFDQuery;
    tblStoritveNazivVrstePop: TStringField;
    tblStoritveNazivStrM: TStringField;
    tblStoritveNazivTrgBlago: TStringField;
    tblStoritveNazivMKT_tip_storitve: TStringField;
    procedure dmStoritveCreate(Sender: TObject);
    procedure tblStoritveCalcFields(DataSet: TDataSet);
    procedure tblStoritveFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure tblStoritveBeforeDelete(DataSet: TDataSet);
    procedure tblStoritveBeforePost(DataSet: TDataSet);
  private
    FTekocaVrstaStoritve : Integer;
    FTekocaJS   : Integer;
    FTekociKrit : Integer;
    FTekociSort : Integer;

    procedure SetTekocaJS(Value:Integer);
    procedure SetTekociKrit(Value:Integer);
    procedure SetTekocaVrsta(Value:Integer);
    procedure SetTekociSort(Value:Integer);

    procedure PostaviRangeInKljuc;
    function  GetImeTekoceVrste:string;
  public
    PrikaziNeaktivne : boolean;
    function Search(SearchStr : string):Boolean;

    procedure PripraviZapisStoritve(VrstaOperacije:Integer);override;
    { 0 - novi, 1 - spreminjanje, 2 - nova sestavina, 3 - sprememba sestavine }
    { 4 - novi zapis brez podajanja sifre - za sifro poskrbi klicatelj }

    property TekocaVrstaStoritve : Integer
             read FTekocaVrstaStoritve write SetTekocaVrsta;
    property TekocaJS : Integer read FTekocaJS write SetTekocaJS;
    property TekociKrit : Integer read FTekociKrit write SetTekociKrit;
    property ImeTekoceVrste:string read GetImeTekoceVrste;
    property TekociSort : Integer read FTekociSort write SetTekociSort;
  end;

var
  dmStoritve: TdmStoritve;

implementation

uses
  DataImena, FinGlob, FormIzbiraVrste, DataNazivi, DataNaziviOsnova, RecpGlob, 
  DataStor_kriterij, Global_params, UnitListeREC, UnitPrevod, DataKronologija, 
  AppGlob;

{$R *.DFM}

procedure TdmStoritve.SetTekocaVrsta(Value:Integer);
begin
  if FTekocaVrstaStoritve<>Value then
    begin
      FTekocaVrstaStoritve := Value;
      PostaviRangeInKljuc;
    end;
end;

procedure TdmStoritve.SetTekocaJS(Value:Integer);
begin
  if FTekocaJS<>Value then
    begin
      FTekocaJS := Value;
      tblStoritve.Refresh;
    end;
end;

procedure TdmStoritve.SetTekociKrit(Value:Integer);
begin
  if FTekociKrit<>Value then
    begin
      FTekociKrit := Value;
      tblStoritve.Refresh;
    end;
end;

procedure TdmStoritve.SetTekociSort(Value:Integer);
begin
  if FTekociSort<>Value then
    begin
      FTekociSort := Value;
      PostaviRangeInKljuc;
    end;
end;

procedure TdmStoritve.PostaviRangeInKljuc;
var
  Kljuc : string;
begin
//  tblStoritve.DisableControls;
  if FTekocaVrstaStoritve<>VSE_VRSTE then
    begin
      Kljuc := 'VRSTA_STORITVE;';
      if FTekociSort=1 then
        Kljuc := Kljuc+'STORITEV_ID'
      else
        Kljuc := Kljuc+'NAZIV';
    end
  else
    Kljuc := 'NAZIV';
  if tblStoritve.IndexFieldNames <> Kljuc then
    tblStoritve.IndexFieldNames := Kljuc;
  if FTekocaVrstaStoritve<>VSE_VRSTE then
    begin
      tblStoritve.Filtered := true;
//      tblStoritve.Filtered := false;
      tblStoritve.CancelRange;
      tblStoritve.SetRange([FTekocaVrstaStoritve],[FTekocaVrstaStoritve]);
    end
  else begin
    tblStoritve.CancelRange;
//    if Recepc_Zdrav_prm<>'X' then
      tblStoritve.Filtered := true;
  end;
//  tblStoritve.EnableControls;
end;

procedure TdmStoritve.PripraviZapisStoritve(VrstaOperacije:Integer);
{ 0 - novi, 1 - spreminjanje, 2 - nova sestavina, 3 - sprememba sestavine }
{ 4 - novi zapis brez podajanja sifre - za sifro poskrbi klicatelj }
var
  Vrsta : Integer;
begin
  if VrstaOperacije = 4 then { generiranje praznega zapisa brez podajanja sifre }
    inherited PripraviZapisStoritve(0) { novi }
  else
    begin
      inherited PripraviZapisStoritve(VrstaOperacije);
      if VrstaOperacije in [0,2] then { novi }
        begin
          if FTekocaVrstaStoritve=VSE_VRSTE then { potrebujemo vrsto }
            begin
              if not frmIzbiraVrste.IzbiraVrsteStoritve(True,Vrsta) then
                begin
                  tblStoritve.Cancel;
                  Abort;
                end;
            end
          else
            Vrsta := FTekocaVrstaStoritve;
          tblStoritve['VRSTA_STORITVE'] := Vrsta;
          tblStoritve['STORITEV_ID'] := dmStoritveOsnova.NovaSifraStoritve(Vrsta);
          if Vrsta>9 then
            tblStoritvePOPUST_VRSTA.AsInteger := 5
          else
            tblStoritvePOPUST_VRSTA.AsInteger := Vrsta;

          if Vrsta = 3 then begin
            tblStoritveM_HOTEL_OK.AsInteger  := 1;
            tblStoritveM_ACCESS_OK.AsInteger  := 1;
          end
          else begin
            tblStoritveM_HOTEL_OK.AsInteger  := 0;
            tblStoritveM_ACCESS_OK.AsInteger  := 0;
          end;
        end;
    end;
end;

function TdmStoritve.GetImeTekoceVrste:string;
begin
  if FTekocaVrstaStoritve = VSE_VRSTE then
    Result := PrevedenTekst('Vse vrste storitev')
  else
    Result := dmImena.ImeVrste[FTekocaVrstaStoritve];
end;

procedure TdmStoritve.dmStoritveCreate(Sender: TObject);
begin
  sqlTarifa.Open;
  sqlVrstePop.Open;
  tblStoritve.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  tblStoritve.Open;
  FTekocaVrstaStoritve := VSE_VRSTE;
  FTekocaJS := 0;
  FTekociKrit := 0;
  PostaviRangeInKljuc;
end;

function TdmStoritve.Search(SearchStr : string):Boolean;
begin
  Result := True;
  if SearchStr<>'' then { nic }
    begin
      if FTekocaVrstaStoritve = VSE_VRSTE then
        Result := tblStoritve.Locate('Naziv',SearchStr,[loCaseInsensitive,loPartialKey])
      else if FTekociSort = 0 then { po nazivu }
         Result := tblStoritve.Locate('VRSTA_STORITVE;NAZIV',VarArrayOf([FTekocaVrstaStoritve,SearchStr]),[loCaseInsensitive,loPartialKey])
      else
        begin
          Result := IsNumber(SearchStr);
          if Result then
            tblStoritve.FindNearest([FTekocaVrstaStoritve,StrToIntDef(SearchStr,0)]);
        end;
    end;
end;

procedure TdmStoritve.tblStoritveCalcFields(DataSet: TDataSet);
var
  Naz_rac,Naz_rez : string;
begin
  inherited;
  if FTekocaJS<>0 then begin
    dmNaziviOsnova.PodajNazivStoritve(FTekocaJS,
                                      tblStoritveVRSTA_STORITVE.AsInteger,
                                      tblStoritveSTORITEV_ID.AsInteger,
                                      Naz_rac,Naz_rez);
    tblStoritve['Tuj naziv'] := Naz_rac;
    tblStoritve['Tuj naziv - rezervacija'] := Naz_rez;
  end
  else begin
    tblStoritve['Tuj naziv'] := '';
    tblStoritve['Tuj naziv - rezervacija'] := '';
  end;

  if FTekociKrit<>0 then begin
    case FTekociKrit of
      1 : tblStoritve['NazivKriterija'] := dmStor_kriterij.NazivKriterija(1,tblStoritveKRITERIJ_ID_1.AsInteger);
      2 : tblStoritve['NazivKriterija'] := dmStor_kriterij.NazivKriterija(2,tblStoritveKRITERIJ_ID_2.AsInteger);
      3 : tblStoritve['NazivKriterija'] := dmStor_kriterij.NazivKriterija(3,tblStoritveKRITERIJ_ID_3.AsInteger);
      4 : tblStoritve['NazivKriterija'] := dmStor_kriterij.NazivKriterija(4,tblStoritveKRITERIJ_ID_4.AsInteger);
    end;
  end;

  if tblStoritveSTR_MESTO_ID.AsInteger <> 0 then
    tblStoritveNazivStrM.AsString := NazivSTR_MEST(tblStoritveSTR_MESTO_ID.AsInteger);

  if (TrgBlago_prm <> '') AND (tblStoritveVRSTA_STORITVE.AsInteger in [5,7]) AND
                              (tblStoritveVEZNASIFRA_ID.AsString <> '') AND
                              (tblStoritveVEZNASIFRA_ID.AsInteger <> 0) then
    tblStoritveNazivTrgBlago.AsString := NazivGAST_Nivo4(tblStoritveVEZNASIFRA_ID.AsInteger);

  if Recepcija_prm = 'HIT' then
    tblStoritveNazivMKT_tip_storitve.AsString := NazivTipStoritev(dmStoritve.tblStoritveMKT_TIP_STORITVE_ID.AsInteger);
end;

procedure TdmStoritve.tblStoritveFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  inherited;

  Accept := PrikaziNeaktivne OR (tblStoritveNEAKTIVNO.AsString<>'1');

  if Accept AND (FTekocaVrstaStoritve=VSE_VRSTE) then
    Accept := (Recepc_Zdrav_prm='X') OR
              ((Recepc_Zdrav_prm='R') AND (tblStoritveVRSTA_STORITVE.AsInteger in [1..6])) OR
              ((Recepc_Zdrav_prm='RZ') AND (tblStoritveVRSTA_STORITVE.AsInteger in [1..7])) OR
              ((Recepc_Zdrav_prm='Z2') AND (tblStoritveVRSTA_STORITVE.AsInteger in [6,7])) OR
              ((Recepc_Zdrav_prm='W2') AND (tblStoritveVRSTA_STORITVE.AsInteger in [11,12])) OR
              ((Recepc_Zdrav_prm='ZW') AND (tblStoritveVRSTA_STORITVE.AsInteger in [6,7,11,12])) OR
              ((Recepc_Zdrav_prm='Z') AND (tblStoritveVRSTA_STORITVE.AsInteger = 7));
end;

procedure TdmStoritve.tblStoritveBeforeDelete(DataSet: TDataSet);
begin
  inherited;
  dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
               'BRISANJE STORITVE - STOR:'+ IntToStr(tblStoritveVRSTA_STORITVE.AsInteger)+'/'+
                                                     IntToStr(tblStoritveSTORITEV_ID.AsInteger)+' '+
                                                     tblStoritveNAZIV.AsString+'   '+
                                         'tarifa: '+ IntToStr(tblStoritveTARIFA_ID.AsInteger)+' '+
                                         'kriterij: '+ IntToStr(tblStoritveKRITERIJ_ID_1.AsInteger)+' '+
                                         'str.m.: '+ IntToStr(tblStoritveSTR_MESTO_ID.AsInteger)+' '+
                                         'popust: '+ IntToStr(tblStoritvePOPUST_VRSTA.AsInteger));
end;

procedure TdmStoritve.tblStoritveBeforePost(DataSet: TDataSet);
var
  Tekst : string;
begin
  inherited;

  if tblStoritve.State = dsInsert then
    Tekst := 'VPIS NOVE STORITVE - STOR:'
  else
    Tekst := 'SPREMEMBA STORITVE - STOR:';

  dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
               Tekst + IntToStr(tblStoritveVRSTA_STORITVE.AsInteger)+'/'+
                       IntToStr(tblStoritveSTORITEV_ID.AsInteger)+' '+
                       tblStoritveNAZIV.AsString+'   '+
               'tarifa: '+ IntToStr(tblStoritveTARIFA_ID.AsInteger)+' '+
               'kriterij: '+ IntToStr(tblStoritveKRITERIJ_ID_1.AsInteger)+' '+
               'str.m.: '+ IntToStr(tblStoritveSTR_MESTO_ID.AsInteger)+' '+
               'popust: '+ IntToStr(tblStoritvePOPUST_VRSTA.AsInteger));
end;

end.
