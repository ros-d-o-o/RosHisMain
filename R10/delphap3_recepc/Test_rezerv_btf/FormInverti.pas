unit FormInverti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ExtCtrls, DBCtrls, Grids, DBGrids, Db, StdCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmInverti = class(TForm)
    tblInvert: TFDTable;
    dsInvert: TDataSource;
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    edtZasedeno: TEdit;
    Button1: TButton;
    tblInvertOBRAT_ID: TWordField;
    tblInvertSKUPINA_ID: TWordField;
    tblInvertTIP_PROSTOR_ID: TWordField;
    tblInvertPROSTOR_ID: TWordField;
    tblInvertLETO: TWordField;
    tblInvertKAPACITETA: TWordField;
    tblInvertZASEDENO: TStringField;
    tblInvertKAPACITETA_L: TWordField;
    tblInvertZASEDENO_LM: TStringField;
    tblInvertZASEDENO_LZ: TStringField;
    tblInvertZASEDENO_ZAKUP: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInverti: TfrmInverti;

implementation

{$R *.DFM}
uses
  BtrCursor, BtrFDesc;

procedure TfrmInverti.FormCreate(Sender: TObject);
begin
  tblInvert.Open;
end;

type
  NTable = class(TFDRDBMSDataSet);

type
  PoljeZasedenostiType = array[1..366] of byte;

function SestaviPoljeZasedenosti(ImePolje : string) : PoljeZasedenostiType;
var
  I : Integer;
  Znak : char;
  Buff : string;
  Polje : PoljeZasedenostiType;
begin
  with frmInverti do begin

    TBtrCursor(tblInvert.Handle).FileDesc.YU7 := False;
    SetLength(Buff,366);
    NTable(tblInvert).GetFieldData(tblInvert.FieldByName(ImePolje),PChar(Buff));
    SetLength(Buff,366);
    for I:=1 to 366 do begin
      Znak := Buff[I];
      Polje[I] := {48+}Ord(Znak);

      {edtZasedeno.Text := edtZasedeno.Text + Char(48+Ord(Znak));}
    end;

    Result := Polje;
  end;
end;

procedure TfrmInverti.Button1Click(Sender: TObject);
var
  I : integer;
  PoljeZasedenosti : PoljeZasedenostiType;
begin
  PoljeZasedenosti := SestaviPoljeZasedenosti('ZASEDENO');

  edtZasedeno.Text := '';
  for I:=1 to 366 do
    {edtZasedeno.Text := edtZasedeno.Text + Char(PoljeZasedenosti[I]);}
    edtZasedeno.Text := edtZasedeno.Text + IntToStr(PoljeZasedenosti[I]) +',';

end;

end.
