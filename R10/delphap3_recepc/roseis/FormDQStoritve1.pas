unit FormDQStoritve1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc,
  ExtCtrls, ComCtrls, StdCtrls, Buttons, Mask, wwdbdatetimepicker;


type
  TfrmStoritve1 = class(TForm)
    Panel1: TPanel;
    dpStoritve: TDecisionPivot;
    grdStoritve: TDecisionGrid;
    DecisionGraph1: TDecisionGraph;
    Series11: TBarSeries;
    Series10: TBarSeries;
    StatusBar1: TStatusBar;
    btnTiskaj: TBitBtn;
    btnClose: TBitBtn;
    cb3D: TCheckBox;
    cbStolpic: TCheckBox;
    pnlGlava: TPanel;
    Label2: TLabel;
    EditObrat: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    Series3: TBarSeries;
    btnPrikaz: TBitBtn;
    Series1: TBarSeries;
    Series2: TBarSeries;
    Series5: TBarSeries;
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
  frmStoritve1: TfrmStoritve1;

implementation

uses DataStoritveDQ, TeePrevi, FormPogoji, UnitPrevod;

{$R *.DFM}


procedure TfrmStoritve1.FormShow(Sender: TObject);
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

  dmDQStoritve.sqlStoritve1.Close;

  ActiveControl := edDatumOd;
end;

procedure TfrmStoritve1.PostaviPregled;
begin
  dmDQStoritve.sqlStoritve1.Close;
  dmDQStoritve.sqlStoritve1.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
  dmDQStoritve.sqlStoritve1.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo;
  dmDQStoritve.sqlStoritve1.Open;
end;


procedure TfrmStoritve1.btnTiskajClick(Sender: TObject);
begin
  if Application.MessageBox(PChar(PrevedenTekst('Izpis grafa na tiskalnik?')), PChar(PrevedenTekst('Opozorilo')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    {DecisionGraph1.PrintLandscape;}
    TeePreview(Self,DecisionGraph1);
end;

procedure TfrmStoritve1.cb3DClick(Sender: TObject);
begin
  if cb3D.Checked then
    DecisionGraph1.View3D := true
  else
    DecisionGraph1.View3D := false;
end;

procedure TfrmStoritve1.cbStolpicClick(Sender: TObject);
begin
  if cbStolpic.Checked then
    Series3.MultiBar:=mbStacked
  else
    Series3.MultiBar:=mbSide;
end;

procedure TfrmStoritve1.edDatumOdExit(Sender: TObject);
var
  Y,M,D : word;
begin
  DecodeDate(edDatumOd.date, Y,M,D);
  frmPogoji.DatumOd := EncodeDate(Y,M,1);
  edDatumOd.date := frmPogoji.DatumOd;
end;

procedure TfrmStoritve1.edDatumDoExit(Sender: TObject);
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

procedure TfrmStoritve1.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
end;

end.
