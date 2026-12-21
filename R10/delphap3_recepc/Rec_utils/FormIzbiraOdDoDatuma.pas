unit FormIzbiraOdDoDatuma;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, DBCtrls, Buttons, ExtCtrls, Grids, DBGrids, Mask;

type
  TfrmOdDoDatum = class(TForm)
    ScrollBox1: TScrollBox;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Label1: TLabel;
    EditOdDatum: TMaskEdit;
    Label2: TLabel;
    EditDoDatum: TMaskEdit;
    procedure EditOdDatumExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EditDoDatumExit(Sender: TObject);
  private
    { Private declarations }
    ID_oper : byte;
  public
    { Public declarations }
  end;

var
  frmOdDoDatum: TfrmOdDoDatum;

  function IzbranDatumOdDoOK(ID : byte) : boolean;

implementation

uses OdjavaGlob, DataRec_utils;

{$R *.DFM}

procedure TfrmOdDoDatum.FormActivate(Sender: TObject);
begin
  ActiveControl := EditOdDatum;
end;

procedure TfrmOdDoDatum.EditOdDatumExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  with dmRec_utils do begin
    Datum := Int(StrToDate(EditOdDatum.Text));
    if not tblObracun.Locate('OBRAT_ID;DATUM',
                             VarArrayOf([TekociObrat,Datum]),[]) then begin

      SplosnaNapaka('Na ta datum ni bil izdelan obraèun!');

      tblObracun.SetKey;
      tblObracun.FieldByName('OBRAT_ID').Value := TekociObrat;
      tblObracun.FieldByName('DATUM').Value := Datum;
      tblObracun.GotoNearest;
      EditOdDatum.Text := DateToStr(tblObracunDATUM.Value);

      ActiveControl := EditOdDatum;
    end
    else begin
      if ID_oper = 1 then
        DatumOd := tblObracunDATUM_URA_OD.Value
      else
        DatumOd := tblObracunDATUM.Value;
    end;
  end;
end;

procedure TfrmOdDoDatum.EditDoDatumExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  with dmRec_utils do begin
    Datum := Int(StrToDate(EditDoDatum.Text));
    if not tblObracun.Locate('OBRAT_ID;DATUM',
                             VarArrayOf([TekociObrat,Datum]),[]) then begin

      SplosnaNapaka('Na ta datum ni bil izdelan obraèun!');

      tblObracun.SetKey;
      tblObracun.FieldByName('OBRAT_ID').Value := TekociObrat;
      tblObracun.FieldByName('DATUM').Value := Datum;
      tblObracun.GotoNearest;
      EditDoDatum.Text := DateToStr(tblObracunDATUM.Value);

      ActiveControl := EditDoDatum;
    end
    else begin
      if ID_oper = 1 then
        DatumDo := tblObracunDATUM_URA_DO.Value
      else
        DatumDo := tblObracunDATUM.Value;
    end;
  end;
end;

function IzbranDatumOdDoOK(ID : byte) : boolean;
begin
  with frmOdDoDatum,dmRec_utils do begin
    ID_oper := ID;
    tblObracun.IndexFieldNames := 'OBRAT_ID;DATUM';
    tblObracun.SetRange([TekociObrat],[TekociObrat]);
    tblObracun.Last;

    EditOdDatum.Text := DateToStr(tblObracunDATUM.Value);
    EditDoDatum.Text := DateToStr(tblObracunDATUM.Value);
    DatumOd := tblObracunDATUM.Value;
    DatumDo := tblObracunDATUM.Value;

    if ShowModal = mrOK then begin
      Result := true;
    end
    else
      Result := false;
  end;
end;

end.
