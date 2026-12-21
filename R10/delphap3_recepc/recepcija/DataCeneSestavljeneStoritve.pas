unit DataCeneSestavljeneStoritve;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataCeneSestave, DB;

type
  TdmCeneSestavljeneStoritve = class(TdmCeneSestave)
    procedure tblCeneCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FTekociCenik  : Integer;
    FTekocaValuta : Integer;
    procedure SetTekociCenik(Value : Integer);
    procedure SetTekocaValuta(Value : Integer);
    procedure PostaviRange;
  public
    { Public declarations }
    procedure PostaviCenikInValuto(Cenik,Valuta:Integer);
    property TekociCenik : Integer read FTekociCenik write SetTekociCenik;
    property TekocaValuta : Integer read FTekocaValuta write SetTekocaValuta;
  end;

var
  dmCeneSestavljeneStoritve: TdmCeneSestavljeneStoritve;

implementation

uses
  DataSestavaOsnova, DataStoritveOsnova, DataValute;

{$R *.DFM}

procedure TdmCeneSestavljeneStoritve.SetTekociCenik(Value : Integer);
begin
  if FTekociCenik<>Value then
    begin
      FTekociCenik := Value;
      PostaviRange;
    end;
end;

procedure TdmCeneSestavljeneStoritve.SetTekocaValuta(Value : Integer);
begin
  if FTekocaValuta<>Value then
    begin
      FTekocaValuta := Value;
      PostaviRange;
    end;
end;

procedure TdmCeneSestavljeneStoritve.PostaviRange;
begin
  tblCene.CancelRange;
  tblCene.SetRange([FTekociCenik,FTekocaValuta],[FTekociCenik,FTekocaValuta]);
end;

procedure TdmCeneSestavljeneStoritve.PostaviCenikInValuto(Cenik,Valuta:Integer);
begin
  FTekociCenik  := Cenik;
  FTekocaValuta := Valuta;
  PostaviRange;
end;

procedure TdmCeneSestavljeneStoritve.tblCeneCalcFields(DataSet: TDataSet);
begin
  inherited;
  with dmSestavaOsnova do
    begin
      if tblSestava.Locate('SES_CENIK_AI',tblCene['SES_CENIK_AI'],[]) then
        begin
          tblCene['Vrsta'] := tblSestava['Naziv vrste'];
          tblCene['Storitev'] :=
              dmStoritveOsnova.ImeStoritve(tblSestava['VRSTA_STORITVE'],
                                           tblSestava['STORITEV_ID']);
          tblCene['Kolicina'] := tblSestava['Kolicina'];
          tblCene['Valuta']   := dmValute.ImeValute(tblCene['VALUTA_ID']);
          if tblSestava['IZPIS_DANE']<>0 then
            tblCene['Izpis'] := 'DA'
          else
            tblCene['Izpis'] := 'NE';
        end;
    end;
end;

end.
