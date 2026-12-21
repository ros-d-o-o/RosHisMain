unit FormIzbiraDatuma;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, DBCtrls, Buttons, ExtCtrls, Grids, DBGrids, Mask;

type
  TfrmDatumObr = class(TForm)
    ScrollBox1: TScrollBox;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Label1: TLabel;
    EditDatum: TMaskEdit;
    procedure EditDatumExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    D,D1,D2 : TDateTime;
  public
    { Public declarations }
  end;

var
  frmDatumObr: TfrmDatumObr;

  function IzbraniObracunOK(var Datum,Datum_od,Datum_do : TDateTime) : boolean;

implementation

uses DataObracun, OdjavaGlob, Global_params, DataSQL, AppGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmDatumObr.FormActivate(Sender: TObject);
begin
  ActiveControl := EditDatum;
end;

procedure TfrmDatumObr.EditDatumExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  with dmObracun do begin
    Datum := Int(StrToDate(EditDatum.Text));
    dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                'where OBRAT_ID = '+IntToStr(TekociObrat)+
                 ' and DATUM = '+FormatSQLDate(Datum), 'dbRecepc');

    if (not dmSQL.Prazno) then begin
      D := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
      D1 := dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime;
      D2 := dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime;
    end
    else begin
      if Prevedi_prm then
        SplosnaNapaka('Na ovaj datum nije bio pravljen obraèun!')
      else
        SplosnaNapaka('Na ta datum ni bil izdelan obraèun!');

      dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                  'where OBRAT_ID = '+IntToStr(TekociObrat)+
                   ' and DATUM = (select Min(DATUM) from OBRACUN '+
                                  'where OBRAT_ID='+IntToStr(TekociObrat)+
                                   ' and DATUM >= '+FormatSQLDate(Datum)+')', 'dbRecepc');
      if dmSQL.Prazno then
        dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                    'where OBRAT_ID = '+IntToStr(TekociObrat)+
                     ' and DATUM = (select Max(DATUM) from OBRACUN '+
                                    'where OBRAT_ID='+IntToStr(TekociObrat)+
                                     ' and DATUM <= '+FormatSQLDate(Datum)+')', 'dbRecepc');

      if not dmSQL.Prazno then
        EditDatum.Text := DateToStr(dmSQL.SQL.FieldByName('DATUM').AsDateTime);

      ActiveControl := EditDatum;
    end;
  end;
end;

function IzbraniObracunOK(var Datum,Datum_od,Datum_do : TDateTime) : boolean;
begin
  with frmDatumObr,dmObracun do begin
    dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                'where OBRAT_ID = '+IntToStr(TekociObrat)+
                 ' and DATUM = (select Max(DATUM) from OBRACUN '+
                                'where OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc');

    if (not dmSQL.Prazno) then
      EditDatum.Text := DateToStr(dmSQL.SQL.FieldByName('DATUM').AsDateTime)
    else
      EditDatum.Text := DateToStr(Date);

    if ShowModal = mrOK then begin
      Datum := D;
      Datum_od := D1;
      Datum_do := D2;
      Result := true;
    end
    else
      Result := false;
  end;
end;

procedure TfrmDatumObr.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

end.
