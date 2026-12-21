unit dataOsebje;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, DBClient, wwclient, Provider, BdeProv, Wwdatsrc, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmOsebje = class(TdmOsnova)
    sqlOsebje: TFDQuery;
    ProviderOsebje: TProvider;
    tblOsebje: TwwClientDataSet;
    tblOsebjeOSEBA_ID: TFloatField;
    tblOsebjeNAZIV: TStringField;
    tblOsebjeNAS_ULICA: TStringField;
    tblOsebjeNAS_POSTA: TStringField;
    tblOsebjeNAS_KRAJ: TStringField;
    tblOsebjeFUNKCIJA: TFloatField;
    tblOsebjeSTR_MESTO_ID: TFloatField;
    tblOsebjeKAD_NORMATIV: TStringField;
    tblOsebjeREG_ST_ZDRAVNIK: TFloatField;
    tblOsebjeSIS_KONTO: TStringField;
    tblOsebjeKNJIG_SIFRA: TStringField;
    tblOsebjeUPORABNISKO_IME: TStringField;
    tblOsebjeGESLO: TStringField;
    tblOsebjePRIORITETA: TFloatField;
    tblOsebjePRIVILEGIJI: TStringField;
    dsOsebje: TwwDataSource;
    procedure tblOsebjeAfterPost(DataSet: TDataSet);
    procedure tblOsebjeReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblOsebjeNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmOsebje: TdmOsebje;

implementation

uses
  RecError, AppGlob;

{$R *.DFM}
procedure TdmOsebje.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=OSEBA_ID');
end;

procedure TdmOsebje.tblOsebjeAfterPost(DataSet: TDataSet);
begin
  inherited;
  tblOsebje.ApplyUpdates(0);
end;

procedure TdmOsebje.tblOsebjeReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmOsebje.tblOsebjeNewRecord(DataSet: TDataSet);
begin
  inherited;
  tblOsebjeOSEBA_ID.AsInteger:=Zadnji('OSEBJE','OSEBA_ID','DBRECEPC')+1;
end;

initialization
  RegisterClass(TdmOsebje);
end.
