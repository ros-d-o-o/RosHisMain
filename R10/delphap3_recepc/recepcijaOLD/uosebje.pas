unit uosebje;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls, StdCtrls, Forms, 
  DBCtrls, DB, Mask, ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TForm1 = class(TForm)
    Table1OSEBA_ID: TFloatField;
    Table1NAZIV: TStringField;
    Table1NAS_ULICA: TStringField;
    Table1NAS_POSTA: TStringField;
    Table1NAS_KRAJ: TStringField;
    Table1FUNKCIJA: TFloatField;
    Table1STR_MESTO_ID: TFloatField;
    Table1KAD_NORMATIV: TStringField;
    Table1REG_ST_ZDRAVNIK: TFloatField;
    Table1SIS_KONTO: TStringField;
    Table1KNJIG_SIFRA: TFloatField;
    ScrollBox: TScrollBox;
    Label1: TLabel;
    EditOSEBA_ID: TDBEdit;
    Label2: TLabel;
    EditNAZIV: TDBEdit;
    Label3: TLabel;
    EditNAS_ULICA: TDBEdit;
    Label4: TLabel;
    EditNAS_POSTA: TDBEdit;
    Label5: TLabel;
    EditNAS_KRAJ: TDBEdit;
    Label6: TLabel;
    EditFUNKCIJA: TDBEdit;
    Label7: TLabel;
    EditSTR_MESTO_ID: TDBEdit;
    Label8: TLabel;
    EditKAD_NORMATIV: TDBEdit;
    Label9: TLabel;
    EditREG_ST_ZDRAVNIK: TDBEdit;
    Label10: TLabel;
    EditSIS_KONTO: TDBEdit;
    Label11: TLabel;
    EditKNJIG_SIFRA: TDBEdit;
    DBNavigator: TDBNavigator;
    Panel1: TPanel;
    DataSource1: TDataSource;
    Panel2: TPanel;
    Table1: TFDTable;
    procedure FormCreate(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.FormCreate(Sender: TObject);
begin
  Table1.Open;
end;

end.