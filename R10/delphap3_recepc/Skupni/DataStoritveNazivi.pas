unit DataStoritveNazivi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataStoritveNaziviOsnova, DB, Wwtable, Wwdatsrc;

type
  TdmStoritveNazivi = class(TdmStoritveNaziviOsnova)
    dsStoritve: TwwDataSource;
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
  dmStoritveNazivi: TdmStoritveNazivi;

implementation

{$R *.DFM}

procedure TdmStoritveNazivi.PostaviRangeInKljuc(Prikaz,Sort:Integer);
{ Glede na prikaz in sort postavi range in kljuc }
begin
  if Sort = 0 then
    Tabela.IndexFieldNames := 'JEZIKOVNA_SKUPINA;STORITEV_ID'
  else
    Tabela.IndexFieldNames := 'JEZIKOVNA_SKUPINA;NAZIV';
end;

procedure TdmStoritveNazivi.GetImenaPrikazov(Seznam:TStringList);
{ napolni seznam z imeni prikazov/filtrov }
begin
  Seznam.Add('Vsi');
end;

procedure TdmStoritveNazivi.GetImenaSortov(Prikaz:Integer;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Šifra');
  Seznam.Add('Naziv');
end;

end.
