unit FormZpoTipih;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc,
  ExtCtrls;

type
  TFrmZpoTipih = class(TForm)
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
  FrmZpoTipih: TFrmZpoTipih;

implementation

uses DataDQInverti, AppGlob, DataTipiProstorovOsnova, DataSTRMOsnova,
  FormPogoji;

{$R *.DFM}


procedure TFrmZpoTipih.FormShow(Sender: TObject);
begin
  dmDQInverti.dqInvertiLezisca.close;
  dmDQInverti.dqInvertiLezisca.open;
  dmDQInverti.dsDInverti.SparseCols := True;
  dmDQInverti.dsDInverti.SparseRows := True;
end;

procedure TFrmZpoTipih.grdZpoTipihDecisionDrawCell(Sender: TObject; Col,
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
      Value := dmTipiProstorovOsnova.NazivTipaProstora(frmPogoji.Obrat,Sifra);
    end
  else if dsRowValue in FDrawState then
    begin
      Sifra := StrToIntDef(Value,0);
      Value := dmTipiProstorovOsnova.NazivTipaProstora(frmPogoji.Obrat,Sifra);
      {Value := dmSTRMOsnova.NazivObrata(Sifra);}
    end;
end;

end.
