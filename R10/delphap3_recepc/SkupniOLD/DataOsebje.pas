unit DataOsebje;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsebjeOsnova, DB, Wwdatsrc, Wwtable, wwidlg, Wwquery, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmOsebje = class(TdmOsebjeOsnova)
    dsOsebje: TwwDataSource;
    sqlzdravniki: TFDQuery;
    ldzdravniki: TwwLookupDialog;
    sqlzdravnikiOSEBA_ID: TFloatField;
    sqlzdravnikiNAZIV: TStringField;
    sqlzdravnikiFUNKCIJA: TFloatField;
    sqlzdravnikiKAD_NORMATIV: TStringField;
    sqlzdravnikiREG_ST_ZDRAVNIK: TFloatField;
    procedure tblOsebjeAfterPost(DataSet: TDataSet);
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
  AppGlob, Globals;
//uses AppGlob, DataBTF, Globals;

{$R *.DFM}

procedure TdmOsebje.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov }
begin
    Seznam.Add('Šifra=OSEBA_ID');
    Seznam.Add('Naziv=NAZIV');
end;

procedure TdmOsebje.tblOsebjeAfterPost(DataSet: TDataSet);
begin
  inherited;
{  if ORAinBTF then
  Begin
    try
     if dmBTF.tblOsebje.Locate('OSEBA_ID',(tblOsebjeoseba_id.AsInteger),[]) then
        dmBTF.tblOsebje.Edit
      else
        dmBTF.tblOsebje.Insert;
      dmBTF.OsebjeOravBtf;
      dmBTF.tblOsebje.Post;
    except
      dmBTF.tblOsebje.Cancel;
     end;
  end;
}  
end;

initialization
  RegisterClass(TdmOsebje);
end.
