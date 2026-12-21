unit DataNazivi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataNaziviOsnova, DB;

type
  TdmNazivi = class(TdmNaziviOsnova)
    dsNazivi: TDataSource;
    procedure dmNaziviCreate(Sender: TObject);
  private
    { Private declarations }
    FTekocaVrstaStoritve : Integer;
    FTekocaJezikovnaSkupina : Integer;

    procedure SetTekocaVrsta(Value:Integer);virtual;
    procedure SetTekocaJezikovnaSkupina(Value:Integer);virtual;
    procedure PostaviRangeInKljuc;
  public
    { Public declarations }
    function Search(SearchStr : string):Boolean;

    property TekocaVrstaStoritve : Integer read FTekocaVrstaStoritve write SetTekocaVrsta;
    property TekocaJezikovnaSkupina : Integer
             read FTekocaJezikovnaSkupina write SetTekocaJezikovnaSkupina;
  end;

var
  dmNazivi: TdmNazivi;

implementation

uses
  DataStoritve, DataStoritveOsnova, DataJezikovneSkupine;

{$R *.DFM}

procedure TdmNazivi.dmNaziviCreate(Sender: TObject);
begin
  inherited;
  FTekocaVrstaStoritve := VSE_VRSTE;
(*  FTekocaJezikovnaSkupina := 1;
  PostaviRangeInKljuc; *)
end;

procedure TdmNazivi.SetTekocaVrsta(Value:Integer);
begin
  if FTekocaVrstaStoritve<>Value then
    begin
      FTekocaVrstaStoritve := Value;
      PostaviRangeInKljuc;
    end;
end;

procedure TdmNazivi.SetTekocaJezikovnaSkupina(Value:Integer);
begin
  if FTekocaJezikovnaSkupina<>Value then
    begin
      FTekocaJezikovnaSkupina := Value;
      PostaviRangeInKljuc;
    end;
end;

procedure TdmNazivi.PostaviRangeInKljuc;
var
  Kljuc : string;
begin
  if FTekocaVrstaStoritve<>VSE_VRSTE then
    Kljuc := 'VRSTA_STORITVE;'
  else
    Kljuc := '';
  Kljuc := Kljuc+'JEZIKOVNA_SKUPINA;NAZIV';
  tblNazivi.IndexFieldNames := Kljuc;
  if FTekocaVrstaStoritve<>VSE_VRSTE then
    begin
      tblNazivi.CancelRange;
      tblNazivi.SetRange([FTekocaVrstaStoritve,FTekocaJezikovnaSkupina],
                         [FTekocaVrstaStoritve,FTekocaJezikovnaSkupina]);
    end
  else
    begin
      tblNazivi.CancelRange;
      tblNazivi.SetRange([FTekocaJezikovnaSkupina],[FTekocaJezikovnaSkupina])
    end;
end;

function TdmNazivi.Search(SearchStr : string):Boolean;
begin
  Result := True;
  if SearchStr='' then { nic }
    begin
      if FTekocaVrstaStoritve = VSE_VRSTE then
        tblNazivi.FindNearest([FTekocaJezikovnaSkupina,SearchStr])
      else
        tblNazivi.FindNearest([FTekocaVrstaStoritve,FTekocaJezikovnaSkupina,SearchStr])
    end;
end;


end.
