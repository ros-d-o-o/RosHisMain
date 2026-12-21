unit FormDQPlacila;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, Printers, mxgrid, mxpivsrc,
  ExtCtrls, StdCtrls, Buttons, ComCtrls, wwdbdatetimepicker;

type
  TfrmDQPlacila = class(TForm)
    Panel1: TPanel;
    dpPlacila: TDecisionPivot;
    grdPlacila: TDecisionGrid;
    DecisionGraph1: TDecisionGraph;
    Series11: TBarSeries;
    Series3: TBarSeries;
    btnTiskaj: TBitBtn;
    BitBtn1: TBitBtn;
    StatusBar1: TStatusBar;
    Series1: TBarSeries;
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
  frmDQPlacila: TfrmDQPlacila;

implementation

uses DataDQPlacila, TeePrevi, FormPogoji, UnitPrevod;

{$R *.DFM}


procedure TfrmDQPlacila.FormShow(Sender: TObject);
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

  dmPlacila.sqlPlacila.Close;

  ActiveControl := edDatumOd;
end;

procedure TfrmDQPlacila.PostaviPregled;
begin
  dmPlacila.sqlPlacila.close;
  dmPlacila.sqlPlacila.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
  dmPlacila.sqlPlacila.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo;
  dmPlacila.sqlPlacila.open;
end;

procedure TfrmDQPlacila.btnTiskajClick(Sender: TObject);
begin
  if Application.MessageBox(PChar(PrevedenTekst('Izpis grafa na tiskalnik?')), PChar(PrevedenTekst('Opozorilo')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    {DecisionGraph1.PrintLandscape;}
    TeePreview(Self,DecisionGraph1);
end;

procedure TfrmDQPlacila.edDatumOdExit(Sender: TObject);
var
  Y,M,D : word;
begin
  DecodeDate(edDatumOd.date, Y,M,D);
  frmPogoji.DatumOd := EncodeDate(Y,M,1);
  edDatumOd.date := frmPogoji.DatumOd;
end;

procedure TfrmDQPlacila.edDatumDoExit(Sender: TObject);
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

procedure TfrmDQPlacila.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmDQPlacila.cb3DClick(Sender: TObject);
begin
  if cb3D.Checked then
    DecisionGraph1.View3D := true
  else
    DecisionGraph1.View3D := false;
end;

procedure TfrmDQPlacila.cbStolpicClick(Sender: TObject);
begin
  if cbStolpic.Checked then
    Series3.MultiBar:=mbStacked
  else
    Series3.MultiBar:=mbSide;
end;

end.
