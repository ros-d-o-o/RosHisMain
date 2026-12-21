unit DataGosti1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmGosti1 = class(TDataModule)
    tblGosti: TFDQuery;
    dsGosti: TDataSource;
    tblGostiGOST_ID: TFloatField;
    tblGostiTIP_GOST: TStringField;
    tblGostiSTALNOST: TStringField;
    tblGostiNAZIV: TStringField;
    tblGostiSPOL: TStringField;
    tblGostiDAT_ROJSTVA: TDateTimeField;
    tblGostiEMSO: TStringField;
    tblGostiKRAJ_ROJSTVA: TStringField;
    tblGostiNAS_ULICA: TStringField;
    tblGostiNAS_POSTA: TStringField;
    tblGostiNAS_KRAJ: TStringField;
    tblGostiOBCINA_ID: TFloatField;
    tblGostiDRZAVA_ID: TFloatField;
    tblGostiPODJETJE: TStringField;
    tblGostiPOKLIC_ID: TStringField;
    tblGostiDEJAVNOST_ID: TStringField;
    tblGostiSTOPNJA_IZOB: TFloatField;
    tblGostiSTAN: TFloatField;
    tblGostiTIP_OS_DOK: TStringField;
    tblGostiID_OS_DOK: TStringField;
    tblGostiIZD_OS_DOK: TStringField;
    tblGostiDAT_IZD_OS_DOK: TDateTimeField;
    tblGostiDAT_VELJ_OS_DOK: TDateTimeField;
    tblGostiSPOROCILA: TStringField;
    tblGostiINTERES: TFloatField;
    tblGostiOPOMBA: TStringField;
    tblGostiSTEVILO_BIVANJ: TFloatField;
    tblGostiTEL: TStringField;
    tblGostiFAX: TStringField;
    tblGostiEMAIL: TStringField;
    tblGostiZZZSSTEV: TStringField;
    tblGostiTITULA: TStringField;
    tblGostiKREDIT_KARD: TStringField;
    tblGostiPRIPADNOST: TStringField;
    tblGostiPOPUST_ID: TFloatField;
    tblGostiODSTOTEK: TFloatField;
    tblGostiPRIIMEK: TStringField;
    tblGostiIME: TStringField;
    LocateGost: TFDQuery;
    procedure tblGostiBeforeOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    tekocigost:Integer;
    Function NajdiGosta(gost:integer):Integer;
  end;

var
  dmGosti1: TdmGosti1;
implementation

uses
  DataSQL;

{$R *.DFM}

procedure TdmGosti1.tblGostiBeforeOpen(DataSet: TDataSet);
begin
  tblGosti.ParamByName('TekociGost').AsInteger:=tekociGost;
end;

Function TdmGosti1.NajdiGosta(gost:integer):Integer;
begin
try
//  if  dmSqlG1=Nil then
//      dmSqlG1:=TdmSql.create(self);
except
end;
  tblGosti.ParamByName('TekociGost').AsInteger:=tekociGost;
end;

end.
