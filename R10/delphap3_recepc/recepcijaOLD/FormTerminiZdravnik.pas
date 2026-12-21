unit FormTerminiZdravnik;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Grids, StdCtrls, Buttons, ExtCtrls, wwdbdatetimepicker, Db, DBGrids, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmTerminiZdravnik = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    edDatumOd: TwwDBDateTimePicker;
    sqlZdravniki: TFDQuery;
    grdPodatki: TDBGrid;
    dsZdravniki: TDataSource;
    sqlZdravnikiDATUM_URA: TDateTimeField;
    sqlZdravnikiUSED1: TStringField;
    sqlZdravnikiUSED2: TStringField;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure grdPodatkiEnter(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure grdPodatkiDblClick(Sender: TObject);
    procedure grdPodatkiKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure PostaviPregled;
  public
    { Public declarations }
    function PodajTerminZdravnika(var DatumUra : TDateTime) : boolean;
  end;

var
  frmTerminiZdravnik: TfrmTerminiZdravnik;

implementation

uses
  Globals, UnitListeREC, Global_params, DataSQL, AppGlob, StrFunc;

{$R *.DFM}

procedure TfrmTerminiZdravnik.FormActivate(Sender: TObject);
begin
  ActiveControl := grdPodatki;
end;

function TfrmTerminiZdravnik.PodajTerminZdravnika(var DatumUra : TDateTime) : boolean;
begin
  Result := false;

  if (DatumUra = EncodeDate(1899,12,30)) OR
     (Int(DatumUra) = 0) then
    edDatumOd.Date := date
  else
    edDatumOd.Date := DatumUra;

  PostaviPregled;
  if not ((DatumUra = EncodeDate(1899,12,30)) OR
         (Int(DatumUra) = 0)) then
    sqlZdravniki.Locate('DATUM_URA',DatumUra,[]);


  if ShowModal = mrOK then begin
    DatumUra := sqlZdravnikiDATUM_URA.AsDateTime;
    Result := true;
  end;
end;

procedure TfrmTerminiZdravnik.grdPodatkiEnter(Sender: TObject);
begin
  {PostaviPregled;}
end;

procedure TfrmTerminiZdravnik.PostaviPregled;
begin
  sqlZdravniki.Close;
  sqlZdravniki.paramByName('DatumOd').AsDateTime := edDatumOd.date;
  sqlZdravniki.Open;
end;

procedure TfrmTerminiZdravnik.edDatumOdExit(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmTerminiZdravnik.grdPodatkiDblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmTerminiZdravnik.grdPodatkiKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key=VK_RETURN then
    ModalResult := mrOk;
end;

end.
