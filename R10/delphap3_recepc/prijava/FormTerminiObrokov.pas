unit FormTerminiObrokov;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons, ExtCtrls, wwdbdatetimepicker, Db, DBGrids,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmTerminiObrokov = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    edDatumOd: TwwDBDateTimePicker;
    grdPodatki: TDBGrid;
    dsTerminiObr: TDataSource;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    sqlTerminiObr: TFDQuery;
    sqlTerminiObrID: TFloatField;
    sqlTerminiObrNAZIV: TStringField;
    sqlTerminiObrZAJ_1: TFloatField;
    sqlTerminiObrZAJ_2: TFloatField;
    sqlTerminiObrZAJ_3: TFloatField;
    sqlTerminiObrKOS_1: TFloatField;
    sqlTerminiObrKOS_2: TFloatField;
    sqlTerminiObrKOS_3: TFloatField;
    sqlTerminiObrVEC_1: TFloatField;
    sqlTerminiObrVEC_2: TFloatField;
    sqlTerminiObrVEC_3: TFloatField;
    procedure FormActivate(Sender: TObject);
    procedure grdPodatkiEnter(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure grdPodatkiDblClick(Sender: TObject);
    procedure grdPodatkiKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    DatumZ,DatumK,DatumV : TDateTime;
    OdObrata, DoObrata : integer;
    procedure PostaviPregled;
  public
    { Public declarations }
    function PodajTerminObrokov(zacetek : string; var Id : Integer) : boolean;
  end;

var
  frmTerminiObrokov: TfrmTerminiObrokov;

implementation

uses
  Globals, UnitListeREC, Global_params, DataSQL, AppGlob, StrFunc;

{$R *.DFM}

procedure TfrmTerminiObrokov.FormActivate(Sender: TObject);
begin
  ActiveControl := grdPodatki;
end;

function TfrmTerminiObrokov.PodajTerminObrokov(zacetek : string; var Id : Integer) : boolean;
var
  SM_Od,SM_Do : integer;
begin
  Result := false;

  OdObrata := TekociObrat;
  DoObrata := TekociObrat;

  if PodajSM_OD_DO(TekociObrat, SM_Od,SM_Do) then begin
    OdObrata := SM_Od;
    DoObrata := SM_Do;
  end;

  edDatumOd.Date := date;

  if zacetek = 'Z' then
    DatumZ := date
  else
    DatumZ := date+1;

  if (zacetek = 'Z') OR (zacetek = 'K') then
    DatumK := date
  else
    DatumK := date+1;

  if (zacetek = 'Z') OR (zacetek = 'K') OR (zacetek = 'V') then
    DatumV := date
  else
    DatumV := date+1;


  PostaviPregled;


  if ShowModal = mrOK then begin
//    DatumUra := sqlZdravnikiDATUM_URA.AsDateTime;

        frmTerminiObrokov.grdPodatki.SelectedField;
        with TDBGrid(ActiveControl) do
          if selectedindex in [1,4,7] then
            Id := 1
          else if selectedindex in [2,5,8] then
            Id := 2
          else if selectedindex in [3,6,9] then
            Id := 3
          else
            Id := 0;

//          if frmTerminiObrokov.grdPodatki.SelectedField.DataSet.CurrentRecord in [1,4,7] then
//            Id := 1
//          else if frmTerminiObrokov.grdPodatki.SelectedField.DataSet.CurrentRecord in [2,5,8] then
//            Id := 2
//          else if frmTerminiObrokov.grdPodatki.SelectedField.DataSet.CurrentRecord in [3,6,9] then
//            Id := 3
//          else
//            Id := 0;


//
//            if selectedindex < (fieldcount -1) then
//              selectedindex := selectedindex +1
//            else
//              selectedindex := 0;
//

    Result := true;
  end;
end;

procedure TfrmTerminiObrokov.grdPodatkiEnter(Sender: TObject);
begin
  {PostaviPregled;}
end;

procedure TfrmTerminiObrokov.PostaviPregled;
begin
  sqlTerminiObr.Close;
  sqlTerminiObr.paramByName('DatumZ').AsDateTime := DatumZ;
  sqlTerminiObr.paramByName('DatumK').AsDateTime := DatumK;
  sqlTerminiObr.paramByName('DatumV').AsDateTime := DatumV;
  sqlTerminiObr.paramByName('ObratOd').AsInteger := OdObrata;
  sqlTerminiObr.paramByName('ObratDo').AsInteger := DoObrata;

  sqlTerminiObr.Open;
end;

procedure TfrmTerminiObrokov.edDatumOdExit(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmTerminiObrokov.grdPodatkiDblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmTerminiObrokov.grdPodatkiKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key=VK_RETURN then
    ModalResult := mrOk;
end;

end.
