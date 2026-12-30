unit QRColorBox;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, system.UITypes;

type
  TQRColorBox = class(TCustomControl)
 protected
    FColorval : TColor;
    FColor : TColor;
    FBackgroundColor : TColor;
    procedure setColor( acolor : TColor);
    function getColor : TColor;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);override;
    procedure MouseMove(Shift: TShiftState; X,  Y: Integer);override;
    procedure Paint; override;
  private
    srect1, srect2, srect3 : TRect;
    rv, gv, bv : byte;
    thumb1, thumb2, thumb3 : TRect;
    drag1, drag2, drag3 : boolean;
    thumbextra, thumbwidth, tmouseoffset : integer;
    button1 : TRect;
    joinThumbs : boolean;
    procedure drawSlider( srect, thumb : TRect);
    function makeThumb( srect : TRect; thumbpos : integer): TRect;
    function hit( hrect : TRect; x,y : integer) : boolean;
  public
    constructor Create(Owner : TComponent); override;
  published
    property Color : TColor read getColor write setColor;
    property BackgroundColor : TColor read FBackgroundColor write FBackgroundColor;
  end;


implementation

procedure GetRGB(Col: TColor; var R, G, B: Byte);
var
  Color: $0..$FFFFFFFF;
begin
  Color := ColorToRGB(Col);
  R := ($000000FF and Color);
  G := ($0000FF00 and Color) Shr 8;
  B := ($00FF0000 and Color) Shr 16;
end;

procedure DrawButton( dbutton : TRect; canvas : TCanvas; btnTxt : string; highlight : boolean );
var
    h1, h2 : integer;
begin
    h1 := (dbutton.Height div 2) -1; // 13
    h2 := h1-1;// 12
    canvas.Pen.Style := psClear;
    canvas.Brush.Color := rgb(240,240,240);
    canvas.Rectangle(dbutton.Left, dbutton.top, dbutton.right, dbutton.bottom-h1);
    canvas.Brush.Color := rgb(214,214,214);
    canvas.Rectangle(dbutton.Left, dbutton.top+h1, dbutton.right, dbutton.bottom);
    canvas.Pen.Style := psSolid;
    canvas.Pen.Color := rgb(235,235,235);
    canvas.MoveTo(dbutton.Left,dbutton.top+h2);
    canvas.LineTo(dbutton.Right,dbutton.top+h2);

    canvas.Brush.Style := bsClear;;
    canvas.Pen.Color := rgb(112,112,112);
    canvas.Rectangle(dbutton);
    canvas.Pen.Color := rgb(251,251,251);
    canvas.Rectangle(dbutton.Left+1, dbutton.top+1, dbutton.right-1, dbutton.bottom-1);

    canvas.TextOut(dbutton.Left + 5,dbutton.top+canvas.Font.Size, btntxt);
end;

constructor TQRColorBox.Create(Owner : TComponent);
begin
    inherited Create(Owner);
    srect1 := rect( 10, 30, 400, 50);
    thumb1 := makeThumb(srect1, 0);
    srect2 := rect( 10, 70, 400, 90);
    thumb2 := makeThumb(srect2, 0);
    srect3 := rect( 10, 110, 400, 130);
    thumb3 := makeThumb(srect3, 0);
    rv := 0;
    gv := 0;
    bv := 0;
    width := 420;
    height := 420;
    FColor := clWhite;
    FBackgroundColor := clBtnFace;
end;

procedure TQRColorBox.Paint;
begin
    canvas.Brush.Color := FBackgroundColor;
    canvas.Rectangle(clientrect);

    canvas.TextOut(10, 180, format('RED   %3.3d',[ rv]));
    canvas.TextOut(10, 200, format('GREEN %3.3d',[ gv]));
    canvas.TextOut(10, 220, format('BLUE  %3.3d',[ bv]));
    drawSlider(srect1, thumb1);
    drawSlider(srect2, thumb2);
    drawSlider(srect3, thumb3);
    //savecolor := canvas.Brush.Color;
    canvas.Brush.Color := FColor;
    canvas.Rectangle(200, 140, 400, 260);
    //canvas.Brush.Color := savecolor;
    button1 := rect(10, 140, 105, 168);
    DrawButton( button1, canvas, 'Thumbs are free', false);
end;


