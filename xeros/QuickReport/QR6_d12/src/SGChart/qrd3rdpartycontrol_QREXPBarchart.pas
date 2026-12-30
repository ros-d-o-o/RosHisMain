{$I QRDESIGN.INC}

unit qrd3rdpartycontrol_QREXPBarchart;

interface

uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, QRDesign, QRDCtrls,
  quickrpt, ComCtrls, SGExpBarChart, Vcl.Grids;

type
  TQRBarchartProps = class(TForm)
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
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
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
    Label23: TLabel;
    Edit12: TEdit;
    Label24: TLabel;
    ComboBox2: TComboBox;
    Label25: TLabel;
    ComboBox4: TComboBox;
    Label27: TLabel;
    ComboBox5: TComboBox;
    Label28: TLabel;
    Label26: TLabel;
    seriesGrid: TStringGrid;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    ComboBox3: TComboBox;
    ComboBox6: TComboBox;
    ComboBox7: TComboBox;
    ComboBox8: TComboBox;
    ComboBox9: TComboBox;
    Label34: TLabel;
    Edit13: TEdit;
    Edit14: TEdit;
    Edit15: TEdit;
    Edit16: TEdit;
    Edit17: TEdit;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    Label35: TLabel;
    pointsGrid: TStringGrid;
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
    CheckBox7: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure UpDown1Click(Sender: TObject; Button: TUDBtnType);
    procedure Panel2Click(Sender: TObject);
    procedure pointsGridDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure pointsGridSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
  private
  public
    TF: TFont;
    AColor, fgColor, BgColor, linesColor: Longint;
  end;

  TQRDesignBarchart = class(TQRExpBarchart)
  private
  protected
  public
    procedure Paint; override;
  published
  end;

var
  QRBarchartProps: TQRBarchartProps;
  procedure loadLineStyles( BC : TQRDesignBarchart );
  procedure getLineStyles( BC : TQRDesignBarchart );
  procedure loadSeries( BC : TQRDesignBarchart );

  procedure EditBarchart(QRDesigner: TQRepDesigner;  Control: TQRPrintable; var Result: Boolean);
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
  DB, qrd3rdPartyControls, qrdQuickrep, qrdConst, sgconsts, qrddlgs;

{------------------------------------------------------------------------------}

procedure TQRBarchartProps.FormCreate(Sender: TObject);
begin
      seriesGrid.Cells[ 1, 0] := 'Name';
      seriesGrid.Cells[ 2, 0] := 'Data';

      pointsGrid.Cells[ 1, 0] := 'Name';
      pointsGrid.Cells[ 2, 0] := 'Color 1';
      pointsGrid.Cells[ 3, 0] := 'Color 2';
end;

{------------------------------------------------------------------------------}
procedure TQRBarchartProps.Panel2Click(Sender: TObject);
begin
      // all color panels use this for bg colors
      colordialog1.Color := TPanel(sender).Color;
      if not colordialog1.Execute(self.Handle) then exit;
      TPanel(sender).Color := colordialog1.Color;
end;

procedure TQRBarchartProps.pointsGridDrawCell(Sender: TObject; ACol,
  ARow: Integer; Rect: TRect; State: TGridDrawState);
var
     clrval, savedcolor : TColor;
     strval : string;
begin
      if (acol = 0) or (acol = 1) or (arow = 0) then exit;
      strval := pointsgrid.Cells[acol, arow];
      clrval := strtoint(strval);
      //canvas.TextOut( rect.Left + 2, rect.Top + 2, strval);
      savedcolor := canvas.Brush.Color;
      pointsGrid.canvas.Brush.Color := clrval;
      pointsGrid.canvas.Brush.style := bsSolid;
      pointsGrid.canvas.Rectangle( rect.Right - 22,  rect.Top + 2, rect.Right-2, rect.Top + 22 );
      //pointsGrid.canvas.Rectangle( rect );
      pointsGrid.canvas.Brush.Color := savedcolor;
end;

procedure TQRBarchartProps.pointsGridSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
var
     clrval : TColor;
     strval : string;
begin
      if (acol = 0) or (acol = 1) or (arow = 0) then exit;
      strval := pointsgrid.Cells[acol, arow];
      clrval := strtoint(strval);
      colordialog1.Color := clrval;
      if not colordialog1.Execute(QRBarchartProps.Handle) then exit;
      pointsgrid.Cells[acol, arow] := inttostr(colordialog1.Color);
end;

{------------------------------------------------------------------------------}

