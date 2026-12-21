unit FormPrikazOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FORMOSNOVA, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls, DB, DataOsnova;

type
  TfrmPrikazOsnova = class(TfrmOsnova)
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Prikazi(DM:TdmOsnova;const Polja,Glave:string;Filter:TFilterRecordEvent);
  end;

procedure Prikazi(BaznoIme:string;DM:TdmOsnova;const Polja,Glave:string;Filter:TFilterRecordEvent);

implementation

uses AppGlob;

{$R *.DFM}

procedure Prikazi(BaznoIme:string;DM:TdmOsnova;const Polja,Glave:string;Filter:TFilterRecordEvent);
var
  Forma : TfrmPrikazOsnova;
begin
  if BaznoIme='' then
    BaznoIme := 'PrikazOsnova';
  PoveziFrm(TfrmOsnova(Forma),BaznoIme,Application);
  Forma.Prikazi(DM,Polja,Glave,Filter);
end;

procedure TfrmPrikazOsnova.Prikazi(DM:TdmOsnova;const Polja,Glave:string;
                               Filter:TFilterRecordEvent);
var
  GridColumns : TDBGridColumns;
  Column : TColumn;
  SezPolj : TStringList;
  SezGlav : TStringList;
  I : Integer;
begin
  FDataModule := DM;
  grd.DataSource := DM.DataSource;
  grd.Columns.Free;
  GridColumns := TDBGridColumns.Create(grd,TColumn);
  SezPolj := ParseSemicolonString(Polja);
  SezGlav := ParseSemicolonString(Glave);
  for I:=0 to SezPolj.Count-1 do
    begin
      Column := GridColumns.Add;
      Column.FieldName := SezPolj[I];
      if I<SezGlav.Count then
        Column.Title.Caption := SezGlav[I]
      else if Column.Field<>nil then
        Column.Title.Caption := Column.Field.DisplayLabel
      else
        Column.Title.Caption := SezPolj[I];
    end;
  grd.Columns := GridColumns;
  FDataModule.Tabela.OnFilterRecord := Filter;
  FDataModule.Tabela.Filtered := @Filter<>nil;
  PrikaziModalno := True;
  inherited Prikaz;
end;

initialization
  RegisterClass(TfrmPrikazOsnova);
end.
