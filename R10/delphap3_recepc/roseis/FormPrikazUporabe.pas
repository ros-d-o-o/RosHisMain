unit FormPrikazUporabe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  mxDB, mxstore, mxtables, Db, mxpivsrc, ExtCtrls, ComCtrls, Grids, mxgrid, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPrikazUporabe = class(TForm)
    dgrid: TDecisionGrid;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    dpZakupi: TDecisionPivot;
    tblPartnerji: TFDTable;
    tblPartnerjiPARTNER_ID: TFloatField;
    tblPartnerjiNAZIV: TStringField;
    sqlZakupi: TDecisionQuery;
    dcZakupi: TDecisionCube;
    dsZakupi: TDecisionSource;
    procedure dgridDecisionDrawCell(Sender: TObject; Col, Row: Integer;
      var Value: String; var aFont: TFont; var aColor: TColor;
      AState: TGridDrawState; FDrawState: TDecisionDrawState);
    procedure dsZakupiLayoutChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrikazUporabe: TfrmPrikazUporabe;

implementation

{$R *.DFM}



procedure TfrmPrikazUporabe.dgridDecisionDrawCell(Sender: TObject; Col,
  Row: Integer; var Value: String; var aFont: TFont; var aColor: TColor;
  AState: TGridDrawState; FDrawState: TDecisionDrawState);
begin
  if dsSum in FDrawState then Exit;
  if (Col<0) and (Value<>'') and (dsRowValue in FDrawState) then { legenda vrstice za partnerja }
    begin
      if tblPartnerji.Locate('PARTNER_ID',StrToIntDef(Value,0),[]) then
        Value := tblPartnerjiNAZIV.AsString
      else
        Value := '???';
    end;
end;

procedure TfrmPrikazUporabe.dsZakupiLayoutChange(Sender: TObject);
begin
  TStringGrid(dgrid).ColWidths[1] := 200;
end;

procedure TfrmPrikazUporabe.FormCreate(Sender: TObject);
begin
  TStringGrid(dgrid).ColWidths[1] := 200;
end;

procedure TfrmPrikazUporabe.FormShow(Sender: TObject);
begin

  if not sqlZakupi.Active then Begin
    SQLzAKUPI.clOSE;
    SQLzAKUPI.OPEN;
  end;  

end;

end.
