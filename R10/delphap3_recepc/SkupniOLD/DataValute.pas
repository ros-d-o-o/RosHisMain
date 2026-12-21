unit DataValute;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataValuteOsnova, DB, Wwdatsrc, Wwtable;

type
  TdmValute = class(TdmValuteOsnova)
    dsValute: TwwDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    { Public declarations }
  procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  Function NazivIzValute(Sifra : Integer): String;
  Function OznakaIzValute(Sifra : Integer): String;
end;

var
  dmValute: TdmValute;

implementation

uses
  UnitPrevod;

{$R *.DFM}

procedure TdmValute.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
//  Seznam.Add(PrevedenTekst('Šifra')+'=VALUTA_ID');
//  Seznam.Add(PrevedenTekst('Naziv')+'=NAZIV');
//  Seznam.Add(PrevedenTekst('Oznaka')+'=OZNAKA');
  Seznam.Add('Šifra=VALUTA_ID');
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Oznaka=OZNAKA');
end;

Function TdmValute.NazivIzValute(Sifra : Integer): String;
Begin
if tblValute.Locate('VALUTA_ID', sifra, []) then
   Result:=tblValuteOznaka.AsString + '-'+tblValuteNaziv.AsString
else
   Result:='';
end;

Function TdmValute.OznakaIzValute(Sifra : Integer): String;
Begin
if tblValute.Locate('VALUTA_ID', sifra, []) then
   Result:=tblValuteOznaka.AsString
else
   Result:='';
end;

initialization
  RegisterClass(TdmValute);

end.
