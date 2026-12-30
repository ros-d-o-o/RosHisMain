unit SGLineGraph;
{----------------------------------------------------------------------------
 11/07/2019 Cleaned up memory leaks
----------------------------------------------------------------------------}
interface
uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons,  Vcl.ExtCtrls , SGConsts, SGArrayProperties,
  quickrpt, system.UITypes, sggraphprops;

type

  TBarGraphDispValEvent = procedure( sender : TObject; valStr : string; barNum, barLeft, barWidth, barHeight : integer; out NewValstr : string ) of Object;
  TBarGraphDispTickValEvent = procedure( sender : TObject; valStr : string; out NewValstr : string ) of Object;

  TQRLineGraph = class(TQRPrintable)
  protected
     FNumberOfPoints : integer;
     FOuterBorder : TSGLinestyle;
     FInnerBorder : TSGLinestyle;
     FXaxis : TSGLinestyle;
     FYaxis : TSGLinestyle;
     FGrid : TSGLinestyle;
     FMarginLeft : integer;
     FMarginRight : integer;
     FMarginTop : integer;
     FMarginBottom : integer;
     FInnerMargins : TMargins;
     FBusyRendering : boolean;
     FChartImageFile : string;
     FGraphTitle : string;
     FGraphSubTitle : string;
     FXLegend : string;
     FYLegend : string;
     FFont : TFont;
     FNumSeries : integer;
     FOnDisplayChartVal : TBarGraphDispValEvent;
     FOnDisplayTickVal : TBarGraphDispTickValEvent;
     FMaxYTicks : integer;
     FMaxXTicks : integer;

     FGraphParams : TSGGraphPropsObj;

     FSeriesParams : TSGGraphSeriesList;

     FKeyParams : TSGKeyPropertyObj;

     procedure setKeyParams( AValue : TSGKeyPropertyObj );
     procedure setSeriesParams( AValue : TSGGraphSeriesList );
     procedure setMaxYTicks( value : integer );
     procedure setMaxXTicks( value : integer );

     procedure setCharttitle( value : string );
     procedure setChartSubtitle( value : string );
     procedure setYlegend( value : string );
     procedure setXlegend( value : string );
     procedure setOuterBorder( value : TSGLinestyle);
     procedure setInnerBorder( value : TSGLinestyle);
     procedure setFXaxis( value : TSGLinestyle);
     procedure setFYaxis( value : TSGLinestyle);
     procedure setFGrid( value : TSGLinestyle);
     procedure setFNumberOfPoints( value : integer);
     procedure setNumSeries( value : integer);
     procedure setInnerMargins( value : TMargins);
     procedure setLayoutObject( value : TSGGraphPropsObj);
     procedure setFont( value : TFont);
     procedure Paint ; override;
  private
     ydatamax, ydatamin : double;
     xdatamax, xdatamin, xdmoffset : double;
     firstTickValue : double;
     YDataScaler : double;
     skipticks : integer;
     dataMultiplier, maxtextlen, sumtextlen : integer;
     innerRect : TRect;
     seriesTextLengths : array[0..MAXBARSERIES] of integer;
     CY0, titleFontsize, ytickmax, ytickmin : integer;
     chartClipRegn : HRGN;
     procedure getDataMinMax;
     procedure DrawHorizontalKey( acanvas : TCanvas; xpos, ypos, kwidth, kheight : integer; pscale : double);
     procedure DrawVerticalKey( acanvas : TCanvas; xpos, ypos, kwidth, kheight : integer; pscale : double);
  public
     dataInSeconds : boolean;
     constructor Create(owner : TComponent); override;
     destructor Destroy ; override;
     procedure AddSeries( value : TSGSeriesData); overload;
     procedure AddSeries( sindex : integer; sname, xdataStr, ydatastr : string);overload;
     procedure AddPoint( pindex : integer; pname : string; pcol1, pcol2 : TSGColor);
     procedure SetPenstyle( apen : TPen; stylestr : TSGLinestyle);
     procedure RenderGraph( acanvas : TCanvas; xpos, ypos : integer);
     procedure Print(OfsX, OfsY : integer); override;
  published
     property Font : TFont read FFont write setFont;
     property NumberOfPoints : integer read FNumberOfPoints write setFNumberOfPoints;
     property NumSeries : integer read FNumSeries write setNumSeries;
     property MaxYTicks : integer read FMaxYTicks write setMaxYTicks;
     property MaxXTicks : integer read FMaxXTicks write setMaxXTicks;
     property LineInnerBorder : TSGLinestyle read FInnerBorder write setInnerBorder;
     property LineOuterBorder : TSGLinestyle read FOuterBorder write setOuterBorder;
     property LineXaxis : TSGLinestyle read FXaxis write setFXaxis;
     property LineYaxis : TSGLinestyle read FYaxis write setFYaxis;
     property LineGrid : TSGLinestyle read FGrid write setFGrid;
     property InnerMargins : TMargins read FInnerMargins write setInnerMargins;
     property GraphTitle : string read FGraphTitle write setCharttitle;
     property GraphSubTitle : string read FGraphSubTitle write setChartSubTitle;
     property YLegend : string read FYLegend write setYLegend;
     property XLegend : string read FXLegend write setXLegend;
     property ChartImageFile : string read FChartImageFile write FChartImageFile;
     property OnDisplayChartVal : TBarGraphDispValEvent read FOnDisplayChartVal write FOnDisplayChartVal;
     property OnDisplayTickVal : TBarGraphDispTickValEvent read FOnDisplayTickVal write FOnDisplayTickVal;
     property Align;

     property SeriesParams : TSGGraphSeriesList  read FSeriesParams write FSeriesParams;

     property GraphParams : TSGGraphPropsObj  read FGraphParams write FGraphParams;

     property KeyParams : TSGKeyPropertyObj read FKeyParams  write setKeyParams;

     property OnMouseDown;
     property OnMouseMove;

end;

 var
  tmpx, tickdy : double;
  tmpi, tmpi2  : integer;
  function translatePenStylestr( str : string) : TPenstyle;
  procedure DecodeLineStyle( invalue : string; out lcol : TColor; out lw : integer; out ps : TPenstyle);
  procedure SplitString( source, token : string; dest : TStrings );
  function DataStrToDouble( ds : string; datamult : double; allowNegs : boolean; out NumPoints : integer ) : TSGSeriesData;
  procedure DrawInnerFrame( tc : TCanvas; frect : TRect);

implementation
uses math, sgutils, qrctrls, qrprntr;

constructor TQRLineGraph.Create(owner : TComponent);
var
     n, nump: integer;
     sparam : TSGGraphSeries;
     tmplist, temp2 : TStringlist;
     pointsColorsArray : array[0..MAXBARPOINTS-1] of TColor;
     function randSeries( N : integer ) : string;
     var
        k : integer;
     begin
       result := '';
       for k :=  1 to N do
            result := result + inttostr( k*10)
     end;

