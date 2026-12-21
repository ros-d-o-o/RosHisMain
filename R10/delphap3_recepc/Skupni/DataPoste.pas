unit DataPoste;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  Wwdatsrc, Wwtable, DataPosteOsnova, Wwquery;

type
  TdmPoste = class(TdmPosteOsnova)
    dsPoste: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    { napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
      'naziv=seznam polj za kljuc' }
  end;

var
  dmPoste: TdmPoste;

implementation

{$R *.DFM}

procedure TdmPoste.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=seznam polj za kljuc' }
begin
  Seznam.Add('Pošta=POSTA_ID');
  Seznam.Add('Kraj=NAZIVPOSTA');
end;

initialization
  RegisterClass(TdmPoste);

end.
