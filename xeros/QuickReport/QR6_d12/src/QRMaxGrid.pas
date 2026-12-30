unit QRMaxGrid;
{$I QRDEFS.INC}

interface
uses
  {$ifndef VER220}Winapi.Windows{$else}Windows{$endif}, ComCtrls,  Controls, SysUtils, Forms, Grids,  DBGrids,  Classes,
  QuickRpt, QRCtrls, CSProp, Graphics, ExtCtrls, QRExpr, grImgCtrl, {$ifndef DXE} system.Types, system.UITypes,{$endif}
  QRPExpr, qrpBaseCtrls, QRPrntr;

type
  TCPEventHandler  = procedure( sender : TObject; Xp,Yp : integer; cellRect : TRect; pCanvas : TCanvas) of object;
  TDLEventHandler  = procedure( sender : TObject; X1,Y1,X2,Y2 : double; pCanvas : TCanvas;
                               var lbmp : TBitmap; var Done : boolean; var useBmp : boolean) of object;

  TVertAlignment = (vaNone, vaTop, vaCenter, vaBottom);
  THorizAlignment  = (haNone, haLeft, haCenter, haRight);

  TQRMaxGridCell = class
  public
    Caption        : String;
    Font           : TFont;
    Brush          : TBrush;
    ParentFont     : Boolean;
    VertAlignment  : TVertAlignment;
    HorizAlignment : THorizAlignment;
    Picture        : TPicture;
    PicXoff, PicYoff : integer;
    ExportType : TExportType;
    XLNumFormat : TXLNumFormat;
    constructor Create;
    destructor Destroy; override;
  end;

  TQRMaxGrid = class(TQRPrintable)
  private
    FFixBottomPosition       : Boolean;
    FStretchHeightWithBand   : Boolean;
    FCellHorizAlignment: THorizAlignment;
    FCellVertAlignment : TVertAlignment;
    FBrush             : TBrush;
    FPen               : TPen;
    FRows              : Word;
    FColumns           : Word;
    FDrawFirstRowLine  : Boolean;
    FFirstRowHeight    : Word;
    FFirstColumnWidth  : Word;


    FFirstColumnJoined : Boolean;
    FFirstRowJoined    : Boolean;

    FColumnSizes       : TStrings;
    FRowSizes          : TStrings;

    FCellColumns       : TList;
    FOnPaintCell : TCPEventHandler;
    FOnDrawLine  : TDLEventHandler;
    FOnPrintImage  : TCPEventHandler;
    FLinebmp     : TBitmap;
    FXLColumn : integer;

    procedure SetBrush(Value : TBrush);
    procedure SetPen(Value : TPen);
    procedure SetRows(Value: Word);
    procedure SetColumns(Value: Word);


    procedure SetFirstRowColor(Value: TColor);
    procedure SetFirstCellColor(Value: TColor);
    procedure SetFirstColumnColor(Value: TColor);
    function GetFirstRowColor: TColor;
    function GetFirstCellColor: TColor;
    function GetFirstColumnColor: TColor;

    procedure SetFirstColumnJoined(Value: Boolean);
    procedure SetFirstRowJoined(Value: Boolean);
    procedure SetDrawFirstRowLine(Value: Boolean);
    procedure SetRowSizes(Value: TStrings);
    procedure SetColumnSizes(Value: TStrings);
    function GetCells(ACol, ARow: Integer): TQRMaxGridCell;
    procedure SetCells(ACol, ARow: Integer; const Value: TQRMaxGridCell);
  protected
    procedure Paint; override;
    procedure Print(OfsX, OfsY: Integer); override;
    procedure StyleChanged(sender : TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Cells[ACol, ARow: Integer]: TQRMaxGridCell Read GetCells Write SetCells;
  published
    property FixBottomPosition: Boolean Read FFixBottomPosition
                                        Write FFixBottomPosition;
    property StretchHeightWithBand: Boolean Read FStretchHeightWithBand
                                            write FStretchHeightWithBand;
    property CellHorizAlignment: THorizAlignment Read FCellHorizAlignment Write FCellHorizAlignment;
    property CellVertAlignment: TVertAlignment Read FCellVertAlignment Write FCellVertAlignment;
    property Columns: Word Read FColumns Write SetColumns;
    property ColumnSizes: TStrings Read FColumnSizes Write SetColumnSizes;
    property Rows: Word Read FRows Write SetRows;
    property RowSizes: TStrings Read FRowSizes Write SetRowSizes;
    property DrawFirstRowLine: Boolean Read FDrawFirstRowLine Write SetDrawFirstRowLine;


    property FirstRowColor: TColor Read GetFirstRowColor Write SetFirstRowColor;
    property FirstColumnColor: TColor Read GetFirstColumnColor Write SetFirstColumnColor;
    property FirstCellColor: TColor Read GetFirstCellColor Write SetFirstCellColor;
    property FirstColumnJoined: Boolean Read FFirstColumnJoined Write SetFirstColumnJoined;
    property FirstRowJoined: Boolean Read FFirstRowJoined Write SetFirstRowJoined;
    property Transparent;
    property Brush : TBrush read FBrush write SetBrush;
    property Pen : TPen read FPen write Setpen;
    property Height default 65;
    property Width default 65;
    property OnPaintCell : TCPEventHandler Read FOnPaintCell Write FOnPaintCell;
    property OnDrawLine : TDLEventHandler Read FOnDrawLine Write FOnDrawLine;
    property OnPrintImage  : TCPEventHandler Read FOnPrintImage Write FOnPrintImage;
    property XLColumn : integer Read FXLColumn Write FXLColumn;
  end;


implementation
uses
  Math, Dialogs, DB, QRExpbld, qrnewxlsxfilt;

const
  CellBorderX = 5;
  CellBorderY = 3;

type
  TQRTempBand = Class(TQRCustomBand)
  end;


constructor TQRMaxGrid.Create(AOwner : TComponent);
var
  I, J : Integer;
  L    : TList;
begin
  inherited Create(AOwner);
  FCellColumns:=TList.Create;
  FColumnSizes:=TStringList.Create;
  FRowSizes:=TStringList.Create;
  Width:=65;
  Height:=65;
  FPen:=TPen.Create;
  FBrush:=TBrush.Create;
  FBrush.Color:=clWhite;
  FBrush.OnChange:=StyleChanged;
  FPen.OnChange:=StyleChanged;
  FRows:=3;
  FColumns:=3;
  For I:=1 to 3 Do
    begin
      L:=TList.Create;
      For J:=1 to 3 Do L.Add(TQRMaxGridCell.Create);
      FCellColumns.Add(L);
    end;
  Transparent:=False;
  FFirstRowHeight:=0;
  FFirstColumnWidth:=0;
  FirstRowColor:=clWhite;
  FirstColumnColor:=clWhite;
  FFirstColumnJoined:=False;
  FFirstRowJoined:=False;
  FirstCellColor:=clWhite;
  FDrawFirstRowLine:=True;
  FLinebmp := TBitmap.create;
end;

destructor TQRMaxGrid.Destroy;
var
  I, J : Integer;
  L    : TList;
begin
  FPen.Free;
  FBrush.Free;
  FColumnSizes.Free;
  FRowSizes.Free;
  For I:=1 to FCellColumns.Count Do
    begin
      L:=TList(FCellColumns[I-1]);
      For J:=L.Count DownTo 1 Do TQRMaxGridCell(L[J-1]).Free;
      L.Free;
    end;
  FCellColumns.Free;
  inherited Destroy;
  FLinebmp.Free;
end;

function TQRMaxGrid.GetCells(ACol, ARow: Integer): TQRMaxGridCell;
begin
  try
    Result:=TQRMaxGridCell(TList(FCellColumns[ACol])[ARow]);
  except
    Result:=NIL;
  end;
end;

procedure TQRMaxGrid.SetCells(ACol, ARow: Integer; const Value: TQRMaxGridCell);
begin
end;

procedure TQRMaxGrid.SetColumnSizes(Value: TStrings);
var
  PAll, X: Integer;
begin
  FColumnSizes.Assign(Value);
  While FColumnSizes.Count>FColumns Do FColumnSizes.Delete(FColumnSizes.Count-1);
  PAll:=0;
  For X:=1 to FColumnSizes.Count Do
    begin
      try
        PAll:=PAll+StrToInt(FColumnSizes[X-1]);
      except
        FColumnSizes[X-1]:='20';
        PAll:=PAll+20;
      end;
    end;
  If FColumnSizes.Count=Columns Then
    begin
      If Frame.DrawLeft Then PAll:=PAll+Frame.Width;
      If Frame.DrawRight Then PAll:=PAll+Frame.Width;
      Width:=Pall;
    end;
  Invalidate;
end;

procedure TQRMaxGrid.SetRowSizes(Value: TStrings);
var
  PAll, X: Integer;
begin
  FRowSizes.Assign(Value);
  While FRowSizes.Count>FRows Do FRowSizes.Delete(FRowSizes.Count-1);
  PAll:=0;
  For X:=1 to FRowSizes.Count Do
    begin
      try
        PAll:=PAll+StrToInt(FRowSizes[X-1]);
      except
        FRowSizes[X-1]:='20';
        PAll:=PAll+20;
      end;
    end;
  If FRowSizes.Count=Rows Then
    begin
      If Frame.DrawTop Then PAll:=PAll+Frame.Width;
      If Frame.DrawBottom Then PAll:=PAll+Frame.Width;
      Height:=Pall;
    end;
  Invalidate;
end;


procedure TQRMaxGrid.SetColumns(Value: Word);
var
  L: TList;
  I: Integer;
begin
  FColumns:=Value;
  While FColumnSizes.Count>FColumns Do FColumnSizes.Delete(FColumnSizes.Count-1);
  While FCellColumns.Count>Value Do
    begin
      L:=TList(FCellColumns[FCellColumns.Count-1]);
      For I:=1 to L.Count Do TQRMaxGridCell(L[I-1]).Free;
      FCellColumns.Delete(FCellColumns.Count-1);
      L.Free;
    end;
  While FCellColumns.Count<Value Do
    begin
      L:=TList.Create;
      For I:=1 to Rows Do L.Add(TQRMaxGridCell.Create);
      FCellColumns.Add(L);
    end;
  Invalidate;
end;

procedure TQRMaxGrid.SetRows(Value: Word);
var
  I : Integer;
  L : TList;
begin
  FRows:=Value;
  While FRowSizes.Count>FRows Do FRowSizes.Delete(FRowSizes.Count-1);
  For I:=1 to FColumns Do
    begin
      L:=FCellColumns[I-1];
      While L.Count>Value Do
        begin
          TQRMaxGridCell(L[L.Count-1]).Free;
          L.Delete(L.Count-1);
        end;
      While L.Count<Value Do L.Add(TQRMaxGridCell.Create);
    end;
  Invalidate;
end;

procedure TQRMaxGrid.StyleChanged(Sender : TObject);
begin
(*  If (Sender is TBrush) AND (Not (FFirstRowJoined or FFirstColumnJoined)) Then
    begin
      FFirstCellColor:=FBrush.Color;
      FFirstColumnColor:=FBrush.Color;
      FFirstRowColor:=FBrush.Color;
    end;*)
  Invalidate;
end;

procedure TQRMaxGrid.SetBrush(Value : TBrush);
begin
  If (Not (FFirstRowJoined or FFirstColumnJoined)) AND
     (Value.Color<>FBrush.Color) Then
    begin
      If FirstCellColor=FBrush.Color Then FirstCellColor:=Value.Color;
      If FirstColumnColor=FBrush.Color Then FirstColumnColor:=Value.Color;
      If FirstRowColor=FBrush.Color Then FirstRowColor:=Value.Color;
    end;
  FBrush.Assign(Value);
  Invalidate;
end;

procedure TQRMaxGrid.SetPen(Value : TPen);
begin
  FPen.Assign(value);
end;

procedure TQRMaxGrid.SetDrawFirstRowLine(Value: Boolean);
begin
  FDrawFirstRowLine:=Value;
  Invalidate;
end;
{
procedure TQRMaxGrid.SetFirstRowHeight(Value: Word);
begin
  FFirstRowHeight:=Value;
  Invalidate;
end;

procedure TQRMaxGrid.SetFirstColumnWidth(Value: Word);
begin
  FFirstColumnWidth:=Value;
  Invalidate;
end;
}

procedure TQRMaxGrid.SetFirstCellColor(Value: TColor);
begin
  Cells[0,0].Brush.Color:=Value;
  Invalidate;
end;

procedure TQRMaxGrid.SetFirstRowColor(Value: TColor);
var
  I: Integer;
begin
  For I:=1 to Columns-1 do
    Cells[I,0].Brush.Color:=Value;
  Invalidate;
end;

procedure TQRMaxGrid.SetFirstColumnColor(Value: TColor);
var
  I: Integer;
begin
  For I:=1 to Rows-1 do
    Cells[0,I].Brush.Color:=Value;
  Invalidate;
end;

function TQRMaxGrid.GetFirstColumnColor: TColor;
begin
  Result:=Cells[0,Rows-1].Brush.Color;

end;

function TQRMaxGrid.GetFirstRowColor: TColor;
begin
  Result:=Cells[Columns-1,0].Brush.Color;

end;

function TQRMaxGrid.GetFirstCellColor: TColor;
begin
  Result:=Cells[0,0].Brush.Color;
end;


procedure TQRMaxGrid.SetFirstColumnJoined(Value: Boolean);
begin
  FFirstColumnJoined:=Value;
  Invalidate;
end;

procedure TQRMaxGrid.SetFirstRowJoined(Value: Boolean);
begin
  FFirstRowJoined:=Value;
  Invalidate;
end;

procedure TQRMaxGrid.Paint;
var
  aRect: TRect;
  AllWidth, AllHeight,
  X, Y, Q, I, J,
  RestHeight, RestWidth, P, DX, DY: Integer;


  function GetColWidth(I: Integer): Integer;
  begin
    If I<FColumnSizes.Count Then
      Result:=StrToInt(FColumnSizes[I])
    Else
    If FColumnSizes.Count>0 Then
      Result:=Round(RestWidth/(Columns-FColumnSizes.Count))
    Else
      Result:=AllWidth DIV Columns;
  end;

  function GetRowHeight(I: Integer): Integer;
  begin
    If I<FRowSizes.Count Then
      Result:=StrToInt(FRowSizes[I])
    Else
    If FRowSizes.Count>0 Then
      Result:=Round(RestHeight/(Rows-FRowSizes.Count))
    Else
      Result:=AllHeight DIV Rows;
  end;

begin
  with Canvas do
    begin
      Pen := FPen;
      Brush := FBrush;


      AllWidth:=Width;
      If Frame.DrawLeft Then
        begin
          AllWidth:=AllWidth-Frame.Width;
          DX:=Frame.Width;
        end
      Else
        DX:=0;
      If Frame.DrawRight Then AllWidth:=AllWidth-Frame.Width;

      AllHeight:=Height;
      If Frame.DrawTop Then
        begin
          AllHeight:=AllHeight-Frame.Width;
          DY:=Frame.Width;
        end
      Else
        DY:=0;
      If Frame.DrawBottom Then AllHeight:=AllHeight-Frame.Width;

      RestWidth:=AllWidth;
      For X:=1 to FColumnSizes.Count Do RestWidth:=RestWidth-StrToInt(FColumnsizes[X-1]);
      RestHeight:=AllHeight;
      For X:=1 to FRowSizes.Count Do RestHeight:=RestHeight-StrToInt(FRowsizes[X-1]);

      If Not Transparent Then
        begin
          Q:=0;
          For I:=0 to Columns-1 Do
            begin
              P:=0;
              For J:=0 to Rows-1 Do
                begin
                  Brush.Assign(Cells[I,J].Brush);
                  FillRect(Rect(Q+DX,P+DY,Q+GetColWidth(I)+DX,P+GetRowHeight(J)+DY));
                  P:=P+GetRowHeight(J);
                end;
              Q:=Q+GetColWidth(I);
            end;
        end;

      If Rows>1 Then
        begin
          P:=0;
          For Y:=1 to Rows-1 Do
            begin
              P:=P+GetRowHeight(Y-1);
              If (Y<>1) OR DrawFirstRowLine Then
                begin
                  If FirstColumnJoined Then
                    MoveTo(GetColWidth(0)+DX,P+DY)
                  Else
                    MoveTo(0,P+DY);
                  LineTo(Width,P+DY);
                end;
            end;
        end;
      If Columns>1 Then
        begin
          P:=0;
          For X:=1 to Columns-1 Do
            begin
              P:=P+GetColWidth(X-1);
              If FirstRowJoined Then
                MoveTo(P+DX,GetRowHeight(0)+DY)
              Else
                MoveTo(P+DX,0);
              LineTo(P+DX,Height);
            end;
        end;
    end;
  PaintCorners;
  aRect := GetClientRect;
  dec(aRect.Bottom);
  dec(aRect.Right);
  //TQRPFrame(Frame).PaintIt(Canvas, aRect, Screen.PixelsPerInch / 254 * Zoom/100, Screen.PixelsPerInch / 254 * Zoom/100);
end;

procedure TQRMaxGrid.Print(OfsX, OfsY: Integer);
var
  PX, PY, P,
  RestWidth,
  RestHeight,
  AllWidth,
  AllHeight  : Extended;
  X, Y       : Integer;
  DX, DY     : Extended;
  C          : TQRMaxGridCell;
  expShape   : TQRShape;
  lineX, lineY : integer;
  pictrect   : TRect;
  expimage  : TQRImage;
  cancelLine: boolean;
  useLinebmp: boolean;

  function GetColWidth(I: Integer): Extended;
  begin
    If I<FColumnSizes.Count Then
      Result:=StrToFloat(FColumnSizes[I]) / Screen.PixelsPerInch * 254
    Else
    If FColumnSizes.Count>0 Then
      Result:=RestWidth/(Columns-FColumnSizes.Count)
    Else
      Result:=AllWidth/Columns;
  end;

  function GetRowHeight(I: Integer): Extended;
  begin
    If I<FRowSizes.Count Then
      Result:=StrToFloat(FRowSizes[I]) / Screen.PixelsPerInch * 254
    Else
    If FRowSizes.Count>0 Then
      Result:=RestHeight/(Rows-FRowSizes.Count)
    Else
      Result:=AllHeight/Rows;
  end;

  procedure ExportLine( VorH : string; Xpos, Ypos, len : integer; lcolor : TColor);
  begin
       expShape := TQRShape.Create(self);
       if VorH = 'H' then
       begin
         expShape.Shape := qrsHorline;
         // bodge.
         expShape.Width := len + 1*round((screen.PixelsPerInch/254)/qrprinter.XFactor);
         expShape.Height := 1;
       end
       else
       begin
         expShape.Shape := qrsVertLine;
         expShape.Width := 1;
         expShape.Height := len;
       end;
       expShape.Pen.Style := psSolid;
       expShape.Pen.Width := 1;
       expShape.Brush.Style := bsClear;
       expShape.Pen.Color := lcolor;
       TQuickrep(parentreport).ExportFilter.AcceptGraphic( XPos, YPos, expShape);
       expShape.free;
  end;

  procedure ExportLineImage( VorH : string; Xpos, Ypos, len : integer; lcolor : TColor);
  begin
        expimage := TQRImage.Create(self);
        if VorH = 'H' then
              expimage.Name := 'LineImage_H'
        else
              expimage.Name := 'LineImage_V';

        expimage.Width := FLinebmp.Width;
        expimage.Height := FLinebmp.Height;
        expimage.Picture.Assign(FLinebmp);
        TQuickrep(parentreport).ExportFilter.AcceptGraphic( xpos, ypos, expimage);
        expimage.free;

        exit;

       expShape := TQRShape.Create(self);
       if VorH = 'H' then
       begin
         expShape.Shape := qrsHorline;
         // bodge.
         expShape.Width := len + 1*round((screen.PixelsPerInch/254)/qrprinter.XFactor);
         expShape.Height := 1;
       end
       else
       begin
         expShape.Shape := qrsVertLine;
         expShape.Width := 1;
         expShape.Height := len;
       end;
       expShape.Pen.Style := psSolid;
       expShape.Pen.Width := 1;
       expShape.Brush.Style := bsClear;
       expShape.Pen.Color := lcolor;
       TQuickrep(parentreport).ExportFilter.AcceptGraphic( XPos, YPos, expShape);
       expShape.free;
  end;

var
  AX, AY    : Real;
  ACaption  : String;
  ARect     : TRect;
  HA        : THorizAlignment;
  VA        : TVertAlignment;
  BKMode    : Integer;
  OrgHeight : Integer;
  gInfoRec : TExportInforec;
begin
  If (Columns=0) or (Rows=0) Then Exit;

  OrgHeight:=Height;

  if FixBottomPosition and (Parent is TQRCustomBand)then
    OfsY:=OfsY+Round(TQRTempBand(Parent).Expanded);
  if StretchHeightWithBand then
    Height:=Height+Round(TQRTempBand(Parent).Expanded*ParentReport.QRPrinter.YFactor);

  if {ParentReport.FinalPass and} Enabled then
    begin
      BKMode:=GetBKMode(QRPrinter.Canvas.Handle);
      If Transparent Then
        SetBkMode(QRPrinter.Canvas.Handle, 1)
      Else
        SetBkMode(QRPrinter.Canvas.Handle, 0);

      QRPrinter.Canvas.Brush := Brush;
      QRPrinter.Canvas.Pen := Pen;
      with QRPrinter, Canvas do
        begin

          {---- draw grid background ---}
          If not Transparent Then
            FillRect(rect(XPos(OfsX + Size.Left),
                          YPos(OfsY + Size.Top),
                          XPos(OfsX+Size.Left + Size.Width),
                          YPos(OfsY + Size.Top + Size.Height)));
          {---- export grid background ---}
          If not Transparent and TQuickrep(parentreport).exporting and (brush.Color<>clWhite) Then
          begin
            expShape := TQRShape.Create(self);
            expShape.Shape := qrsRectangle;
            expShape.Pen.Style := psClear;
            expShape.Brush.Style := bsSolid;
            expShape.Brush.Color := Brush.Color;
            expShape.Width := self.Width;
            expShape.Height := self.Height;
            TQuickrep(parentreport).ExportFilter.AcceptGraphic( XPos(OfsX + Size.Left),YPos(OfsY + Size.Top), expShape);
            expShape.free;
          end;
          AllWidth:=Size.Width;
          If Frame.DrawLeft Then
            begin
              AllWidth:=AllWidth-round(Frame.Width / Screen.PixelsPerInch * 254 );
              DX:=round(Frame.Width / Screen.PixelsPerInch * 254 );
            end
          Else
            DX:=0;
          If Frame.DrawRight Then AllWidth:=AllWidth-round(Frame.Width / Screen.PixelsPerInch * 254 );

          AllHeight:=Size.Height;
          If Frame.DrawTop Then
            begin
              AllHeight:=AllHeight-round(Frame.Width / Screen.PixelsPerInch * 254 );
              DY:=round(Frame.Width / Screen.PixelsPerInch * 254 );
            end
          Else
            DY:=0;
          If Frame.DrawBottom Then AllHeight:=AllHeight-round(Frame.Width / Screen.PixelsPerInch * 254 );

          RestWidth:=AllWidth;
          For X:=1 to FColumnSizes.Count Do RestWidth:=RestWidth-GetColWidth(X-1);
          RestHeight:=AllHeight;
          For X:=1 to FRowSizes.Count Do RestHeight:=RestHeight-GetRowHeight(X-1);
          // draw cell backgrounds
          If Not Transparent Then
          begin
              AX:=0;
              For X:=0 to Columns-1 Do
                begin
                  AY:=0;
                  For Y:=0 to Rows-1 Do
                  begin
                      Brush.Assign(Cells[X,Y].Brush);
                      FillRect(Rect(XPos(OfsX + Size.Left + AX + DX),
                                    YPos(OfsY + Size.Top + AY + DY),
                                    XPos(OfsX + Size.Left + AX + GetColWidth(X) + DX),
                                    YPos(OfsY + Size.Top + AY + GetRowHeight(Y) + DY)));
                      {----------- export cell background -----------}
                      If TQuickrep(parentreport).exporting  and (brush.Color<>clWhite) Then
                      begin
                         expShape := TQRShape.Create(self);
                         expShape.Shape := qrsRectangle;
                         expShape.Pen.Style := psClear;
                         expShape.Brush.Style := bsSolid;
                         expShape.Brush.Color := Cells[X,Y].Brush.Color;
                         expShape.Width := round(GetColWidth(X)*QRPrinter.XFactor);
                         expShape.Height := round(GetRowHeight(Y)*QRPrinter.YFactor);
                         TQuickrep(parentreport).ExportFilter.AcceptGraphic( XPos(OfsX + Size.Left + AX + DX),
                                                                             YPos(OfsY + Size.Top + AY + DY),
                                                                             expShape);
                         expShape.free;
                      end;
                      pictrect := Rect(XPos(OfsX + Size.Left + AX + DX),  YPos(OfsY + Size.Top + AY + DY),
                                    XPos(OfsX + Size.Left + AX + GetColWidth(X) + DX),
                                    YPos(OfsY + Size.Top + AY + GetRowHeight(Y) + DY));
                      if assigned( FonPrintImage) then
                      begin
                          FOnPrintImage( self.Cells[X,Y], X,Y,pictrect, canvas);
                      end;
                      {-------------------- print cell picture ------------}
                      if Cells[X,Y].Picture <> nil then
                      begin
                           pictrect := Rect(XPos(OfsX + Size.Left + AX + DX + (Cells[X,Y].PicXoff * QRPrinter.XFactor)),
                                            YPos(OfsY + Size.Top + AY + DY + (Cells[X,Y].PicYoff * QRPrinter.YFactor)),
                              XPos(OfsX + Size.Left + AX + (cells[X,Y].Picture.Width * QRPrinter.XFactor) + (Cells[X,Y].PicXoff * QRPrinter.XFactor) + DX),
                              YPos(OfsY + Size.Top + AY + (cells[X,Y].Picture.Height * QRPrinter.YFactor)  + DY + (Cells[X,Y].PicYoff * QRPrinter.YFactor)));
                           if qrprinter.Destination=qrdPrinter then
                              canvas.StretchDraw(pictrect, Cells[X,Y].Picture.Graphic)
                           else
                              canvas.Draw(pictrect.Left + Cells[X,Y].PicXoff, pictrect.Top + Cells[X,Y].PicYoff, Cells[X,Y].Picture.Graphic);
                           If TQuickrep(parentreport).exporting Then
                           begin
                                expimage := TQRImage.Create(self);
                                expimage.Name := self.Name+trim(inttostr(X))+trim(inttostr(Y));
                                expimage.Width := Cells[X,Y].Picture.Graphic.Width;
                                expimage.Height := Cells[X,Y].Picture.Graphic.Height;
                                expimage.Picture.Assign(Cells[X,Y].Picture.Graphic);
                                TQuickrep(parentreport).ExportFilter.AcceptGraphic( XPos(OfsX + Size.Left + AX + DX+ (Cells[X,Y].PicXoff / QRPrinter.XFactor)),
                                                                        YPos(OfsY + Size.Top + AY + DY + (Cells[X,Y].PicYoff / QRPrinter.YFactor)), expimage);
                                expimage.free;
                           end;
                      end;
                      AY:=AY+GetRowHeight(Y);
                  end;
                  AX:=AX+GetColWidth(X);
                end;
            end;

          If Rows>1 Then
            begin
              P:=0;
              For Y:=1 to Rows-1 Do
              begin
                  P:=P+GetRowHeight(Y-1);
                  If (Y<>1) OR DrawFirstRowLine Then
                  begin
                      If FirstColumnJoined Then
                      begin
                        MoveTo(XPos(OfsX + Size.Left + GetColWidth(0) + DX), YPos(OfsY + Size.Top + P+DY));
                        lineX := trunc(XPos(OfsX + Size.Left + GetColWidth(0) + DX));
                        lineY := trunc(YPos(OfsY + Size.Top + P+DY));
                      end
                      Else
                      begin
                        MoveTo(XPos(OfsX + Size.Left), YPos(OfsY + Size.Top + P+DY));
                        lineX := trunc(XPos(OfsX + Size.Left));
                        lineY := trunc(YPos(OfsY + Size.Top + P+DY));
                      end;
                      cancelLine := false;
                      useLinebmp := false;
                      Flinebmp.Width := self.Width;
                      Flinebmp.Height := 1;
                      if assigned(FOnDrawline) then
                                 FOnDrawline(self,XPos(OfsX + Size.Left), YPos(OfsY + Size.Top + P+DY),linex,liney,canvas,FLinebmp, cancelLine,useLinebmp);
                      if useLinebmp then
                      begin
                          canvas.Draw(XPos(OfsX + Size.Left), YPos(OfsY + Size.Top + P+DY), Flinebmp);
                          // export the grid line
                          if TQuickrep(parentreport).exporting then
                            ExportLineImage( 'H', lineX, lineY, round(allWidth*QRPrinter.XFactor), clBlack);
                      end
                      else if not cancelLine then
                      begin
                          LineTo(XPos(OfsX + Size.Left + Size.Width), YPos(OfsY + Size.Top + P+DY));
                          // export the grid line
                          if TQuickrep(parentreport).exporting then
                            ExportLine( 'H', lineX, lineY, round(allWidth*QRPrinter.XFactor), clBlack);
                      end;
                  end;
              end;
          end;
          If Columns>1 Then
            begin
              P:=0;
              For X:=1 to Columns-1 Do
                begin
                  P:=P+GetColWidth(X-1);
                  If FirstRowJoined Then
                  begin
                    MoveTo(XPos(OfsX + Size.Left + P+DX), YPos(OfsY + Size.Top + GetRowHeight(0)+DY));
                    lineX := trunc(XPos(OfsX + Size.Left + P+DX));
                    lineY := trunc(YPos(OfsY + Size.Top + GetRowHeight(0)+DY));
                  end
                  Else
                  begin
                    MoveTo(XPos(OfsX + Size.Left + P+DX), YPos(OfsY + Size.Top));
                    lineX := trunc(XPos(OfsX + Size.Left + P+DX));
                    lineY := trunc(YPos(OfsY + Size.Top));
                  end;
                      cancelLine := false;
                      useLinebmp := false;
                      Flinebmp.Width := self.Width;
                      Flinebmp.Height := 1;
                      if assigned(FOnDrawline) then
                                 FOnDrawline(self,XPos(OfsX + Size.Left), YPos(OfsY + Size.Top + P+DY),linex,liney,canvas,FLinebmp, cancelLine,useLinebmp);
                      if useLinebmp then
                      begin
                          canvas.Draw(XPos(OfsX + Size.Left), YPos(OfsY + Size.Top + P+DY), Flinebmp);
                          // export the grid line
                          if TQuickrep(parentreport).exporting then
                            ExportLineImage( 'V', lineX, lineY, round(allWidth*QRPrinter.XFactor), clBlack);
                      end
                      else if not cancelLine then
                      begin
                         LineTo(XPos(OfsX + Size.Left + P+DX), YPos(OfsY + Size.Top + Size.Height));
                         // export the grid line
                         if TQuickrep(parentreport).exporting then
                            ExportLine( 'V', lineX, lineY, self.Height, clBlack);
                      end;
                end;
            end;

          {--- draw cell captions ---}

          PX:=Pen.Width+CellBorderX;
          For X:=0 to Columns-1 Do
            begin
              PY:=Pen.Width+CellBorderY;
              For Y:=0 to Rows-1 Do
                begin
                  If Cells[X,Y].Caption<>'' Then
                    begin
                      C:=Cells[X,Y];
                      aCaption:=C.Caption;

                      AX := OfsX + Size.Left + PX + DX;
                      AY := OfsY + Size.Top + PY + DY;

                      If Not C.ParentFont Then Canvas.Font.Assign(C.Font)
                      Else Canvas.Font.Assign(Self.Font);

                      If C.HorizAlignment=haNone Then
                        HA:=CellHorizAlignment
                      Else
                        HA:=C.HorizAlignment;

                      aRect := Rect(XPos(AX),
                                    YPos(AY),
                                    XPos(AX - 2 * (Pen.Width + CellBorderX) + GetColWidth(X)),
                                    YPos(AY - 2 * (Pen.Width + CellBorderY) + GetRowHeight(Y)));

                      case HA of
                        haNone,
                        haLeft  : SetTextAlign(Canvas.Handle, TA_Left + TA_Top + TA_NoUpdateCP);
                        haRight : begin
                                    SetTextAlign(Canvas.Handle, TA_Right + TA_Top + TA_NoUpdateCP);
                                    AX := AX + GetColWidth(X) - 2 * (Pen.Width + CellBorderX);
                                    if fsItalic in Font.Style then
                                      AX := AX - (Self.ParentReport.TextWidth(Font, ' '));
                                  end;
                        haCenter: begin
                                    SetTextAlign(Canvas.Handle, TA_Center + TA_Top + TA_NoUpdateCP);
                                    AX := AX + (GetColWidth(X) - 2 * (Pen.Width + CellBorderX)) / 2;
                                  end;
                      end;

                      If C.VertAlignment=vaNone Then
                        VA:=CellVertAlignment
                      Else
                        VA:=C.VertAlignment;
                      Case VA of
                        vaNone,
                        vaTop    : ;
                        vaCenter : begin
                                     AY := AY + (aRect.Bottom-ARect.Top-Self.ParentReport.TextHeight(Font,'Yy'))
                                               /(2*Self.ParentReport.QRPrinter.YFactor);
                                   end;
                        vaBottom : begin
                                     AY := AY + (aRect.Bottom-ARect.Top-Self.ParentReport.TextHeight(Font,'Yy'))
                                               /(Self.ParentReport.QRPrinter.YFactor);
                                   end;
                      end;
                      {------------ call cellPaint event ----------------}
                      if assigned(FOnPaintCell) then
                            FOnPaintCell( self, X, Y, arect, Canvas );

                      Canvas.Brush.Assign(Cells[X,Y].Brush);
                      Canvas.Font.Assign(Cells[X,Y].Font);
                      ExtTextOut(Canvas.Handle, XPos(AX), YPos(AY),
                                 ETO_CLIPPED, @aRect, @aCaption[1], length(aCaption), nil);
                      {------------ Export text ----------------}
                      If TQuickrep(parentreport).exporting Then
                      begin
                            if ( TQuickrep(parentreport).ExportFilter is TQRXLSXDocumentfilter ) then
                            begin
                               ginforec.Font := canvas.Font;
                               ginforec.Xpos := Xpos(AX);
                               ginforec.Ypos := Ypos(AY) + self.top;
                               if (X=0) and (Y=0) and (self.FirstCellColor <> clWhite) then
                                  ginforec.BGColor := FirstCellColor
                               else if (Y=0) and (self.FirstRowColor <> clWhite) then
                                  ginforec.BGColor := FirstRowColor
                               else if (X=0) and (self.FirstColumnColor <> clWhite) then
                                  ginforec.BGColor := FirstColumnColor
                               else
                                   ginforec.BGColor := cells[X,Y].Brush.Color;
                               ginforec.Text := cells[X,Y].Caption;
                               ginforec.Column := FXLColumn + X;
                               ginforec.ExportAs := cells[X,Y].ExportType;
                               ginforec.XLNumFormat := cells[X,Y].XLNumFormat;
                               if cells[X,Y].HorizAlignment = haCenter then
                                    ginforec.Alignment := TAlignment.taCenter
                               else if cells[X,Y].HorizAlignment = haRight then
                                    ginforec.Alignment := TAlignment.taRightJustify
                               else
                                    ginforec.Alignment := TAlignment.taLeftJustify;
                               TQuickrep(parentreport).ExportFilter.TextOutRec(gInfoRec);
                            end
                            else
                               TQuickrep(parentreport).ExportFilter.TextOut(AX, AY, canvas.Font, canvas.Brush.color, taLeftJustify, cells[X,Y].Caption);
                      end;
                    end;
                  PY:=PY+GetRowHeight(Y);
                end;
              PX:=PX+GetColWidth(X);
            end;
        end;
      SetBkMode(QRPrinter.Canvas.Handle, BKMode)
    end;
{
  if Frame.AnyFrame and enabled then
    TQRPFrame(Frame).PaintIt(ParentReport.QRPrinter.Canvas,
      Rect(ParentReport.QRPrinter.XPos(OfsX + Size.Left),
      ParentReport.QRPrinter.YPos(OfsY + Size.Top),
      ParentReport.QRPrinter.XPos(OfsX + Size.Left + Size.Width),
      ParentReport.QRPrinter.YPos(OfsY + Size.Top + Size.Height)),
      ParentReport.QRPrinter.XFactor,
      ParentReport.QRPrinter.YFactor); }


  Height:=OrgHeight;
end;


{--------------------------------------------------------------------------------}
{--------------------------------------------------------------------------------}

constructor TQRMaxGridCell.Create;
begin
  Font:=TFont.Create;
  Brush:=TBrush.Create;
  ParentFont:=True;
  Picture := nil;
  PicXoff := 0;
  PicYoff := 0;
end;

{--------------------------------------------------------------------------------}

destructor TQRMaxGridCell.Destroy;
begin
  Font.Free;
  Brush.Free;
  Inherited Destroy;
end;



end.
