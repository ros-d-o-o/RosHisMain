{$I QRDESIGN.INC}

unit qrd3rdpartycontrol_QRLinegraph;

interface

uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, QRDesign, QRDCtrls,
  quickrpt, ComCtrls, SGLinegraph, Vcl.Grids;

type
  TQRLinegraphProps = class(TForm)
    ColorDialog1: TColorDialog;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Label1: TLabel;
    titleEdit: TEdit;
    Panel1: TPanel;
    Button3: TButton;
    Button4: TButton;
    Label4: TLabel;
    subtitleEdit: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Edit3: TEdit;
    Edit4: TEdit;
    Label9: TLabel;
    Label10: TLabel;
    Edit5: TEdit;
    Edit6: TEdit;
    Label11: TLabel;
    Label12: TLabel;
    Edit7: TEdit;
    Edit8: TEdit;
    Label13: TLabel;
    Label14: TLabel;
    Edit9: TEdit;
    Edit10: TEdit;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    CheckBox2: TCheckBox;
    CheckBox4: TCheckBox;
    CheckBox5: TCheckBox;
    Label15: TLabel;
    Label16: TLabel;
    Panel2: TPanel;
    Label17: TLabel;
    Panel3: TPanel;
    Label18: TLabel;
    Panel4: TPanel;
    Label19: TLabel;
    Panel5: TPanel;
    Label20: TLabel;
    Edit11: TEdit;
    ComboBox1: TComboBox;
    Label22: TLabel;
    Label24: TLabel;
    ComboBox4: TComboBox;
    Label27: TLabel;
    ComboBox5: TComboBox;
    Label28: TLabel;
    Label26: TLabel;
    seriesGrid: TStringGrid;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    ComboBox3: TComboBox;
    ComboBox6: TComboBox;
    ComboBox8: TComboBox;
    ComboBox9: TComboBox;
    Label34: TLabel;
    Edit14: TEdit;
    Edit15: TEdit;
    Edit16: TEdit;
    Edit17: TEdit;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    Label35: TLabel;
    Label36: TLabel;
    ComboBox10: TComboBox;
    Label21: TLabel;
    Panel11: TPanel;
    Label37: TLabel;
    Panel12: TPanel;
    Label38: TLabel;
    Edit18: TEdit;
    Label39: TLabel;
    ComboBox11: TComboBox;
    Edit19: TEdit;
    Panel13: TPanel;
    CheckBox6: TCheckBox;
    Label2: TLabel;
    Edit1: TEdit;
    Label3: TLabel;
    Edit2: TEdit;
    Label40: TLabel;
    ComboBox2: TComboBox;
    CheckBox1: TCheckBox;
    Label23: TLabel;
    Edit12: TEdit;
    CheckBox3: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure UpDown1Click(Sender: TObject; Button: TUDBtnType);
    procedure Panel2Click(Sender: TObject);
    procedure pointsGridDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure pointsGridSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure ComboBox2Click(Sender: TObject);
  private
  public
    TF: TFont;
    AColor, fgColor, BgColor, linesColor: Longint;
    editColumn : integer;
  end;

  TQRDesignLineGraph = class(TQRLinegraph)
  private
  protected
  public
    procedure Paint; override;
  published
  end;

var
  QRLinegraphProps: TQRLinegraphProps;
  procedure loadLineStyles( BC : TQRDesignLineGraph );
  procedure getLineStyles( BC : TQRDesignLineGraph );
  procedure loadSeries( BC : TQRDesignLineGraph );

  procedure EditLineGraph(QRDesigner: TQRepDesigner;  Control: TQRPrintable; var Result: Boolean);
  function SGColorToVCLColor( wc : string ) : integer;
  function VCLColorToSGColor ( col : TColor) : string;

implementation
{$R *.DFM}
{ include resource file containing button glyph for report editor }
{$R *.RES}

uses
  {$IFNDEF VER100}
  DBTables,
  {$ENDIF}
  DB, qrd3rdPartyControls, qrdQuickrep, qrdConst, sgconsts, qrddlgs, sggraphprops;

