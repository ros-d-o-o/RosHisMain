unit DataStrm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DBClient, Provider, BdeProv, Db, wwclient, Wwdatsrc, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmStrm = class(TdmOsnova)
    sqlSTRM: TFDQuery;
    ProviderSTRM: TProvider;
    tblSTRM: TwwClientDataSet;
    tblSTRMSTR_MESTO_ID: TFloatField;
    tblSTRMTIP_STR_MESTO: TFloatField;
    tblSTRMNAZIV: TStringField;
    tblSTRMPOD_NAZIV: TStringField;
    tblSTRMNAS_ULICA: TStringField;
    tblSTRMNAS_POSTA: TStringField;
    tblSTRMNAS_KRAJ: TStringField;
    tblSTRMTEL: TStringField;
    tblSTRMFAX: TStringField;
    tblSTRMDIREKTOR: TStringField;
    tblSTRMOPOMBA: TStringField;
    dsStrm: TwwDataSource;
    tblSTRMOCE_STR_MESTO_ID: TFloatField;
    procedure tblSTRMAfterPost(DataSet: TDataSet);
    procedure tblSTRMReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblSTRMNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    Fobrat :Integer;
    Function GetObrat:Integer;
    Procedure SetObrat(Obrat:Integer);
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    property Obrat : Integer Read GetObrat Write SetObrat;

  end;

var
  dmStrm: TdmStrm;
  Function ListaObrat(var sifra,naziv:string):boolean;
  Function ListaStrm(var sifra,naziv:string):boolean;

implementation

uses
  RecError, DataSQL, FormSQL;

{$R *.DFM}
procedure TdmStrm.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=STR_MESTO_ID');
end;

procedure TdmStrm.tblSTRMAfterPost(DataSet: TDataSet);
begin
  inherited;
  tblStrm.ApplyUpdates(0);
end;

procedure TdmStrm.tblSTRMReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmStrm.SetObrat(Obrat:Integer);
begin
  Fobrat:=Obrat;
  if Fobrat=0 then Begin
     tblStrm.Active:=False;
     sqlSTRM.SQL.clear;
     sqlSTRM.SQL.Text:='SELECT * FROM STR_MESTO ORDER BY NAZIV';
     Tabela.odpri;
  end
  else Begin
     tblStrm.Active:=False;
     sqlSTRM.SQL.clear;
     sqlSTRM.SQL.Text:='SELECT * FROM STR_MESTO WHERE OCE_STR_MESTO_ID='+IntToStr(Fobrat)+' ORDER BY NAZIV';
     Tabela.odpri;
  end;
end;

Function TdmStrm.GetObrat:Integer;
begin
  Fobrat:=tblSTRMOCE_STR_MESTO_ID.AsInteger;
  Result:=Fobrat;
end;

procedure TdmStrm.tblSTRMNewRecord(DataSet: TDataSet);
var
    Zadnji :Integer;
begin
  inherited;
  dmSql.Query('SELECT MAX(STR_MESTO_ID) AS ZADNJI FROM STR_MESTO','DBRECEPC');
  if not dmSQL.Prazno then
     Zadnji:=dmSQL.SQL.FieldByName('ZADNJI').AsInteger;
  Zadnji:=Zadnji+1;
  tblSTRMSTR_MESTO_ID.AsInteger:=Zadnji;
  tblSTRMOCE_STR_MESTO_ID.AsInteger:=Fobrat;
end;

Function ListaObrat(var sifra,naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Obrati','Obrat;Naziv','DBRECEPC',
           ['Naziv=SELECT STR_MESTO_ID Obrat, NAZIV Naziv FROM STR_MESTO;ORDER BY NAZIV;WHERE TIP_STR_MESTO=99 AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Obrat=SELECT STR_MESTO_ID Obrat, NAZIV Naziv FROM STR_MESTO;ORDER BY STR_MESTO_ID;WHERE TIP_STR_MESTO=99 AND STR_MESTO_ID>=$ ORDER BY STR_MESTO_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:='';
    naziv:='';
    Result:=False;
  end;
end;

Function ListaStrm(var sifra,naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Strm','Strm;Naziv','DBRECEPC',
           ['Naziv=SELECT STR_MESTO_ID Strm, NAZIV Naziv FROM STR_MESTO;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Obrat=SELECT STR_MESTO_ID Strm, NAZIV Naziv FROM STR_MESTO;ORDER BY STR_MESTO_ID;WHERE STR_MESTO_ID>=$ ORDER BY STR_MESTO_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:='';
    naziv:='';
    Result:=False;
  end;
end;

initialization
  RegisterClass(TdmStrm);
end.
