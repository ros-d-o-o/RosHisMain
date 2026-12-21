unit DataCenikVr;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DBClient, wwclient, Db, Wwdatsrc, Provider, BdeProv, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmCenikVr = class(TdmOsnova)
    sqlCenikVr: TFDQuery;
    ProviderCenikVr: TProvider;
    dsCenikVr: TwwDataSource;
    tblCenikVr: TwwClientDataSet;
    tblCenikVrCENIK_ID: TFloatField;
    tblCenikVrNIVO4_ID: TFloatField;
    tblCenikVrNAZIV: TStringField;
    tblCenikVrCENA1: TFloatField;
    tblCenikVrVALUTA2_ID: TFloatField;
    tblCenikVrCENA2: TFloatField;
    tblCenikVrPLU: TFloatField;
    tblCenikVrTARIFA_ID: TFloatField;
    tblCenikVrSTROSKOVNO_ID: TFloatField;
    tblCenikVrNAZIV_ZA_RAC: TStringField;
    tblCenikVrVALUTA1_ID: TFloatField;
    tblCenikVrDATUM: TDateTimeField;
    tblCenikVrEm: TIntegerField;
    tblCenikVrReceptura: TIntegerField;
    tblCenikVrNazivem: TStringField;
    tblCenikVrnazivtarife: TStringField;
    procedure sqlCenikVrBeforeOpen(DataSet: TDataSet);
    procedure MDataModuleCreate(Sender: TObject);
    procedure tblCenikVrAfterPost(DataSet: TDataSet);
    procedure tblCenikVrAfterDelete(DataSet: TDataSet);
    procedure tblCenikVrReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblCenikVrNewRecord(DataSet: TDataSet);
  private
    { Private declarations }

    st : string;
  public
    { Public declarations }
    Function VrniCeno(Nivo4:Integer):Double;
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    Procedure PostaviCenik(Strm:Integer);
    Procedure IzRecepture(Receptura:Integer);
  end;

var
  dmCenikVr: TdmCenikVr;

implementation

uses
  DataSQL, AppGlob, RecError, DataNivo4, DataCenikGl, Globals;

{$R *.DFM}
procedure TdmCenikVr.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=NIVO4_ID');
end;

procedure TdmCenikVr.sqlCenikVrBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  sqlCenikVr.ParamByName('Cenik').AsInteger:=GostCenik;
end;

Procedure TdmCenikVr.PostaviCenik(Strm:Integer);
Begin
  GostCenikStrm:=STRM;
  st:='SELECT MAX(CENIK_ID) AS CENIK FROM CENIKGL WHERE STROSKOVNO_ID='+IntToStr(STRM)+
  'AND CENIK_ID=(SELECT MAX(CENIK_ID) FROM CENIKGL WHERE STROSKOVNO_ID='+IntToStr(STRM)+' AND DATUM <='+FormatSQLDate(Date)+')';
  dmSQL.Query(st,'GASTRO');
  if not dmSQL.Prazno then
    GostCenik:=dmSQL.Sql.FieldByName('CENIK').AsInteger;
  if tblCenikVr.Active then
     tblCenikVr.Active:=False;
  tblCenikVr.Active:=True;
End;

procedure TdmCenikVr.MDataModuleCreate(Sender: TObject);
begin
  inherited;
  dmCenikVr.PostaviCenik(GostCenikStrm);
end;

procedure TdmCenikVr.tblCenikVrAfterPost(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TClientDataSet).ApplyUpdates(0);
end;

procedure TdmCenikVr.tblCenikVrAfterDelete(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TClientDataSet).ApplyUpdates(0);
end;

procedure TdmCenikVr.tblCenikVrReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmCenikVr.tblCenikVrNewRecord(DataSet: TDataSet);
begin
  inherited;
  tblCenikVrCENIK_ID.AsInteger:=dmCenikGl.tblCenikGlCENIK_ID.AsInteger;
  tblCenikVrSTROSKOVNO_ID.AsInteger:=dmCenikGl.tblCenikGlSTROSKOVNO_ID.AsInteger;
end;

Procedure TdmCenikVr.IzRecepture(Receptura:Integer);
Begin
  st:='SELECT A.NIVO4_ID, B.NAZIV, A.KOLICINA AS KOL, B.TARIFA_ID, B.ENOTA_MERE_ID AS EM'+
        ' FROM ARECEPT A, NIVO4 B WHERE B.NIVO4_ID=A.NIVO4_ID AND RECEPTURA_ID='+IntToStr(Receptura);
  dmSQL.Query(st,'GASTRO');
  If not dmSQL.Prazno then Begin
     dmSQL.SQL.First;
     While not dmSQL.SQL.eof do Begin
        if dmCenikVr.tblCenikVr.Locate('NIVO4_ID',dmSQL.SQL.FieldByName('NIVO4_ID').AsInteger,[]) then
        dmSQL.SQL.next;
     end;
  end;
end;

Function TdmCenikVr.VrniCeno(Nivo4:Integer):Double;
Begin
   if tblCenikVr.Locate('NIVO4_ID',Nivo4,[]) then
      Result:=dmCenikVr.tblCenikVrCENA1.AsFloat
   else
      Result:=0;
end;

initialization
  RegisterClass(TdmCenikVr);

end.
