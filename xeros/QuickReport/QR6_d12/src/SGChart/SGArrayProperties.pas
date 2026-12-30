unit SGArrayProperties;

interface
uses
  Windows, ExtCtrls, Classes, Controls, graphics, sgconsts;

type

TSGPointSetting = class(TCollectionItem)
  private
    FPointName: string;
    FColor1: TSGColor;
    FColor2: TSGColor;

    procedure SetPointName(const AValue: string);
    procedure SetColor1(AValue: TSGColor);
    procedure SetColor2(AValue: TSGColor);
  public
    procedure Assign(ASource: TPersistent); override;
  published
    property PointName: string read FPointName write SetPointName;
    property Color1: TSGColor read FColor1 write SetColor1;
    property Color2: TSGColor read FColor2 write SetColor2;
  end;

  TSGPointSettings = class(TOwnedCollection)
  private
    function  GetItem(Index: Integer): TSGPointSetting;
    procedure SetItem(Index: Integer; const Value: TSGPointSetting);
  public
    constructor Create(AOwner: TPersistent);
    function  Add: TSGPointSetting; reintroduce;
    function  Insert(Index: Integer): TSGPointSetting; reintroduce;
    property  Items[Index: Integer]: TSGPointSetting read GetItem write SetItem; default;
  end;


 TSGFillStyle = class(TCollectionItem)
  private
    FSeriesName: string;
    FSeriesDataString: string;
    FColor1: TSGColor;
    FColor2: TSGColor;
    FBrushstyle : TBrushstyle;

    procedure setBrushstyle( AValue: TBrushstyle);
    procedure SetSeriesName(const AValue: string);
    procedure SetSeriesDataString(const AValue: string);
    procedure SetColor1(AValue: TSGColor);
    procedure SetColor2(AValue: TSGColor);
  public
    seriesData : TSGSeriesData;
    procedure Assign(ASource: TPersistent); override;
  published
    property SeriesName: string read FSeriesName write SetSeriesName;
    property SeriesDataString: string read FSeriesDataString write SetSeriesDataString;
    property Color1: TSGColor read FColor1 write SetColor1;
    property Color2: TSGColor read FColor2 write SetColor2;
    property Brushstyle : TBrushstyle read FBrushstyle write setBrushstyle;
  end;

  TSGFillStyles = class(TOwnedCollection)
  private
    function  GetItem(Index: Integer): TSGFillStyle;
    procedure SetItem(Index: Integer; const Value: TSGFillStyle);
  public
    constructor Create(AOwner: TPersistent);
    function  Add: TSGFillStyle; reintroduce;
    function  Insert(Index: Integer): TSGFillStyle; reintroduce;
    property  Items[Index: Integer]: TSGFillStyle read GetItem write SetItem; default;
  end;


implementation
uses sgexpbarchart;

{TSGPointSetting}

procedure TSGPointSetting.Assign(ASource: TPersistent);
begin
  if ASource is TSGPointSetting then
  begin
    with TSGPointSetting(ASource) do
    begin
      Self.FPointName := FPointName;
      Self.FColor1 := FColor1;
      Self.FColor2 := FColor2;
    end;
    Changed(False);
  end
  else
    inherited;
end;

procedure TSGPointSetting.SetPointName(const AValue: string);
begin
  if FPointName <> AValue then
  begin
    FPointName := AValue;
    Changed(true);
  end;
end;

procedure TSGPointSetting.SetColor1(AValue: TSGColor);
begin
  if FColor1 <> AValue then
  begin
    FColor1 := AValue;
    Changed(False);
  end;
end;

procedure TSGPointSetting.SetColor2(AValue: TSGColor);
begin
  if FColor2 <> AValue then
  begin
    FColor2 := AValue;
    Changed(False);
  end;
end;

{TSGPointSettings}

constructor TSGPointSettings.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner, TSGPointSetting);
end;

function TSGPointSettings.GetItem(Index: Integer): TSGPointSetting;
begin
  Result := TSGPointSetting(inherited GetItem(Index));
end;

procedure TSGPointSettings.SetItem(Index: Integer; const Value: TSGPointSetting);
begin
  inherited SetItem(Index, Value);
  TQRExpBarChart(Owner).Invalidate;
end;

function TSGPointSettings.Add: TSGPointSetting;
begin
  Result := TSGPointSetting(inherited Add);
end;

function TSGPointSettings.Insert(Index: Integer): TSGPointSetting;
begin
  Result := TSGPointSetting(inherited Insert(Index));
end;


{FilStyles}

procedure TSGFillStyle.Assign(ASource: TPersistent);
begin
  if ASource is TSGFillStyle then
  begin
    with TSGFillStyle(ASource) do
    begin
      Self.FSeriesName := FSeriesName;
      Self.FColor1 := FColor1;
      Self.FColor2 := FColor2;
      self.brushstyle := brushstyle;
      self.seriesData := seriesData;
    end;
    Changed(False);
  end else
    inherited;
end;

procedure TSGFillStyle.SetSeriesName(const AValue: string);
begin
  if FSeriesName <> AValue then
  begin
    FSeriesName := AValue;
    Changed(true);
  end;
end;

procedure TSGFillStyle.SetSeriesDataString(const AValue: string);
begin
  if FSeriesDataString <> AValue then
  begin
    FSeriesDataString := AValue;
    Changed(False);
  end;
end;

procedure TSGFillStyle.SetColor1(AValue: TSGColor);
begin
  if FColor1 <> AValue then
  begin
    FColor1 := AValue;
    Changed(False);
  end;
end;

procedure TSGFillStyle.SetColor2(AValue: TSGColor);
begin
  if FColor2 <> AValue then
  begin
    FColor2 := AValue;
    Changed(False);
  end;
end;

procedure TSGFillStyle.setBrushstyle( AValue: TBrushStyle);
begin
  if FBrushstyle <> AValue then
  begin
    FBrushstyle := AValue;
    Changed(False);
  end;
end;


constructor TSGFillStyles.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner, TSGFillStyle);
end;

function TSGFillStyles.GetItem(Index: Integer): TSGFillStyle;
begin
  Result := TSGFillStyle(inherited GetItem(Index));
end;

procedure TSGFillStyles.SetItem(Index: Integer; const Value: TSGFillStyle);
begin
  inherited SetItem(Index, Value);
  TQRExpBarChart(Owner).Invalidate;
end;

function TSGFillStyles.Add: TSGFillStyle;
begin
  Result := TSGFillStyle(inherited Add);
end;

function TSGFillStyles.Insert(Index: Integer): TSGFillStyle;
begin
  Result := TSGFillStyle(inherited Insert(Index));
end;


end.
