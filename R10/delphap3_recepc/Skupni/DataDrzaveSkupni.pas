unit DataDrzaveSkupni;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, Provider, DB, DBClient, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmDrzaveSkupni = class(TDataModule)
    sqlDrzava: TFDQuery;
    dsDrzava: TDataSource;
    sqlDrzavaDRZAVA_ID: TFloatField;
    sqlDrzavaOZNAKA: TStringField;
    sqlDrzavaNAZIV: TStringField;
    procedure DataModuleCreate(Sender: TObject);
//    procedure MDataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDrzaveSkupni: TdmDrzaveSkupni;

implementation

{$R *.dfm}

uses Global_params;

procedure TdmDrzaveSkupni.DataModuleCreate(Sender: TObject);
begin
  if SortDrzava_def_prm = 1 then   {def - nazivu}
    sqlDrzava.SQL.Text := 'SELECT NAZIV, OZNAKA, DRZAVA_ID FROM DRZAVA ORDER BY NAZIV ASC'
  else
    sqlDrzava.SQL.Text := 'SELECT OZNAKA, NAZIV, DRZAVA_ID FROM DRZAVA ORDER BY OZNAKA ASC';
end;

end.
