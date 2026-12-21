unit DataKlavzule;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataKlavzuleOsnova, DB, Wwtable;

type
  TdmKlavzule = class(TdmKlavzuleOsnova)
    dsKlavzule: TDataSource;  
  private
    { Private declarations }
  public
    { Public declarations }
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmKlavzule: TdmKlavzule;

implementation

{$R *.DFM}

procedure TdmKlavzule.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Naziv=NAZIVISKANJE');
  Seznam.Add('Šifra=KLAVZULA_ID');
end;

initialization
  RegisterClass(TdmKlavzule);
end.
