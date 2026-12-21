unit FormTermini_GF;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, StdCtrls, Buttons, ExtCtrls, wwdbdatetimepicker, Db, DBGrids, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmTermini_GF = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    edDatumOd: TwwDBDateTimePicker;
    sqlGF: TFDQuery;
    grdPodatki: TDBGrid;
    dsGF: TDataSource;
    sqlGFDATUM_URA: TDateTimeField;
    sqlGFUSED1: TStringField;
    sqlGFUSED2: TStringField;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    sqlGFUSED3: TStringField;
    sqlGFUSED4: TStringField;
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
    function PodajTermin_GF(var DatumUra : TDateTime) : boolean;
  end;

var
  frmTermini_GF: TfrmTermini_GF;

implementation

uses
  Globals, UnitListeREC, Global_params, DataSQL, AppGlob, StrFunc;

{$R *.DFM}

procedure TfrmTermini_GF.FormActivate(Sender: TObject);
begin
  ActiveControl := grdPodatki;
end;

function TfrmTermini_GF.PodajTermin_GF(var DatumUra : TDateTime) : boolean;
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
    sqlGF.Locate('DATUM_URA',DatumUra,[]);


  if ShowModal = mrOK then begin
    DatumUra := sqlGFDATUM_URA.AsDateTime;
    Result := true;
  end;
end;

procedure TfrmTermini_GF.grdPodatkiEnter(Sender: TObject);
begin
  {PostaviPregled;}
end;

procedure TfrmTermini_GF.PostaviPregled;
begin
  sqlGF.Close;
  sqlGF.paramByName('DatumOd').AsDateTime := edDatumOd.date;
  sqlGF.Open;
end;

procedure TfrmTermini_GF.edDatumOdExit(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmTermini_GF.grdPodatkiDblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmTermini_GF.grdPodatkiKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key=VK_RETURN then
    ModalResult := mrOk;
end;

end.
