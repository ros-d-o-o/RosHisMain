unit FormDQsobe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc,
  ExtCtrls, ComCtrls, StdCtrls, Buttons, wwdbdatetimepicker;

type
  TfrmSobe = class(TForm)
    dpSobe: TDecisionPivot;
    grdSobe: TDecisionGrid;
    DecisionGraph1: TDecisionGraph;
    Series11: TBarSeries;
    Series1: TBarSeries;
    Series2: TBarSeries;
    Series4: TBarSeries;
    Series3: TBarSeries;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    EditObrat: TEdit;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    btnPrikaz: TBitBtn;
    Panel1: TPanel;
    btnTiskaj: TBitBtn;
    btnClose: TBitBtn;
    cb3D: TCheckBox;
    cbStolpic: TCheckBox;
    StatusBar1: TStatusBar;
    procedure FormShow(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure cb3DClick(Sender: TObject);
    procedure cbStolpicClick(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure btnPrikazClick(Sender: TObject);
  private
    { Private declarations }
    procedure PostaviPregled;
  public
    { Public declarations }
  end;

var
  frmSobe: TfrmSobe;

implementation

uses DataDQsobe, TeePrevi, FormPogoji, UnitPrevod;

{$R *.DFM}


procedure TfrmSobe.FormShow(Sender: TObject);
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

  dmSobe.sqlSobe.Close;

  ActiveControl := edDatumOd;
end;

procedure TfrmSobe.PostaviPregled;
begin
  dmSobe.sqlSobe.Close;
  dmSobe.sqlSobe.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
  dmSobe.sqlSobe.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo;
  dmSobe.sqlSobe.Open;
end;



procedure TfrmSobe.btnTiskajClick(Sender: TObject);
begin
  if Application.MessageBox(PChar(PrevedenTekst('Izpis grafa na tiskalnik?')), PChar(PrevedenTekst('Opozorilo')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    {DecisionGraph1.PrintLandscape;}
    TeePreview(Self,DecisionGraph1);
end;

procedure TfrmSobe.cb3DClick(Sender: TObject);
begin
  if cb3D.Checked then
    DecisionGraph1.View3D := true
  else
    DecisionGraph1.View3D := false;
end;

procedure TfrmSobe.cbStolpicClick(Sender: TObject);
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

procedure TfrmSobe.edDatumOdExit(Sender: TObject);
var
  Y,M,D : word;
begin
  DecodeDate(edDatumOd.date, Y,M,D);
  frmPogoji.DatumOd := EncodeDate(Y,M,1);
  edDatumOd.date := frmPogoji.DatumOd;
end;

procedure TfrmSobe.edDatumDoExit(Sender: TObject);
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

procedure TfrmSobe.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
end;

end.
