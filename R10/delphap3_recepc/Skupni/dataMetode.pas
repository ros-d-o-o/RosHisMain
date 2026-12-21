unit dataMetode;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataMetodeOsnova, Db, Wwdatsrc, Wwtable;

type
  TdmMetode = class(TdmMetodeOsnova)
    dsMetode: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmMetode: TdmMetode;

implementation

{$R *.DFM}
procedure TdmMetode.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Šifra=METODA_ID');
  Seznam.Add('Naziv=NAZIV');
end;

initialization
  RegisterClass(TdmMetode);
end.
