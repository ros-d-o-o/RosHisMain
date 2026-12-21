unit DataCenikiVrstice;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataCenikiVrsticeOsnova, DB, Wwdatsrc, Wwtable;

type
  TdmCenikiVrstice = class(TdmCenikiVrsticeOsnova)
    dsCenikiVrstice: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure PostaviRangeInKljuc(Prikaz,Sort:Integer);override;
    { Glede na prikaz in sort postavi range in kljuc }
    procedure GetImenaPrikazov(Seznam:TStringList);override;
    { napolni seznam z imeni prikazov/filtrov }
    procedure GetImenaSortov(Prikaz:Integer;Seznam:TStringList);override;
  end;

var
  dmCenikiVrstice: TdmCenikiVrstice;

implementation

{$R *.DFM}
procedure TdmCenikiVrstice.PostaviRangeInKljuc(Prikaz,Sort:Integer);
{ Glede na prikaz in sort postavi range in kljuc }
begin
  if Sort = 0 then
    Tabela.IndexFieldNames := 'SES_CENIK_AI;VALUTA_ID'
end;

procedure TdmCenikiVrstice.GetImenaPrikazov(Seznam:TStringList);
{ napolni seznam z imeni prikazov/filtrov }
begin
  Seznam.Add('Vsi');
end;

procedure TdmCenikiVrstice.GetImenaSortov(Prikaz:Integer;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Šifra');
end;


end.
