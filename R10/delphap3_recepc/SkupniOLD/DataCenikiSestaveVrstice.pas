unit DataCenikiSestaveVrstice;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataCenikiSestaveVrsticeOsnova, DB, Wwdatsrc, Wwtable;

type
  TdmCenikiSestaveVrstice = class(TdmCenikiSestaveVrsticeOsnova)
    dsCenikiSestaveVrstice: TwwDataSource;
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
  dmCenikiSestaveVrstice: TdmCenikiSestaveVrstice;

implementation

{$R *.DFM}
procedure TdmCenikiSestaveVrstice.PostaviRangeInKljuc(Prikaz,Sort:Integer);
{ Glede na prikaz in sort postavi range in kljuc }
begin
  if Sort = 0 then
    Tabela.IndexFieldNames := 'CENIK_AI;VALUTA_ID'
  else
    Tabela.IndexFieldNames := 'SES_CENIK_AI;VALUTA_ID';
end;

procedure TdmCenikiSestaveVrstice.GetImenaPrikazov(Seznam:TStringList);
{ napolni seznam z imeni prikazov/filtrov }
begin
  Seznam.Add('Vsi');
end;

procedure TdmCenikiSestaveVrstice.GetImenaSortov(Prikaz:Integer;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Šifra');
  Seznam.Add('Šifra sestave');
end;


end.
