unit DataKontiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmKontiOsnova = class(TdmOsnova)
    tblKonti: TFDTable;
    tblKontiSifrakonta: TStringField;
    tblKontiNazivkonta: TStringField;
    tblKontiVrstaanalitike: TStringField;
    tblKontiValuta: TStringField;
    tblKontiNacinotvoritve: TSmallintField;
    tblKontiStranknjizenja: TStringField;
    tblKontiSTRMsevnasa: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    { napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
      'naziv=podatki o sortu' }
  end;

var
  dmKontiOsnova: TdmKontiOsnova;

implementation

{$R *.DFM}

procedure TdmKontiOsnova.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Šifra=Sifra konta');
  Seznam.Add('Naziv=Naziv konta');
end;

initialization
  RegisterClass(TdmKontiOsnova);
end.
