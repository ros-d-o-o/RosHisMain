unit DataStoritve;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataStoritveOsnova, DB, Wwdatsrc, Wwtable, Wwquery;

type
  TdmStoritve = class(TdmStoritveOsnova)
    dsStoritve: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:variant;Seznam:TStringList);override;
  end;

var
  dmStoritve: TdmStoritve;

implementation

{$R *.DFM}


procedure TdmStoritve.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Naziv=NAZIV');
end;


end.
