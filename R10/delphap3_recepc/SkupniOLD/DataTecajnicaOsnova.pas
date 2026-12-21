unit DataTecajnicaOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmTecajnicaOsnova = class(TdmOsnova)
    tblTecajnica: TwwTable;
    tblTecajnicaTECAJNICA_ID: TFloatField;
    tblTecajnicaTIP_TECAJNICA: TStringField;
    tblTecajnicaDAT_VELJ_OD: TDateTimeField;
    tblTecajnicaDAT_VELJ_DO: TDateTimeField;
    tblTecajnicaOPOMBA: TStringField;
    tblTecajnicaTECAJNICABANKE: TStringField;
    MaxT: TFDQuery;
    MaxTMAXT: TFloatField;
    procedure tblTecajnicaAfterPost(DataSet: TDataSet);
    procedure tblTecajnicaPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure MaxTBeforeOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTecajnicaOsnova: TdmTecajnicaOsnova;

implementation

uses
  DataTecajiOsnova;

{$R *.DFM}

procedure TdmTecajnicaOsnova.tblTecajnicaAfterPost(DataSet: TDataSet);
begin
  inherited;
  {}
end;

procedure TdmTecajnicaOsnova.tblTecajnicaPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  inherited;
  if (E is EFDDBEngineException) then
     if (E as EFDDBEngineException).Errors[0].ErrorCode = 9729 then  DataSet.Cancel
     else DataSet.Cancel
end;

procedure TdmTecajnicaOsnova.MaxTBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TFDQuery).Params[0].AsDateTime:=now;
end;

end.