procedure TQRDesignBarchart.Paint;
begin
    if  self.Height < 80 then self.Height := 81;
    if  self.Width < 80 then self.Width := 81;
    inherited;
    // setting the tag puts the chart into quasi-design mode !*!
    TQRExpBarchart(self).Tag := 40401;
    self.RenderBarchart(canvas,0,0);
    TQRExpBarchart(self).Tag := 0;
end;
{------------------------------------------------------------------------------}

procedure TQRBarchartProps.UpDown1Click(Sender: TObject;
  Button: TUDBtnType);
begin
end;
{------------------------------------------------------------------------------}
procedure getKeyparams(BC : TQRDesignBarchart );
var
   lw : integer;
   lcolor : TColor;
   lstyle : TPenstyle;
begin
     if  QRBarchartProps.combobox10.Text = 'NoKey' then
          BC.KeyParams.KeyPosition := noKey
     else if QRBarchartProps.combobox10.Text = 'atLeft' then
             BC.KeyParams.KeyPosition := atLeft
     else if QRBarchartProps.combobox10.Text = 'atRight'then
             BC.KeyParams.KeyPosition := atRight
     else
          BC.KeyParams.KeyPosition := atBottom;

     BC.KeyParams.KeyTextColor := QRBarchartProps.Panel11.Color;
     BC.KeyParams.KeyBackGround := VCLColorToSGColor( QRBarchartProps.Panel12.Color);
     BC.KeyParams.KeyTitle  := QRBarchartProps.Edit18.Text;
     BC.KeyParams.KeyTransparent  := QRBarchartProps.CheckBox6.Checked;
     BC.KeyParams.KeyBorder := '[' + inttostr(QRBarchartProps.Panel13.Color) + ','
                                   + QRBarchartProps.Edit19.Text  + ','
                                   + QRBarchartProps.combobox11.Text + ']';

end;
{------------------------------------------------------------------------------}
procedure loadKeyparams(BC : TQRDesignBarchart );
var
   lw : integer;
   lcolor : TColor;
   lstyle : TPenstyle;
begin
     if BC.KeyParams.KeyPosition = noKey then
          QRBarchartProps.combobox10.Text := 'NoKey'
     else if BC.KeyParams.KeyPosition = atLeft then
          QRBarchartProps.combobox10.Text := 'atLeft'
     else if BC.KeyParams.KeyPosition = atRight then
          QRBarchartProps.combobox10.Text := 'atRight'
     else
          QRBarchartProps.combobox10.Text := 'atBottom';

     QRBarchartProps.Panel11.Color := BC.KeyParams.KeyTextColor;
     QRBarchartProps.Panel12.Color := SGColorToVCLColor(BC.KeyParams.KeyBackGround);
     QRBarchartProps.Edit18.Text := BC.KeyParams.KeyTitle;
     QRBarchartProps.CheckBox6.Checked := BC.KeyParams.KeyTransparent;
     decodeLinestyle( BC.KeyParams.KeyBorder, lcolor, lw, lstyle);
     QRBarchartProps.Panel13.Color := lcolor;
     QRBarchartProps.Edit19.Text := inttostr(lw);
     if lstyle = psClear then
               QRBarchartProps.combobox11.Text := 'psClear'
     else if lstyle = psSolid then
               QRBarchartProps.combobox11.Text := 'psSolid'
     else  if lstyle = psDot then
               QRBarchartProps.combobox11.Text := 'psDot'
     else
               QRBarchartProps.combobox11.Text := 'psDash';

end;
{------------------------------------------------------------------------------}
procedure getPoints(BC : TQRDesignBarchart );
var
   K : integer;
begin
      QRBarchartProps.pointsgrid.RowCount := BC.pointParams.Count + 1;
      for K := 0 to BC.pointParams.Count-1 do
      begin
        BC.pointParams[K].PointName := QRBarchartProps.pointsgrid.Cells[ 1, K+1];
        BC.pointParams[K].Color1 := VCLColorToSGColor(strtoint(QRBarchartProps.pointsgrid.Cells[ 2, K+1]));
        BC.pointParams[K].Color2 := VCLColorToSGColor(strtoint(QRBarchartProps.pointsgrid.Cells[ 3, K+1]));
      end;
end;

{------------------------------------------------------------------------------}
procedure loadPoints(BC : TQRDesignBarchart );
var
   K : integer;
begin
      QRBarchartProps.pointsgrid.RowCount := BC.pointParams.Count + 1;
      for K := 0 to BC.pointParams.Count-1 do
      begin
           QRBarchartProps.pointsgrid.Cells[ 1, K+1] := BC.pointParams[K].PointName;
           QRBarchartProps.pointsgrid.Cells[ 2, K+1] := inttostr(SGColorToVCLColor(BC.pointParams[K].Color1));
           QRBarchartProps.pointsgrid.Cells[ 3, K+1] := inttostr(SGColorToVCLColor(BC.pointParams[K].Color2));
           QRBarchartProps.pointsgrid.Cells[ 0, K+1] := inttostr(K+1);
      end;
