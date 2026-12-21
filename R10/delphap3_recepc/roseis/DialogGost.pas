unit DialogGost;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls, Grids, DBGrids;

type
  TdlgGosti = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    Bevel1: TBevel;
    DBGrid1: TDBGrid;
    procedure OKBtnClick(Sender: TObject);
    procedure CancelBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgGosti: TdlgGosti;

implementation

uses DataPremestitev, FormPlahta;

{$R *.DFM}

procedure TdlgGosti.OKBtnClick(Sender: TObject);
begin
  close;
end;

procedure TdlgGosti.CancelBtnClick(Sender: TObject);
begin
close;
end;

procedure TdlgGosti.FormShow(Sender: TObject);
var i: Integer;
begin
  dmPremestitve.sqlPremestitve.close;
  dmPremestitve.sqlPremestitve.params[0].AsInteger:=stsobe;
//  dmPremestitve.sqlPremestitve.params[0].AsInteger:=7112;
  dmPremestitve.sqlPremestitve.open;
  dmPremestitve.sqlGosti.close;
  dmPremestitve.sqlPremestitve.First;
  dmPremestitve.sqlGosti.params[0].asinteger:=dmPremestitve.sqlPremestitvePrijava_id.AsInteger;
  dmPremestitve.sqlPremestitve.Last;
  dmPremestitve.sqlGosti.params[1].asinteger:=dmPremestitve.sqlPremestitvePrijava_id.AsInteger;
  dmPremestitve.sqlGosti.open;
  
end;

end.