begin
     inherited Create(Owner);
     FMaxYTicks := 6;
     FMaxXTicks := 8;
     FInnerMargins := TMargins.Create(self);
     FOuterBorder := '[0,1,psSolid]';
     FInnerBorder := '[0,1,psSolid]';
     FXaxis := '[0,1,psSolid]';
     FYaxis := '[0,1,psSolid]';
     FGrid := '[0,1,psSolid]';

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

     FGraphParams := TSGGraphPropsObj.Create(self);
     FGraphParams.innerBGColor1 := '$FFFFFF';
     //FLayoutObject.NumSeries := 2;

     FKeyParams := TSGKeyPropertyObj.Create(self);
     FKeyParams.KeyBackGround := '$C0C0C0';
     FKeyParams.KeyBorder := '[0,1,psSolid]';
     FKeyParams.KeyTextColor := clNavy;

     pointsColorsArray[0] := 15583374;
     pointsColorsArray[1] := 5754702;
     pointsColorsArray[2] := 9804031;
     pointsColorsArray[3] := 6675417;
     pointsColorsArray[4] := 13212571;
     pointsColorsArray[5] := 16745665;
     pointsColorsArray[6] := 4633873;
     pointsColorsArray[7] := 11467822;
     pointsColorsArray[8] := 11844622;
     pointsColorsArray[9] := 9151431;

     tmplist := TStringlist.Create;
     tmplist.Add('75,16,49,8,13,51,3,83,19,37');
     tmplist.Add('67,69,30,88,35,64,37,52,39,25');
     tmplist.Add('55,53,13,73,60,73,88,14,16,62');
     tmplist.Add('88,75,8,56,60,58,6,81,11,51');
     tmplist.Add('31,53,81,21,71,62,46,40,69,31');
     tmplist.Add('24,7,19,44,19,84,49,40,56,69');
     tmplist.Add('4,27,17,21,14,65,42,69,36,69');
     tmplist.Add('22,3,36,67,5,79,17,13,41,69');
     tmplist.Add('22,3,36,67,5,79,17,13,41,69');
     tmplist.Add('57,5,26,2,35,18,20,2,26,72');
     tmplist.Add('40,88,59,9,22,8,68,87,58,33');
     tmplist.Add('24,7,19,44,19,84,49,40,56,69');

     temp2 := TStringlist.Create;
     temp2.Add('10,16,25,29,33,48,53,60,70,80');
     temp2.Add('11,15,23,32,38,50,57,62,70,82');
     temp2.Add('55,53,13,73,60,73,88,14,16,62');
     temp2.Add('88,75,8,56,60,58,6,81,11,51');
     temp2.Add('31,53,81,21,71,62,46,40,69,31');
     temp2.Add('24,7,19,44,19,84,49,40,56,69');
     temp2.Add('4,27,17,21,14,65,42,69,36,69');
     temp2.Add('22,3,36,67,5,79,17,13,41,69');
     temp2.Add('22,3,36,67,5,79,17,13,41,69');
     temp2.Add('57,5,26,2,35,18,20,2,26,72');
     temp2.Add('40,88,59,9,22,8,68,87,58,33');
     temp2.Add('24,7,19,44,19,84,49,40,56,69');

     FSeriesParams := TSGGraphSeriesList.Create(self);
     for n := 0 to MAXBARSERIES-1 do
     begin
         sparam := FSeriesParams.Add;
         //sparam.Linestyle := '[ $' + inttoHex( pointsColorsArray[n], 6)+ ', 1, psSolid]';
         sparam.Pointstyle := TSGPointstyle.sqrMedium;
         sparam.Penstyle := psSolid;
         sparam.Penwidth := 1;
         sparam.Pencolor := '$' + inttoHex( pointsColorsArray[n], 6);
         sparam.SeriesName := 'Series '+ inttostr(n+1);
         sparam.SeriesYDataString := tmplist[n];
         sparam.seriesYData := DatastrToDouble(tmplist[n], 1.0, false, nump);
         sparam.SeriesXDataString := temp2[n];
         sparam.seriesXData := DatastrToDouble(tmplist[n+1], 1.0, false, nump);
     end;
     FNumberOfPoints := nump;
     temp2.Free;
     tmplist.Free;
end;

destructor TQRLineGraph.Destroy ;
begin
    FSeriesParams.Free;
    FKeyParams.Free;
    FGraphParams.Free;
    FFont.Free;
    FInnerMargins.Free;
    inherited Destroy;
end;

procedure TQRLineGraph.Print(OfsX, OfsY : integer);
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

           RenderGraph( cbm.Canvas, 0, 0 );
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
           RenderGraph(qrprinter.Canvas, QRPrinter.XPos(OfsX + Size.Left), QRPrinter.YPos(ofsy + Size.Top));
end;

procedure TQRLineGraph.setMaxYTicks( value : integer );
begin
      if value > 1 then
             FMaxYTicks := value;
      invalidate;
end;

procedure TQRLineGraph.setMaxXTicks( value : integer );
begin
      if value > 1 then
             FMaxXTicks := value;
      invalidate;
end;

procedure TQRLineGraph.SetKeyParams(AValue: TSGKeyPropertyObj);
begin
     FKeyParams.Assign(AValue);
end;

procedure TQRLineGraph.SetSeriesParams(AValue: TSGGraphSeriesList);
begin
     FSeriesParams.Assign(AValue);
end;


procedure TQRLineGraph.setLayoutObject( value : TSGGraphPropsObj);
begin
     FSeriesParams.Assign( value);
     invalidate;
end;

procedure TQRLineGraph.setFont( value : TFont);
begin
     FFont.Assign(value);
     invalidate;
end;

procedure TQRLineGraph.setCharttitle( value : string);
begin
     FGraphTitle := value;
     invalidate;
end;

procedure TQRLineGraph.setChartSubtitle( value : string);
begin
     FGraphSubTitle := value;
     invalidate;
end;

procedure TQRLineGraph.setXLegend( value : string);
begin
     FXLegend := value;
     invalidate;
end;

procedure TQRLineGraph.setYLegend( value : string);
begin
     FYLegend := value;
     invalidate;
end;

procedure TQRLineGraph.setInnerMargins( value : TMargins);
begin
     FInnerMargins := value;
     invalidate;
end;

// end new

procedure TQRLineGraph.setFYAxis( value : TSGLinestyle);
begin
     FYAxis := value;
     invalidate;
end;

procedure TQRLineGraph.setFGrid( value : TSGLinestyle);
begin
     FGrid := value;
     invalidate;
end;

procedure TQRLineGraph.setFXAxis( value : TSGLinestyle);
begin
     FXAxis := value;
     invalidate;
end;