end;

{------------------------------------------------------------------------------}
procedure getSeries(BC : TQRDesignBarchart );
var
   K : integer;
begin
      QRBarchartProps.seriesgrid.RowCount := BC.SeriesParams.Count + 1;
      for K := 0 to BC.SeriesParams.Count-1 do
      begin
           BC.SeriesParams[K].SeriesName := QRBarchartProps.seriesgrid.Cells[ 1, K+1];
           BC.SeriesParams[K].SeriesDataString := QRBarchartProps.seriesgrid.Cells[ 2, K+1];
      end;
end;

{------------------------------------------------------------------------------}
procedure loadSeries(BC : TQRDesignBarchart );
var
   K : integer;
begin
      QRBarchartProps.seriesgrid.RowCount := BC.SeriesParams.Count + 1;
      for K := 0 to BC.SeriesParams.Count-1 do
      begin
           QRBarchartProps.seriesgrid.Cells[ 1, K+1] := BC.SeriesParams[K].SeriesName;
           QRBarchartProps.seriesgrid.Cells[ 2, K+1] := BC.SeriesParams[K].SeriesDataString;
           QRBarchartProps.seriesgrid.Cells[ 0, K+1] := inttostr(K+1);
      end;
end;

{------------------------------------------------------------------------------}
procedure getLineStyles(BC : TQRDesignBarchart );
begin
      // bar
      BC.FBarBorder := '[' + inttostr( QRBarchartProps.panel6.Color) +','
                           +  QRBarchartProps.Edit13.Text + ',ps'
                           +  QRBarchartProps.ComboBox7.Text + ']';
      // inner
      BC.FInnerBorder := '[' + inttostr( QRBarchartProps.panel7.Color) +','
                           +  QRBarchartProps.Edit14.Text + ',ps'
                           +  QRBarchartProps.ComboBox8.Text + ']';

      // outer
      BC.FouterBorder := '[' + inttostr( QRBarchartProps.panel8.Color) +','
                           +  QRBarchartProps.Edit15.Text + ',ps'
                           +  QRBarchartProps.ComboBox9.Text + ']';

      // X-axis
      BC.FXAxis := '[' + inttostr( QRBarchartProps.panel9.Color) +','
                           +  QRBarchartProps.Edit17.Text + ',ps'
                           +  QRBarchartProps.ComboBox3.Text + ']';

      // Y-axis
      BC.FYAxis := '[' + inttostr( QRBarchartProps.panel10.Color) +','
                           +  QRBarchartProps.Edit16.Text + ',ps'
                           +  QRBarchartProps.ComboBox6.Text + ']';
end;

{------------------------------------------------------------------------------}
procedure loadLineStyles( BC : TQRDesignBarchart );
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
      // bar
      decodeLineStyle( BC.FBarBorder, lcolor, lw , lstyle);
      QRBarchartProps.panel6.Color := lcolor;
      QRBarchartProps.Edit13.Text := inttostr(lw);
      QRBarchartProps.ComboBox7.Text := sstr;
      // inner
      decodeLineStyle( BC.FInnerBorder, lcolor, lw , lstyle);
      QRBarchartProps.panel7.Color := lcolor;
      QRBarchartProps.Edit14.Text := inttostr(lw);
      QRBarchartProps.ComboBox8.Text := sstr;
      // outer
      decodeLineStyle( BC.FOuterBorder, lcolor, lw , lstyle);
      QRBarchartProps.panel8.Color := lcolor;
      QRBarchartProps.Edit15.Text := inttostr(lw);
      QRBarchartProps.ComboBox9.Text := sstr;
      // X-axis
      decodeLineStyle( BC.FXAxis, lcolor, lw , lstyle);
      QRBarchartProps.panel9.Color := lcolor;
      QRBarchartProps.Edit17.Text := inttostr(lw);
      QRBarchartProps.ComboBox3.Text := sstr;
      // Y-axis
      decodeLineStyle( BC.FYAxis, lcolor, lw , lstyle);
      QRBarchartProps.panel10.Color := lcolor;
      QRBarchartProps.Edit16.Text := inttostr(lw);
      QRBarchartProps.ComboBox6.Text := sstr;
end;

{------------------------------------------------------------------------------}
procedure EditBarchart(QRDesigner: TQRepDesigner;  Control: TQRPrintable;
                      var Result: Boolean);
