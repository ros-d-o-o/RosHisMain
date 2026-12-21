unit DataTarife;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataTarifeOsnova, DB, Wwtable, Wwdatsrc;

type
  TdmTarife = class(TdmTarifeOsnova)
    dsTarife: TwwDataSource;
  private
    { Private declarations }
  public
  procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    { Public declarations }
  end;

var
  dmTarife: TdmTarife;

implementation

{$R *.DFM}

procedure TdmTarife.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Šifra=TARIFA_ID');
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Metoda=METODA_ID');
end;

initialization
  RegisterClass(TdmTarife);
end.
