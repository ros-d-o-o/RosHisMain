unit DataTecaji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataTecajiOsnova, DB, Wwdatsrc, Wwtable;

type
  TdmTecaji = class(TdmTecajiOsnova)
    dsTecaji: TwwDataSource;
    procedure tblTecajiBeforeOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmTecaji: TdmTecaji;

implementation

uses
  DataTecajnica;

{$R *.DFM}

procedure TdmTecaji.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Šifra=TECAJNICA_ID;VALUTA_ID');
//  Seznam.Add('Teèajnica Banke');
end;

procedure TdmTecaji.tblTecajiBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  tblTecaji.MasterSource:=dmTecajnica.dsTecajnica;
end;

initialization
  RegisterClass(TdmTecaji);
end.