procedure TQRLineGraph.setInnerBorder( value : TSGLinestyle);
begin
     FInnerBorder := value;
     invalidate;
end;

procedure TQRLineGraph.setFNumberOfPoints( value : integer);
begin
     if value <= MAXBARPOINTS then
     begin
         FNumberOfPoints := value;
         invalidate;
     end;
end;

procedure TQRLineGraph.setNumSeries( value : integer);
begin
   if ( value <= MAXBARSERIES ) then
   begin
     FNumSeries := value;
     invalidate;
   end;
end;

procedure TQRLineGraph.setOuterBorder( value : TSGLinestyle);
begin
     FOuterBorder := value;
     invalidate;
end;


procedure  TQRLineGraph.SetPenstyle(apen: TPen; stylestr: TSGLinestyle);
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

procedure TQRLineGraph.AddSeries( value : TSGSeriesData);
begin
   //
end;

function DataStrToDouble( ds : string; datamult : double; allowNegs : boolean; out NumPoints : integer ) : TSGSeriesData;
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
     numpoints := bits.Count;
     for I := 0 to bits.Count-1 do
     begin
        try
           if I >= MAXBARSERIES then break;
           //result[I] := datamult*strtofloat(bits[I], formset);
           result[I] := datamult*strtofloat(bits[I]);
           if not allowNegs then
                  if result[I] < 0 then
                         result[I] :=0;
        except
           result[I] := 0.0;
        end;
     end;
     bits.Free;
end;

procedure TQRLineGraph.AddPoint( pindex : integer; pname : string; pcol1, pcol2 : TSGColor);
begin
end;

procedure TQRLineGraph.AddSeries( sindex : integer; sname, xdataStr, ydataStr : string);
var
   sdata : TSGSeriesData;
   bits : TStringlist;
   I : integer;
   formset : TFormatsettings;
begin
     formset.DecimalSeparator := '.';
     SeriesParams[sindex].SeriesName := sname;
     bits :=  TStringlist.Create;
     splitstring(xdataStr, ',', bits);
     for I := 0 to bits.Count-1 do
     begin
        sdata[I] := strtofloat(bits[I], formset);
     end;
     SeriesParams[sindex].SeriesXDataString := xdataStr;
     SeriesParams[sindex].seriesXData := sdata;

     splitstring(ydataStr, ',', bits);
     for I := 0 to bits.Count-1 do
     begin
        sdata[I] := strtofloat(bits[I], formset);
     end;
     SeriesParams[sindex].SeriesyDataString := ydataStr;
     SeriesParams[sindex].seriesyData := sdata;

     bits.Free;
end;

procedure TQRLineGraph.DrawHorizontalKey( acanvas : TCanvas; xpos, ypos, kwidth, kheight : integer; pscale : double);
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
      xp := xpos + ( boxsize div 2);
      setBKMode( acanvas.Handle, Winapi.Windows.TRANSPARENT);
      pen.Style := psSolid;
      pen.Width := 1;
      pen.Color := clBlack;
      font.Color := Keyparams.KeyTextColor;
      for I := 0 to FNumseries-1 do
      begin
           brush.Color := SGColorToVCLColor(seriesParams[I].PenColor);
           kth := (kheight - boxsize) div 2;
           //rectangle( xp, ypos + kth - kheight, xp + boxsize, ypos + kth - kheight + boxsize);
           if (seriesParams[I].PointStyle = sqrSmall) or (seriesParams[I].PointStyle = sqrMedium)
                      or (seriesParams[I].PointStyle = sqrLarge)  then
                        acanvas.fillrect( RECT( xp, ypos + kth - kheight, xp + boxsize, ypos + kth - kheight + boxsize))
           else
                        acanvas.Ellipse(RECT( xp, ypos + kth - kheight, xp + boxsize, ypos + kth - kheight + boxsize));
           brush.Style := bsClear;
           kth := (kheight-TextHeight('Q')) div 2;
           if I<numseries then
                      textout(xp + (boxsize) + round(pscale*4), ypos+kth-kheight+1, seriesParams[I].SeriesName);
           //xp := xp + seriesTextLengths[I] + 2*boxsize;
           xp := xp + seriesTextLengths[I] + round(boxsize * 1.8);
      end;
    end;
end;

procedure TQRLineGraph.DrawVerticalKey( acanvas : TCanvas; xpos, ypos, kwidth, kheight : integer; pscale : double);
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
        kheight := trunc(1.4*(FNumseries+0)*boxsize) + acanvas.TextHeight('M') div 2;
        if trim(FKeyParams.KeyTitle) <> '' then
                      kheight := kheight + (2*boxsize);
        rectangle( xpos, ypos, xpos+kwidth + boxsize, ypos+kheight);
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
      for I := 0 to FNumseries - 1 do
      begin
           brush.Style := bsSolid;
           brush.Color := SGColorToVCLColor(FSeriesparams[I].Pencolor);
           if (seriesParams[I].PointStyle = sqrSmall) or (seriesParams[I].PointStyle = sqrMedium)
                      or (seriesParams[I].PointStyle = sqrLarge)  then
                                acanvas.fillrect( RECT( xp, yp+boxsize, xp+boxsize, yp))
           else
                     acanvas.Ellipse(RECT( xp, yp+boxsize, xp+boxsize, yp));
           brush.Style := bsClear;
           setBKMode( acanvas.Handle,Winapi.Windows.TRANSPARENT);
           if I< FSeriesparams.Count then
                      textout(xp + trunc(1.6*boxsize), yp - trunc(boxsize/7.0), FSeriesparams[I].SeriesName);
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

procedure drawPoint( acanv : TCanvas; px, py : integer; pcol : TColor; pstyle : TSGPointstyle; pscale : double);
var
  r : integer;
begin
       case pstyle of
          TSGPointstyle.sqrSmall, TSGPointstyle.oSmall : r := trunc(pscale*2);
          TSGPointstyle.sqrMedium, TSGPointstyle.oMedium : r := trunc(pscale*3);
          TSGPointstyle.sqrLarge, TSGPointstyle.oLarge : r := trunc(pscale*4);
          else
             r :=  trunc(pscale*3);
       end;
       acanv.Brush.Color := pcol;
       case pstyle of
          TSGPointstyle.sqrSmall, TSGPointstyle.sqrMedium, TSGPointstyle.sqrLarge :
                     acanv.FillRect( RECT( px-r, py-r,px+r, py + r));
          TSGPointstyle.oSmall, TSGPointstyle.oMedium , TSGPointstyle.oLarge :
                     acanv.Ellipse( RECT( px-r, py-r,px+r, py + r));
       end;
end;

