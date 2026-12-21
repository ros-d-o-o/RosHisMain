unit FormProstoriRez;
{ FUJ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, ComCtrls, DB, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProstoriRez = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    btnCancel: TBitBtn;
    DBGrid1: TDBGrid;
    Panel2: TPanel;
    edSearch: TEdit;
    sqlProstori: TFDQuery;
    dsProstori: TDataSource;
    sqlProstoriPROSTOR_ID: TFloatField;
    sqlProstoriNAZIV: TStringField;
    sqlProstoriKOLIKO_OSEB: TFloatField;
    sqlProstoriNAZIV_OSEBA: TStringField;
    BitBtn2: TBitBtn;
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edSearchChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    PObrat,PVrstaProstora,PTipProstora:Integer;
    PDatumOd,PDatumDo : TDateTime;
    PZaseda : string;
    PCalc : boolean;
  public
    { Public declarations }
    function IzberiProstorRez(Rezervacija,Dolocilo:Integer;
                              var Prostor:Integer) : Integer;
  end;

var
  frmProstoriRez: TfrmProstoriRez;

implementation

uses
  Global_params, UnitKonvertSQL, AppGlob, DataSQL;


{$R *.DFM}

function TfrmProstoriRez.IzberiProstorRez(Rezervacija,Dolocilo:Integer;
                                          var Prostor:Integer) : Integer;
begin
  sqlProstori.Close;
  sqlProstori.paramByName('Rez').AsInteger:=Rezervacija;
  sqlProstori.paramByName('Dol').AsInteger:=Dolocilo;
  sqlProstori.Open;

  Prostor := 0;

  if sqlProstori.EOF AND sqlProstori.BOF then
    Result := 0

  else begin
    case ShowModal of
      mrOk : Result := 1;
      mrNo : Result := 2;
      else   Result := 0;
    end;
  end;

  if Result <> 0 then
    Prostor := sqlProstori.FieldByName('PROSTOR_ID').AsInteger;
    
  sqlProstori.Close;
end;


procedure TfrmProstoriRez.DBGrid1DblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmProstoriRez.FormShow(Sender: TObject);
begin
  edSearch.Text := '';
  ActiveControl := DBGrid1;
end;

procedure TfrmProstoriRez.edSearchChange(Sender: TObject);
begin
  if (Trim(edSearch.Text)='') OR (not sqlProstori.Active) then Exit;
  try
    sqlProstori.Locate('PROSTOR_ID',StrToIntDef(Trim(edSearch.Text),0),[]);
  except
  end;
end;

procedure TfrmProstoriRez.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #8 then { BS }
    begin
      if edSearch.Text<>'' then
        edSearch.Text := '';
      Key := #0;
    end
  else if (Length(edSearch.Text)<6) and (Key in ['0'..'9']) then
    begin
      edSearch.Text := edSearch.Text+Key;
      Key := #0;
    end;
end;

end.
