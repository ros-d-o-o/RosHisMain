unit DataRec_init;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmRec_init = class(TDataModule)
    tblRec_init: TFDTable;
    tblRec_initINIT_ID: TFloatField;
    tblRec_initDEF_OBRAT: TFloatField;
    tblRec_initOTROK_STAR: TFloatField;
    procedure dmRec_initCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmRec_init: TdmRec_init;

implementation

{$R *.DFM}

procedure TdmRec_init.dmRec_initCreate(Sender: TObject);
begin
  {tblRec_init.Open;}
end;

end.
