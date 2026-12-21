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
    procedure PrikaziZasedenost(Dest_str : string; ObrOd, ObrDo : integer; DatOd, DatDo : TDateTime; CheckBlok,CheckPonud,CheckS_Opcija : integer);
  end;

var
  dmZasedenost: TdmZasedenost;

implementation

uses
  Appglob, StrFunc;

{$R *.dfm}

procedure TdmZasedenost.PrikaziZasedenost(Dest_str : string; ObrOd, ObrDo : integer; DatOd, DatDo : TDateTime; CheckBlok,CheckPonud,CheckS_Opcija : integer);
var
  Stavek : string;
begin
  sqlZasedenost.Close;

  if MsSQL then begin
    Stavek := sqlZas_osn_ms.SQL.Text;

    if (Dest_str='') OR (Dest_str='0') then
      Dest_str := '-1';
    Stavek := Replace(Stavek, ':DESTINACIJA_ID_replace', Dest_str, False);

  end
  else
    Stavek := sqlZasedenost.SQL.Text;

  sqlZasedenost.SQL.Text := Stavek;

  sqlZasedenost.ParamByName('ObrOd').AsInteger := ObrOd;
  sqlZasedenost.ParamByName('ObrDo').AsInteger := ObrDo;
  sqlZasedenost.ParamByName('DatOd').AsDateTime := DatOd;
  sqlZasedenost.ParamByName('DatDo').AsDateTime := DatDo;

  sqlZasedenost.ParamByName('CheckBlok').AsInteger := CheckBlok;
  if not MsSQL then begin
    sqlZasedenost.ParamByName('CheckPonud').AsInteger := CheckPonud;
    sqlZasedenost.ParamByName('CheckS_Opcija').AsInteger := CheckS_Opcija;
  end;

  sqlZasedenost.Open;
end;

end.
