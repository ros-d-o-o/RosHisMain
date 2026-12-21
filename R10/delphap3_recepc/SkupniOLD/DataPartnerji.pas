unit DataPartnerji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataPartnerjiOsnova, DB, Wwdatsrc, Wwtable, Wwquery, wwidlg, wwDialog, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPartnerji = class(TdmPartnerjiOsnova)
    dsPartnerji: TwwDataSource;
    sqlMax: TFDQuery;
    sqlMaxZADNJI_ID: TFloatField;
    tblTipPartnerji: TwwTable;
    tblPoste: TwwTable;
    procedure tblPartnerjiNewRecord(DataSet: TDataSet);
    procedure dmOsnovaCreate(Sender: TObject);
    procedure tblPartnerjiAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    FnoviPartner:Boolean;
  public
    { Public declarations }
  procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  property NoviPartner:Boolean Read FnoviPartner Write FnoviPartner;

  end;

var
  dmPartnerji: TdmPartnerji;

implementation


{$R *.DFM}

procedure TdmPartnerji.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Šifra=PARTNER_ID');
  Seznam.Add('Naziv=NAZIV');
//  Seznam.Add('Davèna=DAVCNASTEVILKA');
end;


procedure TdmPartnerji.tblPartnerjiNewRecord(DataSet: TDataSet);
begin
  {šifro poveèamo za +1}
  if tblPartnerji.Database.IsSQLBased then Begin
     sqlMax.Close;
     sqlMax.Open;
     tblPartnerjiPARTNER_ID.AsInteger:=sqlMaxZADNJI_ID.AsInteger+1;
  end
  else Begin
    if UpperCase(dmPartnerjiOsnova.tblPartnerji.IndexFieldnames) <> 'Partner_id' then
       dmPartnerjiOsnova.tblPartnerji.IndexFieldnames:='Partner_id';
    dmPartnerjiOsnova.tblPartnerji.last;
    dmPartnerji.tblPartnerjiPartner_id.AsInteger:=dmPartnerjiOsnova.tblPartnerjiPartner_id.AsInteger+1;
  end;
  dmPartnerji.tblPartnerjiTip_Partner.AsInteger:=3;
end;

procedure TdmPartnerji.dmOsnovaCreate(Sender: TObject);
begin
  inherited;
  tblTipPartnerji.Active:=true;
  tblPoste.Active:=true;
end;

procedure TdmPartnerji.tblPartnerjiAfterPost(DataSet: TDataSet);
begin
  inherited;
  NoviPartner:=True;
{  try
  if dmPartnerjiLookUp.tblPartnerji.Locate('PARTNER_ID',dmPartnerji.tblPartnerjiPartner_id.AsInteger,[]) then
     dmPartnerjiLookUp.tblPartnerji.edit
  else
    dmPartnerjiLookUp.tblPartnerji.Insert;
  dmPartnerjiLookUp.tblPartnerji['NAZIV;PARTNER_ID;TIP_PARTNER;NAS_ULICA;POSTA_ID;NAZIVPOSTA;DAVCNASTEVILKA;PROVIZIJA;DOB_ROK_PLA'] :=
    dmPartnerji.tblPartnerji['NAZIV;PARTNER_ID;TIP_PARTNER;NAS_ULICA;POSTA_ID;NAZIVPOSTA;DAVCNASTEVILKA;PROVIZIJA;DOB_ROK_PLA'];
    dmPartnerjiLookUp.tblPartnerji.Post;
  except
  end;
}
end;

initialization
  RegisterClass(TdmPartnerji);

end.
