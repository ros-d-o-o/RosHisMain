unit FormDQPopusti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc,
  ExtCtrls, ComCtrls, StdCtrls, Buttons, wwdbdatetimepicker;

type
  TfrmPopusti = class(TForm)
    Panel1: TPanel;
    dpPopusti: TDecisionPivot;
    grdPopusti: TDecisionGrid;
    DecisionGraph1: TDecisionGraph;
    Series11: TBarSeries;
    StatusBar1: TStatusBar;
    btnTiskaj: TBitBtn;
    BitBtn1: TBitBtn;
    Series2: TBarSeries;
    Series4: TBarSeries;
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
  frmPopusti: TfrmPopusti;

implementation

uses DataDQPopusti, TeePrevi, FormPogoji, UnitPrevod;

{$R *.DFM}


procedure TfrmPopusti.FormShow(Sender: TObject);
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

  dmPopusti.sqlPopusti.Close;

  ActiveControl := edDatumOd;
end;

procedure TfrmPopusti.PostaviPregled;
begin
  dmPopusti.sqlPopusti.close;
  dmPopusti.sqlPopusti.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
  dmPopusti.sqlPopusti.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo;
  dmPopusti.sqlPopusti.open;
end;

procedure TfrmPopusti.btnTiskajClick(Sender: TObject);
begin
  if Application.MessageBox(PChar(PrevedenTekst('Izpis grafa na tiskalnik?')), PChar(PrevedenTekst('Opozorilo')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    {DecisionGraph1.PrintLandscape;}
    TeePreview(Self,DecisionGraph1);
end;

procedure TfrmPopusti.edDatumOdExit(Sender: TObject);
var
  Y,M,D : word;
begin
  DecodeDate(edDatumOd.date, Y,M,D);
  frmPogoji.DatumOd := EncodeDate(Y,M,1);
  edDatumOd.date := frmPogoji.DatumOd;
end;

procedure TfrmPopusti.edDatumDoExit(Sender: TObject);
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

procedure TfrmPopusti.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPopusti.cb3DClick(Sender: TObject);
begin
  if cb3D.Checked then
    DecisionGraph1.View3D := true
  else
    DecisionGraph1.View3D := false;
end;

procedure TfrmPopusti.cbStolpicClick(Sender: TObject);
begin
  if cbStolpic.Checked then
    Series4.MultiBar:=mbStacked
  else
    Series4.MultiBar:=mbSide;
end;

end.
