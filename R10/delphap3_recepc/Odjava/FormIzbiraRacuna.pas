unit FormIzbiraRacuna;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, ExtCtrls, ComCtrls, DB, StdCtrls, Buttons, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmRacuni = class(TForm)
    StatusBar1: TStatusBar;
    pnlNoga: TPanel;
    grdRacuni: TDBGrid;
    sqlRacuni: TFDQuery;
    ds_sqlRacuni: TDataSource;
    sqlRacuniRACUN_ID: TFloatField;
    sqlRacuniRACUN_ZAP: TFloatField;
    sqlRacuniDATUM_RACUNA: TDateTimeField;
    sqlRacuniNAZIV: TStringField;
    sqlRacuniOpis_zapored: TStringField;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    sqlRacuniOpis_status: TStringField;
    sqlRacuniOpis_vrsta: TStringField;
    sqlRacuniSTATUS: TFloatField;
    sqlRacuniHOTEL_PROST: TFloatField;
    pnlGlava: TPanel;
    edtSearch: TEdit;
    Label1: TLabel;
    sqlRacuniPARTNER_ID: TFloatField;
    sqlRacuniImeSkupine: TStringField;
    procedure sqlRacuniCalcFields(DataSet: TDataSet);
    procedure grdRacuniKeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    ID_oper : Integer;
  public
    { Public declarations }
    function IzberiRacunPoImenu(ID : Integer; var Racun,Zapored : LongInt) : boolean;
  end;

var
  frmRacuni: TfrmRacuni;

implementation

uses
  DataOdjava, Global_params, UnitKonvertSQL;

{$R *.DFM}

function TfrmRacuni.IzberiRacunPoImenu(ID : Integer; var Racun,Zapored : LongInt) : boolean;
begin
 { sqlRacuni.Close;
  sqlRacuni.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
  sqlRacuni.Open;  }
  edtSearch.Text := '';
  ID_oper := ID;
  ActiveControl := grdRacuni;

  if ShowModal = mrOK then begin
    Racun := sqlRacuniRACUN_ID.AsInteger;
    Zapored := sqlRacuniRACUN_ZAP.AsInteger;
    Result := true;
  end
  else begin
    Racun := 0;
    Zapored := 0;
    Result := false;
  end;
end;

procedure TfrmRacuni.sqlRacuniCalcFields(DataSet: TDataSet);
begin
  if sqlRacuniPARTNER_ID.Value <> 0 then begin
    sqlRacuni['ImeSkupine'] := NazivParterja(sqlRacuni['PARTNER_ID']);
  end;

  case sqlRacuniRACUN_ZAP.AsInteger of
    0 :  sqlRacuniOpis_zapored.Value := Koncni_str
    else sqlRacuniOpis_zapored.Value := IntToStr(sqlRacuniRACUN_ZAP.AsInteger) + Vmesni_str;
  end;
  case sqlRacuniSTATUS.AsInteger of
    0 : sqlRacuniOpis_status.Value := Odprt_str;
    1 : sqlRacuniOpis_status.Value := Izpisan_str;
    2 : sqlRacuniOpis_status.Value := Zakljucen_str;
    3 : sqlRacuniOpis_status.Value := Storno_str;
    4 : sqlRacuniOpis_status.Value := Mirovanje_str;
  end;

  case sqlRacuniHOTEL_PROST.AsInteger of
    0 : sqlRacuniOpis_vrsta.Value := Hotelski_str;
    1 : sqlRacuniOpis_vrsta.Value := Prosti_str;
    2 : sqlRacuniOpis_vrsta.Value := Zunanji_str;
  end;

end;

procedure TfrmRacuni.grdRacuniKeyPress(Sender: TObject; var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    Result := sqlRacuni.Locate('NAZIV',Niz,[loPartialKey]);

  end;

begin
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if Key <> #8 then begin
    edtSearch.Text := edtSearch.Text+Key;
    edtSearch.SelStart := Length(edtSearch.Text)+1;
    if not SearchSQL(edtSearch.Text) then
      edtSearch.Text := '';
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edtSearch.Text<>'' then begin
      edtSearch.Text := '';
      Key := #0;
    end;
  end;
end;

procedure TfrmRacuni.FormActivate(Sender: TObject);
var
  Stavek : string;
begin
  sqlRacuni.Close;

  sqlRacuni.SQL.Clear;
  case ID_oper of
// Igor 21.08.2013 >>
    1 : Stavek := 'select racuni.racun_id, racuni.racun_zap, racuni.datum_racuna, '+
                         'racuni.status, racuni.hotel_prost, racuni.partner_id, '+
                         'substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,decode(nvl(RACUNI.NAZIV_GOST,''''),'''',GOST.NAZIV,RACUNI.NAZIV_GOST||'' / ''||GOST.NAZIV)),1,35) as NAZIV '+
//                         'substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV),1,35) as NAZIV '+
                    'from racuni, gost '+
                   'where racuni.gost_id = gost.gost_id(+) and '+
                         'racuni.obrat_id = ' + IntToStr(dmOdjava.TekociObrat) +
                   ' order by naziv';
    4 : Stavek := 'select racuni.racun_id, racuni.racun_zap, racuni.datum_racuna, '+
                         'racuni.status, racuni.hotel_prost, racuni.partner_id, '+
                         'substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,decode(nvl(RACUNI.NAZIV_GOST,''''),'''',GOST.NAZIV,RACUNI.NAZIV_GOST||'' / ''||GOST.NAZIV)),1,35) as NAZIV '+
//                         'substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV),1,35) as NAZIV '+
                    'from racuni, gost '+
                   'where racuni.gost_id = gost.gost_id(+) and '+
                         'racuni.status = 4 and '+
                         'racuni.obrat_id = ' + IntToStr(dmOdjava.TekociObrat) +
                   ' order by naziv';
// Igor 21.08.2013 <<
  end;
  {sqlRacuni.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;}
  sqlRacuni.SQL.Add(KonvertSQL.Prevedi_SQL(Stavek));
  sqlRacuni.Open;
end;

procedure TfrmRacuni.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  sqlRacuni.Open;
end;

end.
