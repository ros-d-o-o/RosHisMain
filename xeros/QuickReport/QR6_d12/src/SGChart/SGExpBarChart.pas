unit SGExpBarChart;
{----------------------------------------------------------------------------
 11/07/2019 Cleaned up memory leaks
 23/07/2019 extended MAXPOINTS to 20
----------------------------------------------------------------------------}
{.$define QRDEMO}

interface
uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons,  Vcl.ExtCtrls , SGConsts, SGArrayProperties,
  quickrpt, system.UITypes;

type

TBarChartDispValEvent = procedure( sender : TObject; valStr : string; barNum, barLeft, barWidth, barHeight : integer; out NewValstr : string ) of Object;
TBarChartDispTickValEvent = procedure( sender : TObject; valStr : string; out NewValstr : string ) of Object;

TQRExpBarChart = class(TQRPrintable)
  protected
     FNumberOfPoints : integer;
     FOuterBorder : TSGLinestyle;
     FInnerBorder : TSGLinestyle;
     FXaxis : TSGLinestyle;
     FYaxis : TSGLinestyle;
     FBarBorder : TSGLinestyle;
     FMarginLeft : integer;
     FMarginRight : integer;
     FMarginTop : integer;
     FMarginBottom : integer;
     FInnerMargins : TMargins;
     FBusyRendering : boolean;
     FChartImageFile : string;
     FChartTitle : string;
     FChartSubTitle : string;
     FYLegend : string;
     FFont : TFont;
     FNumSeries : integer;
     FOnDisplayChartVal : TBarChartDispValEvent;
     FOnDisplayTickVal : TBarChartDispTickValEvent;
     FMaxSeriesPerRow : integer;
     //FAllowNegativeData : boolean;
     //FBars3D : boolean;

     FLayoutObject : TSGLayoutObject;

     FSeriesParams : TSGFillStyles;

     FKeyParams : TSGKeyPropertyObj;

     FPointParams : TSGPointSettings;

     procedure setPointParams( AValue : TSGPointSettings );
     procedure setKeyParams( AValue : TSGKeyPropertyObj );
     procedure setSeriesParams( AValue : TSGFillStyles );
     procedure setMaxSeriesPerRow( value : integer );

     procedure setCharttitle( value : string );
     procedure setChartSubtitle( value : string );
     procedure setYlegend( value : string );
     procedure setOuterBorder( value : TSGLinestyle);
     procedure setInnerBorder( value : TSGLinestyle);
     procedure setFXaxis( value : TSGLinestyle);
     procedure setFYaxis( value : TSGLinestyle);
     procedure setFBarBorder( value : TSGLinestyle);
     procedure setFNumberOfPoints( value : integer);
     procedure setNumSeries( value : integer);
     procedure setInnerMargins( value : TMargins);
     procedure setLayoutObject( value : TSGLayoutObject);
     procedure setFont( value : TFont);
     procedure setAllowNegativeData( value : boolean);
     procedure setBar3D( value : boolean);
     procedure Paint ; override;
  private
     datamax, datamin : double;
     barScaler : double;
     decimalScaler : double;
     dataMultiplier, maxtextlen, sumtextlen : integer;
     innerRect : TRect;
     seriesTextLengths : array[0..MAXBARSERIES] of integer;
     CY0, titleFontsize : integer;
     chartClipRegn : HRGN;
     procedure getDataMinMax;
     procedure DrawHorizontalKey( acanvas : TCanvas; xpos, ypos, kwidth, kheight : integer; pscale : double);
     procedure DrawVerticalKey( acanvas : TCanvas; xpos, ypos, kwidth, kheight : integer; pscale : double);
  public
     BarInfo : array of TBarInfoRec;
     barInfoIndex : integer;
     dataInSeconds : boolean;
     constructor Create(owner : TComponent); override;
     destructor Destroy ; override;
     procedure AddSeries( value : TSGSeriesData); overload;
     procedure AddSeries( sindex : integer; sname, dataStr : string);overload;
     procedure AddPoint( pindex : integer; pname : string; pcol1, pcol2 : TSGColor);
     procedure SetPenstyle( apen : TPen; stylestr : TSGLinestyle);
     procedure RenderBarchart( acanvas : TCanvas; xpos, ypos : integer);
     procedure Print(OfsX, OfsY : integer); override;
  published
     property Font : TFont read FFont write setFont;
     property NumberOfPoints : integer read FNumberOfPoints write setFNumberOfPoints;
     property NumSeries : integer read FNumSeries write setNumSeries;
     property MaxSeriesPerRow : integer read FMaxSeriesPerRow write setMaxSeriesPerRow;
     property LineInnerBorder : TSGLinestyle read FInnerBorder write setInnerBorder;
     property LineOuterBorder : TSGLinestyle read FOuterBorder write setOuterBorder;
     property LineXaxis : TSGLinestyle read FXaxis write setFXaxis;
     property LineYaxis : TSGLinestyle read FYaxis write setFYaxis;
     property LineBarBorder : TSGLinestyle read FBarBorder write setFBarBorder;
     property InnerMargins : TMargins read FInnerMargins write setInnerMargins;
     property ChartTitle : string read FChartTitle write setCharttitle;
     property ChartSubTitle : string read FChartSubTitle write setChartSubTitle;
     property YLegend : string read FYLegend write setYLegend;
     property ChartImageFile : string read FChartImageFile write FChartImageFile;
     property OnDisplayChartVal : TBarChartDispValEvent read FOnDisplayChartVal write FOnDisplayChartVal;
     property OnDisplayTickVal : TBarChartDispTickValEvent read FOnDisplayTickVal write FOnDisplayTickVal;
     //property AllowNegativeData : boolean read FAllowNegativeData write setAllowNegativeData;
     //property Bars3D : boolean read FBars3D write setBar3D;
     property Align;

     property ChartParams : TSGLayoutObject  read FLayoutObject write setLayoutObject;

     property SeriesParams : TSGFillStyles  read FSeriesParams write setSeriesParams;

     property KeyParams : TSGKeyPropertyObj read FKeyParams  write setKeyParams;

     property PointParams : TSGPointSettings read FPointParams  write setPointParams;

     property OnMouseDown;
     property OnMouseMove;

end;

 var
  tmpx, tickdy : double;
  tmpi, tmpi2  : integer;
  function translatePenStylestr( str : string) : TPenstyle;
  procedure DecodeLineStyle( invalue : string; out lcol : TColor; out lw : integer; out ps : TPenstyle);
  procedure SplitString( source, token : string; dest : TStrings );
  function DataStrToDouble( ds : string; datamult : double; allowNegs : boolean ) : TSGSeriesData;
  procedure DrawInnerFrame( tc : TCanvas; frect : TRect);

implementation
uses math, sgutils, qrctrls, qrprntr;

constructor TQRExpBarChart.Create(owner : TComponent);
var
     n : integer;
     sparam : TSGFillstyle;
     pointp : TSGPointSetting;
     tmplist : TStringlist;
     pointsColorsArray : array[0..MAXBARPOINTS-1] of TColor;

