unit DataTipGosti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataTipGostiOsnova, Db, Wwtable, Wwdatsrc;

type
  TdmTipGosti = class(TdmTipGostiOsnova)
    dsTipGosti: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmTipGosti: TdmTipGosti;

implementation

{$R *.DFM}

procedure TdmTipGosti.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Naziv=NAZIV');
end;

end.
