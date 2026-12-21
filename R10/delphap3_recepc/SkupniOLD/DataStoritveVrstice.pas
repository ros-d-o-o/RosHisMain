unit DataStoritveVrstice;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataStoritveVrsticeOsnova, DB, Wwdatsrc, Wwtable;

type
  TdmStoritveVrstice = class(TdmStoritveVrsticeOsnova)
    dsStoritveVrstice: TwwDataSource;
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
  dmStoritveVrstice: TdmStoritveVrstice;

implementation

{$R *.DFM}

procedure TdmStoritveVrstice.PostaviRangeInKljuc(Prikaz,Sort:Integer);
{ Glede na prikaz in sort postavi range in kljuc }
begin
  if Sort = 0 then
    Tabela.IndexFieldNames := 'STORITEV_AI;VALUTA_ID'
end;

procedure TdmStoritveVrstice.GetImenaPrikazov(Seznam:TStringList);
{ napolni seznam z imeni prikazov/filtrov }
begin
  Seznam.Add('Vsi');
end;

procedure TdmStoritveVrstice.GetImenaSortov(Prikaz:Integer;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Šifra');
end;

end.
