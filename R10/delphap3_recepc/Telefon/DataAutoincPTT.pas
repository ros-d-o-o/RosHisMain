unit DataAutoincPTT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DataAIOsnovaSeq, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TdmAIPTT = class(TdmAIOsnovaSeq)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmAIPTT: TdmAIPTT;

implementation

{$R *.DFM}

end.
