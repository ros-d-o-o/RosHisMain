unit DataStoritveSestava;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  Wwdatsrc, Wwtable, DataStoritveSestavaOsnova;

type
  TdmStoritveSestava = class(TdmStoritveSestavaOsnova)
    dsStoritveSestava: TwwDataSource;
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
  dmStoritveSestava: TdmStoritveSestava;

implementation

{$R *.DFM}

procedure TdmStoritveSestava.PostaviRangeInKljuc(Prikaz,Sort:Integer);
{ Glede na prikaz in sort postavi range in kljuc }
begin
  if Sort = 0 then
    Tabela.IndexFieldNames := 'VRSTA_STORITVE;STORITEV_ID;SES_VRSTA_STORITVE;SES_STORITEV_ID'
  else
    Tabela.IndexFieldNames := 'SES_VRSTA_STORITVE;SES_STORITEV_ID;VRSTA_STORITVE;STORITEV_ID';
end;

procedure TdmStoritveSestava.GetImenaPrikazov(Seznam:TStringList);
{ napolni seznam z imeni prikazov/filtrov }
begin
  Seznam.Add('Vsi');
end;

procedure TdmStoritveSestava.GetImenaSortov(Prikaz:Integer;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Šifra 1');
  Seznam.Add('Šifra 2');
end;

end.
