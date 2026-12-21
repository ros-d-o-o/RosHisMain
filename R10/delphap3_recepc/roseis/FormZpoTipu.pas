unit FormZpoTipu;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, mxgrid, mxpivsrc, ExtCtrls;

type
  TfrmZpoTipu = class(TForm)
    Panel1: TPanel;
    dpZpoZipih: TDecisionPivot;
    grdZpoTipih: TDecisionGrid;
    procedure FormShow(Sender: TObject);
    procedure grdZpoTipihDecisionDrawCell(Sender: TObject; Col,
      Row: Integer; var Value: String; var aFont: TFont;
      var aColor: TColor; AState: TGridDrawState;
      FDrawState: TDecisionDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmZpoTipu: TfrmZpoTipu;

implementation

uses DataDQInverti, FormPogojiTip, DataTipiProstorovOsnova, AppGlob,
  FormPogoji;

{$R *.DFM}


procedure TfrmZpoTipu.FormShow(Sender: TObject);

begin
  dmDQInverti.dqInvertiTip.close;
  dmDQInverti.dqInvertiTip.open;
  dmDQInverti.dsDInverti.SparseCols := True;
  dmDQInverti.dsDInverti.SparseRows := True;
  Caption := 'Zasedenost za tip '+
             dmTipiProstorovOsnova.NazivTipaProstora(frmPogojiTip.TipProstora);
end;

procedure TfrmZpoTipu.grdZpoTipihDecisionDrawCell(Sender: TObject; Col,
  Row: Integer; var Value: String; var aFont: TFont; var aColor: TColor;
  AState: TGridDrawState; FDrawState: TDecisionDrawState);
var
  Sifra : Integer;
begin
  if Trim(Value)='' then Exit;
  if not IsNumber(Trim(Value)) then Exit;
  if (dsColValue in FDrawState) and (Length(Value)<3) then
    begin
      Sifra := StrToIntDef(Value,0);
      Value := dmTipiProstorovOsnova.NazivTipaProstora(Sifra);
    end
  else if dsRowValue in FDrawState then
    begin
      Sifra := StrToIntDef(Value,0);
      Value := frmPogoji.NazivObrata(Sifra);
    end;
end;

end.
