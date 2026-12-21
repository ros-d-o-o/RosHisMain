unit DataStoritveZaIzbiro;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataStoritve, DB;

type
  TdmStoritveZaIzbiro = class(TdmStoritve)
    procedure dmStoritveCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmStoritveZaIzbiro: TdmStoritveZaIzbiro;

implementation

{$R *.DFM}

procedure TdmStoritveZaIzbiro.dmStoritveCreate(Sender: TObject);
begin
  inherited;
  tblStoritve.Active := True;
end;

end.