begin
     inherited Create(Owner);
     FMaxSeriesPerRow := MAXBARSERIES;
     barInfoIndex := 0;
     FInnerMargins := TMargins.Create(self);
     FOuterBorder := '[0,1,psSolid]';
     FInnerBorder := '[0,1,psSolid]';
     FXaxis := '[0,1,psSolid]';
     FYaxis := '[0,1,psSolid]';
     FBarBorder := '[0,1,psSolid]';
     //FChartTitle := 'Chart Title';
     //FChartSubtitle := 'Chart subtitle';
     //YLegend := 'Bar Values';

     Margins.Left := 10;
     Margins.Right := 10;
     Margins.Top := 10;
     Margins.Bottom := 10;

     FInnerMargins.Left := 10;
     FInnerMargins.Right := 10;
     FInnerMargins.Top := 10;
     FInnerMargins.Bottom := 20;

     FNumberOfPoints := 4;
     FNumSeries := 1;

     FFont := TFont.Create;
     FFont.Name := 'Arial';
     FFont.Size := 12;
     FFont.Color := clBlack;

     FLayoutObject := TSGLayoutObject.Create(self);
     FLayoutObject.BarGap := 2;
     FLayoutObject.innerBGColor1 := '$FFFFFF';
     //FLayoutObject.NumSeries := 2;

     FKeyParams := TSGKeyPropertyObj.Create(self);
     FKeyParams.KeyBackGround := '$C0C0C0';
     FKeyParams.KeyBorder := '[0,1,psSolid]';
     FKeyParams.KeyTextColor := clNavy;

     pointsColorsArray[0] := 15583374;//0
     pointsColorsArray[1] := 5754702;
     pointsColorsArray[2] := 9804031;
     pointsColorsArray[3] := 6675417;
     pointsColorsArray[4] := 13212571;
     pointsColorsArray[5] := 16745665;
     pointsColorsArray[6] := 4633873;
     pointsColorsArray[7] := 11467822;
     pointsColorsArray[8] := 11844622;
     pointsColorsArray[9] := 9151431;
     pointsColorsArray[10] := 15583374;//0
     pointsColorsArray[11] := 5754702;
     pointsColorsArray[12] := 9804031;
     pointsColorsArray[13] := 6675417;
     pointsColorsArray[14] := 13212571;
     pointsColorsArray[15] := 16745665;
     pointsColorsArray[16] := 4633873;
     pointsColorsArray[17] := 11467822;
     pointsColorsArray[18] := 11844622;
     pointsColorsArray[19] := 9151431;

     tmplist := TStringlist.Create;
     tmplist.Add('75,16,49,8,13,51,3,83,19,37,67,69,30,88,35,64,37,52,39,25');//0
     tmplist.Add('67,69,30,88,35,64,37,52,39,25,55,53,13,73,60,73,88,14,16,62');
     tmplist.Add('55,53,13,73,60,73,88,14,16,62,88,75,8,56,60,58,6,81,11,51');
     tmplist.Add('88,75,8,56,60,58,6,81,11,51,31,53,81,21,71,62,46,40,69,31');
     tmplist.Add('31,53,81,21,71,62,46,40,69,31,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('24,7,19,44,19,84,49,40,56,69,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('4,27,17,21,14,65,42,69,36,69,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('22,3,36,67,5,79,17,13,41,69,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('57,5,26,2,35,18,20,2,26,72,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('40,88,59,9,22,8,68,87,58,33,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('75,16,49,8,13,51,3,83,19,37,40,88,59,9,22,8,68,87,58,33');//0
     tmplist.Add('67,69,30,88,35,64,37,52,39,25,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('55,53,13,73,60,73,88,14,16,62,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('88,75,8,56,60,58,6,81,11,51,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('31,53,81,21,71,62,46,40,69,31,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('24,7,19,44,19,84,49,40,56,69,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('4,27,17,21,14,65,42,69,36,69,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('22,3,36,67,5,79,17,13,41,69,40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('57,5,26,2,35,18,20,2,26,72, 40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('40,88,59,9,22,8,68,87,58,33,57,5,26,2,35,18,20,2,26,72');

     FSeriesParams := TSGFillStyles.Create(self);
     for n := 0 to MAXBARSERIES-1 do
     begin
         sparam := FSeriesParams.Add;
         sparam.SeriesName := 'Series '+ inttostr(n+1);
         sparam.Color1 := '$C0C0C0';
         sparam.Color2 := '$C0C0C0';
         sparam.Brushstyle := bsSolid;
         sparam.SeriesDataString := tmplist[n];
         sparam.seriesData := DatastrToDouble(tmplist[n], 1.0, false);
     end;


     FPointParams := TSGPointSettings.Create(self);
     for n := 0 to MAXBARPOINTS-1 do
     begin
         pointp := FPointParams.Add;
         pointp.PointName := 'Data '+ inttostr(n+1);
         pointp.Color1 := '$' + inttoHex( pointsColorsArray[n], 6);
         pointp.Color2 := '$' + inttoHex( clSilver, 6);
     end;
     addPoint(0, 'Train','$8EC8ED','$B8F2FE');
     addPoint(1, 'Bus', '$4ECF57','$99FFA1');
     addPoint(2, 'Underground', '$FF6765','$FFB6B4' );
     addPoint(3, 'River Boat', '$D9DB65','$FFFF9B');
     addPoint(4, 'Tram','$9B9BC9' ,'$D2D2FF');

     tmplist.Free;
end;

destructor TQRExpBarChart.Destroy ;
begin
    FInnerMargins.Free;
    FFont.Free;
    FKeyParams.Free;
    FPointParams.Free;
    FSeriesParams.Free;
    FLayoutObject.Free;
    inherited Destroy;
end;

procedure TQRExpBarChart.Print(OfsX, OfsY : integer);
var
     cbm : TBitmap;
     //fname : string;
     expimage : TQRImage;
begin
      if TCustomQuickrep(qrprinter.ParentReport).Exporting then
      begin
           cbm := TBitmap.Create;
           cbm.Width := Width;
           cbm.Height := Height;

           expimage := TQRImage.Create(TCustomQuickrep(qrprinter.ParentReport));
           expimage.Left := self.Left;
           expimage.Top := self.Top;
           expimage.Height := self.Height;
           expimage.Width := self.Width;
           expimage.AutoSize := false;
           expimage.Stretch := True;
           expimage.Tag := 999;

           RenderBarchart( cbm.Canvas, 0, 0 );
           expimage.Picture.Bitmap.Assign(cbm);
           //****** debug
           //fname := self.Name + '.bmp';
           //cbm.SaveToFile(self.Name + '.bmp');
           //****************
           TQRExportFilter(ParentReport.ExportFilter).acceptgraphic(
                              qrprinter.XPos(OfsX + self.Size.Left),
                              qrprinter.YPos(OfsY+ self.size.top ), expimage );
           cbm.Destroy;
           expimage.Free;
      end
      else
           RenderBarchart(qrprinter.Canvas, QRPrinter.XPos(OfsX + Size.Left), QRPrinter.YPos(ofsy + Size.Top));
end;

procedure TQRExpBarChart.setMaxSeriesPerRow( value : integer );
begin
      if value > 0 then
             FMaxSeriesPerRow := value;
end;


procedure TQRExpBarChart.setAllowNegativeData( value : boolean);
begin
     //FAllowNegativeData := value;
     //invalidate;
end;

procedure TQRExpBarChart.setBar3D( value : boolean);
begin
     //FBars3D := value;
     //invalidate;
end;

procedure TQRExpBarChart.SetPointParams(AValue: TSGPointSettings);
begin
     FPointParams.Assign(AValue);
end;

procedure TQRExpBarChart.SetKeyParams(AValue: TSGKeyPropertyObj);
begin
     FKeyParams.Assign(AValue);
end;

procedure TQRExpBarChart.SetSeriesParams(AValue: TSGFillStyles);
begin
     FSeriesParams.Assign(AValue);
end;


procedure TQRExpBarChart.setLayoutObject( value : TSGLayoutObject);
begin
     FLayoutObject.Assign( value);
     invalidate;
end;

procedure TQRExpBarChart.setFont( value : TFont);
begin
     FFont.Assign(value);
     invalidate;
end;

procedure TQRExpBarChart.setCharttitle( value : string);
begin
     FChartTitle := value;
     invalidate;
end;

procedure TQRExpBarChart.setChartSubtitle( value : string);
begin
     FChartSubTitle := value;
     invalidate;
end;

procedure TQRExpBarChart.setYLegend( value : string);
begin
     FYLegend := value;
     invalidate;
end;

procedure TQRExpBarChart.setInnerMargins( value : TMargins);
begin
     FInnerMargins := value;
     invalidate;
end;

// end new

procedure TQRExpBarChart.setFYAxis( value : TSGLinestyle);
begin
     FYAxis := value;
     invalidate;
end;

procedure TQRExpBarChart.setFBarBorder( value : TSGLinestyle);
begin
     FBarBorder := value;
     invalidate;
end;

procedure TQRExpBarChart.setFXAxis( value : TSGLinestyle);
begin
     FXAxis := value;
     invalidate;
end;

procedure TQRExpBarChart.setInnerBorder( value : TSGLinestyle);
begin
     FInnerBorder := value;
     invalidate;
end;

procedure TQRExpBarChart.setFNumberOfPoints( value : integer);
begin
     if value <= MAXBARPOINTS then
     begin
         FNumberOfPoints := value;
         invalidate;
     end;
end;

procedure TQRExpBarChart.setNumSeries( value : integer);
begin
   if ( value <= MAXBARSERIES ) then
   begin
     FNumSeries := value;
     invalidate;
   end;
end;

procedure TQRExpBarChart.setOuterBorder( value : TSGLinestyle);
begin
     FOuterBorder := value;
     invalidate;
end;


procedure  TQRExpBarChart.SetPenstyle(apen: TPen; stylestr: TSGLinestyle);
var
   penstyle : TPenstyle;
   pcolor : TColor;
   pwidth : integer;
begin
    pcolor := clBlack;
    pwidth := 1;
    penstyle := psSolid;
    DecodeLineStyle( stylestr, pcolor, pwidth, penstyle );
    apen.width := pwidth;
    apen.style := penstyle;
    apen.Color := pcolor;
end;

procedure TQRExpBarChart.AddSeries( value : TSGSeriesData);
begin
   //
end;

function DataStrToDouble( ds : string; datamult : double; allowNegs : boolean ) : TSGSeriesData;
var
   bits : TStringlist;
   I : integer;
   formset : TFormatsettings;
   sep : string;
begin
     formset.DecimalSeparator := '.';
     if pos(';', ds) < 1 then
                 sep := ','
     else
        sep := ';';

     bits :=  TStringlist.Create;
     splitstring(ds, sep, bits);
     for I := 0 to bits.Count-1 do
     begin
        try
           result[I] := datamult*strtofloat(bits[I], formset);
           if not allowNegs then
                  if result[I] < 0 then
                         result[I] :=0;
        except
           result[I] := 0.0;
        end;
     end;
     bits.Free;
end;

procedure TQRExpBarChart.AddPoint( pindex : integer; pname : string; pcol1, pcol2 : TSGColor);
begin
      pointparams[pindex].PointName := pname;
      pointparams[pindex].Color1 := pcol1;
      pointparams[pindex].Color2 := pcol2;
end;

procedure TQRExpBarChart.AddSeries( sindex : integer; sname, dataStr : string);
var
   sdata : TSGSeriesData;
   bits : TStringlist;
   I : integer;
   formset : TFormatsettings;
begin
     formset.DecimalSeparator := '.';
     bits :=  TStringlist.Create;
     splitstring(dataStr, ',', bits);
     for I := 0 to bits.Count-1 do
     begin
        sdata[I] := strtofloat(bits[I], formset);
     end;
     SeriesParams[sindex].SeriesName := sname;
     SeriesParams[sindex].SeriesDataString := dataStr;
     SeriesParams[sindex].seriesData := sdata;

     bits.Free;
end;

procedure TQRExpBarChart.DrawHorizontalKey( acanvas : TCanvas; xpos, ypos, kwidth, kheight : integer; pscale : double);
var
    I, kth, boxsize : integer;
    xp : integer;
begin
    with acanvas do
    begin
      boxsize := trunc( TextHeight('Q')*0.75);
      if not KeyParams.KeyTransparent then
      begin
          brush.Color := SGColorToVCLColor(FKeyParams.KeyBackground);
          brush.Style := bsSolid;
          setPenStyle( pen, FKeyParams.KeyBorder);
          rectangle( xpos-boxsize, ypos, xpos+kwidth, ypos-kheight);
      end;
      xp := xpos + boxsize;
      setBKMode( acanvas.Handle, Winapi.Windows.TRANSPARENT);
      pen.Style := psSolid;
      pen.Width := 1;
      pen.Color := clBlack;
      font.Color := Keyparams.KeyTextColor;
      for I := 0 to FNumberOfPoints-1 do
      begin
           brush.Color := SGColorToVCLColor(pointParams[I].Color1);
           kth := (kheight - boxsize) div 2;
           rectangle( xp, ypos + kth - kheight, xp + boxsize, ypos + kth - kheight + boxsize);
           //rectangle( xp, ypos, xp+10, ypos+10-20);
           brush.Style := bsClear;
           kth := (kheight-TextHeight('Q')) div 2;
           if I<pointParams.Count then
                      textout(xp + (boxsize) + round(pscale*4), ypos+kth-kheight+1, pointParams[I].pointName);
           //xp := xp + seriesTextLengths[I] + 2*boxsize;
           xp := xp + seriesTextLengths[I] + round(boxsize * 1.8);
      end;
    end;
end;

procedure TQRExpBarChart.DrawVerticalKey( acanvas : TCanvas; xpos, ypos, kwidth, kheight : integer; pscale : double);
var
    I : integer;
    xp, yp, boxsize : integer;
begin
    with acanvas do
    begin
      acanvas.Font.Size := round(Titlefontsize*0.75);
      yp := ypos + round(pscale*5);
      xp := xpos + round(pscale*5);
      boxsize := trunc( acanvas.TextHeight('Q')*0.75);
      //boxsize := round( acanvas.TextHeight('Q'));
      if not KeyParams.KeyTransparent then
      begin
        setPenStyle( pen, FKeyParams.KeyBorder);
        brush.Color := SGColorToVCLColor(FKeyParams.KeyBackground);
        kheight := trunc(1.4*(FNumberOfPoints+1)*boxsize);
        if trim(FKeyParams.KeyTitle) <> '' then
                      kheight := kheight + (2*boxsize);
        rectangle( xpos, ypos, xpos+kwidth, ypos+kheight);
      end;
      setBKMode( acanvas.Handle,Winapi.Windows.TRANSPARENT);
      font.Color := FKeyparams.KeyTextColor;
      if trim(FKeyParams.KeyTitle) <> '' then
      begin
          textout(xp , yp, FKeyParams.KeyTitle);
           yp := yp + trunc(2*boxsize);
      end;

      pen.Style := psSolid;
      pen.Width := 1;
      pen.Color := clBlack;
      //acanvas.Font.Size := round(Titlefontsize*0.75);
      //boxsize := trunc( TextHeight('Q')*1.0);
      for I := 0 to FNumberOfPoints-1 do
      begin
           brush.Style := bsSolid;
           brush.Color := SGColorToVCLColor(pointParams[I].Color1);
           rectangle( xp, yp+boxsize, xp+boxsize, yp);
           brush.Style := bsClear;
           setBKMode( acanvas.Handle,Winapi.Windows.TRANSPARENT);
           if I<pointParams.Count then
                      textout(xp + trunc(1.6*boxsize), yp, pointParams[I].pointName);
           yp := yp + trunc(1.4*boxsize);
      end;
    end;
end;

procedure assignRect( src : TRect; out dest : TRect );
begin
    dest.Left := src.Left;
    dest.Top := src.Top;
    dest.Right := src.Right;
    dest.Bottom := src.Bottom;
end;

procedure TQRExpBarChart.RenderBarchart( acanvas : TCanvas; xpos, ypos : integer);
var
   pwidth, I, K, N, barht, xwidth, yheight, barwidth, pointsWidth, xaxisHeight : integer;
   tx, ty, vheight, vwidth, txtwidth, barborderwidth, numticks : integer;
   cx,cy, numbars, pointsgap, barleft, degree, keybox, keygap, keywidth, keyheight : integer;
   tmpgap, prevty, tmpBargap, TAFlags, tmpcy : integer;
   maxRowSeries, vertGap, drawRepeat, savedMarginLeft: integer;
   cy64, tickDeltaSecs : int64;
   seriesSpace, yaxisheight : integer;
   {numTimeUnits, }ydisp : double;
   //timeUnitsfx : string;
   //barhtx, totalHeightx, tickValueMultiplier : double;
   Xscale, Yscale : double;
   {ytickdelta, }effectiveHeight : integer;
   tmptext, newValstr : string;
   aLogFont : TLogFont;
   OldFont: HFont;
   outrect : TRect;
   barRect : TRect;
   titleRect : TRect;
   tmpdata : TSGSeriesData;
   nlog : integer;
   FPicture : TPicture;
   timeTicks : array[0..12] of int64;
   timeAxisDivisor :  array[0..12] of int64;
   seriesTotals : array[0..MAXBARSERIES-1] of double;
   scaleWidth, scaleHeight : integer;
   printerActive, inDesigner : boolean;
begin
     if FBusyRendering then exit;
     FPicture := TPicture.Create;
     FBusyRendering := true;
     if chartparams.BarMode = TSGBarmode.stacked then
                             chartparams.AllowNegativeData := false;
     try
        setLength( BarInfo, 0);
        barInfoIndex := 0;
        getDataMinMax;
        if datamax = 0 then datamax := 1;

        printerActive := false;
        if qrprinter <> nil then
                  if qrprinter.Status = TQRPrinterstatus.mpBusy then
                        printerActive := true;

        inDesigner := (csDesigning in componentState) and not printerActive;

        if inDesigner or (tag = 40401) then
        begin
             Xscale := 1.0;
             Yscale := 1.0;
        end
        else
        begin
                 Xscale := qrprinter.XFactor*254/96;
                 Yscale := qrprinter.XFactor*254/96;
        end;

        if datamultiplier > 1 then
                 FYLegend := FYlegend + ' x ' + inttostr(datamultiplier);
        if (dataMax > 0) and chartparams.ShowYAxisValues  then // make space for tick values
        begin
             nlog := abs(trunc( log10(datamax))) - 1;
             if nlog > 0 then
                 innermargins.Left := 45 + ( nlog * 7)
             else
                 innermargins.Left := 45;
       end;

       numbars := fnumberofPoints * FNumSeries;
       if numbars = 0 then exit;
       with acanvas do
       begin
         acanvas.Font := self.Font;
         //acanvas.Font.Assign(self.Font);
         titleFontsize := self.Font.Size;
         //titleFontsize := self.Height div 35;
         //titleFontsize := 12;
         if titleFontsize < 10 then titleFontsize := 10
         else if titleFontsize > 16 then titleFontsize := 16;
         acanvas.Font.Size := titleFontsize;
         // get key data to set margins ??
         keybox := 20;
         keygap := 4;
         aCanvas.Font.Size := trunc( 0.80*titlefontsize);
         if FKeyParams.KeyPosition <> TKeyPosition.NoKey  then
         begin
            maxtextlen := 0;
            sumtextlen := 0;
            for I := 0 to FNumberofPoints -1  do
            begin
                if I >= FPointParams.Count then
                begin
                     seriesTextLengths[I] := 0;
                     continue;
                end;
                tmptext := trim(FPointParams[I].pointName);
                if Length(tmptext) = 0 then
                          seriesTextLengths[I] := 0
                else
                begin
                     tx := TextWidth(tmptext);
                     seriesTextLengths[I] := tx;
                     sumtextlen := sumtextlen + tx;
                     if tx > maxtextlen then maxtextlen := tx;
                end;
            end;
            if keyparams.KeyPosition=TKeyposition.AtLeft then
            begin
               margins.Left := round(maxtextlen/xscale) + 40;
               //margins.Right := 20;
            end
            else if keyparams.KeyPosition=TKeyposition.AtRight then
            begin
               margins.Right := round(maxtextlen/xscale) + 40;
               //margins.Left := 20;
            end;
          end;
          //effectiveHeight := height;
           SetPenstyle( pen, FOuterBorder);
           pwidth := pen.Width;
           brush.Color := SGColorToVCLColor(chartparams.outerBGColor1);
           brush.Style := bsSolid;

           if chartparams.OuterTransparent then
              brush.Style := bsClear
           else
              brush.Style := bsSolid;


           if inDesigner or (tag = 40401) then
           begin
                 outrect := rect(pwidth,pwidth,width-pwidth,Height-pwidth);
                 scaleWidth := width;
                 scaleHeight := Height;
           end
           else
           begin
                 scaleWidth := trunc(size.width*qrprinter.XFactor);
                 scaleHeight := trunc( size.Height*qrprinter.YFactor );
                 //effectiveHeight := scaleHeight;
                 //outrect := rect(xpos , ypos, xpos + trunc( size.width*qrprinter.XFactor), ypos + trunc( size.Height*qrprinter.YFactor ));
                 outrect := rect(xpos, ypos, xpos + scalewidth, ypos + scaleHeight);
           end;

           if chartparams.outerFillStyle=fsSolid then
               rectangle(outrect)
              //roundrect( pwidth+xpos,pwidth+ypos,width-pwidth+xpos,height-pwidth + ypos, 10,10);
           else if chartparams.outerFillStyle=fsHorizGradient then
               GradHorizontal( aCanvas, outrect, sgcolortovclcolor(chartparams.outerBGColor1), sgcolortovclcolor(chartparams.outerBGColor2))
           else if chartparams.outerFillStyle=fsVertGradient then
               GradVertical( aCanvas, outrect, sgcolortovclcolor(chartparams.outerBGColor1), sgcolortovclcolor(chartparams.outerBGColor2));

           if (scaleHeight < 80) or (scaleWidth< 80) then
           begin
              acanvas.TextOut(outrect.Left + 5, outrect.Top + 5, 'QRChart');
              exit;
           end;

           //*************************** start repeat point A 2 inner rects
           if NumSeries > FMaxSeriesPerRow then
                maxRowSeries := round( (NumSeries/2.0) + 0.2 )
           else
                 maxRowSeries := FMaxSeriesPerRow;

           if maxRowSeries < NumSeries then
           begin
                 drawRepeat := 1;
                 // this code is not used in the non-expanding chart so ...
                 vertgap := round(10 * YScale);
                 effectiveHeight := (height - margins.Top- margins.Bottom - vertGap) div 2;
           end
           else
           begin
                 drawRepeat := 0;
                 effectiveHeight := scaleheight;
           end;
           vertgap := round(10 * YScale);

           for I := 0 to 0 do
           begin
                 innerRect.Left := round(xscale*Margins.Left) + outrect.Left;
                 innerRect.Right := scalewidth - round(xscale*(Margins.Right)) + outrect.Left;
                 innerRect.Top := outrect.Top + round(yscale*Margins.Top) + (I*effectiveHeight) + (I*vertGap);
                 if I=1 then
                         innerRect.Bottom := innerRect.Top + effectiveHeight + (I*vertGap)
                 else
                 begin
                      if drawRepeat=1 then
                          innerRect.Bottom := innerRect.Top + effectiveHeight
                      else
                          innerRect.Bottom := innerRect.Top + effectiveHeight - round(yscale*(margins.Bottom + margins.Top));
                 end;
                 // draw inner border
                 SetPenstyle( pen, FInnerBorder);
                 brush.Style := bsClear;
                 rectangle(innerRect);
                 brush.Style := bsSolid;
                 brush.Color := sgcolortovclcolor(chartparams.innerBGColor1);
                 if chartparams.InnerTransparent then
                    brush.Style := bsClear
                 else
                    brush.Style := bsSolid;

                 if chartparams.innerFillStyle=fsSolid then
                     rectangle(innerRect)
                    //roundrect( pwidth+xpos,pwidth+ypos,width-pwidth+xpos,height-pwidth + ypos, 10,10);
                 else if chartparams.innerFillStyle=fsHorizGradient then
                     GradHorizontal( aCanvas, innerRect, sgcolortovclcolor(chartparams.innerBGColor1), sgcolortovclcolor(chartparams.innerBGColor2))
                 else if chartparams.innerFillStyle=fsVertGradient then
                     GradVertical( aCanvas, innerRect, sgcolortovclcolor(chartparams.innerBGColor1), sgcolortovclcolor(chartparams.innerBGColor2));
               //end;
{$ifdef QRDEMO}
               acanvas.TextOut( innerrect.Left + trunc(xscale*10), innerrect.Top + trunc(xscale*10), 'Trial version' );
{$endif}
               // draw picture
               FPicture := TPicture.Create;
               if fileExists(FChartImageFile) then
               begin
                 FPicture.LoadFromFile(FChartImageFile);
                 draw(1,1,FPicture.Graphic);
               end;
               // draw axes
               cx := innerRect.Left + round(xscale*finnerMargins.Left);
               if I = 0 then
                   cy := innerRect.Bottom - round(xscale*finnerMargins.Bottom )
                else
                   cy := innerRect.Bottom - round(xscale*(finnerMargins.Bottom - vertgap));
               yaxisheight := cy - (finnermargins.top+margins.Top + ypos );
               // X axis
               SetPenstyle( acanvas.pen, FXAxis);
               xwidth := innerrect.Width - round(xscale*(finnermargins.Right+finnerMargins.Left));
               moveTo(cx,cy);
               lineTo(cx + xwidth, cy);
           end;
         if (FNumSeries = 0) or (datamax = datamin) then exit;
         // **************** end repeat point A
         // MAKE BARS
         chartClipRegn := CreateRectRgn(innerrect.left,innerrect.top,innerrect.right,innerrect.bottom);
         SelectClipRgn(acanvas.Handle,chartClipRegn);

         yheight := (innerrect.Bottom - innerrect.Top) - round(yscale*(finnermargins.Top+finnermargins.bottom));
         barscaler := (yheight-5)/(datamax);
         if datamin < 0 then
         begin
             yheight := yheight - round(yscale*finnermargins.Top);
             barscaler := (yheight-5)/(datamax-datamin);
         end;
         CY0 := cy;
         barleft := finnermargins.Left;
         if chartparams.AllowNegativeData and (datamin < 0 ) then
         begin
              CY0 := cy + trunc(datamin*barscaler) - trunc(yscale*innermargins.Top); // datamin < 0
              // draw zeroline at CY0
              moveTo(cx,CY0);
              lineTo(cx + xwidth, CY0);
         end;
        // pointsgap := xwidth div 20;
         pointsgap := trunc( xwidth / 35); // xwidth is scaled
         tmpBargap := trunc(xscale*chartparams.BarGap);
         if not chartparams.Bars3D then
            barwidth := trunc((xwidth-FNumseries*pointsgap-tmpBargap*fnumberofpoints*FNumseries)/(fnumberofpoints*FNumseries))
         else
    begin
            //solution of :
            //xwidth - 2*(sin(pi/10)*barwidth)=(fnumberofpoints-1)*FNumseries*tmpBargap + (FNumseries-1)*SeriesGap + barwidth*fnumberofpoints*FNumseries;
            //barwidth := trunc(-((fnumberofpoints-1)*FNumseries*tmpBargap-xwidth+(FNumseries-1)*pointsGap)/(2*sin(pi/10)+fnumberofpoints*FNumseries));
            //xwidth - 2.25*(sin(pi/10)*barwidth)=(fnumberofpoints-1)*FNumseries*tmpBargap + (FNumseries-1)*SeriesGap + barwidth*fnumberofpoints*FNumseries;
            barwidth := trunc(-((4*fnumberofpoints-4)*FNumseries*tmpBargap-4*xwidth+(4*FNumseries-4)*pointsgap)/(9*sin(pi/10)+4*fnumberofpoints*FNumseries));
         end;
                 //barwidth := trunc((xwidth-pointsgap-FNumseries*pointsgap-tmpBargap*fnumberofpoints*FNumseries)/(fnumberofpoints*FNumseries));

         pointsWidth := (FNumSeries*(barwidth + tmpBargap)-barwidth+pointsgap);
         setPenStyle( pen, FBarBorder);
         barborderwidth := pen.Width;
         brush.Style := bsSolid;
         //vheight := font.Size;
         acanvas.Font.Size := trunc(titlefontsize*0.750);
         TAFlags := TA_Top + TA_NoUpdateCP;
         SetTextAlign(aCanvas.Handle, TA_Left + TAFlags);
         if chartParams.BarMode=serial then
         begin
             for K := 0 to FNumSeries-1 do
             begin
                tmpdata := DatastrToDouble( seriesParams[K].SeriesDataString, dataMultiplier, chartparams.AllowNegativeData );
                seriesSpace := pointsgap + (K*((fnumberofPoints*(barwidth + tmpBargap)) + pointsgap));
                for I := 0 to fnumberofPoints-1 do
                begin
                    brush.Color := SGColorToVCLColor(FpointParams[I].Color1);
                    barht := round(tmpdata[I]*barscaler);

                    barleft := cx  + seriesSpace + I*(barwidth + tmpBargap);
                    //xaxisheight := 0;
                    if datamin < 0 then
                        barRect := rect(barleft, CY0 - barht, barleft + barwidth, CY0)
                    else
                        barRect := rect(barleft, cy - barht, barleft + barwidth, cy);
                    if (self.FLayoutObject.barFillStyle=fsSolid) or chartparams.Bars3D then
                    begin
                         setPenStyle( pen, FBarBorder);
                         if not chartparams.Bars3D then
                         begin
                         fillrect( BarRect);
                         if pen.Style <> psClear then
                              DrawInnerFrame( acanvas, barRect);
                         end
                         else
                             Draw3Dbar( barRect, acanvas, pi/10 );
                    end
                    else if self.FLayoutObject.barFillStyle=fsHorizGradient then
                    begin
                        GradHorizontal( acanvas, barRect, SGColorToVCLColor(pointParams[I].Color1), SGColorToVCLColor(pointParams[I].Color2) ) ;
                        setPenStyle( pen, FBarBorder);
                        if pen.Style <> psClear then
                              DrawInnerFrame( acanvas, barRect);
                    end
                    else if self.FLayoutObject.barFillStyle=fsVertGradient then
                    begin
                        GradVertical( acanvas, barRect, SGColorToVCLColor(pointParams[I].Color1), SGColorToVCLColor(pointParams[I].Color2) ) ;
                        setPenStyle( pen, FBarBorder);
                        if pen.Style <> psClear then
                              DrawInnerFrame( acanvas, barRect);
                    end;
                    //  serial - put data values above bar
                    if chartparams.ShowData then
                    begin
                         brush.Style := bsClear;
                         if tmpdata[I] >= 0 then
                                ty := barrect.Top  - round(1.1*textheight('0'))
                         else
                                ty := barrect.Top + 3;

                         tmptext := trim(floattoStr( tmpdata[I]));
                         if assigned(self.FOnDisplayChartVal) then
                                  FOnDisplayChartVal( self, tmptext, K, barleft, barwidth, barht, newValstr);
                         if trim(newValstr) <> '' then
                                   tmptext :=  newValstr;
                         tx :=  barrect.Left + (( barwidth - textwidth(tmptext) ) div 2);
                         if chartparams.Bars3D then
                         begin
                             if tmpdata[I] >= 0 then
                                ty := ty - round(sin(pi/10)*barwidth/2);
                             tx := tx + ( barwidth div 3 );
                         end;
                         textout( tx,ty, tmptext);
                    end;
                    setLength( BarInfo, barInfoIndex + 1);
                    BarInfo[barInfoIndex].barRect := barRect;
                    BarInfo[barInfoIndex].barname := self.PointParams[I].PointName;
                    BarInfo[barInfoIndex].barValueStr := trim(floattoStr( tmpdata[I]));
                    inc(barInfoIndex);
                end;
             end;
             // try drawing it here - no change
             SetPenstyle( pen, FXAxis);
             moveTo(cx,cy);
             lineTo(cx + xwidth, cy);
             if chartparams.AllowNegativeData and (datamin < 0 ) then
             begin
                  // draw zeroline at CY0
                  moveTo(cx,CY0);
                  lineTo(cx + xwidth, CY0);
             end;
             SelectClipRgn(acanvas.Handle, HRGN(nil));
             DeleteObject(chartClipRegn);
         end
         else if (chartParams.BarMode = stacked) and (FNumseries > 0) then
         begin
              chartparams.AllowNegativeData := false;
              datamax := DataStrToDouble( seriesParams[0].SeriesDataString, dataMultiplier, chartparams.AllowNegativeData )[0];
              for I := 0 to FNumseries-1 do
              begin
                   tmpdata := DataStrToDouble( seriesParams[I].SeriesDataString, dataMultiplier, chartparams.AllowNegativeData );
                   seriesTotals[I] := tmpdata[0];
                   for K := 1 to FNumberofPoints-1 do
                          seriesTotals[I] := seriesTotals[I] + tmpdata[K];
                   if seriesTotals[I] > datamax then datamax := seriesTotals[I];

              end;
              // increase bargap now before barwidth calc
              numbars := FNumSeries;
              tmpBargap := round(xscale*4*chartparams.BarGap);
              if not chartparams.Bars3D then
                 barwidth := trunc((xwidth  - (FNumseries+1)*tmpBargap ) /FNumseries)
              else
              begin
                  // adapted from the serial value with numberof points set 1 in formula
                  barwidth := trunc(-((4*1-4)*FNumseries*tmpBargap-4*xwidth+(4*FNumseries-4)*tmpBargap)/(9*sin(pi/10)+4*1*FNumseries));
              end;

              barscaler := (yheight-5)/datamax;
              for K := 0 to FNumSeries-1 do
              begin
                tmpdata := DatastrToDouble( seriesParams[K].SeriesDataString, dataMultiplier, chartparams.AllowNegativeData );
                ty := 2;
                pointsgap := 0;
                tmpx := 0.0; // sum of stacked data
                for I := 0 to FNumberOfPoints-1 do
                begin
                    brush.Color := SGColorToVCLColor(pointParams[I].Color1);
                    barht := trunc(tmpdata[I]*barscaler) + 2;// compensate for overlap
                    tmpx := tmpx + tmpdata[I];
                    barleft := cx  + tmpBarGap + K*(barwidth + tmpBarGap);
                    xaxisheight := -1;
                    barRect := rect( barleft, cy-barht-xaxisheight-ty, barleft+barwidth, cy-xaxisheight-ty);

                    if (self.FLayoutObject.barFillStyle=fsSolid) or chartparams.Bars3D then
                    begin
                           if not chartparams.Bars3D then
                              fillrect( barRect)
                           else
                              Draw3Dbar( barRect, acanvas, pi/10 );
                    end
                    else if self.FLayoutObject.barFillStyle=fsHorizGradient then
                    begin
                        GradHorizontal( acanvas, barRect, SGColorToVCLColor(pointParams[I].Color1), SGColorToVCLColor(pointParams[I].Color2) ) ;
                    end
                    else if self.FLayoutObject.barFillStyle=fsVertGradient then
                    begin
                        GradVertical( acanvas, barRect, SGColorToVCLColor(pointParams[I].Color1), SGColorToVCLColor(pointParams[I].Color2) ) ;
                    end;

                    ty := ty + barht - 2;  // adjust ???
                    setPenStyle( pen, FBarBorder);
                    if pen.Style <> psClear then
                          DrawInnerFrame( acanvas, barRect);
                end;
                SelectClipRgn(acanvas.Handle, HRGN(nil));
                DeleteObject(chartClipRegn);

                //  put data values above bar
                if chartparams.ShowData then
                begin
                    brush.Style := bsClear;
                    barht := trunc(tmpx*barscaler);
                    ty := cy - barht - textheight('0') - 1;

                    tmptext := trim(floattoStr( tmpx));
                    if assigned(self.FOnDisplayChartVal) then
                                  FOnDisplayChartVal( self, tmptext, K, barleft, barwidth, barht, newValstr);
                    if trim(newValstr) <> '' then
                                 tmptext :=  newValstr;
                    tx :=  barrect.Left + (( barwidth - textwidth(tmptext) ) div 2);

                    if chartparams.Bars3D then
                    begin
                          ty := ty - trunc(sin(pi/10)*barrect.width/2);
                          tx := tx + (barwidth div 3)
                    end;
                    textout( tx,ty, tmptext);
                end;

              end;
             // try drawing it here - no change
             SetPenstyle( pen, FXAxis);
             moveTo(cx,cy);
             lineTo(cx + xwidth, cy);
         end;

         // Title
         acanvas.Font.Size := titleFontsize;;

         setBkMode( acanvas.Handle, winapi.windows.TRANSPARENT);
         if trim(FCharttitle) <> '' then
         begin
           vheight := round(yscale*margins.Top);
           vwidth := scalewidth;
           txtwidth := acanvas.TextWidth( FChartTitle);
           tx := (vwidth-txtwidth) div 2;
           tx := tx  + outrect.Left;
           if trim(FChartSubtitle) <> ''  then
              ty := outrect.Top + (vheight - 2 * TextHeight('M')) div 2  // space for 2 lines
           else
              ty := outrect.Top + (vheight - TextHeight('M')) div 2; // space for 1 line

           titleRect := Rect( tx, ty, tx + txtwidth, ty + vheight);

           TAFlags := TA_Top + TA_NoUpdateCP;
           SetTextAlign(aCanvas.Handle, TA_Left + TAFlags);
           acanvas.TextRect( titlerect, FChartTitle, []);

           if trim(FChartSubtitle) <> ''  then
           begin
               vheight := acanvas.TextHeight('M') + 5;
               ty := ty + vheight;
               acanvas.Font.Size := trunc(titleFontsize*0.80);
               txtwidth := TextWidth( FChartSubTitle);
               tx := (vwidth-txtwidth) div 2 + xpos;
               textout(tx,ty, FChartSubtitle);
           end;
         end;
         if chartparams.ShowSeriesNames then
         begin
             // series names along x axis
             vheight := font.Size;
             acanvas.Font.Size := trunc(titleFontsize*0.80);
             if chartparams.BarMode=TSGBarmode.serial then
             begin
                 vwidth := FNumberofPoints*(barwidth+tmpBarGap) + pointsgap;
                 for I := 0 to fNumSeries-1 do
                 begin
                   if I = FseriesParams.Count then break;
                   tmptext := FseriesParams[I].SeriesName;
                   if trim(tmptext) = '' then continue;

                   if datamultiplier <> 1 then
                       tmptext := tmptext + ' ( scaled by ' +inttostr( datamultiplier) + ' )';
                   tx := cx + pointsgap + I*vwidth + ((vwidth-textWidth(tmptext)-pointsgap) div 2);
                   vheight := round(yscale*innermargins.Bottom);
                   if I > (maxRowseries-1) then
                   begin
                           cy := innerrect.Bottom - innermargins.Bottom ;
                           tx := cx + pointsgap + (I-maxRowseries)*vwidth + ((vwidth-textWidth(tmptext)-pointsgap) div 2);
                   end
                   else
                           cy := innerrect.Bottom - round(yscale*innermargins.Bottom);

                   ty := cy + (vheight - TextHeight('MQ')) div 2;
                   textout(tx,ty, tmptext);
                 end;
             end
             else if chartparams.BarMode=TSGBarmode.stacked then
             begin
                   tmpBargap := round(xscale*4*chartparams.BarGap);
                   if not chartparams.Bars3D then
                     barwidth := trunc((xwidth  - (FNumseries+1)*tmpBargap ) /FNumseries)
                   else
                     barwidth := trunc((xwidth  - ( FNumseries*tmpbargap)- tmpbargap)/(0.5*(2+sin(pi/10))*FNumseries));
                   for K := 0 to FNumSeries-1 do
                   begin
                       barleft := cx  + tmpBarGap + K*(barwidth + tmpBarGap);
                       tmptext := FseriesParams[K].SeriesName;
                       tx := barleft + (barwidth-textwidth(tmptext)) div 2;
                       ty := cy + (round(yscale*innermargins.Bottom) - TextHeight('MQ')) div 2;
                       textout(tx,ty, tmptext);
                   end;
             end;
         end;

         // make a rotated font for y-axis
         if trim(FYLegend) <> '' then
         begin
             degree := 900;
             GetObject(aCanvas.Font.Handle, SizeOf(aLogFont), @aLogFont);
             aLogFont.lfOrientation := Degree;
             aLogFont.lfEscapement := Degree;
             OldFont := SelectObject(aCanvas.Handle, CreateFontIndirect(aLogFont));
             for I := 0 to drawrepeat do
             begin
                 txtwidth := TextWidth(FYLegend);
                 if xscale > 1.0 then
                      tx := round(xscale*margins.left + 50) + outrect.Left
                 else
                      tx := margins.left + 10 + outrect.Left;
                 if (i = 0 ) then
                 begin
                     if drawRepeat = 0 then
                           ty := cy - ((yaxisheight-txtwidth) div 2 )
                     else
                     begin
                          ty := innerrect.Bottom - innermargins.Bottom;
                     end;
                 end
                 else // i = 1
                 begin
                     ty := round(yscale*(innerrect.Bottom - innermargins.Bottom));
                 end;
                 textout(tx, ty, FYLegend);
             end;
             DeleteObject(SelectObject(aCanvas.Handle, OldFont));
         end;
         // make a series key
         //if xscale > 1.0 then  exit;
         keybox := 20;
         keygap := 4;
         aCanvas.Font.Size := trunc( 0.80*titlefontsize);
         if FKeyParams.KeyPosition <> TKeyPosition.NoKey  then
         begin
            maxtextlen := 0;
            sumtextlen := 0;
            for I := 0 to FNumberofPoints -1  do
            begin
                if I >= FPointParams.Count then
                begin
                     seriesTextLengths[I] := 0;
                     continue;
                end;
                tmptext := trim(FPointParams[I].pointName);
                if Length(tmptext) = 0 then
                          seriesTextLengths[I] := 0
                else
                begin
                     tx := acanvas.TextWidth(tmptext);
                     seriesTextLengths[I] := tx;
                     sumtextlen := sumtextlen + tx;
                     if tx > maxtextlen then maxtextlen := tx;
                end;
            end;
            if (FKeyParams.KeyPosition=TKeyPosition.AtBottom) or (FKeyParams.KeyPosition=TKeyPosition.AtTop) then
            begin
                 //FKeyParams.KeyStyle := TKeyStyle.Horiz;
                 // we need about 1.5 * font height
                 vheight := trunc(yscale*titleFontSize * 2.0);
                 keywidth := sumTextlen + (FNumberofpoints)*round(xscale*(keybox + keyGap)); // 10 ?
                 keyheight := vheight;
            end
            else
            begin
                 //FKeyParams.KeyStyle := TKeyStyle.Vertical;
                 keyheight := (FNumSeries+1)*trunc(aCanvas.Font.Size*1.5);
                 keywidth := maxtextlen + round(xscale*(keybox + keygap));
            end;

            if FKeyParams.KeyPosition=TKeyPosition.AtBottom then
            begin
                 tx := xpos + (scalewidth - keywidth) div 2;
                 ty := ypos + scaleheight - ( round(yscale*margins.Bottom) -keyheight) div 2;
                 DrawHorizontalKey( acanvas, tx, ty, keywidth, keyheight, xscale);
                 //rectangle( tx, ty, tx + keywidth, ty - keyheight);
            end
            //******************************************************
            else  if FKeyParams.KeyPosition=TKeyPosition.AtLeft then
            begin
                 savedMarginLeft := margins.Left;
                 margins.Left := keywidth  + 20;
                 tx := xpos + round(xscale*(margins.Left-keywidth) / 2);
                 ty := ypos + round(yscale*margins.Top);
                 DrawVerticalKey( acanvas, tx, ty, keywidth, keyheight, xscale);
                 margins.Left := savedMarginLeft;
                 //rectangle( tx, ty, tx + keyheight, ty + keywidth );
            end
            else  if FKeyParams.KeyPosition=TKeyPosition.AtRight then
            begin
                 tx := xpos + scalewidth - round(xscale*(margins.right - 5));
                 ty := ypos + round(yscale*margins.Top);
                 DrawVerticalKey( acanvas, tx, ty, keywidth, keyheight, xscale);
                 //rectangle( tx, ty, tx + keyheight, ty + keywidth );
            end

         end;// drawing key

         //if xscale > 1 then exit;

         // y-axis ticks
         if self.dataInSeconds and false then
         begin
               numticks := -1;
               timeAxisdivisor[0] := 1;
               timeAxisdivisor[1] := 15;
               timeAxisdivisor[2] := 30;
               timeAxisdivisor[3] := 60;
               timeAxisdivisor[4] := 60*5;
               timeAxisdivisor[5] := 60*15;
               timeAxisdivisor[6] := 60*30;
               timeAxisdivisor[7] := 60*60;
               timeAxisdivisor[8] := 60*60*2;
               timeAxisdivisor[9] := 60*60*5;
               timeAxisdivisor[10] := 60*60*12;
               timeAxisdivisor[11] := 60*60*24;
               tickDeltaSecs := 5;
               for I := 0 to 11 do
               begin
                 timeTicks[i] :=  trunc(datamax/timeAxisdivisor[i]);
                 if (timeTicks[i] <= 20) and (timeTicks[i] >= 8) or (i=11) then
                 begin
                       tickDeltaSecs := timeAxisdivisor[i];
                       numTicks := timeticks[i];
                       break;
                 end
                 else if timeticks[i] = 0 then
                 begin
                       tickDeltaSecs := timeAxisdivisor[i-1];
                       numTicks := timeticks[i-1];
                       if (numticks < 2) and (i>1) then
                       begin
                         tickDeltaSecs := timeAxisdivisor[i-2];
                         numTicks := timeticks[i-2];
                       end;
                       break;
                 end;
               end;
               if numticks >= 14 then
               begin
                    if tickDeltaSecs = 5 then
                       tickDeltaSecs := 15
                    else if tickDeltaSecs = 60*5 then
                        tickDeltaSecs := 60*15
                    else
                       tickDeltaSecs := 2*tickDeltaSecs;
               end;
               setPenStyle( pen, lineXaxis);
               //cy := innerRect.Bottom - finnerMargins.Bottom ;// y-axis bottom
               font.color := self.Font.Color;
               font.Size := trunc(0.6*titlefontsize);
               tickdy := tickDeltaSecs*barscaler;
               xpos := outrect.Left;
               ypos := outrect.Top;
               for I := 1  to 20 do
               begin
                      cy := innerRect.Bottom - finnerMargins.Bottom ;// y-axis bottom
                      ty := cy - round(I*tickDeltaSecs*barscaler);
                      if ty < (ypos + margins.Top + 4 ) then
                                        break;
                      canvas.MoveTo(xpos + cx - 4, ty);
                      canvas.LineTo(xpos + cx + 3, ty);
                      canvas.MoveTo(xpos + cx , cy); // extend y axis
                      canvas.LineTo(xpos + cx , ty);
                      if chartParams.ShowYAxisValues then
                      begin
                          //tmptext := inttostr( round(I*ytickdelta/tickValueMultiplier ));
                          tmptext := inttostr( I * tickDeltaSecs);
                          if assigned(OnDisplayTickval) then
                                                OnDisplayTickval( self, tmptext, newValstr);
                          if trim(newValstr) <> '' then
                                            tmptext :=  newValstr;
                          textout(xpos+cx -5 - textwidth(tmptext), cy - round(I*tickdy), tmptext );
                      end;
               end;
         end
         else
         begin
            // new decimal code
               timeAxisdivisor[0] := 1;
               timeAxisdivisor[1] := 5;
               timeAxisdivisor[2] := 10;
               decimalScaler := 0.1;
               numticks := -1;
               tickDeltaSecs := 5;
               for n := 0 to 14 do
               begin
                   decimalScaler := decimalScaler * 10.0;
                   for I := 0 to 2 do
                   begin
                     timeTicks[i] :=  trunc(datamax/(decimalScaler*timeAxisdivisor[i]));
                     if (timeTicks[i] <= 20) and (timeTicks[i] >= 4) then
                     begin
                           tickDeltaSecs := round(decimalScaler*timeAxisdivisor[i]);
                           numTicks := timeticks[i];
                           break;
                     end
                     else if timeticks[i] = 0 then
                     begin
                           tickDeltaSecs := timeAxisdivisor[i-1];
                           numTicks := timeticks[i-1];
                           if (numticks < 2) and (i>1) then
                           begin
                             tickDeltaSecs := timeAxisdivisor[i-2];
                             numTicks := timeticks[i-2];
                           end;
                           break;
                     end;
                   end;
                   if numTicks<>-1 then break;
               end;
               // look at the pixel gap between ticks. if gap < fontheight*1.5 then
               if (numticks >= 12)  then
               begin
                     tickDeltaSecs := 2*tickDeltaSecs;
                     if numTicks > 2  then
                             numTicks := numTicks div 2;
               end;
               font.Size := trunc(0.6*titlefontsize);
               while  (tickDeltaSecs*barscaler < (acanvas.TextHeight('0'))) and (numTicks > 1) do
               begin
                     tickDeltaSecs := 2*tickDeltaSecs;
                     if numTicks >= 2  then
                             numTicks := numTicks div 2;
               end;
               setPenStyle( pen, FYAxis);
               font.color := self.Font.Color;// ????
               tickdy := tickDeltaSecs*barscaler;
               if numTicks < 1 then
               begin
                    textout( xpos + cx -35, ypos + cy - 24, 'No ticks' );
                    exit;
               end;

               //cy := innerRect.Bottom - round(yscale*finnerMargins.Bottom) ;// y-axis bottom
               cy := CY0;
               cy64 := cy;
               prevty := cy;
               for I := 1  to numTicks + 1 do
               begin
                      ydisp := I*tickDeltaSecs*barscaler;
                      ty := trunc(cy64 - ydisp);
                      if inDesigner or (tag = 40401) then
                      begin
                        canvas.MoveTo(xpos + cx - 4, ty);
                        canvas.LineTo(xpos + cx + 3, ty);
                        canvas.MoveTo(xpos + cx , cy); // extend y axis
                        canvas.LineTo(xpos + cx , ty);
                      end
                      else
                      begin
                        tmpgap := round(xscale*(margins.Left + innermargins.Left ));
                        //  extend y axis. not exactly on y-axis for scale > 1
                        if xscale > 1.0 then
                        begin
                            acanvas.MoveTo(xpos + tmpgap-2, prevty+1);
                            acanvas.LineTo(xpos + tmpgap-2, ty);
                        end
                        else
                         begin
                            acanvas.MoveTo(xpos + tmpgap, cy);
                            acanvas.LineTo(xpos + tmpgap, ty);
                        end;
                        // TICKS
                        acanvas.MoveTo(xpos + tmpgap - round(xscale*3), ty);
                        acanvas.LineTo(xpos + tmpgap + round(xscale*3), ty);
                      end;

                      if chartParams.ShowYAxisValues then
                      begin
                          tmptext := inttostr( I * tickDeltaSecs);
                          //tmptext := inttostr( I * tickDeltaSecs) + ' (' + floattostr(decimalScaler) + ')';
                          if assigned(OnDisplayTickval) then
                                                OnDisplayTickval( self, tmptext, newValstr);
                          if trim(newValstr) <> '' then
                                            tmptext :=  newValstr;
                          if inDesigner or (tag = 40401) then
                              textout(xpos + cx - 5 - textwidth(tmptext), ypos + ty, tmptext )
                          else
                              acanvas.textout(xpos + tmpgap - round(xscale*5) - textwidth(tmptext), ty, tmptext );
                      end;

                      // look ahead and stop if ty is too high
                      prevty := ty;
                      ydisp := (I*tickDeltaSecs*barscaler) + tickDeltaSecs*barscaler;
                      ty := trunc(cy64 - ydisp);
                      if ty > cy then break;
                      if ty < (ypos + round(yscale*margins.Top+ 4 ) ) then
                                        break;
               end;// positive ticks
               // negative ticks
               if datamin < 0 then
               begin
                   ty := CY0;
                   tmpcy := outrect.Bottom - trunc( yscale *(innermargins.Bottom + margins.Bottom));
                   I := 0;
                   // draw the lower bit of the y-axis from CY0 to cy
                   if inDesigner or (tag = 40401) then
                   begin
                        // this fails
                        acanvas.MoveTo(xpos + cx , tmpcy);
                        acanvas.LineTo(xpos + cx , CY0);
                   end
                   else
                   begin
                       acanvas.MoveTo(xpos + tmpgap, tmpcy);
                       acanvas.LineTo(xpos + tmpgap, CY0);
                   end;

                   while (ty < tmpcy) and (I< 50) do
                   begin
                          ydisp := I*tickDeltaSecs*barscaler;
                          ty := trunc(cy64 + ydisp);
                          if inDesigner or (tag = 40401) then
                          begin
                            // this works
                            acanvas.MoveTo(xpos + cx - 4, ty);
                            acanvas.LineTo(xpos + cx + 3, ty);
                          end
                          else
                          begin
                            tmpgap := round(xscale*(margins.Left + innermargins.Left ));
                            // TICKS
                            acanvas.MoveTo(xpos + tmpgap - round(xscale*3), ty);
                            acanvas.LineTo(xpos + tmpgap + round(xscale*3), ty);
                          end;

                          if chartParams.ShowYAxisValues  then
                          begin
                              tmptext := inttostr( -I * tickDeltaSecs);
                              //tmptext := inttostr( I * tickDeltaSecs) + ' (' + floattostr(decimalScaler) + ')';
                              if assigned(OnDisplayTickval) then
                                                    OnDisplayTickval( self, tmptext, newValstr);
                              if trim(newValstr) <> '' then
                                                tmptext :=  newValstr;
                              if inDesigner or (tag = 40401) then
                                  textout(xpos + cx - 5 - textwidth(tmptext), ypos + ty, tmptext )
                              else
                                  acanvas.textout(xpos + tmpgap - round(xscale*5) - textwidth(tmptext), ty, tmptext );
                          end;

                          // look ahead and stop if ty is too low on the page
                          prevty := ty;
                          ydisp := (I+1)*tickDeltaSecs*barscaler;
                          ty := trunc(cy64 + ydisp);
                          if ty > tmpcy then
                                    break;
                          inc(I);
                  end;// negative ticks
               end;
         end;

     end;// with aCanvas
     finally
       FPicture.Free;
       FBusyRendering := false;
     end;
end;

procedure TQRExpBarChart.Paint ;
begin
  inherited Paint;
  with inherited canvas do
  begin
    if (csDesigning in componentState) or (tag = 40401) then
    begin
       RenderBarchart(canvas, 0, 0);
    end;
  end;
end;

procedure TQRExpBarChart.getDataMinMax;
var
   J,K, n1 : integer;
   n1x : double;
   tmpd : TSGSeriesData;
begin
     datamax := 0;
     datamin := 0;
     if FNumSeries = 0 then exit;
     tmpd := DataStrToDouble( seriesParams[0].SeriesDataString, 1.0, chartparams.AllowNegativeData);
     datamax := tmpd[0];
     datamin := datamax;
     for J := 0 to numSeries-1 do
     begin
       tmpd := DataStrToDouble( seriesParams[J].SeriesDataString, 1.0, chartparams.AllowNegativeData);
       for K := 0 to numberOfPoints-1 do
       begin
           if not chartparams.AllowNegativeData then
                   if tmpd[K]<0 then tmpd[K] := 0;
           if tmpd[K] > datamax then  datamax := tmpd[K];
           if tmpd[K] < datamin then  datamin := tmpd[K];
       end;
     end;
     if datamax = 0 then  exit;

     // transform all data so the range is at least 10
     dataMultiplier := 1;
     //if datamax < 10 then
     if datamax < 1 then
     begin
          n1 := trunc(log10(datamax));
          n1x := 2.0 - n1;
          dataMultiplier := round(power(10.0,n1x));
          datamax := dataMultiplier * datamax;
     end;
end;

procedure DecodeLineStyle( invalue : string; out lcol : TColor; out lw : integer; out ps : TPenstyle);
var
    bits : TStringlist;
begin
     // [color, width, style]
     lcol := 0;
     lw := 1;
     ps := TPenstyle.psSolid;
     if  Length(invalue) < 2 then exit;
     bits := TStringlist.Create;
     try
       invalue := copy(invalue, 2, Length(invalue)-2);
       splitstring(invalue,',',bits);
       if bits.Count < 3 then exit;

       lcol := strtoint(bits[0]);
       lw := strtoint(bits[1]);
       ps := translatePenStylestr(bits[2]);
     finally
       bits.Free;
     end;

end;

procedure DrawInnerFrame( tc : TCanvas; frect : TRect);
var
   pw : integer;
   lrect : TRect;
   bcolor : TColor;
begin
     // must have rect top < rect bottom
     if frect.Top > frect.bottom then
     begin
         // swap them
         pw := frect.Top;
         frect.Top := frect.Bottom;
         frect.Bottom := pw;
     end;
     if frect.Left > frect.Right then
     begin
         // swap them
         pw := frect.Right;
         frect.Right := frect.Left;
         frect.Left:= pw;
     end;

     pw := tc.Pen.width;
     bcolor := tc.Brush.Color;
     tc.Brush.Color := tc.Pen.Color;
     // horizontals
     lrect.Left := frect.Left;
     lrect.Right := frect.Right;
     // top horiz
     lrect.Top := frect.Top;
     lrect.Bottom := lrect.Top + pw;
     tc.FillRect(lrect);
     // bottom horiz
     lrect.Bottom := frect.Bottom;
     lrect.Top := lrect.Bottom - pw;
     tc.FillRect(lrect);
     // verticals
     lrect.top := frect.top;
     lrect.bottom := frect.bottom;
     // left horiz
     lrect.left := frect.Left;
     lrect.right := lrect.left + pw;
     tc.FillRect(lrect);
     // right vert
     lrect.left := frect.right - pw;
     lrect.right := frect.right;
     tc.FillRect(lrect);
     tc.Brush.Color := bcolor;
end;



function translatePenStylestr( str : string) : TPenstyle;
begin
      if str='psSolid' then
         result := TPenstyle.psSolid
      else if str='psClear' then
         result := TPenstyle.psClear
      else if str='psDot' then
         result := TPenstyle.psDot
      else if str='psDash' then
         result := TPenstyle.psDash
      else
         result := TPenstyle.psSolid;
end;

procedure SplitString( source, token : string; dest : TStrings );
var
   k : integer;
   tc : char;
   tstr : string;
begin
   dest.Clear;
   tc := token[1];
   k := 1;
   tstr := '';
   while k <= length(source) do
   begin
        if (source[k] = tc) then
        begin
            tstr := trim(tstr);
            if tstr <> '' then
                dest.Add( tstr);
            tstr := '';
        end
        else
           tstr := tstr + source[k];
        inc(k);
   end;
   if trim(tstr) <> '' then
       dest.add( trim(tstr) );
end;



end.
