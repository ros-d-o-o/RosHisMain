unit DataProvizije;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataProvizijeOsnova, DB, Wwdatsrc, Wwtable;

type
  TdmProvizije = class(TdmProvizijeOsnova)
    dsProvizije: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmProvizije: TdmProvizije;

implementation

{$R *.DFM}

procedure TdmProvizije.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Šifra=PROVIZIJA_ID');
//  Seznam.Add('Naziv=NAZIV');
end;

initialization
  RegisterClass(TdmProvizije);
end.
