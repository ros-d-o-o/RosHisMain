unit FormZaPrikaz;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, Db, StdCtrls, Buttons, ExtCtrls, ComCtrls, Wwquery, 
  Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmZaPrikaz = class(TForm)
    sqlPrikaz: TFDQuery;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    dsPrikaz: TwwDataSource;
    Grid: TwwDBGrid;
    procedure GridCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
  private
    { Private declarations }
  public
    { Public declarations }
    CheckOpcija : boolean;
    procedure Prikaz(const SQLStavek:string;Naslov,Glave:string;
                     const Parametri: array of Variant);
  end;

var
  frmZaPrikaz: TfrmZaPrikaz;

implementation

{$R *.DFM}
procedure TfrmZaPrikaz.Prikaz(const SQLStavek:string;Naslov,Glave:string;
                              const Parametri: array of Variant);
var
  I : Integer;
  SeznamGlav : TStringList;
begin
  sqlPrikaz.SQL.Text := SQLStavek;
  Caption := Naslov;
  for I:=0 to High(Parametri) do
    sqlPrikaz.Params[I].Value := Parametri[I];
  sqlPrikaz.Open;

  SeznamGlav := TStringList.Create;
  I := Pos(';',Glave);
  while I>0 do
    begin
      SeznamGlav.Add(System.Copy(Glave,1,I-1));
      Glave := System.Copy(Glave,I+1,999);
      I := Pos(';',Glave);
    end;
  SeznamGlav.Add(Glave);

  for I:=0 to SeznamGlav.Count-1 do
    Grid.DataSource.DataSet.fields[I].DisplayLabel := SeznamGlav[I];

{
  for I:=0 to SeznamGlav.Count-1 do
    with Grid.Columns[I].Title do
      displaylabel := SeznamGlav[I];  }

  SeznamGlav.Free;
  ShowModal;

  sqlPrikaz.Close;
end;

procedure TfrmZaPrikaz.GridCalcCellColors(Sender: TObject; Field: TField;
  State: TGridDrawState; Highlight: Boolean; AFont: TFont; ABrush: TBrush);
begin
  if CheckOpcija then begin
    try
      if (sqlPrikaz.FieldByName('DAT_OPCIJA').AsDateTime < Date) AND
         (sqlPrikaz.FieldByName('STATUS').AsString = 'N') then
        AFont.Color := clRed;
    except
    end;
  end;
end;

end.
