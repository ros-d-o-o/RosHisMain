unit DataTecajnica;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataTecajnicaOsnova, DB, Wwdatsrc, Wwtable, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTecajnica = class(TdmTecajnicaOsnova)
    dsTecajnica: TwwDataSource;
    ZadnjaT: TFDQuery;
    ZadnjaTMaxT: TFloatField;
    procedure tblTecajnicaNewRecord(DataSet: TDataSet);
    procedure tblTecajnicaPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    { napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
  end;

var
  dmTecajnica: TdmTecajnica;

implementation

uses
  Globals;

{$R *.DFM}
procedure Tdmtecajnica.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Šifra=TECAJNICA_ID');
  Seznam.Add('Teèajnica Banke=TECAJNICABANKE');
end;

procedure TdmTecajnica.tblTecajnicaNewRecord(DataSet: TDataSet);
begin
  inherited;
  if dmTecajnica.tblTecajnica.Database.IsSQLBased then Begin
  dmTecajnica.ZadnjaT.Close;
  dmTecajnica.ZadnjaT.Open;
  if dmTecajnica.ZadnjaTMaxt.AsInteger = 0 then
     TekocaTecajnica:=1
  else
     TekocaTecajnica:=dmTecajnica.ZadnjaTMaxt.AsInteger+1;
  end
  else Begin
     dmTecajnica.tblTecajnica.last;
     TekocaTecajnica:=tblTecajnicaTecajnica_id.AsInteger+1;
  end;
  tblTecajnicaTecajnica_id.AsInteger:=TekocaTecajnica;
  tblTecajnicaDAT_VELJ_OD.AsDateTime:=Now;
  tblTecajnicaDAT_VELJ_DO.AsDateTime:=Now+1;
  tblTecajnicaTIP_TECAJNICA.AsString:='';
  tblTecajnicaOPOMBA.AsString:='';
  tblTecajnicaTECAJNICABANKE.AsString:='';
end;

procedure TdmTecajnica.tblTecajnicaPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  inherited;
  if (E is EFDDBEngineException) then
     if (E as EFDDBEngineException).Errors[0].ErrorCode = 9729 then  DataSet.Cancel;
end;

procedure TdmTecajnica.dmOsnovaCreate(Sender: TObject);
begin
  inherited;
  MaxT.Prepare;
  MaxT.Open;
  TekocaTecajnica:=MaxTMAXT.AsInteger;
  MaxT.Close;
end;

end.
