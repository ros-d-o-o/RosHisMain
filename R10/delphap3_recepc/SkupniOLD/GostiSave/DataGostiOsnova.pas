unit DataGostiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Wwtable, wwidlg, Wwintl, Wwquery, wwDialog, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmGostiOsnova = class(TdmOsnova)
    tblGosti: TwwTable;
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
    ldGosti: TwwLookupDialog;
    wwIntl1: TwwIntl;
    sqlGosti: TFDQuery;
    sqlGostiGOST_ID: TFloatField;
    sqlGostiTIP_GOST: TStringField;
    sqlGostiSTALNOST: TStringField;
    sqlGostiNAZIV: TStringField;
    sqlGostiSPOL: TStringField;
    sqlGostiDAT_ROJSTVA: TDateTimeField;
    sqlGostiEMSO: TStringField;
    sqlGostiKRAJ_ROJSTVA: TStringField;
    sqlGostiNAS_ULICA: TStringField;
    sqlGostiNAS_POSTA: TStringField;
    sqlGostiNAS_KRAJ: TStringField;
    sqlGostiOBCINA_ID: TFloatField;
    sqlGostiDRZAVA_ID: TFloatField;
    sqlGostiPODJETJE: TStringField;
    sqlGostiPOKLIC_ID: TStringField;
    sqlGostiDEJAVNOST_ID: TStringField;
    sqlGostiSTOPNJA_IZOB: TFloatField;
    sqlGostiSTAN: TFloatField;
    sqlGostiTIP_OS_DOK: TStringField;
    sqlGostiID_OS_DOK: TStringField;
    sqlGostiIZD_OS_DOK: TStringField;
    sqlGostiDAT_IZD_OS_DOK: TDateTimeField;
    sqlGostiDAT_VELJ_OS_DOK: TDateTimeField;
    sqlGostiSPOROCILA: TStringField;
    sqlGostiINTERES: TFloatField;
    sqlGostiOPOMBA: TStringField;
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
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function GostObstaja(Gost:Integer):Boolean;
    (*function NazivGosta(Gost:Integer):string;*)
  end;

var
  dmGostiOsnova: TdmGostiOsnova;

implementation

uses
  DataSQL, AppGlob;


{$R *.DFM}

function TdmGostiOsnova.GostObstaja(Gost:Integer):Boolean;
begin
    Result := tblGosti.Locate('GOST_ID',Gost,[]);
end;


(*function TdmGostiOsnova.NazivGosta(Gost:Integer):string;
begin
{   if tblGosti.Database.IsSQLBased then Begin
     dmSQL.Query('SELECT * FROM GOST'#13+
                 'WHERE GOST_ID='+#39+inttostr(Gost)+#39,'DBRECEPC');
     if dmSQL.prazno then Result:=''
                     else Result:=dmSQL.sql['GOST_ID'].asstring;
   end
   else Begin
 }    if (Gost>0) and dmGostiOsnova.GostObstaja(Gost) then
       Result := dmGostiOsnova.tblGostiNAZIV.AsString
     else
       Result := '';
  {end; {Table varianta}
end;*)


procedure TdmGostiOsnova.dmOsnovaCreate(Sender: TObject);
begin
  try
    dmSql.Query('SELECT PRIIMEK FROM GOST','DBRECEPC');
    IF NOT DMSQL.PRAZNO THEN Begin
      inherited;
      EXIT;
    end;
  except
  end;
  TRY
    if oracle then
      dmsql.exec('ALTER TABLE GOST ADD (PRIIMEK varchar2(40) null, IME varchar2(40) null)','DBRECEPC');
    if MSSQL then
      dmsql.exec('ALTER TABLE GOST ADD PRIIMEK varchar(40) null, IME varchar(40) null','DBRECEPC');
  except
  end;
  inherited;
end;

end.