const
      SGPointstylenames : array[ sqrSmall..custom] of string =
         ('sqrSmall', 'sqrMedium', 'sqrLarge', 'oSmall', 'oMedium', 'oLarge', 'custom');

{------------------------------------------------------------------------------}
const
     namecol = 1;
     colorCol = 2;
     pointCol = 3;
     linestyleCol = 4;
     linewidthCol = 5;
     xdataCol = 6;
     ydataCol = 7;

procedure TQRLinegraphProps.FormCreate(Sender: TObject);
begin
      seriesGrid.Cells[ 1, 0] := 'Name';
      seriesGrid.Cells[ 2, 0] := 'Color';
      seriesGrid.Cells[ 3, 0] := 'Point';
      seriesGrid.Cells[ 4, 0] := 'Line';
      seriesGrid.Cells[ 5, 0] := 'Width';
      seriesGrid.Cells[ 6, 0] := 'X-Data';
      seriesGrid.Cells[ 7, 0] := 'Y-Data';
end;

{------------------------------------------------------------------------------}
procedure TQRLinegraphProps.Panel2Click(Sender: TObject);
begin
      // all color panels use this for bg colors
      colordialog1.Color := TPanel(sender).Color;
      if not colordialog1.Execute(self.Handle) then exit;
      TPanel(sender).Color := colordialog1.Color;
end;

procedure TQRLinegraphProps.pointsGridDrawCell(Sender: TObject; ACol,
  ARow: Integer; Rect: TRect; State: TGridDrawState);
var
     clrval, savedcolor : TColor;
     strval : string;
begin
      if (acol <> colorCol) or (arow = 0) then exit;
      strval := seriesgrid.Cells[acol, arow];
      clrval := strtoint(strval);
      //canvas.TextOut( rect.Left + 2, rect.Top + 2, strval);
      savedcolor := canvas.Brush.Color;
      seriesgrid.canvas.Brush.Color := clrval;
      seriesgrid.canvas.Brush.style := bsSolid;
      seriesgrid.canvas.Rectangle( rect.Right - 22,  rect.Top + 2, rect.Right-2, rect.Top + 22 );
      //pointsGrid.canvas.Rectangle( rect );
      seriesgrid.canvas.Brush.Color := savedcolor;

end;

procedure TQRLinegraphProps.ComboBox2Click(Sender: TObject);
begin
      // set point style   *** caution : GLOBAL var editColumn ****
      seriesgrid.Cells[editColumn, seriesgrid.Selection.Top] := ComboBox2.Text;
      combobox2.Visible := false;
end;

procedure LoadCombo( acol : integer);
var
    n : TSGpointStyle;
begin
      QRLinegraphProps.ComboBox2.Clear;
      if (acol = 3) then
      begin
         //  point style
         for n :=  sqrSmall to oLarge do
            QRLinegraphProps.ComboBox2.Items.Add(SGPointstyleNames[n]);
      end
      else if (acol = 4) then
      begin
         //  line style
         QRLinegraphProps.ComboBox2.Items.Add('Solid');
         QRLinegraphProps.ComboBox2.Items.Add('Dash');
         QRLinegraphProps.ComboBox2.Items.Add('Dot');
      end
end;

procedure TQRLinegraphProps.pointsGridSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
var
     clrval : TColor;
     strval : string;
begin
      combobox2.Visible := false;
      editColumn := acol;
      if (arow = 0) then exit;
      if (acol = colorCol) then
      begin
          strval := seriesgrid.Cells[acol, arow];
          clrval := strtoint(strval);
          colordialog1.Color := clrval;
          if not colordialog1.Execute(QRLinegraphProps.Handle) then exit;
          seriesgrid.Cells[acol, arow] := inttostr(colordialog1.Color);
      end;
      if (acol = pointCol) or (acol = linestyleCol ) then
      begin
            loadCombo( acol );
            combobox2.Left := seriesgrid.CellRect(acol,arow).Left;
            combobox2.Top := seriesgrid.CellRect(acol,arow).Top+4;
            combobox2.Text := seriesgrid.Cells[acol,arow];
            combobox2.Visible := true;
      end;
end;

{------------------------------------------------------------------------------}