function TQRColorBox.hit( hrect : TRect; x,y : integer) : boolean;
begin
     result := (x > hrect.Left) and ( x < hrect.Right) and (Y>hrect.top) and (y<hrect.Bottom);
     if result then tmouseoffset := x - hrect.Left;

end;

function TQRColorBox.makeThumb( srect : TRect; thumbpos : integer): TRect;
begin
    thumbextra := 5;
    thumbwidth := 12;
    result := rect(srect.Left+thumbpos,srect.Top-thumbextra, srect.Left+thumbpos+thumbwidth,srect.Top+srect.Height + thumbextra);
end;

procedure TQRColorBox.drawSlider( srect, thumb : TRect);
begin
    canvas.brush.Style := bsSolid;
    canvas.Pen.Style := psClear;
    canvas.brush.Color := FBackgroundColor;
    canvas.Rectangle(rect(srect.Left, srect.Top-thumbextra, srect.Right+2, srect.Bottom + thumbextra+2));

    canvas.Pen.Style := psSolid;
    canvas.Pen.Color := clblack;
    canvas.brush.Color := clScrollbar;
    canvas.Rectangle(srect);
    canvas.Brush.Color := rgb(220,220,220);
    canvas.Rectangle(thumb);
    canvas.Pen.Color := clsilver;
    canvas.MoveTo(thumb.Left, thumb.top);
    canvas.LineTo(thumb.Left+thumb.width, thumb.top);
    canvas.MoveTo(thumb.Left, thumb.top);
    canvas.LineTo(thumb.Left, thumb.top+thumb.height);
end;

function TQRColorBox.getColor : TColor;
begin
    result := rgb(rv,gv,bv);
end;

procedure TQRColorBox.setColor( acolor : TColor);
var
      thumbpos : integer;
      savecolor : TColor;
begin
      FColorval := acolor;
      FColor := acolor;
      GetRGB(acolor, rv,gv,bv);

      thumbpos := trunc((rv*(srect1.Width-thumbwidth))/255.0);
      thumb1 := self.makeThumb(srect1, thumbpos);
      drawSlider( srect1, thumb1);

      thumbpos := trunc((gv*(srect1.Width-thumbwidth))/255.0);
      thumb2 := self.makeThumb(srect2, thumbpos);
      drawSlider( srect2, thumb2);

      thumbpos := trunc((bv*(srect1.Width-thumbwidth))/255.0);
      thumb3 := self.makeThumb(srect3, thumbpos);
      drawSlider( srect3, thumb3);
      canvas.Brush.Color := FBackgroundColor;
      canvas.TextOut(10, 180, format('RED   %3.3d',[ rv]));
      canvas.TextOut(10, 200, format('GREEN %3.3d',[ gv]));
      canvas.TextOut(10, 220, format('BLUE  %3.3d',[ bv]));

      savecolor := canvas.Brush.Color;
      canvas.Brush.Color := FColor;
      canvas.Rectangle(200, 140, 400, 260);
      canvas.Brush.Color := savecolor;
end;

procedure TQRColorBox.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
      inherited MouseDown( button, shift, x, y);
      drag1 := hit( thumb1,x,y);
      drag2 := hit( thumb2,x,y);
      drag3 := hit( thumb3,x,y);
end;

procedure TQRColorBox.MouseMove(Shift: TShiftState; X, Y: Integer);
var
    thumbpos, dthumb : integer;
    savecolor : TColor;

    function MoveSlider( slider : TRect; var thumb : TRect; tpos : integer; var cval : byte) : boolean;
    begin
         result := not((thumbpos<0) or ((thumbpos+thumbwidth)> slider.Width));
         if result then
         begin
            thumb := self.makeThumb(slider, tpos);
            drawSlider( slider, thumb);
            cval := trunc(255.0*tpos/(slider.Width-(thumbwidth)));
         end;
    end;
