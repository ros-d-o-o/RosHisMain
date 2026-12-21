unit DataTipPartnerji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataTipPartnerjiOsnova, DB, Wwdatsrc, Wwtable;

type
  TdmTipPartnerji = class(TdmTipPartnerjiOsnova)
    dsTipPartnerji: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmTipPartnerji: TdmTipPartnerji;

implementation

{$R *.DFM}

procedure TdmTipPartnerji.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
  Seznam.Add('Šifra=TIP_PARTNER');
  Seznam.Add('Naziv=NAZIV');
end;

initialization
  RegisterClass(TdmTipPartnerji);
end.
