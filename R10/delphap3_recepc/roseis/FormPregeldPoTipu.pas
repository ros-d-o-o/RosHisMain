unit FormPregeldPoTipu;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls;

type
  TfrmPregledPoTipu = class(TForm)
    StatusBar1: TStatusBar;
    DBGrid1: TDBGrid;
    pnlGumbi: TPanel;
    pnlGlava: TPanel;
    BitBtn2: TBitBtn;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPregledPoTipu: TfrmPregledPoTipu;

implementation

uses DataDQInverti, FormPogojiTip, DataTipiProstorovOsnova;

{$R *.DFM}

procedure TfrmPregledPoTipu.FormShow(Sender: TObject);
begin
  dmDQInverti.sqlInvertiTip.close;
  dmDQInverti.sqlInvertiTip.open;
  pnlGlava.Caption := 'ZASEDENOST TIPA PROSTORA  -  '+
                      dmTipiProstorovOsnova.NazivTipaProstora(frmPogojiTip.TipProstora);
end;

end.
