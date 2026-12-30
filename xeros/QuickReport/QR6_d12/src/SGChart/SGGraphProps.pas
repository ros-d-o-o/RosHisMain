unit SGGraphProps;

interface
uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons,  Vcl.ExtCtrls, sgconsts;
type

  TSGGraphMode = ( Series, XYPlot, Scatter);
  TSGPointstyle = (sqrSmall, sqrMedium, sqrLarge, oSmall, oMedium, oLarge, custom);

  TSGGraphSeries = class(TCollectionItem)
  private
    FSeriesName: string;
    FSeriesXDataString: string;
    FSeriesYDataString: string;
    FPenstyle : TPenstyle;
    FPenwidth : integer;
    FPencolor : TSGColor;
    FPointStyle : TSGPointstyle;

    procedure setPointStyle( AValue: TSGPointstyle);
    procedure setPenstyle( AValue: Tpenstyle);
    procedure setPencolor( AValue: TSGColor);
    procedure setPenwidth( AValue: integer);
    procedure SetSeriesName(const AValue: string);
    procedure SetSeriesXDataString(const AValue: string);
    procedure SetSeriesYDataString(const AValue: string);
  public
    seriesXData : TSGSeriesData;
    seriesYData : TSGSeriesData;
    YData : TSGSeriesData;
    XData : TSGSeriesData;
    procedure Assign(ASource: TPersistent); override;
  published
    property SeriesName: string read FSeriesName write SetSeriesName;
    property SeriesYDataString: string read FSeriesYDataString write SetSeriesYDataString;
    property SeriesXDataString: string read FSeriesXDataString write SetSeriesXDataString;
    property PointStyle : TSGPointstyle read FPointStyle write setPointStyle;
    property Penwidth : integer  read FPenwidth write setPenwidth;
    property Penstyle : TPenstyle read FPenstyle write setPenstyle;
    property Pencolor : TSGColor read FPencolor write setPencolor;
  end;

  TSGGraphSeriesList= class(TOwnedCollection)
  private
    function  GetItem(Index: Integer): TSGGraphSeries;
    procedure SetItem(Index: Integer; const Value: TSGGraphSeries);
  public
    constructor Create(AOwner: TPersistent);
    function  Add: TSGGraphSeries; reintroduce;
    function  Insert(Index: Integer): TSGGraphSeries; reintroduce;
    property  Items[Index: Integer]: TSGGraphSeries read GetItem write SetItem; default;
  end;

   TSGGraphPropsObj = class(TPersistent)
   private
      FOwner : TControl;
      FouterBGColor1 : TSGColor;
      FouterBGColor2 : TSGColor;
      FouterFillStyle : TSGPatternStyle;
      FinnerBGColor1 : TSGColor;
      FinnerBGColor2 : TSGColor;
      FinnerFillStyle : TSGPatternStyle;
      FInnerTransparent : boolean;
      FOuterTransparent : boolean;
      FGraphMode : TSGGraphMode;
      FShowData : boolean;
      FShowYAxisValues : boolean;
      FShowXAxisValues : boolean;
      FShowGrid : boolean;
      FDrawPoints : boolean;
      FPointStyle : TSGPointstyle;
      procedure setShowData( value : boolean);
      procedure setShowYAxisValues( value : boolean);
      procedure setShowXAxisValues( value : boolean);
      procedure setShowGrid ( value : boolean);
      procedure setDrawPoints ( value : boolean);
      procedure setPointstyle ( value : TSGPointstyle);

      procedure setInnerFillStyle( value : TSGPatternStyle);
      procedure setOuterFillStyle( value : TSGPatternStyle);

      procedure setouterBGColor1( value : TSGColor);
      procedure setouterBGColor2( value : TSGColor);
      procedure setinnerBGColor1( value : TSGColor);
      procedure setinnerBGColor2( value : TSGColor);

      procedure setGraphMode( value : TSGGraphMode);

      procedure setInnerTransparent( value : boolean);
      procedure setOuterTransparent( value : boolean);


   public
       constructor Create( Owner : TControl);

   published
     property outerFillStyle : TSGPatternStyle read FouterFillStyle  write setOuterFillStyle;
     property innerFillStyle : TSGPatternStyle read FinnerFillStyle  write setInnerFillStyle;
     //property NumSeries : integer read FnumSeries  write FnumSeries;
     property outerBGColor1 : TSGColor  read FouterBGColor1  write setouterBGColor1;
     property outerBGColor2 : TSGColor  read FouterBGColor2  write setouterBGColor2;
     property innerBGColor1 : TSGColor  read FinnerBGColor1  write setinnerBGColor1;
     property innerBGColor2 : TSGColor  read FinnerBGColor2  write setinnerBGColor2;
     property InnerTransparent : boolean  read FInnerTransparent  write setInnerTransparent;
     property OuterTransparent : boolean  read FOuterTransparent  write setOuterTransparent;
     property GraphMode : TSGGraphMode  read FGraphMode  write setGraphMode;
     property ShowData : boolean  read FShowData  write setShowData;
     property ShowXAxisValues : boolean  read FShowXAxisValues  write setShowXAxisValues;
     property ShowYAxisValues : boolean  read FShowYAxisValues  write setShowYAxisValues;
     property ShowGrid : boolean  read FShowGrid  write setShowGrid;
     property DrawPoints : boolean  read FDrawPoints  write setDrawPoints;
     property PointStyle : TSGPointStyle read FPointStyle  write setPointStyle;
   end;


implementation

{TSGGraphSeriesList}
constructor TSGGraphSeriesList.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner, TSGGraphSeries);
end;