procedure TQRLineGraph.RenderGraph( acanvas : TCanvas; xpos, ypos : integer);
var
   pwidth, I, K, N, xwidth, yheight{,  pointsWidth, xaxisHeight} : integer;
   tx, ty, vheight, vwidth, txtwidth, numticks, tickmindiff : integer;
   cx,CX0, cy, degree, keybox, keygap, keywidth, keyheight : integer;
   tmpgap, prevty{, tmpBargap}, TAFlags, tmpcy : integer;
   vertGap, savedMarginLeft: integer;
   cy64, tickDeltaSecs : int64;
   {seriesSpace, }yaxisheight : integer;
   {numTimeUnits, }ydisp : double;
   //timeUnitsfx : string;
   {totalHeightx, tickValueMultiplier, }xdatarange, xtickscaler, xtemp, xtickdelta : double;
   Xscale, Yscale : double;
   {ytickdelta, }effectiveHeight : integer;
   tmptext, newValstr : string;
   aLogFont : TLogFont;
   OldFont: HFont;
   outrect : TRect;
   //barRect : TRect;
   titleRect : TRect;
   //tmpdata : TSGSeriesData;
   nlog : integer;
   FPicture : TPicture;
   //timeTicks : array[0..12] of int64;
   timeAxisDivisor :  array[0..12] of int64;
   //seriesTotals : array[0..MAXBARSERIES-1] of double;
   scaleWidth, scaleHeight : integer;
   xdatascaler, xaxisgap : double;
   grx, gry, dummy, tmpn: integer;
   tmpd, xtmpd : TSGSeriesData;
   printerActive, inDesigner : boolean;

