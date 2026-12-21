unit dataBTF;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmBTF = class(TDataModule)
    tblPartnerji: TFDTable;
    dsDatkudo: TDataSource;
    tblPartnerjipartner_ID: TIntegerField;
    tblPartnerjinaziv: TStringField;
    tblPartnerjinaziv2: TStringField;
    tblPartnerjinaslov: TStringField;
    tblPartnerjimesto_posta: TStringField;
    tblPartnerjitelefon: TStringField;
    tblPartnerjifax: TStringField;
    tblPartnerjiziro_racun: TStringField;
    tblPartnerjisklicna_stevilka: TStringField;
    tblPartnerjikontaktna_oseba: TStringField;
    tblPartnerjirok_placila: TWordField;
    tblPartnerjitip_partner: TWordField;
    tblPartnerjiopomba: TStringField;
    tblPartnerjirabat: TFloatField;
    tblPartnerjirazno: TStringField;
    tblPartnerjikonto: TStringField;
    tblPartnerjivrsta_prometa: TWordField;
    tblPartnerjikonto_kupci: TStringField;
    tblPartnerjiVP_kupci: TWordField;
    tblPartnerjiobmocna_enota: TWordField;
    tblPartnerjidrzava: TStringField;
    tblPartnerjitip_obracuna: TWordField;
    tblPartnerjiprovizija: TFloatField;
    tblPartnerjiklavzula: TWordField;
    tblPartnerjinaziv3: TStringField;
    tblPartnerjinaziv4: TStringField;
    tblPartnerjinaziv5: TStringField;
    tblGostje: TFDTable;
    dsGostje: TDataSource;
    tblGostjeDomaciTuj: TWordField;
    tblGostjeGost_id: TIntegerField;
    tblGostjeStalen: TWordField;
    tblGostjeImeGosta: TStringField;
    tblGostjeSpol: TWordField;
    tblGostjeDatumRojstva: TDateField;
    tblGostjeKrajRojstva: TStringField;
    tblGostjeNaslov: TStringField;
    tblGostjePosta: TStringField;
    tblGostjeOpomba: TStringField;
    tblGostjeDrzava_id: TSmallintField;
    tblGostjeListina: TWordField;
    tblGostjeStevListine: TStringField;
    tblGostjeIzdana: TStringField;
    tblGostjeDatumIzdaje: TDateField;
    tblGostjeDatumVeljavnosti: TDateField;
    tblGostjeEMSO: TStringField;
    tblGostjePopust: TStringField;
    tblGostjeKrajBivanja: TStringField;
    tblGostjeSporocila: TWordField;
    tblGostjeInteres: TWordField;
    tblDrzave: TFDTable;
    tblDrzaveDrzava_ID: TSmallintField;
    tblDrzaveOznaka: TStringField;
    tblDrzaveOpis: TStringField;
    tblGostjeOznakaDrzave: TStringField;
    procedure dmBTFCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmBTF: TdmBTF;

implementation

{$R *.DFM}

procedure TdmBTF.dmBTFCreate(Sender: TObject);
begin
  tblPartnerji.Open;
  tblGostje.Open;
  tblDrzave.Open;
end;

end.