procedure TQRDesignLineGraph.Paint;
begin
    if  self.Height < 80 then self.Height := 81;
    if  self.Width < 80 then self.Width := 81;
    inherited;
    // setting the tag puts the chart into quasi-design mode !*!
    TQRLinegraph(self).Tag := 40401;
    self.RenderGraph(canvas,0,0);
    TQRLinegraph(self).Tag := 0;
end;
{------------------------------------------------------------------------------}

procedure TQRLinegraphProps.UpDown1Click(Sender: TObject;
  Button: TUDBtnType);
begin
end;
{------------------------------------------------------------------------------}
procedure getKeyparams(BC : TQRDesignLineGraph );
var
   lw : integer;
   lcolor : TColor;
   lstyle : TPenstyle;
begin
     if  QRLinegraphProps.combobox10.Text = 'NoKey' then
          BC.KeyParams.KeyPosition := noKey
     else if QRLinegraphProps.combobox10.Text = 'atLeft' then
             BC.KeyParams.KeyPosition := atLeft
     else if QRLinegraphProps.combobox10.Text = 'atRight'then
             BC.KeyParams.KeyPosition := atRight
     else
          BC.KeyParams.KeyPosition := atBottom;

     BC.KeyParams.KeyTextColor := QRLinegraphProps.Panel11.Color;
     BC.KeyParams.KeyBackGround := VCLColorToSGColor( QRLinegraphProps.Panel12.Color);
     BC.KeyParams.KeyTitle  := QRLinegraphProps.Edit18.Text;
     BC.KeyParams.KeyTransparent  := QRLinegraphProps.CheckBox6.Checked;
     BC.KeyParams.KeyBorder := '[' + inttostr(QRLinegraphProps.Panel13.Color) + ','
                                   + QRLinegraphProps.Edit19.Text  + ','
                                   + QRLinegraphProps.combobox11.Text + ']';

end;
{------------------------------------------------------------------------------}
procedure loadKeyparams(BC : TQRDesignLineGraph );
var
   lw : integer;
   lcolor : TColor;
   lstyle : TPenstyle;
begin
     if BC.KeyParams.KeyPosition = noKey then
          QRLinegraphProps.combobox10.Text := 'NoKey'
     else if BC.KeyParams.KeyPosition = atLeft then
          QRLinegraphProps.combobox10.Text := 'atLeft'
     else if BC.KeyParams.KeyPosition = atRight then
          QRLinegraphProps.combobox10.Text := 'atRight'
     else
          QRLinegraphProps.combobox10.Text := 'atBottom';

     QRLinegraphProps.Panel11.Color := BC.KeyParams.KeyTextColor;
     QRLinegraphProps.Panel12.Color := SGColorToVCLColor(BC.KeyParams.KeyBackGround);
     QRLinegraphProps.Edit18.Text := BC.KeyParams.KeyTitle;
     QRLinegraphProps.CheckBox6.Checked := BC.KeyParams.KeyTransparent;
     decodeLinestyle( BC.KeyParams.KeyBorder, lcolor, lw, lstyle);
     QRLinegraphProps.Panel13.Color := lcolor;
     QRLinegraphProps.Edit19.Text := inttostr(lw);
     if lstyle = psClear then
               QRLinegraphProps.combobox11.Text := 'psClear'
     else if lstyle = psSolid then
               QRLinegraphProps.combobox11.Text := 'psSolid'
     else  if lstyle = psDot then
               QRLinegraphProps.combobox11.Text := 'psDot'
     else
               QRLinegraphProps.combobox11.Text := 'psDash';

end;
{------------------------------------------------------------------------------}
procedure getPoints(BC : TQRDesignLineGraph );
begin
end;

{------------------------------------------------------------------------------}
procedure loadPoints(BC : TQRDesignLineGraph );
begin
end;

const
  penstyleNames : array[0..6] of string = ('Solid','Dash','Dot','Dash-Dot','','','');

function translatePenstyle( ps : string) : TPenstyle;
var
   n : integer;
begin
     result := TPenstyle.psSolid;
     for n := 0 to 7 do
           if ps=penstyleNames[n] then
           begin
                result := TPenstyle(n);
                break;
           end;
end;