begin
     if FBusyRendering then exit;
     FBusyRendering := true;
     try
        FPicture := TPicture.Create;
        getDataMinMax;
        if xdatamax = 0 then xdatamax := 1;
        if ydatamax = 0 then ydatamax := 1;

        printerActive := false;
        if qrprinter <> nil then
                  if qrprinter.Status = TQRPrinterstatus.mpBusy then
                        printerActive := true;

        CX0 := 0; // keep compiler quiet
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

        if (ydataMax > 0) and graphparams.ShowYAxisValues  and ( xdatamin >= 0) then // make space for tick values
        begin
             nlog := abs(trunc( log10(ydatamax))) - 1;
             if nlog > 0 then
                 innermargins.Left := 45 + ( nlog * 7)
             else
                 innermargins.Left := 45;
       end;
       if xdatamin < 0 then
       begin
             innermargins.Left := 10 + round(2*acanvas.TextHeight(FYlegend));
       end;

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
            for I := 0 to FNumseries-1  do
            begin
                if I >= FSeriesParams.Count then
                begin
                     seriesTextLengths[I] := 0;
                     continue;
                end;
                tmptext := trim(FSeriesParams[I].seriesName) + 'M';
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
           brush.Color := SGColorToVCLColor(graphparams.outerBGColor1);

           if graphparams.OuterTransparent then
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

           if (graphparams.outerFillStyle=fsSolid) or graphparams.OuterTransparent  then
                  rectangle(outrect)
           else if graphparams.outerFillStyle=fsHorizGradient then
               GradHorizontal( aCanvas, outrect, sgcolortovclcolor(graphparams.outerBGColor1), sgcolortovclcolor(graphparams.outerBGColor2))
           else if graphparams.outerFillStyle=fsVertGradient then
               GradVertical( aCanvas, outrect, sgcolortovclcolor(graphparams.outerBGColor1), sgcolortovclcolor(graphparams.outerBGColor2));

           if (scaleHeight < 80) or (scaleWidth< 80) then
           begin
              acanvas.TextOut(outrect.Left + 5, outrect.Top + 5, 'QRChart');
              exit;
           end;

           effectiveHeight := scaleheight;
           vertgap := round(10 * YScale);

           for I := 0 to 0 do
           begin
                 innerRect.Left := round(xscale*Margins.Left) + outrect.Left;
                 innerRect.Right := scalewidth - round(xscale*(Margins.Right)) + outrect.Left;
                 innerRect.Top := outrect.Top + round(yscale*Margins.Top) + (I*effectiveHeight) + (I*vertGap);
                 begin
                      innerRect.Bottom := innerRect.Top + effectiveHeight - round(yscale*(margins.Bottom + margins.Top));
                 end;
                 // draw inner border
                 SetPenstyle( pen, FInnerBorder);
                 brush.Style := bsClear;
                 rectangle(innerRect);
                 brush.Style := bsSolid;
                 brush.Color := sgcolortovclcolor(graphparams.innerBGColor1);
                 if graphparams.InnerTransparent then
                    brush.Style := bsClear
                 else
                    brush.Style := bsSolid;

                 if graphparams.innerFillStyle=fsSolid then
                     rectangle(innerRect)
                    //roundrect( pwidth+xpos,pwidth+ypos,width-pwidth+xpos,height-pwidth + ypos, 10,10);
                 else if graphparams.innerFillStyle=fsHorizGradient then
                     GradHorizontal( aCanvas, innerRect, sgcolortovclcolor(graphparams.innerBGColor1), sgcolortovclcolor(graphparams.innerBGColor2))
                 else if graphparams.innerFillStyle=fsVertGradient then
                     GradVertical( aCanvas, innerRect, sgcolortovclcolor(graphparams.innerBGColor1), sgcolortovclcolor(graphparams.innerBGColor2));
               //end;
{$ifdef QRDEMO}
               acanvas.TextOut( innerrect.Left + trunc(xscale*10), innerrect.Top + trunc(xscale*10), 'Trial version' );
{$endif}
               // draw picture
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
               xwidth := innerrect.Width - round(xscale*(finnermargins.Right+finnerMargins.Left));
               if ydatamin >=0 then
               begin
                   SetPenstyle( acanvas.pen, FXAxis);
                   moveTo(cx,cy);
                   lineTo(cx + xwidth, cy);
               end;
           end;
         if (FNumSeries = 0) or (ydatamax = ydatamin) then exit;
         // Title
         acanvas.Font.Size := titleFontsize;;

         setBkMode( acanvas.Handle, winapi.windows.TRANSPARENT);
         if trim(FGraphtitle) <> '' then
         begin
           vheight := round(yscale*margins.Top);
           vwidth := scalewidth;
           txtwidth := acanvas.TextWidth( FGraphtitle);
           tx := (vwidth-txtwidth) div 2;
           tx := tx  + outrect.Left;
           if trim(FGraphSubtitle) <> ''  then
              ty := outrect.Top + (vheight - 2 * acanvas.TextHeight('M')) div 2  // space for 2 lines
           else
              ty := outrect.Top + (vheight - acanvas.TextHeight('M')) div 2; // space for 1 line

           titleRect := Rect( tx, ty, tx + txtwidth, ty + vheight);

           TAFlags := TA_Top + TA_NoUpdateCP;
           SetTextAlign(aCanvas.Handle, TA_Left + TAFlags);
           acanvas.TextRect( titlerect, FGraphtitle, []);

           if trim(FGraphSubtitle) <> ''  then
           begin
               vheight := acanvas.TextHeight('M') + 5;
               ty := ty + vheight;
               acanvas.Font.Size := trunc(titleFontsize*0.80);
               txtwidth := acanvas.TextWidth( FGraphSubtitle);
               tx := (vwidth-txtwidth) div 2 + xpos;
               acanvas.textout(tx,ty, FGraphSubtitle);
           end;
         end;
         // make a rotated font for y-axis
         if trim(FYLegend) <> '' then
         begin
             degree := 900;
             tmpcy := aCanvas.Font.Size;
             aCanvas.Font.Size := round(tmpcy * 0.75);
             GetObject(aCanvas.Font.Handle, SizeOf(aLogFont), @aLogFont);
             aLogFont.lfOrientation := Degree;
             aLogFont.lfEscapement := Degree;
             OldFont := SelectObject(aCanvas.Handle, CreateFontIndirect(aLogFont));
             for I := 0 to 0 do
             begin
                 txtwidth := acanvas.TextWidth(FYLegend);
                 if xscale > 1.0 then
                      tx := round(xscale*margins.left + 50) + outrect.Left
                 else
                      tx := margins.left + 10 + outrect.Left;
                 if (i = 0 ) then
                 begin
                     if 0 = 0 then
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
                 acanvas.textout(tx, ty, FYLegend);
             end;
             DeleteObject(SelectObject(aCanvas.Handle, OldFont));
             aCanvas.Font.Size := tmpcy;
         end;
         // out X-axis legend
         if trim(FXLegend) <> '' then
         begin
             tmpcy := aCanvas.Font.Size;
             aCanvas.Font.Size := round(tmpcy * 0.75);
             tx := Innerrect.left + (innerrect.Width-textWidth(FXLegend)) div 2;
             ty := innerrect.bottom  - trunc(1.3*acanvas.TextHeight('MQ'));
             acanvas.TextOut( tx, ty, FXLegend);
         end;

         // make a series key
         keybox := 20;
         keygap := 4;
         aCanvas.Font.Size := trunc( 0.80*titlefontsize);
         if FKeyParams.KeyPosition <> TKeyPosition.NoKey  then
         begin
            maxtextlen := 0;
            sumtextlen := 0;
            for I := 0 to FNumseries -1  do
            begin
                if I >= FSeriesParams.Count then
                begin
                     seriesTextLengths[I] := 0;
                     continue;
                end;
                tmptext := trim(FSeriesParams[I].seriesName);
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
                 keywidth := sumTextlen + (FNumseries)*round(xscale*(keybox + keyGap)); // 10 ?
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
         // try to shift CX
         xaxisgap := 0.0;
         if (graphparams.GraphMode = TSGGraphmode.XYPlot) or (graphparams.GraphMode = TSGGraphmode.Scatter) then
          begin
               xdatarange := xdatamax - xdatamin;
               xtickscaler := xwidth / xdatarange;
               xaxisgap := 0.0;
               CX0 := cx;
               if (xdatamin < 0) then
               begin
                     if (xdatamax >=0) then
                            xaxisgap := - round(xdatamin*xtickscaler);
                     CX0 := cx - round(xdatamin*xtickscaler);
               end;
          end;


               // y-axis ticks
               yheight := effectiveheight - trunc(yscale*(margins.Top+margins.Bottom+innermargins.Top+innermargins.Bottom));
               if (ydatamax - ydatamin) <> 0 then
                     YDatascaler := yheight / (ydatamax - ydatamin)
               else
                     YDatascaler := yheight / (ydatamax);
               YDatascaler := YDatascaler*0.90;
               // draw zero axis if required
               CY0 := cy;
               if (ydatamin < 0 ) then
               begin
                    CY0 := cy + trunc(ydatamin*YDatascaler) - trunc(yscale*innermargins.Top); // ydatamin < 0
                    // draw zeroline at CY0
                    moveTo(cx,CY0);
                    lineTo(cx + xwidth, CY0);
               end;
               nlog := 0;
               xtemp := ydatamax - ydatamin;
               while xtemp < 10 do
               begin
                     xtemp := xtemp * 10;
                     dec(nlog);
               end;
               while xtemp > 10 do
               begin
                     xtemp := xtemp / 10;
                     inc(nlog);
               end;
               xtemp := xtemp * 100;
               // using steps of 2, 5, 10, 20, 25, 50, 100 how many ticks ?
               timeAxisdivisor[0] := round(xtemp/2);
               timeAxisdivisor[1] := round(xtemp/5);
               timeAxisdivisor[2] := round(xtemp/10);
               timeAxisdivisor[3] := round(xtemp/20);
               timeAxisdivisor[4] := round(xtemp/25);
               timeAxisdivisor[5] := round(xtemp/50);
               timeAxisdivisor[6] := round(xtemp/100);
               tickmindiff := 100; // minimum diff between FMax and number of ticks
               N := -1;
               // find nearest
               for I := 0 to 6 do
               begin
                    if abs(timeAxisdivisor[I]-FMaxYTicks) < tickmindiff then
                    begin
                         tickmindiff := abs(timeAxisdivisor[I]-FMaxYTicks);
                         N := I;
                    end;
               end;

               case N of
                 0 : xtickdelta := 2;
                 1 : xtickdelta := 5;
                 2 : xtickdelta := 10;
                 3 : xtickdelta := 20;
                 4 : xtickdelta := 25;
                 5 : xtickdelta := 50;
                 6 : xtickdelta := 100;
                 else  xtickdelta := 20;
               end;
               tickDeltaSecs := trunc(power(10, nlog)*xtickdelta/100);
               numticks := timeAxisdivisor[n];

               setPenStyle( acanvas.pen, FYAxis);
               font.color := self.Font.Color;// ????
               tickdy := tickDeltaSecs*YDatascaler;
               if numTicks < 1 then
               begin
                    acanvas.textout( xpos + cx -35, ypos + cy - 24, 'No ticks' );
                    exit;
               end;

               //cy := innerRect.Bottom - round(yscale*finnerMargins.Bottom) ;// y-axis bottom
               cy := CY0;
               cy64 := cy;
               prevty := cy;
               ytickmax := cy;
               ytickmin := cy;
               //for I := 1  to numTicks + 1 do // should be +ve ticks only ?
               for I := 1  to 99  do // should be +ve ticks only ?
               begin
                      ydisp := I*tickDeltaSecs*YDatascaler;
                      ty := trunc(cy64 - ydisp);
                      if ty > ytickmax then ytickmax := ty;
                      if ty < ytickmin then ytickmin := ty;
                      tmpgap := 0;
                      if inDesigner or (tag = 40401) then
                      begin
                         if FGraphparams.ShowGrid then
                         begin
                             setpenstyle(acanvas.pen, FGrid);
                             canvas.MoveTo(xpos + cx , ty);
                             canvas.LineTo(xpos + cx + xwidth, ty);
                         end;
                         setpenstyle(acanvas.pen, FXAxis);
                         canvas.MoveTo(xpos + round(xaxisgap) + cx - 4, ty);
                         canvas.LineTo(xpos + round(xaxisgap) + cx + 3, ty);
                         canvas.MoveTo(xpos + round(xaxisgap) + cx , cy); // extend y axis
                         canvas.LineTo(xpos + round(xaxisgap) + cx , ty);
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
                            acanvas.MoveTo(xpos  + tmpgap, cy);
                            acanvas.LineTo(xpos  + tmpgap, ty);
                        end;
                        // TICKS
                        if FGraphparams.ShowGrid then
                        begin
                          setpenstyle(acanvas.pen, FGrid);
                          acanvas.MoveTo(xpos + tmpgap, ty);
                          acanvas.LineTo(xpos + tmpgap + xwidth, ty);
                        end;
                        setpenstyle(acanvas.pen, Linexaxis);
                        acanvas.MoveTo(xpos + round(xaxisgap) + tmpgap - round(xscale*3), ty);
                        acanvas.LineTo(xpos + round(xaxisgap) + tmpgap + round(xscale*3), ty);
                      end;

                      if graphparams.ShowYAxisValues then
                      begin
                          tmptext := inttostr( I * tickDeltaSecs);
                          //tmptext := inttostr( I * tickDeltaSecs) + ' (' + floattostr(decimalScaler) + ')';
                          if assigned(OnDisplayTickval) then
                                                OnDisplayTickval( self, tmptext, newValstr);
                          if trim(newValstr) <> '' then
                                            tmptext :=  newValstr;
                          if (inDesigner) or (tag = 40401) then
                              acanvas.textout(xpos + round(xaxisgap) + cx - 5 - acanvas.textwidth(tmptext), ypos + ty, tmptext )
                          else
                              acanvas.textout(xpos + round(xaxisgap) + tmpgap - round(xscale*5) - acanvas.textwidth(tmptext), ty, tmptext );
                      end;

                      // look ahead and stop if ty is too high
                      prevty := ty;
                      ydisp := (I*tickDeltaSecs*YDatascaler) + tickDeltaSecs*YDatascaler;
                      ty := trunc(cy64 - ydisp);
                      if ty > cy then break;
                      if ty < (ypos + round(yscale*margins.Top+ 4 ) ) then
                                        break;
               end;// positive ticks
               // negative ticks
               if ydatamin < 0 then
               begin
                   ty := CY0;
                   tmpcy := outrect.Bottom - trunc( yscale *(innermargins.Bottom + margins.Bottom));
                   I := 0;
                   while (ty <= (tmpcy+1)) and (I< 50) do
                   begin
                          ydisp := I*tickDeltaSecs*YDatascaler;
                          ty := trunc(cy64 + ydisp);
                          if ty > ytickmax then ytickmax := ty;
                          if ty < ytickmin then ytickmin := ty;
                          if inDesigner or (tag = 40401) then
                          begin
                            if FGraphparams.ShowGrid then
                            begin
                              setpenstyle(acanvas.pen, FGrid);
                              acanvas.MoveTo(xpos + cx, ty);
                              acanvas.LineTo(xpos + cx + xwidth, ty);
                            end;
                            setpenstyle(acanvas.pen, Linexaxis);
                            // this works
                            acanvas.MoveTo(xpos + round(xaxisgap) + cx - 4, ty);
                            acanvas.LineTo(xpos + round(xaxisgap) + cx + 3, ty);
                            canvas.MoveTo(xpos + round(xaxisgap) + cx , cy); // extend y axis
                            canvas.LineTo(xpos + round(xaxisgap) + cx , ty);
                          end
                          else
                          begin
                            tmpgap := round(xscale*(margins.Left + innermargins.Left ));
                            if FGraphparams.ShowGrid then
                            begin
                              setpenstyle(acanvas.pen, FGrid );
                              acanvas.MoveTo(xpos + tmpgap, ty);
                              acanvas.LineTo(xpos + tmpgap + xwidth, ty);
                            end;
                            setpenstyle(acanvas.pen, Linexaxis);
                            // TICKS
                            acanvas.MoveTo(xpos + round(xaxisgap)  + tmpgap - round(xscale*3), ty);
                            acanvas.LineTo(xpos + round(xaxisgap)  + tmpgap + round(xscale*3), ty);
                          end;

                          if graphparams.ShowYAxisValues  then
                          begin
                              tmptext := inttostr( -I * tickDeltaSecs);
                              //tmptext := inttostr( I * tickDeltaSecs) + ' (' + floattostr(decimalScaler) + ')';
                              if assigned(OnDisplayTickval) then
                                                    OnDisplayTickval( self, tmptext, newValstr);
                              if trim(newValstr) <> '' then
                                                tmptext :=  newValstr;
                              if inDesigner or (tag = 40401) then
                                  textout(xpos + round(xaxisgap) + cx - 5 - acanvas.textwidth(tmptext), ypos + ty, tmptext )
                              else
                                  acanvas.textout(xpos + round(xaxisgap) + tmpgap - round(xscale*5) - acanvas.textwidth(tmptext), ty, tmptext );
                          end;
                          // look ahead and stop if ty is too low on the page
                          //prevty := ty;
                          ydisp := (I+1)*tickDeltaSecs*YDatascaler;
                          ty := trunc(cy64 + ydisp);
                          if ty > tmpcy then
                                    break;
                          inc(I);
                  end;// negative ticks
               end;
               // end of Y-ticks
               if not (inDesigner) then
               begin
                 setpenstyle(acanvas.Pen, FYAxis);
                 acanvas.MoveTo(xpos + round(xaxisgap) + tmpgap, ytickmin);
                 acanvas.LineTo(xpos + round(xaxisgap) + tmpgap, ytickmax);
               end;

               // draw the lower bit of the y-axis from CY0 to cy
               if (inDesigner) or (tag = 40401) then
               begin
                        // this fails
                        acanvas.MoveTo(xpos + cx , ytickmax);
                        acanvas.LineTo(xpos + cx , ytickmin);
               end
               else
               begin
                       acanvas.MoveTo(xpos + tmpgap, ytickmax);
                       acanvas.LineTo(xpos + tmpgap, ytickmin);
               end;
               if  (ydatamin < 0 ) then
               begin
                    // draw zeroline at CY0
                    setpenstyle(acanvas.Pen, FXAxis);
                    moveTo(cx,CY0);
                    lineTo(cx + xwidth, CY0);
               end;
          // ---------------------------- XY graph -----------------------------
          // X ticks and plot for XY plot
               if (xdatamin < 0) then
               begin
                     //xaxisgap := - round(xscale*xdatamin*xtickscaler);
               end;
          if (graphparams.GraphMode = TSGGraphmode.XYPlot) or (graphparams.GraphMode = TSGGraphmode.Scatter) then
          begin
               xdatarange := xdatamax - xdatamin;
               xtickscaler := xwidth / xdatarange;
               xdmoffset := 0;
               if xdatamin > 0 then
               begin
                  //xdatarange := xdatamax - trunc(xdatamin);
                  //xdmoffset := trunc(xdatamin);
                  xtickscaler := xtickscaler*0.975;
                  xdmoffset := (xdatamin);
                  xaxisgap := - round(xdatamin*xtickscaler);
               end;

               if xdatamin < 0 then
               begin
                     setpenstyle( acanvas.Pen, FXAxis);
                     CX0 := CX;
                     acanvas.MoveTo(CX0, ytickmax);
                     acanvas.LineTo(CX0, ytickmin);

                     setpenstyle( acanvas.Pen, FGrid);
                     acanvas.MoveTo(CX, ytickmax);
                     acanvas.LineTo(CX, ytickmin);

                     acanvas.MoveTo(CX + xwidth, ytickmax);
                     acanvas.LineTo(CX + xwidth, ytickmin);
               end;
               // X-ticks
               nlog := 0;
               xtemp := xdatarange;
               while xtemp < 10 do
               begin
                     xtemp := xtemp * 10;
                     dec(nlog);
               end;
               while xtemp > 10 do
               begin
                     xtemp := xtemp / 10;
                     inc(nlog);
               end;
               xtemp := xtemp * 100;
               // using steps of 2, 5, 10, 20, 25, 50, 100 how many ticks ?
               timeAxisdivisor[0] := round(xtemp/2);
               timeAxisdivisor[1] := round(xtemp/5);
               timeAxisdivisor[2] := round(xtemp/10);
               timeAxisdivisor[3] := round(xtemp/20);
               timeAxisdivisor[4] := round(xtemp/25);
               timeAxisdivisor[5] := round(xtemp/50);
               timeAxisdivisor[6] := round(xtemp/100);
               numticks := 100; // minimum diff between FMax and number of ticks
               N := -1;
               // find nearest
               for I := 0 to 6 do
               begin
                    if abs(timeAxisdivisor[I]-FMaxXTicks) < numticks then
                    begin
                         numticks := abs(timeAxisdivisor[I]-FMaxXTicks);
                         N := I;
                    end;
               end;

               case N of
                 0 : xtickdelta := 2;
                 1 : xtickdelta := 5;
                 2 : xtickdelta := 10;
                 3 : xtickdelta := 20;
                 4 : xtickdelta := 25;
                 5 : xtickdelta := 50;
                 6 : xtickdelta := 100;
                 else  xtickdelta := 20;
               end;
               xtickdelta := power(10, nlog)*xtickdelta/100;
               // plot positive ticks
               setpenstyle( acanvas.Pen, FXAxis);
               I := 0;
               //grx := cx;
               if xdatamin > 0 then
               begin
                   // find first tick val that is < xdatamin
                   firstTickValue := ((trunc(xdmoffset/xtickdelta))*xtickdelta);
                   if xdatamin < firstTickValue then
                               firstTickValue := firstTickValue - xtickdelta ;
               end;
               if xdatamin > 0 then
                            xtickscaler :=0.975*( xwidth - round((xdatamin-firstTickValue)*xtickscaler))/xdatarange;
               setBKMode( acanvas.Handle, winapi.Windows.OPAQUE);
               acanvas.Brush.Color := SGColorToVCLColor(graphparams.innerBGColor1);
               grx := cx; // ok with prev
               while grx <= (cx+xwidth) do
               begin
                     if graphparams.ShowGrid then
                     begin
                       setpenstyle( acanvas.Pen, self.FGrid);
                       acanvas.MoveTo(grx, ytickmin );
                       acanvas.LineTo( grx, ytickmax);
                     end;
                     if (graphparams.ShowXAxisValues) and ( I > 0) then
                     begin
                           tmpn := I+trunc(xdmoffset/xtickdelta);
                           tmptext := floattostr(tmpn*xtickdelta) ;
                           if xdatamin > 0  then
                           begin
                                 tmptext := '';
                                 tmptext := floattostr((I+trunc(xdmoffset/xtickdelta))*xtickdelta);
                           end;
                           acanvas.TextOut( grx - (acanvas.TextWidth(tmptext + '1') div 2), CY0+round(3*yscale), tmptext);
                     end;
                     setpenstyle( acanvas.Pen, self.FXAxis);
                     acanvas.MoveTo(grx, CY0-3);
                     acanvas.LineTo(grx, CY0+3);
                     inc(I);
                     if xdatamin > 0 then
                          grx := cx + round((I*xtickscaler*xtickdelta))
                     else
                          grx := cx + round((I*xtickscaler*xtickdelta) + xaxisgap);
               end;
               // negative ticks
               I := 0;
               grx := cx + round(xaxisgap) - round((xtickscaler*xtickdelta));
               while grx > cx do
               begin
                     if grx < (cx+xwidth) then
                     begin
                         if graphparams.ShowGrid then
                         begin
                           setpenstyle( acanvas.Pen, self.FGrid);
                           acanvas.MoveTo(grx, ytickmin );
                           acanvas.LineTo( grx, ytickmax);
                         end;
                         if (graphparams.ShowXAxisValues) and ( I > 0) then
                         begin
                               tmptext := floattostr((-I)*xtickdelta);
                               acanvas.TextOut( grx - (acanvas.TextWidth(tmptext+'1') div 2), CY0+round(3*yscale), tmptext);
                         end;
                         setpenstyle( acanvas.Pen, self.FXAxis);
                         acanvas.MoveTo(grx, CY0-3);
                         acanvas.LineTo(grx, CY0+3);
                     end;
                     inc(I);
                     grx := cx + round(xaxisgap) - round((I*xtickscaler*xtickdelta));
               end;

               // Draw the lines and points
               for K := 0  to FNumseries-1 do
               begin
                   acanvas.Pen.Color := SGColorToVCLColor( FSeriesparams[K].Pencolor);
                   acanvas.Pen.Width :=  FSeriesparams[K].Penwidth;
                   acanvas.Pen.Style :=  FSeriesparams[K].Penstyle;
                   tmpd := DataStrToDouble( FSeriesparams[K].SeriesYDataString, 1.0, true,dummy);
                   xtmpd := DataStrToDouble( FSeriesparams[K].SeriesXDataString, 1.0, true,dummy);
                   grx := cx0 + round(xaxisgap) + round((xtmpd[0]-xdmoffset)*xtickscaler);
                   skipticks := round(xdatamin*xtickscaler);
                   if xdatamin > 0 then
                   begin
                         //grx := grx + round((xdatamin-firstTickValue+skipticks)*xtickscaler);
                         grx := grx + skipticks;
                   end;
                   gry :=  CY0 - trunc( tmpd[0]*YDatascaler);
                   acanvas.MoveTo(grx,gry);
                   for I := 1 to FNumberofPoints-1 do
                   begin
                       grx :=cx0 + trunc((xtmpd[I]-xdmoffset)*XTickscaler) + trunc(xaxisgap);
                       if xdatamin > 0 then
                            grx := grx + skipticks;
                            //grx := grx + round((xdatamin-firstTickValue+skipticks)*xtickscaler);
                       gry := CY0 - trunc( tmpd[I]*YDatascaler);
                       if FGraphParams.GraphMode <> scatter then
                                 acanvas.lineto(grx,gry);
                       acanvas.Pen.Style :=  FSeriesparams[K].Penstyle;
                       acanvas.Pen.Width :=  FSeriesparams[K].Penwidth;
                   end;
                   if (graphparams.DrawPoints) or (FGraphParams.GraphMode = scatter) then
                   begin
                       for I := 0 to FNumberofPoints-1 do
                       begin
                       grx :=cx0 + trunc((xtmpd[I]-xdmoffset)*XTickscaler) + trunc(xaxisgap);
                       if xdatamin > 0 then
                            grx := grx + skipticks;
                            //grx := grx + round((xdatamin-firstTickValue+skipticks)*xtickscaler);
                       gry := CY0 - trunc( tmpd[I]*YDatascaler);
                           drawPoint( acanvas, grx, gry, acanvas.Pen.Color, Fseriesparams[K].PointStyle, xscale);
                       end;
                   end;
             end;
          end;
          // ---------------------------- End XY graph -----------------------------

         // Draw Series graph
         //tmpcy := innerrect.Bottom - trunc(yscale*innermargins.Bottom);
         if graphparams.GraphMode = TSGGraphmode.Series then
         begin
             xdatascaler := 1.0*xwidth/(FNumberofPoints-1);
             // X Ticks and values
             for I := 1 to FNumberofPoints-1 do
             begin
                   grx := cx + round(I*xdatascaler);
                   if graphparams.ShowGrid then
                   begin
                     setpenstyle( acanvas.Pen, self.FGrid);
                     acanvas.MoveTo(grx, ytickmin );
                     acanvas.LineTo( grx, ytickmax);
                   end;
                   setpenstyle( acanvas.Pen, self.FXAxis);
                   acanvas.MoveTo(grx, CY0 - trunc(xscale*3));
                   acanvas.LineTo( grx, CY0 + trunc(xscale*3));
                   if graphparams.ShowXAxisValues then
                          acanvas.TextOut(grx - acanvas.TextWidth(inttostr(I)+'1'),
                                     CY0 + acanvas.textheight('0') div 5, inttostr(I));
             end;

             // Draw the lines and points
             for K := 0  to FNumseries-1 do
             begin
                 acanvas.Pen.Color := SGColorToVCLColor( FSeriesparams[K].Pencolor);
                 acanvas.Pen.Width :=  FSeriesparams[K].Penwidth;
                 acanvas.Pen.Style :=  FSeriesparams[K].Penstyle;
                 grx :=  cx;
                 tmpd := DataStrToDouble( FSeriesparams[K].SeriesyDataString, 1.0, true,dummy);
                 gry :=  CY0 - trunc( tmpd[0]*YDatascaler);
                 acanvas.MoveTo(grx,gry);
                 for I := 1 to FNumberofPoints-1 do
                 begin
                     grx := cx + trunc(I*xdatascaler);
                     gry := CY0 - trunc( tmpd[I]*YDatascaler);
                     acanvas.lineto(grx,gry);
                     acanvas.Pen.Style :=  FSeriesparams[K].Penstyle;
                     acanvas.Pen.Width :=  FSeriesparams[K].Penwidth;
                 end;
                 if graphparams.DrawPoints then
                 begin
                     gry :=  CY0 - trunc( tmpd[0]*YDatascaler);
                     acanvas.MoveTo(grx,gry);
                     for I := 1 to FNumberofPoints-1 do
                     begin
                         grx := cx + trunc(I*xdatascaler);
                         gry := CY0 - trunc( tmpd[I]*YDatascaler);
                         drawPoint( acanvas, grx, gry, acanvas.Pen.Color, Fseriesparams[K].PointStyle, xscale);
                     end;
                 end;
             end;
         end;

         DeleteObject(chartClipRegn);

       end // with aCanvas


     finally
     if assigned(FPicture) then
           FPicture.Free;
       FBusyRendering := false;
     end;
