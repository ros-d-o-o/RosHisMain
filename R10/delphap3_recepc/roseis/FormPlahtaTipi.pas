unit FormPlahtaTipi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, mxgrid, mxpivsrc, ExtCtrls, mxarrays;

type
  TfrmPlahtaTipi = class(TForm)
    Panel1: TPanel;
    dpPlacila: TDecisionPivot;
    grdPlacila: TDecisionGrid;
    procedure grdPlacilaDecisionDrawCell(Sender: TObject; Col,
      Row: Integer; var Value: String; var aFont: TFont;
      var aColor: TColor; AState: TGridDrawState;
      FDrawState: TDecisionDrawState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPlahtaTipi: TfrmPlahtaTipi;

implementation

uses DataPlahta;

{$R *.DFM}


procedure TfrmPlahtaTipi.grdPlacilaDecisionDrawCell(Sender: TObject; Col,
  Row: Integer; var Value: String; var aFont: TFont; var aColor: TColor;
  AState: TGridDrawState; FDrawState: TDecisionDrawState);
var
  ValueArray : TSmallIntArray;
  Y : Integer;
  Vrsta : string;
begin
  Exit;
  if [dsRowValue,dsColValue]*FDrawState<>[] then
    dmPlahta.DolociBarvoInNaziv(0,Value,aColor)
  else if dsData in FDrawState then
    begin
      ValueArray := TSmallIntArray.Create(10,2);
      if dmPlahta.dsPlahtaTipi.GetValueArray(Col,Row,ValueArray) then
        begin
          Y := ValPtr(ValueArray.List)^[1];
          if Y>=0 then
            begin
              Vrsta := dmPlahta.dsPlahtaTipi.GetMemberAsVariant(1,Y);
              dmPlahta.DolociBarvo(0,Vrsta,aColor);
            end;
        end;
      ValueArray.Free; 
    end;
end;

procedure TfrmPlahtaTipi.FormShow(Sender: TObject);
begin
dmPlahta.dqPlahtaTipi.close;
dmPlahta.dqPlahtaTipi.open;

end;

end.