function TSGGraphSeriesList.GetItem(Index: Integer): TSGGraphSeries;
begin
  Result := TSGGraphSeries(inherited GetItem(Index));
end;

procedure TSGGraphSeriesList.SetItem(Index: Integer; const Value: TSGGraphSeries);
begin
  inherited SetItem(Index, Value);
  //TQRExpBarChart(Owner).Invalidate;
end;

function TSGGraphSeriesList.Add: TSGGraphSeries;
begin
  Result := TSGGraphSeries(inherited Add);
end;

function TSGGraphSeriesList.Insert(Index: Integer): TSGGraphSeries;
begin
  Result := TSGGraphSeries(inherited Insert(Index));
end;

{TSGGraphSeries}

procedure TSGGraphSeries.Assign(ASource: TPersistent);
begin
  if ASource is TSGGraphSeries then
  begin
    with TSGGraphSeries(ASource) do
    begin
      Self.FSeriesName := FSeriesName;
      self.seriesXData := seriesXData;
      self.seriesYData := seriesYData;
      self.PointStyle := FPointStyle;
      self.Penstyle := penstyle;
      self.Penwidth := penwidth;
      self.Pencolor := pencolor;
    end;
    Changed(False);
  end else
    inherited;
end;

procedure TSGGraphSeries.setPointStyle( AValue: TSGPointstyle);
begin
  if FPointStyle <> AValue then
  begin
    FPointStyle := AValue;
    Changed(true);
  end;
end;

procedure TSGGraphSeries.SetSeriesName(const AValue: string);
begin
  if FSeriesName <> AValue then
  begin
    FSeriesName := AValue;
    Changed(true);
  end;
end;

procedure TSGGraphSeries.SetSeriesXDataString(const AValue: string);
begin
  if FSeriesXDataString <> AValue then
  begin
    FSeriesXDataString := AValue;
    Changed(False);
  end;
end;

procedure TSGGraphSeries.SetSeriesYDataString(const AValue: string);
begin
  if FSeriesYDataString <> AValue then
  begin
    FSeriesYDataString := AValue;
    Changed(False);
  end;
end;

procedure TSGGraphSeries.Setpenstyle(AValue: TPenstyle);
begin
  if FPenstyle <> AValue then
  begin
    FPenstyle := AValue;
    Changed(False);
  end;
end;

procedure TSGGraphSeries.Setpenwidth(AValue: integer);
begin
  if Fpenwidth <> AValue then
  begin
    Fpenwidth := AValue;
    Changed(False);
  end;
end;

procedure TSGGraphSeries.Setpencolor(AValue: TSGColor);
begin
  if Fpencolor <> AValue then
  begin
    Fpencolor := AValue;
    Changed(False);
  end;
end;

constructor TSGGraphPropsObj.Create( Owner : TControl);
begin
      inherited create;
      FOwner := Owner;
      FouterBGColor1 := '$C0C0C0';
      FouterBGColor2 := '$C0C0C0';
      FinnerBGColor1 := '$C0C0C0';
      FinnerBGColor2 := '$C0C0C0';
end;

procedure TSGGraphPropsObj.setInnerTransparent( value : boolean);
begin
      if value <> FInnerTransparent then
      begin
          FInnerTransparent := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGGraphPropsObj.setOuterTransparent( value : boolean);
begin
      if value <> FOuterTransparent then
      begin
          FOuterTransparent := value;
          FOwner.Invalidate;
      end;
end;

{TSGGraphPropsObj setters}

procedure TSGGraphPropsObj.setDrawPoints ( value : boolean);
begin
      FDrawpoints := value;
      FOwner.Invalidate;
end;

procedure TSGGraphPropsObj.setPointstyle ( value : TSGPointstyle);
begin
      FPointstyle := value;
      FOwner.Invalidate;
end;

procedure TSGGraphPropsObj.setGraphmode( value : TSGGraphmode);
begin
      if value <> FGraphmode then
      begin
          FGraphmode := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGGraphPropsObj.setouterBGColor1( value : TSGColor);
begin
      if value <> FouterBGColor1 then
      begin
          FouterBGColor1 := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGGraphPropsObj.setouterBGColor2( value : TSGColor);
begin
      if value <> FouterBGColor2 then
      begin
          FouterBGColor2 := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGGraphPropsObj.setinnerBGColor1( value : TSGColor);
begin
      if value <> FinnerBGColor1 then
      begin
          FinnerBGColor1 := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGGraphPropsObj.setinnerBGColor2( value : TSGColor);
begin
      if value <> FinnerBGColor2 then
      begin
          FinnerBGColor2 := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGGraphPropsObj.setInnerFillStyle( value : TSGPatternStyle);
begin
      if value <> FInnerFillStyle then
      begin
          FInnerFillStyle := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGGraphPropsObj.setOuterFillStyle( value : TSGPatternStyle);
begin
      if value <> FOuterFillStyle then
      begin
          FOuterFillStyle := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGGraphPropsObj.setShowGrid( value : boolean);
begin
      if value <> FShowGrid then
      begin
          FShowGrid := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGGraphPropsObj.setShowData( value : boolean);
begin
      if value <> FShowData then
      begin
          FShowData := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGGraphPropsObj.setShowXAxisValues( value : boolean);
begin
      if value <> FShowXAxisValues then
      begin
          FShowXAxisValues := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGGraphPropsObj.setShowYAxisValues( value : boolean);
begin
      if value <> FShowYAxisValues then
      begin
          FShowYAxisValues := value;
          FOwner.Invalidate;
      end;
end;


end.