end;

procedure TQRLineGraph.Paint ;
begin
  inherited Paint;
  with inherited canvas do
  begin
    if (csDesigning in componentState) or (tag = 40401) then
    begin
       RenderGraph(canvas, 0, 0);
    end;
  end;
end;

procedure TQRLineGraph.getDataMinMax;
var
   J,K, n1, numpoints : integer;
   n1x : double;
   tmpd : TSGSeriesData;
begin
     if FNumSeries = 0 then exit;
     if (graphparams.GraphMode = TSGGraphmode.Scatter) or (graphparams.GraphMode = TSGGraphmode.XYPlot) then
     begin
         xdatamax := 0;
         xdatamin := 0;
         tmpd := DataStrToDouble( seriesParams[0].SeriesxDataString, 1.0, true,numpoints);
         xdatamax := tmpd[0];
         xdatamin := xdatamax;
         for J := 0 to FNumSeries-1 do
         begin
           tmpd := DataStrToDouble( seriesParams[J].SeriesxDataString, 1.0, true, numpoints);
           for K := 0 to FnumberOfPoints-1 do
           begin
               if tmpd[K] > xdatamax then  xdatamax := tmpd[K];
               if tmpd[K] < xdatamin then  xdatamin := tmpd[K];
           end;
         end;
     end;
     tmpd := DataStrToDouble( seriesParams[0].SeriesYDataString, 1.0, true,numpoints);
     ydatamax := tmpd[0];
     ydatamin := ydatamax;
     for J := 0 to FNumSeries-1 do
     begin
       tmpd := DataStrToDouble( seriesParams[J].SeriesYDataString, 1.0, true, numpoints);
       for K := 0 to FnumberOfPoints-1 do
       begin
           if tmpd[K] >ydatamax then  ydatamax := tmpd[K];
           if tmpd[K] < ydatamin then  ydatamin := tmpd[K];
       end;
     end;

     // transform all ydata so the range is at least 10
     dataMultiplier := 1;
     //if datamax < 10 then
     if ydatamax < 1 then
     begin
          n1 := trunc(log10(ydatamax));
          n1x := 2.0 - n1;
          dataMultiplier := round(power(10.0,n1x));
          ydatamax := dataMultiplier * ydatamax;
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
