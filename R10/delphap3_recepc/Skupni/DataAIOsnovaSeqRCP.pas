unit DataAIOsnovaSeqRCP;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DataAIOsnovaSeq, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TdmAIOsnovaSeqRCP = class(TdmAIOsnovaSeq)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmAIOsnovaSeqRCP: TdmAIOsnovaSeqRCP;

implementation

{$R *.DFM}

end.
