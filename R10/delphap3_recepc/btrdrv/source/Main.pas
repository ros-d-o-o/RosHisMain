unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, Db, Grids, DBGrids, DBCtrls, Mask, MipsTable, MipsComp, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, 
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, 
  FireDAC.Phys, FireDAC.Comp.Client, FireDAC.Stan.Param, FireDAC.DatS, 
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TForm1 = class(TForm)
    DB1: TFDConnection;
    LB1: TListBox;
    Button1: TButton;
    LB2: TListBox;
    Edit1: TEdit;
    LB3: TListBox;
    Button2: TButton;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    Query1: TFDQuery;
    Button3: TButton;
    DBEdit1: TDBEdit;
    Button4: TButton;
    MipsTable1: TMipsTable;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Table1FilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
  IzpisTest;

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
begin
  FDManager.GetConnectionDefNames(LB1.Items);
  FDManager.GetConnectionDefParams('SKUPNI',LB2.Items);
  Edit1.Text := FDManager.GetAliasDriverName('SKUPNI');
  FDManager.GetDriverParams('BTRIEVE',LB3.Items);
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  Query1.ParamByName('ENOTA').AsInteger := 1;
  Query1.Active := True;
//  Table1.Active := True;
//  Table1.Filtered := True;
//  Table1.Filtered := False;
end;

procedure TForm1.Table1FilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  Accept := DataSet['Enota']=1;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  izpTest.Query1.Params[0].Value := 'DEM';
  izpTest.Query1.Open;
  izpTest.QuickRep1.Preview;
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  MipsTable1.Locate('Analitika',1200,[]);
end;

end.
