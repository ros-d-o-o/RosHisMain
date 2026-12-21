unit DataProstori;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataProstoriOsnova, DB, Wwdatsrc, Wwtable, Wwquery, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmProstori = class(TdmProstoriOsnova)
    dsProstori: TwwDataSource;
    SQLProstori: TFDQuery;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ZasediSobo_status(Obrat,ProstorId:LongInt);
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    { napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
      'naziv=seznam polj za kljuc' }
    procedure InicializacijaParametrov;override;
    { dodatne nastavitve parametrov }
  end;

var
  dmProstori: TdmProstori;

implementation

{$R *.DFM}

procedure TdmProstori.ZasediSobo_status(Obrat,ProstorId:LongInt);
begin
  SQLProstori.close;
  SQLProstori.SQL.clear;
  SQLProstori.SQL.Add('UPDATE PROSTOR SET STATUS_PROSTOR=1 WHERE (OBRAT_ID='+
                        IntToStr(Obrat)+') and (PROSTOR_ID='+
                        IntToStr(ProstorId)+')');
  SQLProstori.execsql;
end;

procedure TdmProstori.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=seznam polj za kljuc' }
begin
  if VarIsNull(Prikaz) or (VarArrayHighBound(Prikaz,1)=1) then
    Seznam.Add('Naziv=OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID')
  else
    Seznam.Add('Naziv=OBRAT_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR_ID');
end;

procedure TdmProstori.InicializacijaParametrov;
begin
  inherited;
  FRazlicniSortiZaPrikaze := True; { sorti med prikazi se razlikujejo }
end;

end.
