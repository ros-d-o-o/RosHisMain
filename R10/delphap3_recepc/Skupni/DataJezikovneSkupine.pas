unit DataJezikovneSkupine;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataJezikovneSkupineOsnova, DB, Wwdatsrc, Wwtable;

type
  TdmJezikovneSkupine = class(TdmJezikovneSkupineOsnova)
    dsJezikovneSkupine: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    { napolni seznam z imeni prikazov/filtrov }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmJezikovneSkupine: TdmJezikovneSkupine;

implementation

{$R *.DFM}

procedure TdmJezikovneSkupine.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Naziv=NAZIV');
end;

end.
