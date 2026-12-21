unit DataCenikiSestave;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataCenikiSestaveOsnova, DB, Wwdatsrc, Wwtable;

type
  TdmCenikiSestave = class(TdmCenikiSestaveOsnova)
    dsCenikiSestave: TwwDataSource;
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
  dmCenikiSestave: TdmCenikiSestave;

implementation

{$R *.DFM}
procedure TdmCenikiSestave.PostaviRangeInKljuc(Prikaz,Sort:Integer);
{ Glede na prikaz in sort postavi range in kljuc }
begin
  if Sort = 0 then
    Tabela.IndexFieldNames := 'CENIK_AI;VRSTA_STORITVE;STORITEV_ID'
  end;

procedure TdmCenikiSestave.GetImenaPrikazov(Seznam:TStringList);
{ napolni seznam z imeni prikazov/filtrov }
begin
  Seznam.Add('Vsi');
end;

procedure TdmCenikiSestave.GetImenaSortov(Prikaz:Integer;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Šifra');
end;


end.