var
  QRBChart: TQRDesignBarchart;
  n, cnum, k : integer;
  cname : string;
  qrep : TDesignquickreport;
  fcon : TComponent;
  matched : boolean;
begin
 try
  QRBChart:=TQRDesignBarchart(Control);
  QRBarchartProps:=TQRBarchartProps.Create(QRDesigner.Owner);

  QRBarchartProps.CheckBox7.Checked := QRBChart.AllowNegativeData;

  QRBarchartProps.titleEdit.Text := QRBChart.ChartTitle;
  QRBarchartProps.subtitleEdit.Text := QRBChart.ChartSubTitle;
  QRBarchartProps.Edit11.Text := QRBChart.YLegend;

  QRBarchartProps.edit1.Text := inttostr(QRBChart.NumSeries);
  QRBarchartProps.edit2.Text := inttostr(QRBChart.NumberOfPoints);

  QRBarchartProps.edit3.Text := inttostr(QRBChart.Margins.Left);
  QRBarchartProps.edit4.Text := inttostr(QRBChart.Margins.Right);
  QRBarchartProps.edit5.Text := inttostr(QRBChart.margins.Top);
  QRBarchartProps.edit6.Text := inttostr(QRBChart.margins.Bottom);

  QRBarchartProps.edit7.Text := inttostr(QRBChart.innerMargins.Left);
  QRBarchartProps.edit8.Text := inttostr(QRBChart.innerMargins.Right);
  QRBarchartProps.edit9.Text := inttostr(QRBChart.innerMargins.Top);
  QRBarchartProps.edit10.Text := inttostr(QRBChart.innerMargins.Bottom);

  QRBarchartProps.CheckBox1.Checked := QRBChart.ChartParams.ShowData;
  QRBarchartProps.CheckBox2.Checked := QRBChart.ChartParams.ShowYAxisValues;
  QRBarchartProps.CheckBox3.Checked := QRBChart.ChartParams.ShowSeriesNames;

  QRBarchartProps.CheckBox4.Checked := QRBChart.ChartParams.innertransparent;
  QRBarchartProps.CheckBox5.Checked := QRBChart.ChartParams.OuterTransparent;

  QRBarchartProps.Panel2.Color := SGColorToVCLColor(QRBChart.ChartParams.innerBGColor1);
  QRBarchartProps.Panel3.Color := SGColorToVCLColor(QRBChart.ChartParams.innerBGColor2);

  QRBarchartProps.Panel4.Color := SGColorToVCLColor(QRBChart.ChartParams.outerBGColor1);
  QRBarchartProps.Panel5.Color := SGColorToVCLColor(QRBChart.ChartParams.outerBGColor2);

  if QRBChart.ChartParams.BarMode = TSGBarmode.serial then
          QRBarchartProps.combobox1.Text := 'Serial'
  else
          QRBarchartProps.combobox1.Text := 'Stacked';

  QRBarchartProps.Edit12.Text := inttostr(QRBChart.ChartParams.BarGap);
  // inner fill
  if QRBChart.ChartParams.innerFillStyle = TSGPatternstyle.fsSolid then
          QRBarchartProps.combobox4.Text := 'Solid'
  else if QRBChart.ChartParams.innerFillStyle = TSGPatternstyle.fsHorizGradient then
          QRBarchartProps.combobox4.Text := 'Horiz Gradient'
  else
          QRBarchartProps.combobox4.Text := 'Vert Gradient';
  // outer fill
  if QRBChart.ChartParams.outerFillStyle = TSGPatternstyle.fsSolid then
          QRBarchartProps.combobox5.Text := 'Solid'
  else if QRBChart.ChartParams.innerFillStyle = TSGPatternstyle.fsHorizGradient then
          QRBarchartProps.combobox5.Text := 'Horiz Gradient'
  else
          QRBarchartProps.combobox5.Text := 'Vert Gradient';
  // bar fill
  if QRBChart.ChartParams.barFillStyle = TSGPatternstyle.fsSolid then
          QRBarchartProps.combobox2.Text := 'Solid'
  else if QRBChart.ChartParams.barFillStyle = TSGPatternstyle.fsHorizGradient then
          QRBarchartProps.combobox2.Text := 'Horiz Gradient'
  else
          QRBarchartProps.combobox2.Text := 'Vert Gradient';

  loadLineStyles( QRBChart);
  loadSeries( QRBChart);
  loadPoints( QRBChart);
  loadKeyparams( QRBChart);

  Result:=QRBarchartProps.ShowModal = mrOk;
  If Result Then
  begin
     try
       QRBChart.AllowNegativeData := QRBarchartProps.CheckBox7.Checked;

       QRBChart.ChartTitle := QRBarchartProps.titleEdit.Text;
       QRBChart.ChartSubTitle := QRBarchartProps.subtitleEdit.Text;
       QRBChart.YLegend := QRBarchartProps.Edit11.Text;

       QRBChart.NumSeries := strtoint(QRBarchartProps.edit1.Text);
       QRBChart.NumberOfPoints := strtoint(QRBarchartProps.edit2.Text);

       // margins
       QRBChart.Margins.Left := strtoint(QRBarchartProps.edit3.text);
       QRBChart.Margins.Right := strtoint(QRBarchartProps.edit4.text);
       QRBChart.Margins.Top := strtoint(QRBarchartProps.edit5.text);
       QRBChart.Margins.Bottom := strtoint(QRBarchartProps.edit6.text);

       QRBChart.InnerMargins.Left := strtoint(QRBarchartProps.edit7.text);
       QRBChart.InnerMargins.Right := strtoint(QRBarchartProps.edit8.text);
       QRBChart.InnerMargins.Top := strtoint(QRBarchartProps.edit9.text);
       QRBChart.InnerMargins.Bottom := strtoint(QRBarchartProps.edit10.text);

      QRBChart.ChartParams.ShowData :=  QRBarchartProps.CheckBox1.Checked;
      QRBChart.ChartParams.ShowYAxisValues  := QRBarchartProps.CheckBox2.Checked;
      QRBChart.ChartParams.ShowSeriesNames  := QRBarchartProps.CheckBox3.Checked;

      QRBChart.ChartParams.innertransparent := QRBarchartProps.CheckBox4.Checked;
      QRBChart.ChartParams.OuterTransparent := QRBarchartProps.CheckBox5.Checked;

      QRBChart.ChartParams.innerBGColor1  := VCLColorToSGColor(QRBarchartProps.Panel2.Color);
      QRBChart.ChartParams.innerBGColor2  := VCLColorToSGColor(QRBarchartProps.Panel3.Color);

      QRBChart.ChartParams.outerBGColor1  := VCLColorToSGColor(QRBarchartProps.Panel4.Color);
      QRBChart.ChartParams.outerBGColor2  := VCLColorToSGColor(QRBarchartProps.Panel5.Color);

      if QRBarchartProps.combobox1.Text = 'Serial' then
              QRBChart.ChartParams.BarMode := TSGBarmode.serial
      else
              QRBChart.ChartParams.BarMode := TSGBarmode.stacked;

      QRBChart.ChartParams.BarGap := strtoint(QRBarchartProps.Edit12.Text);
      // inner fill
      if QRBarchartProps.combobox4.Text = 'Solid' then
              QRBChart.ChartParams.innerFillStyle := TSGPatternstyle.fsSolid
      else if QRBarchartProps.combobox4.Text = 'Horiz Gradient' then
              QRBChart.ChartParams.innerFillStyle := TSGPatternstyle.fsHorizGradient
      else
              QRBChart.ChartParams.innerFillStyle := TSGPatternstyle.fsVertGradient;
      // outer fill
      if QRBarchartProps.combobox5.Text = 'Solid' then
              QRBChart.ChartParams.outerFillStyle := TSGPatternstyle.fsSolid
      else if QRBarchartProps.combobox5.Text = 'Horiz Gradient' then
              QRBChart.ChartParams.outerFillStyle := TSGPatternstyle.fsHorizGradient
      else
              QRBChart.ChartParams.outerFillStyle := TSGPatternstyle.fsVertGradient;

      // bar fill
      if QRBarchartProps.combobox2.Text = 'Solid' then
              QRBChart.ChartParams.barFillStyle := TSGPatternstyle.fsSolid
      else if QRBarchartProps.combobox2.Text = 'Horiz Gradient' then
              QRBChart.ChartParams.barFillStyle := TSGPatternstyle.fsHorizGradient
      else
              QRBChart.ChartParams.barFillStyle := TSGPatternstyle.fsVertGradient;

      getLineStyles( QRBChart );

      getSeries( QRBChart );

      getPoints( QRBChart );

      getKeyparams( QRBChart );

      if QRBChart.Name = '' then
      begin
           cnum := 1;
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
                  QRBChart.Name := cname;
      end;

     except

     end;
  end;
 finally
   QRBarchartProps.Free;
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
  RegisterQRDThirdPartyControl( {qrds_AddFrameline} 37,
                               TQRDesignBarchart,
                               EditBarchart,
                               CreateBitmapFromResource('QRDBARCHART'),
                               'QRBarChart');
end.
