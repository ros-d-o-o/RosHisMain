unit DataAnimals;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmAnimals = class(TdmOsnova)
    tblAnimals: TFDQuery;
    tblAnimalsNAME: TStringField;
    tblAnimalsSIZE: TSmallintField;
    tblAnimalsWEIGHT: TSmallintField;
    tblAnimalsAREA: TStringField;
    tblAnimalsBMP: TBlobField;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    { napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
      'naziv=podatki o sortu' }
  end;

var
  dmAnimals: TdmAnimals;

implementation

{$R *.DFM}

procedure TdmAnimals.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('NAME=SELECT * FROM ANIMALS;ORDER BY NAME;WHERE NAME LIKE ''$%'' ORDER BY NAME');
end;

initialization
  RegisterClass(TdmAnimals);
end.
