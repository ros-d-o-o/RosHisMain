unit FormLetoZased_sobe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc, ExtCtrls, 
  ComCtrls, StdCtrls, Buttons, Mask, wwdbdatetimepicker, Db, mxDB, mxstore, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmLetoZased_sobe = class(TForm)
    Panel1: TPanel;
    dpStoritve: TDecisionPivot;
    grdStoritve: TDecisionGrid;
    DecisionGraph1: TDecisionGraph;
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
    btnPrikaz: TBitBtn;
    dcNocitve: TDecisionCube;
    dsNocitve: TDecisionSource;
    sqlNocitve: TFDQuery;
    sqlNocitveDATUM: TDateTimeField;
    sqlNocitveOBRAT: TStringField;
    sqlNocitveLETO: TStringField;
    sqlNocitveDAN: TStringField;
    sqlNocitveMESEC: TStringField;
    Series8: TBarSeries;
    Series9: TBarSeries;
    Series10: TBarSeries;
    Series1: TBarSeries;
    sqlNocitveTIP_PROSTORA: TStringField;
    sqlNocitveKATEGORIJA: TStringField;
    Series6: TBarSeries;
    Series7: TBarSeries;
    sqlNocitveZASEDENE_SOBE: TFloatField;
    Series2: TBarSeries;
    Series3: TBarSeries;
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
  frmLetoZased_sobe: TfrmLetoZased_sobe;

implementation

uses
  TeePrevi, FormPogoji, UnitPrevod;

{$R *.DFM}


procedure TfrmLetoZased_sobe.FormShow(Sender: TObject);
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
  cbStolpic.Checked := false;

  sqlNocitve.Close;

  ActiveControl := edDatumOd;
end;

procedure TfrmLetoZased_sobe.PostaviPregled;
var
  L,M,D : word;
  LaniOd,LaniDo : TDateTime;
begin
  DecodeDate(frmPogoji.DatumOd, L,M,D);
  LaniOd := EncodeDate(L-1,M,D);
  DecodeDate(frmPogoji.DatumDo, L,M,D);
  LaniDo := EncodeDate(L-1,M,D);

  sqlNocitve.Close;
  sqlNocitve.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
  sqlNocitve.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo;
  sqlNocitve.ParamByName('DatOdL').AsDateTime := LaniOd;
  sqlNocitve.ParamByName('DatDoL').AsDateTime := LaniDo;
  sqlNocitve.Open;
end;


procedure TfrmLetoZased_sobe.btnTiskajClick(Sender: TObject);
begin
  if Application.MessageBox(PChar(PrevedenTekst('Izpis grafa na tiskalnik?')), PChar(PrevedenTekst('Opozorilo')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    {DecisionGraph1.PrintLandscape;}
    TeePreview(Self,DecisionGraph1);
end;

procedure TfrmLetoZased_sobe.cb3DClick(Sender: TObject);
begin
  if cb3D.Checked then
    DecisionGraph1.View3D := true
  else
    DecisionGraph1.View3D := false;
end;

procedure TfrmLetoZased_sobe.cbStolpicClick(Sender: TObject);
begin
  try
    with DecisionGraph1.series[0] as TBarSeries do
      if cbStolpic.Checked then
        MultiBar:=mbStacked
      else
        MultiBar:=mbSide;

    {if cbStolpic.Checked then
      Series7.MultiBar:=mbStacked
    else
      Series7.MultiBar:=mbSide;}
  except
  end;
end;

procedure TfrmLetoZased_sobe.edDatumOdExit(Sender: TObject);
var
  Y,M,D : word;
begin
  DecodeDate(edDatumOd.date, Y,M,D);
  frmPogoji.DatumOd := EncodeDate(Y,M,1);
  edDatumOd.date := frmPogoji.DatumOd;
end;

procedure TfrmLetoZased_sobe.edDatumDoExit(Sender: TObject);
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

procedure TfrmLetoZased_sobe.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
end;

end.
