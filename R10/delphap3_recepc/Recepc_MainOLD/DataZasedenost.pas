unit DataZasedenost;

interface

uses
  SysUtils, Classes, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmZasedenost = class(TDataModule)
    sqlZasedenost: TFDQuery;
    dsZasedenost: TDataSource;
    sqlZasedenostOBRAT_ID: TFloatField;
    sqlZasedenostNAZIV_HOT: TStringField;
    sqlZasedenostKATEGORIJA_ID: TFloatField;
    sqlZasedenostNAZIV_KAT: TStringField;
    sqlZasedenostTIP_PROSTOR_ID: TFloatField;
    sqlZasedenostNAZIV_TIP: TStringField;
    sqlZasedenostDATUM: TDateTimeField;
    sqlZasedenostZASED: TFloatField;
    sqlZasedenostREZERV: TFloatField;
    sqlZasedenostPROSTO: TFloatField;
    sqlZas_osn_ms: TFDQuery;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure PrikaziZasedenost(Dest_str : string; ObrOd, ObrDo : integer; DatOd, DatDo : TDateTime);
  end;

var
  dmZasedenost: TdmZasedenost;

implementation

uses
  Appglob, StrFunc;

{$R *.dfm}

procedure TdmZasedenost.PrikaziZasedenost(Dest_str : string; ObrOd, ObrDo : integer; DatOd, DatDo : TDateTime);
var
  Stavek : string;
begin
  sqlZasedenost.Close;

  if MsSQL then
    Stavek := sqlZas_osn_ms.SQL.Text
  else
    Stavek := sqlZasedenost.SQL.Text;

  if Dest_str='' then
    Dest_str := '-1';
  Stavek := Replace(Stavek, ':DESTINACIJA_ID_replace', Dest_str, False);

  sqlZasedenost.SQL.Text := Stavek;

  sqlZasedenost.ParamByName('ObrOd').AsInteger := ObrOd;
  sqlZasedenost.ParamByName('ObrDo').AsInteger := ObrDo;
  sqlZasedenost.ParamByName('DatOd').AsDateTime := DatOd;
  sqlZasedenost.ParamByName('DatDo').AsDateTime := DatDo;
  sqlZasedenost.Open;
end;

end.
