unit FormPrikazZakupov;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  mxstore, mxDB, mxpivsrc, ExtCtrls, Grids, mxgrid, Db, mxtables, ComCtrls, 
  Series, TeEngine, TeeProcs, Chart, mxgraph, StdCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPrikazZakupov = class(TForm)
    StatusBar1: TStatusBar;
    sqlZakupi: TDecisionQuery;
    dsZakupi: TDecisionSource;
    dgrid: TDecisionGrid;
    Panel1: TPanel;
    dpZakupi: TDecisionPivot;
    dcZakupi: TDecisionCube;
    tblPartnerji: TFDTable;
    tblPartnerjiPARTNER_ID: TFloatField;
    tblPartnerjiNAZIV: TStringField;
    procedure dgridDecisionDrawCell(Sender: TObject; Col,
      Row: Integer; var Value: String; var aFont: TFont;
      var aColor: TColor; AState: TGridDrawState;
      FDrawState: TDecisionDrawState);
    procedure FormCreate(Sender: TObject);
    procedure dsZakupiLayoutChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrikazZakupov: TfrmPrikazZakupov;

implementation

{$R *.DFM}

procedure TfrmPrikazZakupov.dgridDecisionDrawCell(Sender: TObject;
  Col, Row: Integer; var Value: String; var aFont: TFont;
  var aColor: TColor; AState: TGridDrawState;
  FDrawState: TDecisionDrawState);
begin
  if dsSum in FDrawState then Exit;
  if (Col<0) and (Value<>'') and (dsRowValue in FDrawState) then { legenda vrstice za partnerja }
    begin
      if Length(Value)>3 then Exit;
      if tblPartnerji.Locate('PARTNER_ID',StrToIntDef(Value,0),[]) then
        Value := tblPartnerjiNAZIV.AsString
      else
        Value := '???';
    end;
end;

procedure TfrmPrikazZakupov.FormCreate(Sender: TObject);
begin
  TStringGrid(dgrid).ColWidths[1] := 200;
end;

procedure TfrmPrikazZakupov.dsZakupiLayoutChange(Sender: TObject);
begin
  TStringGrid(dgrid).ColWidths[1] := 200;
end;

procedure TfrmPrikazZakupov.FormShow(Sender: TObject);
begin
  if not sqlZakupi.Active then Begin
    sqlZakupi.Close;
    sqlZakupi.Open;
  end;
end;

end.
