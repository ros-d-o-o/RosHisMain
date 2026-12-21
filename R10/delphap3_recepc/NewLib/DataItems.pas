unit DataItems;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmItems = class(TdmOsnova)
    tblItems: TFDQuery;
    tblItemsOrderNo: TFloatField;
    tblItemsItemNo: TFloatField;
    tblItemsPartNo: TFloatField;
    tblItemsQty: TIntegerField;
    tblItemsDiscount: TFloatField;
  private
    { Private declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    { napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
      'naziv=podatki o sortu' }
    procedure InicializacijaParametrov;override;
    { povozimo za dodatne nastavitve parametrov }
  public
    { Public declarations }
  end;

var
  dmItems: TdmItems;

implementation

{$R *.DFM}

procedure TdmItems.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  if VarIsNull(Prikaz) then
    begin
      Seznam.Add('ORDERNO=SELECT * FROM ITEMS;ORDER BY ORDERNO;WHERE ORDERNO >= $ ORDER BY ORDERNO');
      Seznam.Add('PARTNO=SELECT * FROM ITEMS;ORDER BY PARTNO;WHERE PARTNO >= $ ORDER BY PARTNO');
    end
  else
    Seznam.Add('ITEMNO=SELECT * FROM ITEMS;WHERE ORDERNO='+IntToStr(Prikaz)+
               ' ORDER BY ORDERNO,ITEMNO;WHERE ORDERNO='+IntToStr(Prikaz)+
               ' AND ITEMNO >= $ ORDER BY ORDERNO,ITEMNO');
end;

procedure TdmItems.InicializacijaParametrov;
{ povozimo za dodatne nastavitve parametrov }
begin
  FRazlicniSortiZaPrikaze := True;
end;

initialization
  RegisterClass(TdmItems);
end.
