unit DataStoritveVrste;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataStoritveVrsteOsnova, DB, Wwdatsrc, Wwtable;

type
  TdmStoritveVrste = class(TdmStoritveVrsteOsnova)
    dsStoritvevrste: TwwDataSource;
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
  dmStoritveVrste: TdmStoritveVrste;

implementation

{$R *.DFM}

procedure TdmStoritveVrste.PostaviRangeInKljuc(Prikaz,Sort:Integer);
{ Glede na prikaz in sort postavi range in kljuc }
begin
  if Sort = 0 then
    Tabela.IndexFieldNames := 'VRSTA_STORITVE'
  else
    Tabela.IndexFieldNames := 'NAZIV';
end;

procedure TdmStoritveVrste.GetImenaPrikazov(Seznam:TStringList);
{ napolni seznam z imeni prikazov/filtrov }
begin
  Seznam.Add('Vsi');
end;

procedure TdmStoritveVrste.GetImenaSortov(Prikaz:Integer;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Šifra');
  Seznam.Add('Naziv');
end;

end.
