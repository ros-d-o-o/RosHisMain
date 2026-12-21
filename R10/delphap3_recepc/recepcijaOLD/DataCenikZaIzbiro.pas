unit DataCenikZaIzbiro;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataCenik, DB;

type
  TdmCenikZaIzbiro = class(TdmCenik)
    procedure tblCenikFilterRecord(DataSet: TDataSet; var Accept: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmCenikZaIzbiro: TdmCenikZaIzbiro;

implementation

uses
  DataStoritveOsnova, DataCeneCenika;

{$R *.DFM}

procedure TdmCenikZaIzbiro.tblCenikFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  Accept := tblCenik['VRSTA_STORITVE']>3;
end;

end.
