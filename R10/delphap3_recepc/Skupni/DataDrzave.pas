unit DataDrzave;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataDrzaveOsnova, DB, Wwdatsrc, Wwtable;

type
  TdmDrzave = class(TdmDrzaveOsnova)
    dsDrzave: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    { napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
  end;

var
  dmDrzave: TdmDrzave;

implementation

{$R *.DFM}

procedure TdmDrzave.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=DRZAVA_ID');
end;


end.