function translatePointstyle( ps : string) : TSgPointStyle;
var
   n : TSgPointStyle;
begin
     result := TSgPointStyle.sqrSmall;
     for n := sqrSmall to oLarge do
           if ps=SGPointstyleNames[n] then
           begin
                result := n;
                break;
           end;
end;
{------------------------------------------------------------------------------}
procedure getSeries(BC : TQRDesignLineGraph );
var
   K : integer;
begin
      QRLinegraphProps.seriesgrid.RowCount := BC.SeriesParams.Count + 1;
      for K := 0 to BC.SeriesParams.Count-1 do
      begin
           BC.SeriesParams[K].SeriesName := QRLinegraphProps.seriesgrid.Cells[ namecol, K+1];
           BC.SeriesParams[K].SeriesXDataString := (QRLinegraphProps.seriesgrid.Cells[ xdataCol, K+1]);
           BC.SeriesParams[K].seriesYDataString := (QRLinegraphProps.seriesgrid.Cells[ ydataCol, K+1]);

           BC.SeriesParams[K].Pencolor := VCLColorToSGColor(strToInt(QRLinegraphProps.seriesgrid.Cells[ colorCol, K+1]));

           BC.SeriesParams[K].PointStyle := translatePointstyle(QRLinegraphProps.seriesgrid.Cells[ pointCol, K+1]);
           BC.SeriesParams[K].Penstyle := translatePenstyle(QRLinegraphProps.seriesgrid.Cells[ linestyleCol, K+1]);

           BC.seriesParams[K].Penwidth := strToInt(QRLinegraphProps.seriesgrid.Cells[ linewidthCol, K+1]);
      end;
end;

{------------------------------------------------------------------------------}
procedure loadSeries(BC : TQRDesignLineGraph );
var
   K : integer;
begin
      QRLinegraphProps.seriesgrid.RowCount := BC.SeriesParams.Count + 1;
      for K := 0 to BC.SeriesParams.Count-1 do
      begin
           QRLinegraphProps.seriesgrid.Cells[ namecol, K+1] := BC.SeriesParams[K].SeriesName;
           QRLinegraphProps.seriesgrid.Cells[ xdataCol, K+1] := BC.SeriesParams[K].seriesXDataString;
           QRLinegraphProps.seriesgrid.Cells[ ydataCol, K+1] := BC.SeriesParams[K].seriesYDataString;
           QRLinegraphProps.seriesgrid.Cells[ 0, K+1] := inttostr(K+1);
           QRLinegraphProps.seriesgrid.Cells[ colorCol, K+1] := inttostr(SGColorToVCLColor(BC.seriesParams[K].Pencolor));

           QRLinegraphProps.seriesgrid.Cells[ pointCol, K+1] := SGPointStyleNames[BC.SeriesParams[K].PointStyle];
           QRLinegraphProps.seriesgrid.Cells[ linestyleCol, K+1] := penstyleNames[integer(BC.seriesParams[K].Penstyle)];
           QRLinegraphProps.seriesgrid.Cells[ linewidthCol, K+1] := inttostr(BC.seriesParams[K].Penwidth);

      end;
end;

{------------------------------------------------------------------------------}
procedure getLineStyles(BC : TQRDesignLineGraph );
begin
      // inner
      BC.FInnerBorder := '[' + inttostr( QRLinegraphProps.panel7.Color) +','
                           +  QRLinegraphProps.Edit14.Text + ',ps'
                           +  QRLinegraphProps.ComboBox8.Text + ']';

      // outer
      BC.FouterBorder := '[' + inttostr( QRLinegraphProps.panel8.Color) +','
                           +  QRLinegraphProps.Edit15.Text + ',ps'
                           +  QRLinegraphProps.ComboBox9.Text + ']';

      // X-axis
      BC.FXAxis := '[' + inttostr( QRLinegraphProps.panel9.Color) +','
                           +  QRLinegraphProps.Edit17.Text + ',ps'
                           +  QRLinegraphProps.ComboBox3.Text + ']';

      // Y-axis
      BC.FYAxis := '[' + inttostr( QRLinegraphProps.panel10.Color) +','
                           +  QRLinegraphProps.Edit16.Text + ',ps'
                           +  QRLinegraphProps.ComboBox6.Text + ']';
