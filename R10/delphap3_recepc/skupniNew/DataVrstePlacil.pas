unit DataVrstePlacil;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DBClient, wwclient, Db, Wwdatsrc, Provider, BdeProv, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmVrstePlacil = class(TdmOsnova)
    sqlVrstePlacil: TFDQuery;
    ProviderVrstePlacil: TProvider;
    dsVrstePlacil: TwwDataSource;
    tblVrstePlacil: TwwClientDataSet;
    tblVrstePlacilPLACILO_ID: TFloatField;
    tblVrstePlacilNAZIV: TStringField;
    tblVrstePlacilKNJIG_SIFRA: TFloatField;
    tblVrstePlacilMETODA: TFloatField;
    tblVrstePlacilVRSTA: TFloatField;
    tblVrstePlacilMAGNETNA_KARTICA: TStringField;
    tblVrstePlacilVZPOREDNO_KNJIZENJE_V: TStringField;
    tblVrstePlacilSTORITEV_ID: TFloatField;
    tblVrstePlacilINKASO: TFloatField;
    tblVrstePlacilnaziv_inkaso: TStringField;
    tblVrstePlacilnaziv_vrste: TStringField;
    tblVrstePlacilknjizenje: TStringField;
    tblVrstePlacilnaziv_metode: TStringField;
    procedure tblVrstePlacilReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblVrstePlacilAfterPost(DataSet: TDataSet);
    procedure tblVrstePlacilAfterDelete(DataSet: TDataSet);
    procedure MDataModuleCreate(Sender: TObject);
    procedure tblVrstePlacilCalcFields(DataSet: TDataSet);
    procedure tblVrstePlacilNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;

  end;

var
  dmVrstePlacil: TdmVrstePlacil;

implementation

uses
  RecError, AppGlob;

{$R *.DFM}

procedure TdmVrstePlacil.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
    Seznam.Add('Šifra=PLACILO_ID');
    Seznam.Add('Naziv=NAZIV');
end;

procedure TdmVrstePlacil.tblVrstePlacilReconcileError(
  DataSet: TClientDataSet; E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmVrstePlacil.tblVrstePlacilAfterPost(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TClientDataset).ApplyUpdates(0);
end;

procedure TdmVrstePlacil.tblVrstePlacilAfterDelete(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TClientDataset).ApplyUpdates(0);
end;

procedure TdmVrstePlacil.MDataModuleCreate(Sender: TObject);
begin
  inherited;
  if not tblVrstePlacil.Active then
     tblVrstePlacil.Active:=True;
  try
    {prva pozicija je vedno gotovina}
    If Not tblVrstePlacil.Locate('PLACILO_ID',1,[]) Then
     Begin
      tblVrstePlacil.Insert;
       tblVrstePlacilPLACILO_ID.AsInteger := 1;
       tblVrstePlacilNAZIV.AsString := 'GOTOVINA';
       tblVrstePlacilMETODA.AsInteger := 1;
       tblVrstePlacilVRSTA.AsInteger  := 1;
      tblVrstePlacil.Post;
     end;
    {le v bazi bi Storno}
    If Not tblVrstePlacil.Locate('PLACILO_ID',102,[]) Then
     Begin
      tblVrstePlacil.Insert;
       tblVrstePlacilPLACILO_ID.AsInteger := 102;
       tblVrstePlacilNAZIV.AsString := 'STORNO';
       tblVrstePlacilMETODA.AsInteger := 1;
       tblVrstePlacilVRSTA.AsInteger  := 1;
      tblVrstePlacil.Post;
     end;
    {èe v bazi ni Popusta}
    If Not tblVrstePlacil.Locate('PLACILO_ID',101,[]) Then
     Begin
      tblVrstePlacil.Insert;
       tblVrstePlacilPLACILO_ID.AsInteger := 101;
       tblVrstePlacilNAZIV.AsString := 'POPUST';
       tblVrstePlacilMETODA.AsInteger := 3;
       tblVrstePlacilVRSTA.AsInteger  := 1;
      tblVrstePlacil.Post;
     end;
    {Èe ni vraèila}
    If Not tblVrstePlacil.Locate('PLACILO_ID',100,[]) Then
     Begin
      tblVrstePlacil.Insert;
       tblVrstePlacilPLACILO_ID.AsInteger := 100;
       tblVrstePlacilNAZIV.AsString := 'VRAÈILO';
       tblVrstePlacilMETODA.AsInteger := 1;
       tblVrstePlacilVRSTA.AsInteger  := 1;
      tblVrstePlacil.Post;
     end;
  except
  end;

end;

procedure TdmVrstePlacil.tblVrstePlacilCalcFields(DataSet: TDataSet);
begin
  inherited;
  try
  Case tblVrstePlacilMETODA.AsInteger Of
   1:tblVrstePlacilnaziv_metode.AsString := 'GOTOVINA' ;
   2:tblVrstePlacilnaziv_metode.AsString := 'ÈEKOVNA PLAÈILA';
   3:tblVrstePlacilnaziv_metode.AsString := 'NAROÈILNICE';
   5:tblVrstePlacilnaziv_metode.AsString := 'OSEBNE PORABE';
   6:tblVrstePlacilnaziv_metode.AsString := 'MAGNETNE KARTICE';
   7:tblVrstePlacilnaziv_metode.AsString := 'OSTALO';
  End;
 except
 end;
 try
 Case tblVrstePlacilVRSTA.AsInteger Of
  1:tblVrstePlacilnaziv_vrste.AsString := 'GOTOVINSKO';
  2:tblVrstePlacilnaziv_vrste.AsString := 'NEGOTOVINSKO';
 End;
 except
 end;

 try
 Case tblVrstePlacilINKASO.AsInteger Of
  1:tblVrstePlacilnaziv_inkaso.AsString := 'Gre v INKASO';
  2:tblVrstePlacilnaziv_inkaso.AsString := 'Ne gre v INKASO';
 End;
 except
 end;

 try
 If tblVrstePlacilVZPOREDNO_KNJIZENJE_V.AsString <> '' Then
 Case tblVrstePlacilVZPOREDNO_KNJIZENJE_V.AsString[1] Of
  'K':tblVrstePlacilknjizenje.AsString := 'Interna kartica';
  'P':tblVrstePlacilknjizenje.AsString := 'Hotelski gost';
  'N':tblVrstePlacilknjizenje.AsString := 'Preko KartPrij ';
 End;
 except
 end;

end;

procedure TdmVrstePlacil.tblVrstePlacilNewRecord(DataSet: TDataSet);
begin
  inherited;
  tblVrstePlacilPLACILO_ID.AsInteger:=Zadnji('NACPLAC','PLACILO_ID','GASTRO')+1;
  tblVrstePlacilMETODA.AsInteger := 1;
  tblVrstePlacilVRSTA.AsInteger := 1;
end;

initialization
  RegisterClass(TdmVrstePlacil);
end.
