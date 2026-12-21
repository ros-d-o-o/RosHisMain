unit ubrisi;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls, StdCtrls, Forms, 
  DBCtrls, DB, DBGrids, Grids, Mask, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TForm1 = class(TForm)
    Table2BLAG_DNEVNIK_ID: TFloatField;
    Table2DATUM: TDateTimeField;
    Table2VRSTA_PROMETA_ID: TFloatField;
    Table2VALUTA_ID: TFloatField;
    Table2STR_MESTO_ID: TFloatField;
    Table2MENJLIST_ID: TFloatField;
    Table2OPOMBA_STCEKA: TStringField;
    Table2PARTNER_ID: TFloatField;
    Table2ZAC_STANJE_VALUTE: TFloatField;
    Table2ZNESEK: TFloatField;
    Table2SALDO_VALUTE: TFloatField;
    Table2TECAJ: TFloatField;
    Table2PROVIZIJA: TFloatField;
    Table2ZAC_STANJE_SIT: TFloatField;
    Table2SALDO_SIT: TFloatField;
    Table2DATUM_OBRACUNA: TDateTimeField;
    Table2STATUS: TStringField;
    Table1Menjlist_id: TFloatField;
    Table1BLAG_DNEVNIK_ID: TFloatField;
    Table1Datum: TDateTimeField;
    Table1Vrsta_prometa_id: TFloatField;
    Table1Strm_mesto_id: TFloatField;
    Table1Potlist: TStringField;
    Table1Imepriimek: TStringField;
    Table1Drzava_id: TFloatField;
    Table1NETOSIT: TFloatField;
    Table1BRUTOSIT: TFloatField;
    Table1Provizija: TFloatField;
    Table1Oseba_id: TFloatField;
    ScrollBox: TScrollBox;
    Label1: TLabel;
    EditMenjlist_id: TDBEdit;
    Label2: TLabel;
    EditBLAG_DNEVNIK_ID: TDBEdit;
    Label3: TLabel;
    EditDatum: TDBEdit;
    Label4: TLabel;
    EditVrsta_prometa_id: TDBEdit;
    Label5: TLabel;
    EditStrm_mesto_id: TDBEdit;
    Label6: TLabel;
    EditPotlist: TDBEdit;
    Label7: TLabel;
    EditImepriimek: TDBEdit;
    Label8: TLabel;
    EditDrzava_id: TDBEdit;
    Label9: TLabel;
    EditNETOSIT: TDBEdit;
    Label10: TLabel;
    EditBRUTOSIT: TDBEdit;
    Label11: TLabel;
    EditProvizija: TDBEdit;
    Label12: TLabel;
    EditOseba_id: TDBEdit;
    DBGrid1: TDBGrid;
    DBNavigator: TDBNavigator;
    Panel1: TPanel;
    DataSource1: TDataSource;
    Panel2: TPanel;
    Panel3: TPanel;
    Table1: TFDTable;
    Table2: TFDTable;
    DataSource2: TDataSource;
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
  Table2.Open;
end;

end.