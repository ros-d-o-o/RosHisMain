unit MainForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Buttons, StdCtrls, DB;

type
  TfrmInportExport = class(TForm)
    edDataBase: TEdit;
    Label1: TLabel;
    OpenDialog1: TOpenDialog;
    Button1: TButton;
    cbTables: TComboBox;
    Label2: TLabel;
    edTextFile: TEdit;
    Button2: TButton;
    Label3: TLabel;
    BitBtn1: TBitBtn;
    btnImport: TBitBtn;
    btnExport: TBitBtn;
    OpenDialog2: TOpenDialog;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure edDataBaseExit(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnImportClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
  private
    { Private declarations }
    procedure ImportFile;
    procedure ExportFile;
  public
    { Public declarations }
    procedure PoazurirajTabele;
  end;

var
  frmInportExport: TfrmInportExport;

implementation

uses
  ImpExp, FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet;

{$R *.DFM}

procedure TfrmInportExport.PoazurirajTabele;
begin
try
  FDManager.GetTableNames(edDataBase.Text,'*.*',False, False, cbTables.Items);
finally
end;
end;

procedure TfrmInportExport.Button1Click(Sender: TObject);
begin
  if OpenDialog1.Execute then
    begin
      edDataBase.Text := OpenDialog1.FileName;
      PoazurirajTabele;
    end;
end;

procedure TfrmInportExport.Button2Click(Sender: TObject);
begin
  if OpenDialog2.Execute then
    edTextFile.Text := OpenDialog2.FileName;
end;

procedure TfrmInportExport.edDataBaseExit(Sender: TObject);
begin
  PoazurirajTabele;
end;

procedure TfrmInportExport.BitBtn1Click(Sender: TObject);
begin
  Close;
end;


procedure TfrmInportExport.ImportFile;
var
  Table       : TFDTable;
begin
  Table := TFDTable.Create(Self);
  try
    Table.ConnectionName := edDataBase.Text;
    Table.TableName := cbTables.Text;
    Table.Active := True;
    Uvozi(Table,edTextFile.Text,0,True);
  finally
    Table.Active := False;
    Table.Free;
  end;
end;

procedure TfrmInportExport.ExportFile;
var
  Table       : TFDTable;
begin
  Table := TFDTable.Create(Self);
  try
    Table.ConnectionName := edDataBase.Text;
    Table.TableName := cbTables.Text;
    Table.Active := True;
    Izvozi(Table,edTextFile.Text,0);
  finally
    Table.Active := False;
    Table.Free;
  end;
end;

procedure TfrmInportExport.btnImportClick(Sender: TObject);
begin
  ImportFile;
end;

procedure TfrmInportExport.btnExportClick(Sender: TObject);
begin
  ExportFile;
end;

end.
