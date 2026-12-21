unit DataObcine;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataObcineOsnova, Db, Wwdatsrc, Wwtable;

type
  TdmObcine = class(TdmObcineOsnova)
    dsObcine: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
     procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmObcine: TdmObcine;

implementation

{$R *.DFM}


procedure TdmObcine.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=OBCINA');
end;

end.
