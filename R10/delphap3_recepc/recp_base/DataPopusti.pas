unit DataPopusti;

interface

uses
  SysUtils, Windows, Classes, Graphics, Controls, Forms, Dialogs, DB, Wwdatsrc, 
  Wwtable;

type
  TdmPopusti = class(TDataModule)
    tblPopusti: TwwTable;
    dsPopusti: TwwDataSource;
    tblPopustiPOPUST_ID: TFloatField;
    tblPopustiNAZIV: TStringField;
    tblPopustiODSTOTEK: TFloatField;
    tblPopustiZNESEK: TFloatField;
    tblPopustiSTATUS: TFloatField;
    tblPopustiVRSTA: TStringField;
    tblPopustiLETO_OD: TFloatField;
    tblPopustiLETO_DO: TFloatField;
    tblPopustiDODATNO_L: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure tblPopusti_xNewRecord(DataSet: TDataSet);
    procedure tblPopustiNewRecord(DataSet: TDataSet);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  dmPopusti: TdmPopusti;

implementation

{$R *.DFM}

procedure TdmPopusti.DataModuleCreate(Sender: TObject);
begin
  tblPopusti.Open;
end;

procedure TdmPopusti.tblPopusti_xNewRecord(DataSet: TDataSet);
begin
  tblPopusti['ODSTOTEK'] := 0;
  tblPopusti['ZNESEK'] := 0;
end;

procedure TdmPopusti.tblPopustiNewRecord(DataSet: TDataSet);
begin
  tblPopusti['ODSTOTEK'] := 0;
  tblPopusti['ZNESEK'] := 0;
end;

end.