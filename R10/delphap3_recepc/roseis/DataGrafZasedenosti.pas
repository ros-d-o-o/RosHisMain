unit DataGrafZasedenosti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmGrafZasedenosti = class(TDataModule)
    sqlZasedenost: TFDQuery;
    sqlZas_Obrat: TFDQuery;
    sqlZas_Kategorija: TFDQuery;
    sqlSumZaz: TFDQuery;
    sqlZas_Obr_Zakup: TFDQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmGrafZasedenosti: TdmGrafZasedenosti;

implementation

{$R *.DFM}


end.