end;

{------------------------------------------------------------------------------}
procedure loadLineStyles( BC : TQRDesignLineGraph );
var
    lcolor : TColor;
    lw : integer;
    lstyle : TPenstyle;
    function sstr : string;
    begin
      case lstyle of
        psSolid : result := 'Solid';
        psClear : result := 'Clear';
        psDot : result := 'Dot';
        psDash : result := 'Dash';
        else
           result := 'Solid';
      end;
    end;
begin
      // inner
      decodeLineStyle( BC.FInnerBorder, lcolor, lw , lstyle);
      QRLinegraphProps.panel7.Color := lcolor;
      QRLinegraphProps.Edit14.Text := inttostr(lw);
      QRLinegraphProps.ComboBox8.Text := sstr;
      // outer
      decodeLineStyle( BC.FOuterBorder, lcolor, lw , lstyle);
      QRLinegraphProps.panel8.Color := lcolor;
      QRLinegraphProps.Edit15.Text := inttostr(lw);
      QRLinegraphProps.ComboBox9.Text := sstr;
      // X-axis
      decodeLineStyle( BC.FXAxis, lcolor, lw , lstyle);
      QRLinegraphProps.panel9.Color := lcolor;
      QRLinegraphProps.Edit17.Text := inttostr(lw);
      QRLinegraphProps.ComboBox3.Text := sstr;
      // Y-axis
      decodeLineStyle( BC.FYAxis, lcolor, lw , lstyle);
      QRLinegraphProps.panel10.Color := lcolor;
      QRLinegraphProps.Edit16.Text := inttostr(lw);
      QRLinegraphProps.ComboBox6.Text := sstr;
end;

{------------------------------------------------------------------------------}
procedure EditLineGraph(QRDesigner: TQRepDesigner;  Control: TQRPrintable;
                      var Result: Boolean);
var
  QRLGraph: TQRDesignLinegraph;
  n, cnum, k : integer;
  cname : string;
  qrep : TDesignquickreport;
  matched : boolean;
