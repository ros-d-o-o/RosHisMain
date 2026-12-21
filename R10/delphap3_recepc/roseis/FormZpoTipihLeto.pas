unit FormZpoTipihLeto;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormZpoTipih, TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid,
  mxpivsrc, ExtCtrls, ComCtrls, StdCtrls, Buttons;

type
  TFrmZpoTipihLeto = class(TFrmZpoTipih)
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
  FrmZpoTipihLeto: TFrmZpoTipihLeto;

implementation

uses DataDQInverti, DataTipiProstorovOsnova, AppGlob, FormPogoji;

{$R *.DFM}

procedure TFrmZpoTipihLeto.FormShow(Sender: TObject);
begin
  dmDQInverti.dqInvertiLeto.close;
  dmDQInverti.dqInvertiLeto.open;

end;

procedure TFrmZpoTipihLeto.grdZpoTipihDecisionDrawCell(Sender: TObject;
  Col, Row: Integer; var Value: String; var aFont: TFont;
  var aColor: TColor; AState: TGridDrawState;
  FDrawState: TDecisionDrawState);
var
  Sifra : Integer;
begin
//  if Trim(Value)='' then Exit;
  if not (dsGroupStart in FDrawState) then Exit;
  if not IsNumber(Trim(Value)) then Exit;
  if (dsRowValue in FDrawState) and (Length(Value)<3) then
    begin
      Sifra := StrToIntDef(Value,0);
      Value := dmTipiProstorovOsnova.NazivTipaProstora(Sifra);
    end
  else if dsColValue in FDrawState then
    begin
      Sifra := StrToIntDef(Value,0);
      Value := frmPogoji.NazivObrata(Sifra);
    end;
end;

end.
