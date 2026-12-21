unit DataAIGosti;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DataAIOsnovaSeq, Db, DataAIOsnova, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmAIGosti = class(TdmAIOsnovaSeq)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmAIGosti: TdmAIGosti;

implementation

{$R *.DFM}

end.
