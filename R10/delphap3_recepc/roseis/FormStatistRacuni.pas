unit FormStatistRacuni;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc, ExtCtrls, 
  StdCtrls, Buttons, ComCtrls, wwdbdatetimepicker, Db, mxDB, mxstore, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmStatistRacuni = class(TForm)
    Panel1: TPanel;
    dpGosti: TDecisionPivot;
    grdGosti: TDecisionGrid;
    DecisionGraph1: TDecisionGraph;
    Series11: TBarSeries;
    StatusBar1: TStatusBar;
    Series2: TBarSeries;
    btnTiskaj: TBitBtn;
    BitBtn1: TBitBtn;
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
    dcNocitve: TDecisionCube;
    dsNocitve: TDecisionSource;
    sqlNocitve: TFDQuery;
    sqlNocitveSTEVILO: TFloatField;
    sqlNocitvePROMET: TFloatField;
    sqlNocitveKLUB: TStringField;
    sqlNocitveDRZAVA: TStringField;
    sqlNocitveDATUM: TDateTimeField;
    sqlNocitveMESEC: TStringField;
    Series14: TBarSeries;
    Series17: TBarSeries;
    Series3: TBarSeries;
    Series4: TBarSeries;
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
  frmStatistRacuni: TfrmStatistRacuni;

implementation

uses
  TeePrevi, FormPogoji, UnitPrevod;

{$R *.DFM}


procedure TfrmStatistRacuni.FormShow(Sender: TObject);
var
  Y,M,D : word;
begin
  {EditObrat.Text := frmPogoji.NazivObrata(frmPogoji.OceObrat);}
  EditObrat.Text := frmPogoji.NazivObrata(frmPogoji.Obrat);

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

  sqlNocitve.Close;

  ActiveControl := edDatumOd;
end;

procedure TfrmStatistRacuni.PostaviPregled;
begin
  sqlNocitve.close;
  sqlNocitve.ParamByName('Obrat').AsInteger := frmPogoji.Obrat;
  sqlNocitve.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
  sqlNocitve.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo+1;
  sqlNocitve.open;
end;

procedure TfrmStatistRacuni.btnTiskajClick(Sender: TObject);
begin
  if Application.MessageBox(PChar(PrevedenTekst('Izpis grafa na tiskalnik?')), PChar(PrevedenTekst('Opozorilo')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    {DecisionGraph1.PrintLandscape;}
    TeePreview(Self,DecisionGraph1);
end;

procedure TfrmStatistRacuni.edDatumOdExit(Sender: TObject);
var
  Y,M,D : word;
begin
  DecodeDate(edDatumOd.date, Y,M,D);
  frmPogoji.DatumOd := EncodeDate(Y,M,D{1});
  edDatumOd.date := frmPogoji.DatumOd;
end;

procedure TfrmStatistRacuni.edDatumDoExit(Sender: TObject);
var
  Y,M,D : word;
begin
  DecodeDate(edDatumDo.date, Y,M,D);
  frmPogoji.DatumDo := EncodeDate(Y,M,D{1});
  {if M=12 then
    frmPogoji.DatumDo := EncodeDate(Y+1,1,1) - 1
  else
    frmPogoji.DatumDo := EncodeDate(Y,M+1,1) - 1;}
  edDatumDo.date := frmPogoji.DatumDo;
end;

procedure TfrmStatistRacuni.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmStatistRacuni.cb3DClick(Sender: TObject);
begin
  if cb3D.Checked then
    DecisionGraph1.View3D := true
  else
    DecisionGraph1.View3D := false;
end;

procedure TfrmStatistRacuni.cbStolpicClick(Sender: TObject);
begin
  if cbStolpic.Checked then
    Series2.MultiBar:=mbStacked
  else
    Series2.MultiBar:=mbSide;
end;

end.
