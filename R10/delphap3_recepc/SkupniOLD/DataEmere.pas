unit DataEmere;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataEMereOsnova, DB, Wwdatsrc, Wwtable, Wwquery, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmEMere = class(TdmEMereOsnova)
    dsEMere: TwwDataSource;
    sqlMax: TFDQuery;
    sqlMaxZADNJI_ID: TFloatField;
    procedure tblEMereAfterPost(DataSet: TDataSet);
    procedure tblEMereNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmEMere: TdmEMere;

implementation

uses
  Globals;

{$R *.DFM}

procedure TdmEMere.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Šifra=EMERE_ID');
  Seznam.Add('Naziv=NAZIV');
end;

procedure TdmEMere.tblEMereAfterPost(DataSet: TDataSet);
begin
  inherited;
{  if ORAinBTF then Begin
  try
    if dmBTF.tblEM.LOCATE('EMERE_ID',(tblEMereEMERE_ID.AsInteger),[]) then
      dmBTF.tblEM.Edit
    else
      dmBTF.tblEM.Insert;
    dmBtf.EMOravBtf;
    dmBTF.tblEM.Post;
   except
    dmBTF.tblEM.Cancel;
   end;
end;
}   
end;

procedure TdmEMere.tblEMereNewRecord(DataSet: TDataSet);
begin
  inherited;
    if tblEmere.Database.IsSQLBased then Begin
     sqlMax.Close;
     sqlMax.Open;
     tblEMereEMERE_ID.AsInteger:=sqlMaxZADNJI_ID.AsInteger+1;
  end
  else Begin
    dmEmereOsnova.tblEMere.Last;
    tblEMereEMERE_ID.AsInteger:=dmEmereOsnova.tblEMereEMERE_ID.AsInteger+1;
  end;


end;

initialization
  RegisterClass(TdmEmere);
end.
