unit DataCeneEnostavneStoritve;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataCeneCenika, DB, Variants;

type
  TdmCeneEnostavneStoritve = class(TdmCeneCenika)
    tblCeneOznakaValute: TStringField;
    dsCene: TDataSource;
    procedure tblCeneCalcFields(DataSet: TDataSet);
    procedure dmCeneOsnovaCreate(Sender: TObject);
    procedure tblCeneBeforePost(DataSet: TDataSet);
    procedure tblCeneBeforeEdit(DataSet: TDataSet);
    procedure tblCeneBeforeInsert(DataSet: TDataSet);
  private
    { Private declarations }
    FTekociCenik : Integer;
    CenaOld : Double;
    procedure SetTekociCenik(Value : Integer);
  public
    { Public declarations }
    procedure DodajValuto(Valuta:Integer);
    procedure SpremeniValuto(Valuta:Integer);
    function  ValutaZeObstaja(Valuta:Integer):Boolean;
    property TekociCenik : Integer read FTekociCenik write SetTekociCenik;
  end;

var
  dmCeneEnostavneStoritve: TdmCeneEnostavneStoritve;

implementation

uses
  DataImena, DataValuteOsnova, AppGlob, Global_params;

{$R *.DFM}

procedure TdmCeneEnostavneStoritve.SetTekociCenik(Value : Integer);
begin
  if FTekociCenik<>Value then
    begin
      FTekociCenik := Value;
      tblCene.CancelRange;
      tblCene.SetRange([Value],[Value]);
    end
    else
      tblCene.Refresh;
end;

procedure TdmCeneEnostavneStoritve.tblCeneCalcFields(DataSet: TDataSet);
var
  Valuta : Variant;
 begin
  inherited;
  Valuta := tblCene['VALUTA_ID'];
  if Valuta = Null then
    tblCeneOznakaValute.AsString := ''
  else
    tblCeneOznakaValute.AsString := dmValuteOsnova.ImeValute(tblCene['VALUTA_ID']);
end;

procedure TdmCeneEnostavneStoritve.dmCeneOsnovaCreate(Sender: TObject);
begin
  inherited;
  FTekociCenik := -1;
end;

procedure TdmCeneEnostavneStoritve.DodajValuto(Valuta:Integer);
begin
  tblCene.Insert;
  tblCeneSES_CENIK_AI.AsFloat := FTekociCenik;
  tblCene['VALUTA_ID']    := Valuta;
  tblCene['CENA']         := 0.0;
  tblCene.Post;
end;

procedure TdmCeneEnostavneStoritve.SpremeniValuto(Valuta:Integer);
begin
  tblCene.Edit;
  tblCene['VALUTA_ID'] := Valuta;
  tblCene.Post;
end;

function TdmCeneEnostavneStoritve.ValutaZeObstaja(Valuta:Integer):Boolean;
begin
  Result := dmCeneCenika.tblCene.Locate('SES_CENIK_AI;VALUTA_ID',
                                        VarArrayOf([FTekociCenik,Valuta]),[]);
end;

procedure TdmCeneEnostavneStoritve.tblCeneBeforePost(DataSet: TDataSet);
begin
  inherited;
  if tblCene['CENA'] = null then
    tblCeneCENA.AsFloat := 0;

  if StopMinusCena_prm AND (tblCeneCENA.AsFloat < 0) then begin
    tblCeneCENA.AsFloat := CenaOld;
    SplosnaNapaka('Negativna cena ni dovoljena!');
  end;
end;

procedure TdmCeneEnostavneStoritve.tblCeneBeforeEdit(DataSet: TDataSet);
begin
  inherited;
  if StopMinusCena_prm AND (tblCeneCENA.AsFloat > 0) then
    CenaOld := tblCeneCENA.AsFloat
  else
    CenaOld := 0;
end;

procedure TdmCeneEnostavneStoritve.tblCeneBeforeInsert(DataSet: TDataSet);
begin
  inherited;
  CenaOld := 0;
end;

end.
