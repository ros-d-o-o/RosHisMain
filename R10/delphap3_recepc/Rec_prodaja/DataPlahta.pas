unit DataPlahta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  mxDB, mxstore, Db, mxtables;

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
    procedure DolociBarvoInNaziv(var Value:string;var aColor:TColor);
    procedure DolociBarvo(const Value:string;var aColor:TColor);
    procedure DolociNaziv(var Value:string);
  end;

var
  dmPlahta: TdmPlahta;

implementation

{$R *.DFM}

procedure TdmPlahta.DolociNaziv(var Value:string);
begin
  if Trim(Value)='1' then
    Value := 'Prosto'
  else if Trim(Value)='2' then
    Value := 'Zasedeno'
  else if Trim(Value)='7' then
    Value := 'Zakupljeno'
  else if Trim(Value)>='5' then { 5 ali 6 }
    Value := 'Potrjeno'
  else {if Trim(Value)='3' then} { 3 ali 4 }
    Value := 'Rezervirano';
end;

procedure TdmPlahta.DolociBarvo(const Value:string;var aColor:TColor);
{tukaj nastavi barve}
begin
  if Trim(Value)='1' then
    aColor := clGray 
  else if Trim(Value)='2' then
    aColor := clRed
  else if Trim(Value)='3' then
    aColor := clGreen
  else if Trim(Value)='4' then
    aColor := clGreen
  else if Trim(Value)='5' then
    aColor := clYellow
  else if Trim(Value)='6' then
    aColor := clYellow
  else if Trim(Value)='7' then
    aColor := clBlue;
end;

procedure TdmPlahta.DolociBarvoInNaziv(var Value:string;var aColor:TColor);
begin
  DolociBarvo(Value,aColor);
  DolociNaziv(Value);
end;

procedure TdmPlahta.dmPlahtaCreate(Sender: TObject);

begin
  dsPlahtaTipi.SparseRows := True;
  dsPlahtaTipi.SparseCols := True;
end;

end.
