unit FormZakupi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FORMOSNOVA, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls,Variants;

type
  TfrmZakupi = class(TfrmOsnova)
    btnKopiranje: TSpeedButton;
    procedure btnKopiranjeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmZakupi: TfrmZakupi;

implementation

uses DataZakupi, AppGlob, DataSQL;

{$R *.DFM}

procedure TfrmZakupi.btnKopiranjeClick(Sender: TObject);
var
  Obrat, Tip, Stevilo, Opcija : LongInt;
  D_od, D_do : TDateTime;
begin
  inherited;

  with dmZakupi do begin
    if tblZakupi.EOF and tblZakupi.BOF then
      Exit;

    Obrat := tblZakupiOBRAT_ID.AsInteger;
    Tip   := tblZakupiTIP_PROSTOR_ID.AsInteger;
    D_od  := tblZakupiDATUM_OD.AsDateTime;
    D_do  := tblZakupiDATUM_DO.AsDateTime;
    Stevilo := tblZakupiSTEVILO.AsInteger;
    Opcija := tblZakupiOPCIJA.AsInteger;

    tblZakupi.Insert;

    tblZakupiOBRAT_ID.AsInteger := Obrat;
    tblZakupiTIP_PROSTOR_ID.AsInteger := Tip;
    tblZakupiDATUM_OD.AsDateTime := D_od;
    tblZakupiDATUM_DO.AsDateTime := D_do;
    tblZakupiSTEVILO.AsInteger := Stevilo;
    tblZakupiOPCIJA.AsInteger := Opcija;

    IzvediOperacijoDialoga(voSpreminjanje);
  end;
end;

procedure TfrmZakupi.FormShow(Sender: TObject);
var
  Datum : TDateTime;
begin
  inherited;
  with dmZakupi do begin

    dmSQL.Query('select max(DATUM_OD) D from ZAKUP '+
                 'where POGODBA_ID='+IntToStr(TekociPrikaz) +
                  ' and DATUM_OD <= '+FormatSQLDate(Date),'dbRecepc');

    if not dmSQL.Prazno then begin
      Datum := dmSQL.SQL.FieldByName('D').AsDateTime;

      tblZakupi.Locate('POGODBA_ID;DATUM_OD',
                                VarArrayOf([TekociPrikaz,Datum]),[]);
    end;
  end;
end;

end.
