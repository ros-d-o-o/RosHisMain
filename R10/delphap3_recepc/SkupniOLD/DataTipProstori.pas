unit DataTipprostori;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataTipprostoriOsnova, Db, Wwtable, Wwdatsrc;

type
  TdmTipProstori = class(TdmTipProstoriOsnova)
    dsTipProstori: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    procedure InicializacijaParametrov;override;
  end;

var
  dmTipProstori: TdmTipProstori;

implementation

{$R *.DFM}

procedure TdmTipProstori.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
begin
  if VarIsNull(Prikaz) then
    Seznam.Add('Tip=NAZIV')
  else
    Seznam.Add('Naziv=VRSTA_PROSTORA;NAZIV');
end;

procedure TdmTipProstori.InicializacijaParametrov;
begin
  inherited;
  FRazlicniSortiZaPrikaze := True; { sorti med prikazi se razlikujejo }
end;

end.
