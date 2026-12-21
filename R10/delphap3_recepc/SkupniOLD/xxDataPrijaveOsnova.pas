unit DataPrijaveOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Wwtable;

type
  TdmPrijaveOsnova = class(TdmOsnova)
    tblPrijave: TwwTable;
    tblPrijaveOBRAT_ID: TFloatField;
    tblPrijavePRIJAVA_ID: TFloatField;
    tblPrijaveGOST_ID: TFloatField;
    tblPrijaveSKUPINA_ID: TFloatField;
    tblPrijaveTIP_GOST_ID: TFloatField;
    tblPrijaveREZERVACIJA_ID: TFloatField;
    tblPrijavePOSTAVKA_ID: TFloatField;
    tblPrijaveDAT_PRI: TDateTimeField;
    tblPrijaveDAT_ODH: TDateTimeField;
    tblPrijaveTIP_OBROK_P: TStringField;
    tblPrijaveTIP_OBROK_O: TStringField;
    tblPrijaveALI_ZASEDA_LEZ: TStringField;
    tblPrijaveOSEBA_ID: TFloatField;
    tblPrijavePRIJAVLJEN: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPrijaveOsnova: TdmPrijaveOsnova;

implementation

{$R *.DFM}

end.
