unit DataNivo4;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Wwdatsrc, DBClient, wwclient, Provider, BdeProv, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmNivo4 = class(TdmOsnova)
    sqlNivo4: TFDQuery;
    ProviderNivo4: TProvider;
    tblNivo4: TwwClientDataSet;
    dsNivo4: TwwDataSource;
    tblNivo4NIVO4_ID: TFloatField;
    tblNivo4NAZIV: TStringField;
    tblNivo4NAZIV_ZA_RAC: TStringField;
    tblNivo4NIVO1_ID: TFloatField;
    tblNivo4NIVO2_ID: TFloatField;
    tblNivo4NIVO3_ID: TFloatField;
    tblNivo4ENOTA_MERE_ID: TFloatField;
    tblNivo4POLNJENJE: TFloatField;
    tblNivo4TARIFA_ID: TFloatField;
    tblNivo4BAR_CODE: TStringField;
    tblNivo4PLU_CODE: TFloatField;
    tblNivo4STAT_SIFRA: TFloatField;
    tblNivo4KALO: TFloatField;
    tblNivo4PENZION_OBROK: TFloatField;
    tblNivo4NACIN_PRODAJE: TFloatField;
    tblNivo4SIFRA_RECEPTURE: TFloatField;
    tblNivo4DIM_TIP: TStringField;
    tblNivo4KALORIJE: TFloatField;
    tblNivo4HOLESTEROL: TFloatField;
    tblNivo4V_UPORABI: TFloatField;
    tblNivo4NADOMESTNI_ARTIKEL: TFloatField;
    tblNivo4MINIMALNA_ZALOGA: TFloatField;
    tblNivo4KNJIG_SIFRA: TStringField;
    tblNivo4IZPIS_NAROCILA: TFloatField;
    tblNivo4PRETEZNI_DOBAVITELJ: TFloatField;
    tblNivo4TEZA: TFloatField;
    tblNivo4STANDARD: TStringField;
    tblNivo4VP_MARZA: TFloatField;
    tblNivo4MP_MARZA: TFloatField;
    tblNivo4TROSARINA: TFloatField;
    tblNivo4PRIBITEK: TFloatField;
    tblNivo4AKCIZA: TFloatField;
    tblNivo4Nazivnivo1: TStringField;
    tblNivo4Nazivnivo2: TStringField;
    tblNivo4Nazivnivo3: TStringField;
    tblNivo4NazivEM: TStringField;
    tblNivo4NazivTarife: TStringField;
    tblNivo4ifraURS: TStringField;
    procedure tblNivo4ReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblNivo4AfterDelete(DataSet: TDataSet);
    procedure tblNivo4AfterPost(DataSet: TDataSet);
    procedure tblNivo4NewRecord(DataSet: TDataSet);
    procedure MDataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    Function VrniSifroRecepture(Nivo4:Integer):Integer;
    Function VrniSifro(Nivo4:Integer):Integer;
  end;

var
  dmNivo4: TdmNivo4;

implementation

uses
  DataSQL, RecError, DataNivo1, DataNivo2, DataNivo3, DataEM, DataTarife, 
  DataSifreURS;

{$R *.DFM}

procedure TdmNivo4.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=NIVO4_ID');
  Seznam.Add('Plu=PLU_CODE');
//  Seznam.Add('Kratek naziv=NAZIV_ZA_RAC');
end;

procedure TdmNivo4.tblNivo4ReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmNivo4.tblNivo4AfterDelete(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

procedure TdmNivo4.tblNivo4AfterPost(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

procedure TdmNivo4.tblNivo4NewRecord(DataSet: TDataSet);
begin
  inherited;
  dmSQL.Query('SELECT MAX(NIVO4_ID) as nivo4 FROM NIVO4','gastro');
  if not dmSQL.Prazno then
     tblNivo4NIVO4_ID.AsInteger:=dmSQL.SQL.FieldByName('nivo4').AsInteger+1;

end;

procedure TdmNivo4.MDataModuleCreate(Sender: TObject);
begin
  inherited;
  if not tblNivo4.Active then
    tblNivo4.Active:=True;
end;

Function TdmNivo4.VrniSifroRecepture(Nivo4:Integer):Integer;
begin
  Result:=0;
  if tblNivo4.Locate('NIVO4_ID',Nivo4,[]) then
     if tblNivo4SIFRA_RECEPTURE.AsInteger > 0 then
        Result:=tblNivo4SIFRA_RECEPTURE.AsInteger
     else
        Result:=0;
end;

Function TdmNivo4.VrniSifro(Nivo4:Integer):Integer;
begin
  Result:=0;
  if tblNivo4.Locate('NIVO4_ID',Nivo4,[]) then
     if tblNivo4NIVO4_ID.AsInteger > 0 then
        Result:=tblNivo4NIVO4_ID.AsInteger
     else
        Result:=0;
end;

initialization
  RegisterClass(TdmNivo4);

end.
