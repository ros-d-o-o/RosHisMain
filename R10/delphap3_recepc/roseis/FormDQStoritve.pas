unit FormDQStoritve;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, mxgrid, mxpivsrc, ExtCtrls, TeeProcs, TeEngine,TeePrevi, Chart, mxgraph,
  Series, StdCtrls, Buttons, ComCtrls, wwdbdatetimepicker;

type
  TfrmDQStoritve = class(TForm)
    Panel1: TPanel;
    dpStoritve: TDecisionPivot;
    grdStoritve: TDecisionGrid;
    DecisionGraph1: TDecisionGraph;
    Series14: TBarSeries;
    Series15: TBarSeries;
    Series16: TBarSeries;
    StatusBar1: TStatusBar;
    btnTiskaj: TBitBtn;
    BitBtn1: TBitBtn;
    Series2: TBarSeries;
    Series1: TBarSeries;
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
    procedure FormShow(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure cb3DClick(Sender: TObject);
    procedure cbStolpicClick(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoChange(Sender: TObject);
    procedure btnPrikazClick(Sender: TObject);
  private
    { Private declarations }
    procedure PostaviPregled;
  public
    { Public declarations }
  end;

var
  frmDQStoritve: TfrmDQStoritve;

implementation

uses DataStoritveDQ,  FormPogoji, UnitPrevod;

{$R *.DFM}


procedure TfrmDQStoritve.FormShow(Sender: TObject);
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

  cb3D.Checked := false;
  cbStolpic.Checked := true;

  dmDQStoritve.sqlStoritve.Close;

  ActiveControl := edDatumOd;
end;

procedure TfrmDQStoritve.PostaviPregled;
begin
  dmDQStoritve.sqlStoritve.Close;
  dmDQStoritve.sqlStoritve.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
  dmDQStoritve.sqlStoritve.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo;
  dmDQStoritve.sqlStoritve.Open;
end;

procedure TfrmDQStoritve.btnTiskajClick(Sender: TObject);
begin
  if Application.MessageBox(PChar(PrevedenTekst('Izpis grafa na tiskalnik?')), PChar(PrevedenTekst('Opozorilo')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    {DecisionGraph1.PrintLandscape;}
   TeePreview(Self,DecisionGraph1);
end;

procedure TfrmDQStoritve.cb3DClick(Sender: TObject);
begin
  if cb3D.Checked then
    DecisionGraph1.View3D := true
  else
    DecisionGraph1.View3D := false;
end;

procedure TfrmDQStoritve.cbStolpicClick(Sender: TObject);
begin
  try
    with DecisionGraph1.series[0] as TBarSeries do
      if cbStolpic.Checked then
        MultiBar:=mbStacked
      else
        MultiBar:=mbSide;
  except
  end;
end;

procedure TfrmDQStoritve.edDatumOdExit(Sender: TObject);
var
  Y,M,D : word;
begin
  DecodeDate(edDatumOd.date, Y,M,D);
  frmPogoji.DatumOd := EncodeDate(Y,M,1);
  edDatumOd.date := frmPogoji.DatumOd;
end;

procedure TfrmDQStoritve.edDatumDoChange(Sender: TObject);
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

procedure TfrmDQStoritve.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
end;

end.
