unit DataPlahta;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, mxDB, mxstore, Db, mxtables;

type
  Val = array[0..10] of SmallInt;
  ValPtr = ^Val;

  TdmPlahta = class(TDataModule)
    dqPlahta: TDecisionQuery;
    dcPlahta: TDecisionCube;
    dsPlahta: TDecisionSource;
    dqPlahtaTipi: TDecisionQuery;
    dcPlahtaTipi: TDecisionCube;
    dsPlahtaTipi: TDecisionSource;
    procedure dmPlahtaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure DolociBarvoInNaziv(Datum : TDateTime; var Value:string;var aColor:TColor);
    procedure DolociBarvo(Datum : TDateTime; const Value:string;var aColor:TColor);
    procedure DolociNaziv(Datum : TDateTime; var Value:string);
  end;

var
  dmPlahta: TdmPlahta;

implementation

{$R *.DFM}

procedure TdmPlahta.DolociNaziv(Datum : TDateTime; var Value:string);
var
  V : string;
begin
  V := Trim(Value);

  if V='1' then begin
    if DayOfWeek(Datum) = 1 then
      Value := '|'
    else
      Value := ''{'Prosto'}
  end

  else if Copy(V,1,1)='2' then begin
    if Copy(V,3,1)='1' then
      Value := 'Zased. ' + Copy(V,2,1) + 'M'
    else if Copy(V,3,1)='2' then
      Value := 'Zased. ' + Copy(V,2,1) + 'Ž'
    else if Copy(V,3,1)='3' then
      Value := 'Zased. ' + Copy(V,2,1) + 'MŽ'
    else if Copy(V,3,1)='9' then
      Value := 'NAPAKA !'
    else
      Value := 'Zasedeno'
  end

  else if Copy(V,1,1)='7' then
    Value := 'Zakupljeno'

  else if Copy(V,1,1)>='5' then begin { 5 ali 6 }
    if Copy(V,3,1)='1' then
      Value := 'Potrj. ' + Copy(V,2,1) + 'M'
    else if Copy(V,3,1)='2' then
      Value := 'Potrj. ' + Copy(V,2,1) + 'Ž'
    else if Copy(V,3,1)='3' then
      Value := 'Potrj. ' + Copy(V,2,1) + 'MŽ'
    else if Copy(V,3,1)='9' then
      Value := 'NAPAKA !'
    else
      Value := 'Potrjeno'
  end

  else begin { 3 ali 4 }
    if Copy(V,3,1)='1' then
      Value := 'Rezerv. ' + Copy(V,2,1) + 'M'
    else if Copy(V,3,1)='2' then
      Value := 'Rezerv. ' + Copy(V,2,1) + 'Ž'
    else if Copy(V,3,1)='3' then
      Value := 'Rezerv. ' + Copy(V,2,1) + 'MŽ'
    else
      Value := 'Rezervirano'
  end
end;

procedure TdmPlahta.DolociBarvo(Datum : TDateTime; const Value:string;var aColor:TColor);
{tukaj nastavi barve}
var
  V : string;
begin
  V := Trim(Value);

  if V='1' then
    aColor := clGray

  else if Copy(V,1,1)='2' then
    aColor := clRed

  else if Copy(V,1,1)='3' then
    aColor := clLime

  else if Copy(V,1,1)='4' then
    aColor := clGreen

  else if Copy(V,1,1)='5' then
    aColor := clYellow

  else if Copy(V,1,1)='6' then
    aColor := clWhite

  else if Copy(V,1,1)='7' then
    aColor := clBlue;

 { if Trim(Value)='1' then
    aColor := clGreen
  else if Trim(Value)='2' then
    aColor := clRed
  else if Trim(Value)='3' then
    aColor := clYellow
  else if Trim(Value)='4' then
    aColor := clSilver
  else if Trim(Value)='5' then
    aColor := clPurple
  else if Trim(Value)='6' then
    aColor := clWhite
  else if Trim(Value)='7' then
    aColor := clGray;  }
end;

procedure TdmPlahta.DolociBarvoInNaziv(Datum : TDateTime; var Value:string;var aColor:TColor);
begin
  DolociBarvo(Datum,Value,aColor);
  DolociNaziv(Datum,Value);
end;

procedure TdmPlahta.dmPlahtaCreate(Sender: TObject);

begin
  dsPlahtaTipi.SparseRows := True;
  dsPlahtaTipi.SparseCols := True;
end;

end.
