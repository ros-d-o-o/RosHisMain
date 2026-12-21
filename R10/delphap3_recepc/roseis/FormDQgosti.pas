unit FormDQgosti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc,
  ExtCtrls, StdCtrls, Buttons, ComCtrls, wwdbdatetimepicker;

type
  TfrmGosti = class(TForm)
    Panel1: TPanel;
    dpGosti: TDecisionPivot;
    grdGosti: TDecisionGrid;
    DecisionGraph1: TDecisionGraph;
    Series11: TBarSeries;
    Series1: TBarSeries;
    StatusBar1: TStatusBar;
    Series2: TBarSeries;
    btnTiskaj: TBitBtn;
    BitBtn1: TBitBtn;
    Series4: TBarSeries;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    EditObrat: TEdit;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    btnPrikaz: TBitBtn;
    cb3D: TCheckBox;
    cbStolpic: TCheckBox;
    Series3: TBarSeries;
    Series6: TBarSeries;
    Series5: TBarSeries;
    Series7: TBarSeries;
    Series8: TBarSeries;
    Series9: TBarSeries;
    Series10: TBarSeries;
    Series12: TBarSeries;
    Series13: TBarSeries;
    Series15: TBarSeries;
    Series16: TBarSeries;
    procedure FormShow(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure btnPrikazClick(Sender: TObject);
    procedure cb3DClick(Sender: TObject);
    procedure cbStolpicClick(Sender: TObject);
  private
    { Private declarations }
    procedure PostaviPregled;
  public
    { Public declarations }
  end;

var
  frmGosti: TfrmGosti;

implementation

uses DataDQgosti, TeePrevi, FormPogoji, UnitPrevod;

{$R *.DFM}


procedure TfrmGosti.FormShow(Sender: TObject);
var
  Y,M,D : word;
begin
  EditObrat.Text := frmPogoji.NazivObrata(frmPogoji.OceObrat);

  DecodeDate(Date, Y,M,D);
  frmPogoji.DatumOd := EncodeDate(Y,M,1);
  if M=12 then
    frmPogoji.DatumDo := EncodeDate(Y+1,1,1) - 1
  else
    frmPogoji.DatumDo := EncodeDate(Y,M+1,1) - 1;

  edDatumOd.date := frmPogoji.DatumOd;
  edDatumDo.date := frmPogoji.DatumDo;

  cb3D.Checked := true;
  cbStolpic.Checked := true;

  dmDQGosti.sqlGosti.Close;

  ActiveControl := edDatumOd;
end;

procedure TfrmGosti.PostaviPregled;
begin
  dmDQGosti.sqlGosti.close;
  dmDQGosti.sqlGosti.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
  dmDQGosti.sqlGosti.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo;
  dmDQGosti.sqlGosti.open;
end;

procedure TfrmGosti.btnTiskajClick(Sender: TObject);
begin
  if Application.MessageBox(PChar(PrevedenTekst('Izpis grafa na tiskalnik?')), PChar(PrevedenTekst('Opozorilo')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    {DecisionGraph1.PrintLandscape;}
    TeePreview(Self,DecisionGraph1);
end;

procedure TfrmGosti.edDatumOdExit(Sender: TObject);
var
  Y,M,D : word;
begin
  DecodeDate(edDatumOd.date, Y,M,D);
  frmPogoji.DatumOd := EncodeDate(Y,M,1);
  edDatumOd.date := frmPogoji.DatumOd;
end;

procedure TfrmGosti.edDatumDoExit(Sender: TObject);
var
  Y,M,D : word;
begin
  DecodeDate(edDatumDo.date, Y,M,D);
  if M=12 then
    frmPogoji.DatumDo := EncodeDate(Y+1,1,1) - 1
  else
    frmPogoji.DatumDo := EncodeDate(Y,M+1,1) - 1;
  edDatumDo.date := frmPogoji.DatumDo;
end;

procedure TfrmGosti.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmGosti.cb3DClick(Sender: TObject);
begin
  if cb3D.Checked then
    DecisionGraph1.View3D := true
  else
    DecisionGraph1.View3D := false;
end;

procedure TfrmGosti.cbStolpicClick(Sender: TObject);
begin
  if cbStolpic.Checked then
    Series1.MultiBar:=mbStacked
  else
    Series1.MultiBar:=mbSide;
end;

end.
