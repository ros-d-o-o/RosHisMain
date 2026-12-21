unit DataOsebniDokumenti;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, Provider, DB, DBClient, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmOsebniDokumenti = class(TDataModule)
    sqlOsebniDokumenti: TFDQuery;
    dsOsebniDokumenti: TDataSource;
    sqlOsebniDokumentiNAZIV: TStringField;
    sqlOsebniDokumentiDOKUMENT_TIP: TStringField;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmOsebniDokumenti: TdmOsebniDokumenti;

implementation

{$R *.dfm}

procedure TdmOsebniDokumenti.DataModuleCreate(Sender: TObject);
begin
  sqlOsebniDokumenti.Active := True;
end;

end.