begin
 try
  QRLGraph:=TQRDesignLineGraph(Control);
  QRLinegraphProps:=TQRLinegraphProps.Create(QRDesigner.Owner);


  QRLinegraphProps.titleEdit.Text := QRLGraph.GraphTitle;
  QRLinegraphProps.subtitleEdit.Text := QRLGraph.GraphSubTitle;
  QRLinegraphProps.Edit11.Text := QRLGraph.YLegend;
  QRLinegraphProps.Edit12.Text := QRLGraph.XLegend;

  QRLinegraphProps.edit1.Text := inttostr(QRLGraph.NumSeries);
  QRLinegraphProps.edit2.Text := inttostr(QRLGraph.NumberOfPoints);

  QRLinegraphProps.edit3.Text := inttostr(QRLGraph.Margins.Left);
  QRLinegraphProps.edit4.Text := inttostr(QRLGraph.Margins.Right);
  QRLinegraphProps.edit5.Text := inttostr(QRLGraph.margins.Top);
  QRLinegraphProps.edit6.Text := inttostr(QRLGraph.margins.Bottom);

  QRLinegraphProps.edit7.Text := inttostr(QRLGraph.innerMargins.Left);
  QRLinegraphProps.edit8.Text := inttostr(QRLGraph.innerMargins.Right);
  QRLinegraphProps.edit9.Text := inttostr(QRLGraph.innerMargins.Top);
  QRLinegraphProps.edit10.Text := inttostr(QRLGraph.innerMargins.Bottom);

  QRLinegraphProps.CheckBox1.Checked := QRLGraph.Graphparams.DrawPoints;
  QRLinegraphProps.CheckBox2.Checked := QRLGraph.Graphparams.ShowYAxisValues;
  QRLinegraphProps.CheckBox3.Checked := QRLGraph.Graphparams.ShowXAxisValues;
  QRLinegraphProps.CheckBox4.Checked := QRLGraph.Graphparams.innertransparent;
  QRLinegraphProps.CheckBox5.Checked := QRLGraph.Graphparams.OuterTransparent;

  QRLinegraphProps.Panel2.Color := SGColorToVCLColor(QRLGraph.Graphparams.innerBGColor1);
  QRLinegraphProps.Panel3.Color := SGColorToVCLColor(QRLGraph.Graphparams.innerBGColor2);

  QRLinegraphProps.Panel4.Color := SGColorToVCLColor(QRLGraph.Graphparams.outerBGColor1);
  QRLinegraphProps.Panel5.Color := SGColorToVCLColor(QRLGraph.Graphparams.outerBGColor2);

  if QRLGraph.Graphparams.GraphMode = sggraphprops.TSGGraphMode.Series then
          QRLinegraphProps.combobox1.Text := 'Series'
  else if QRLGraph.Graphparams.GraphMode = sggraphprops.TSGGraphMode.XYPlot then
          QRLinegraphProps.combobox1.Text := 'XYPlot'
  else
          QRLinegraphProps.combobox1.Text := 'Scatter';

  //QRLinegraphProps.Edit12.Text := inttostr(QRLGraph.Graphparams.BarGap);
  // inner fill
  if QRLGraph.GraphParams.innerFillStyle = TSGPatternstyle.fsSolid then
          QRLinegraphProps.combobox4.Text := 'Solid'
  else if QRLGraph.Graphparams.innerFillStyle = TSGPatternstyle.fsHorizGradient then
          QRLinegraphProps.combobox4.Text := 'Horiz Gradient'
  else
          QRLinegraphProps.combobox4.Text := 'Vert Gradient';
  // outer fill
  if QRLGraph.Graphparams.outerFillStyle = TSGPatternstyle.fsSolid then
          QRLinegraphProps.combobox5.Text := 'Solid'
  else if QRLGraph.Graphparams.innerFillStyle = TSGPatternstyle.fsHorizGradient then
          QRLinegraphProps.combobox5.Text := 'Horiz Gradient'
  else
          QRLinegraphProps.combobox5.Text := 'Vert Gradient';

  loadLineStyles( QRLGraph);
  loadSeries( QRLGraph);
  //loadPoints( QRLGraph);
  loadKeyparams( QRLGraph);

  Result:=QRLinegraphProps.ShowModal = mrOk;
  If Result Then
  begin
     try
       //QRLGraph.Graphparams.AllowNegativeData := QRLinegraphProps.CheckBox7.Checked;
       //QRLGraph.Graphparams.Bars3D := QRLinegraphProps.CheckBox8.Checked;

       QRLGraph.GraphTitle := QRLinegraphProps.titleEdit.Text;
       QRLGraph.GraphSubTitle := QRLinegraphProps.subtitleEdit.Text;
       QRLGraph.YLegend := QRLinegraphProps.Edit11.Text;
       QRLGraph.XLegend := QRLinegraphProps.Edit12.Text;

       QRLGraph.NumSeries := strtoint(QRLinegraphProps.edit1.Text);
       QRLGraph.NumberOfPoints := strtoint(QRLinegraphProps.edit2.Text);

       // margins
       QRLGraph.Margins.Left := strtoint(QRLinegraphProps.edit3.text);
       QRLGraph.Margins.Right := strtoint(QRLinegraphProps.edit4.text);
       QRLGraph.Margins.Top := strtoint(QRLinegraphProps.edit5.text);
       QRLGraph.Margins.Bottom := strtoint(QRLinegraphProps.edit6.text);

       QRLGraph.InnerMargins.Left := strtoint(QRLinegraphProps.edit7.text);
       QRLGraph.InnerMargins.Right := strtoint(QRLinegraphProps.edit8.text);
       QRLGraph.InnerMargins.Top := strtoint(QRLinegraphProps.edit9.text);
       QRLGraph.InnerMargins.Bottom := strtoint(QRLinegraphProps.edit10.text);

      QRLGraph.Graphparams.DrawPoints :=  QRLinegraphProps.CheckBox1.Checked;
      QRLGraph.Graphparams.ShowYAxisValues  := QRLinegraphProps.CheckBox2.Checked;
      QRLGraph.Graphparams.ShowXAxisValues  := QRLinegraphProps.CheckBox3.Checked;

      QRLGraph.Graphparams.innertransparent := QRLinegraphProps.CheckBox4.Checked;
      QRLGraph.Graphparams.OuterTransparent := QRLinegraphProps.CheckBox5.Checked;

      QRLGraph.Graphparams.innerBGColor1  := VCLColorToSGColor(QRLinegraphProps.Panel2.Color);
      QRLGraph.Graphparams.innerBGColor2  := VCLColorToSGColor(QRLinegraphProps.Panel3.Color);

      QRLGraph.Graphparams.outerBGColor1  := VCLColorToSGColor(QRLinegraphProps.Panel4.Color);
      QRLGraph.Graphparams.outerBGColor2  := VCLColorToSGColor(QRLinegraphProps.Panel5.Color);

      if QRLinegraphProps.combobox1.Text = 'Series' then
              QRLGraph.Graphparams.GraphMode := TSGGraphmode.series
      else
              QRLGraph.Graphparams.GraphMode := TSGGraphmode.XYPlot;

      //QRLGraph.Graphparams.BarGap := strtoint(QRLinegraphProps.Edit12.Text);
      // inner fill
      if QRLinegraphProps.combobox4.Text = 'Solid' then
              QRLGraph.Graphparams.innerFillStyle := TSGPatternstyle.fsSolid
      else if QRLinegraphProps.combobox4.Text = 'Horiz Gradient' then
              QRLGraph.Graphparams.innerFillStyle := TSGPatternstyle.fsHorizGradient
      else
              QRLGraph.Graphparams.innerFillStyle := TSGPatternstyle.fsVertGradient;
      // outer fill
      if QRLinegraphProps.combobox5.Text = 'Solid' then
              QRLGraph.Graphparams.outerFillStyle := TSGPatternstyle.fsSolid
      else if QRLinegraphProps.combobox5.Text = 'Horiz Gradient' then
              QRLGraph.Graphparams.outerFillStyle := TSGPatternstyle.fsHorizGradient
      else
              QRLGraph.Graphparams.outerFillStyle := TSGPatternstyle.fsVertGradient;

      getLineStyles( QRLGraph );

      getSeries( QRLGraph );

      getPoints( QRLGraph );

      getKeyparams( QRLGraph );

      if QRLGraph.Name = '' then
      begin
           cnum := 1;
           matched := false;
           qrep := QRDesigner.QReport;
           while cnum < 100 do
           begin
               cname := 'QRExpBarchart' + trim(inttostr(cnum));
               matched := false;
               for n := 0 to qrep.BandList.Count-1 do
               begin
                  for k := 0 to TQRDesignBand(qrep.BandList[n]).Controlcount-1 do
                  begin
                       if TQRDesignBand(qrep.BandList[n]).Controls[k].Name = cname then
                                               matched := true;
                  end;
               end;
               //now checked ALL the controls so ...
               if not matched then break;
               inc(cnum);
           end;
           if not matched then
                  QRLGraph.Name := cname;
      end;

     except

     end;
  end;
 finally
   QRLinegraphProps.Free;
 end;

end;

function  VCLColorToSGColor ( col : TColor) : string;
var
      r,g,b : byte;
begin
     r := getRvalue( col);
     g := getGvalue( col);
     b := getBvalue( col);
     result := format( '$%02x%02x%02x', [r,g,b]);
     result := stringreplace( result, ' ', '0', [rfReplaceall]);
end;

function SGColorToVCLColor( wc : string ) : integer;
var
   lwc : string;
   tmpc : integer;
   r,g,b : byte;
begin
     lwc := '$' + copy(wc,2,6);
     tmpc := strtoint(lwc);
     b := ($000000FF and tmpc);
     G := ($0000FF00 and tmpc) Shr 8;
     r := ($00FF0000 and tmpc) Shr 16;
     result := rgb(r,g,b);
end;


{------------------------------------------------------------------------------}

initialization
  RegisterQRDThirdPartyControl( {qrds_AddFrameline} 39,
                               TQRDesignLineGraph,
                               EditLineGraph,
                               CreateBitmapFromResource('QRDLINEGRAPH'),
                               'QRLineGraph');
end.
