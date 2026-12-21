unit DataIzbiraPartnerja;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmIzbiraPartnerja = class(TDataModule)
    sqlIzbiraPartnerja: TFDQuery;
    dsIzbiraPartnerja: TDataSource;
    sqlIzbiraPartnerjaPARTNER_ID: TFloatField;
    sqlIzbiraPartnerjaNAZIV: TStringField;
    sqlIzbiraPartnerjaNAS_ULICA: TStringField;
    sqlIzbiraPartnerjaPOSTA_ID: TStringField;
    sqlIzbiraPartnerjaNAZIVPOSTA: TStringField;
    sqlIzbiraPartnerjaTEL: TStringField;
    sqlIzbiraPartnerjaFAX: TStringField;
    sqlIzbiraPartnerjaKON_OSEBA: TStringField;
    procedure dmIzbiraPartnerjaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Search(Niz:string);
  end;

var
  dmIzbiraPartnerja: TdmIzbiraPartnerja;

implementation

{$R *.DFM}

procedure TdmIzbiraPartnerja.Search(Niz:string);
begin
  sqlIzbiraPartnerja.Locate('NAZIV',AnsiUpperCase(Niz),[loPartialKey]);
end;

procedure TdmIzbiraPartnerja.dmIzbiraPartnerjaCreate(Sender: TObject);
begin
  sqlIzbiraPartnerja.Active := True;
  sqlIzbiraPartnerja.Last;
end;

end.