begin
      inherited MouseMove( shift, x, y );
      if drag1 then
      begin
          thumbpos := x-srect1.Left - tmouseoffset;
          dthumb := thumbpos - thumb1.Left;
          if not MoveSlider( srect1,thumb1,thumbpos,rv) then exit;
          if joinThumbs then
          begin
               thumbpos := thumb2.Left + dthumb;
               MoveSlider( srect2,thumb2,thumbpos,gv);

               thumbpos := thumb3.Left + dthumb;
               MoveSlider( srect3,thumb3,thumbpos,bv);
          end;
      end
      else if drag2 then
      begin
          thumbpos := x-srect2.Left - tmouseoffset;
          dthumb := thumbpos - thumb2.Left;
          if not MoveSlider( srect2,thumb2,thumbpos,gv) then exit;
          if joinThumbs then
          begin
               thumbpos := thumb1.Left + dthumb;
               MoveSlider( srect1,thumb1,thumbpos,rv);

               thumbpos := thumb3.Left + dthumb;
               MoveSlider( srect3,thumb3,thumbpos,bv);
          end;
      end
      else if drag3 then
      begin
          thumbpos := x-srect3.Left - tmouseoffset;
          dthumb := thumbpos - thumb3.Left;
          if not MoveSlider( srect3,thumb3,thumbpos,bv) then exit;
          if joinThumbs then
          begin
               thumbpos := thumb1.Left + dthumb;
               MoveSlider( srect1,thumb1,thumbpos,rv);

               thumbpos := thumb2.Left + dthumb;
               MoveSlider( srect2,thumb2,thumbpos,gv);
          end;
      end
      else
           exit;
      canvas.Brush.Color := FBackgroundColor;
      canvas.TextOut(10, 200, format('GREEN %3.3d',[ gv]));
      canvas.TextOut(10, 180, format('RED   %3.3d',[ rv]));
      canvas.TextOut(10, 220, format('BLUE  %3.3d',[ bv]));
      FColorVal := rgb(rv, gv, bv);
      savecolor := canvas.Brush.Color;
      canvas.Brush.Color := FColorVal;
      canvas.Rectangle(200, 140, 400, 260);
      canvas.Brush.Color := savecolor;
end;

procedure TQRColorBox.MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
    thumbpos : integer;
    savecolor : TColor;
begin
      inherited MouseUp(button, shift, x, y );
      if drag1 then drag1 := false;
      if drag2 then drag2 := false;
      if drag3 then drag3 := false;
      if hit(srect1, x,y) and not hit(thumb1, x, y) and not joinThumbs then
      begin
          thumbpos := x-srect1.Left;
          if (thumbpos<0) or ((thumbpos+thumbwidth)> srect1.Width) then exit;

          thumb1 := self.makeThumb(srect1, thumbpos);
          drawSlider( srect1, thumb1);
          rv := trunc(255.0*thumbpos/(srect1.Width-(thumbwidth)));
      end
      else if hit(srect2, x,y) and not hit(thumb2, x, y) and not joinThumbs then
      begin
          thumbpos := x-srect1.Left;
          if (thumbpos<0) or ((thumbpos+thumbwidth)> srect2.Width) then exit;

          thumb2 := self.makeThumb(srect2, thumbpos);
          drawSlider( srect2, thumb2);
          gv := trunc(255.0*thumbpos/(srect2.Width-(thumbwidth)));
      end
      else if hit(srect3, x,y) and not hit(thumb3, x, y) and not joinThumbs then
      begin
          thumbpos := x-srect1.Left;
          if (thumbpos<0) or ((thumbpos+thumbwidth)> srect3.Width) then exit;

          thumb3 := self.makeThumb(srect3, thumbpos);
          drawSlider( srect3, thumb3);
          bv := trunc(255.0*thumbpos/(srect3.Width-(thumbwidth)));
      end
      else
      begin
            if hit(button1, x, y) then
            begin
                  joinThumbs := not joinThumbs;
                  if joinThumbs then
                      drawButton( button1, canvas,'Thumbs are joined',false)
                  else
                      drawButton( button1, canvas,'Thumbs are free',false)
            end;
            exit;
      end;
      canvas.Brush.Color := FBackgroundColor;
      canvas.TextOut(10, 180, format('RED   %3.3d',[ rv]));
      canvas.TextOut(10, 200, format('GREEN %3.3d',[ gv]));
      canvas.TextOut(10, 220, format('BLUE  %3.3d',[ bv]));
      FColorVal := rgb(rv, gv, bv);
      savecolor := canvas.Brush.Color;
      canvas.Brush.Color := FColorVal;
      canvas.Rectangle(200, 140, 400, 260);
      canvas.Brush.Color := savecolor;
end;

end.
