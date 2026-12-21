unit DataPopusti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataPopustiOsnova, DB, Wwtable, Wwdatsrc;

type
  TdmPopusti = class(TdmPopustiOsnova)
    dsPopusti: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    { napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
  end;

var
  dmPopusti: TdmPopusti;

implementation

{$R *.DFM}

procedure TdmPopusti.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=POPUST_ID');
end;

initialization
  RegisterClass(TdmPopusti);

end.
