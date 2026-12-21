unit DataTipiGostov;

interface

uses
  SysUtils, Windows, Classes, Graphics, Controls, Forms, Dialogs, DB, Wwdatsrc, 
  Wwtable;

type
  TdmTipiGostov = class(TDataModule)
    tblTipiGostov: TwwTable;
    dsTipiGostov: TwwDataSource;
    tblTipiGostovTIP_GOST_ID: TFloatField;
    tblTipiGostovNAZIV: TStringField;
    tblTipiGostovNAC_OBR_STORITEV: TFloatField;
    tblTipiGostovVRSTA_CENIK: TFloatField;
    tblTipiGostovPREOBLACENJE: TFloatField;
    procedure DataModuleCreate(Sender: TObject);
    procedure tblTipiGostovNewRecord(DataSet: TDataSet);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  dmTipiGostov: TdmTipiGostov;

implementation

{$R *.DFM}

procedure TdmTipiGostov.DataModuleCreate(Sender: TObject);
begin
  tblTipiGostov.Open;
end;

procedure TdmTipiGostov.tblTipiGostovNewRecord(DataSet: TDataSet);
begin
  tblTipiGostov['NAC_OBR_STORITEV'] := 0;
  tblTipiGostov['VRSTA_CENIK'] := 0;
  tblTipiGostov['PREOBLACENJE'] := 7;
end;

end.
