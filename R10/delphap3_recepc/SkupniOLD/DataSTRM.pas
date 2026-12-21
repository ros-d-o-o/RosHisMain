unit DataSTRM;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataSTRMOsnova, DB, Wwtable, Wwdatsrc;

type
  TdmSTRM = class(TdmSTRMOsnova)
    dsSTRM: TwwDataSource;
    procedure tblSTRMAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmSTRM: TdmSTRM;

implementation

uses
  Globals;

{$R *.DFM}

procedure TdmSTRM.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Šifra=STR_MESTO_ID');
  Seznam.Add('Naziv=NAZIV');
end;


procedure TdmSTRM.tblSTRMAfterPost(DataSet: TDataSet);
begin
  inherited;
(*    if ORAinBTF then
  Begin
    try
     if dmBTF.tblSTRM.Locate('tblSTRMSTR_MESTO_ID',(tblSTRMSTR_MESTO_ID.AsInteger),[]) then
        dmBTF.tblSTRM.Edit
      else
        dmBTF.tblSTRM.Insert;
      dmBTF.tblSTRMOravBtf;
      dmBTF.tblSTRM.Post;
    except
      dmBTF.tblSTRM.Cancel;
     end;
  end;
*)

end;

initialization
  RegisterClass(TdmSTRM);
end.
