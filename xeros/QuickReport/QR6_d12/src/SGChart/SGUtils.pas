unit SGUtils;

interface
uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs;

  procedure GradHorizontal(pCanvas:TCanvas; pRect:TRect; FromColor, ToColor:TColor) ;
  procedure GradVertical(pCanvas:TCanvas; pRect:TRect; FromColor, ToColor:TColor) ;
  procedure CrossHatch(pcanvas:TCanvas; prect:TRect; FromColor, ToColor:TColor; spacing : integer);
  function roundToTenMult( val : double; out multfact : double) : integer;
  procedure Draw3Dbar( barrect : TRect; rcan : TCanvas; theta : double );

implementation
uses math;

procedure Draw3Dbar( barrect : TRect; rcan : TCanvas; theta : double );
var
     darkc, lightc : TColor;
     barw : integer;
     function ChangeColor( acol : TColor; upDown : integer ) : TColor;
     var
         rb, bb, gb : integer;
     begin
         rb := trunc(GetRValue(acol)*( 1 + upDown*0.10));
         if rb > 255 then rb := 255;
         if rb < 0 then rb := 0;

         bb := trunc(GetBValue(acol)*( 1 + upDown*0.10));
         if bb > 255 then bb := 255;
         if bb < 0 then bb := 0;

         gb := trunc(GetGValue(acol)*( 1 + upDown*0.10));
         if gb > 255 then gb := 255;
         if gb < 0 then gb := 0;
         result := RGB( rb, gb, bb);
     end;
begin
      barw := barrect.Width div 2;
      darkc := ChangeColor( rcan.Brush.Color, -1);
      lightc := ChangeColor( rcan.Brush.Color, 1);
      rcan.Polygon([ point(barrect.Left, barrect.Top),
                               point(barrect.right, barrect.Top),
                               point(barrect.right, barrect.Bottom),
                               point(barrect.Left ,barrect.Bottom),
                               point(barrect.Left, barrect.Top) ]);

      rcan.Brush.Color := lightc;
      if barrect.Top < barrect.bottom then
          rcan.Polygon([ point(barrect.Left,barrect.Top),
                               point(barrect.Left+trunc(barw*cos(theta)), barrect.Top-trunc(barw*sin(theta))),
                               point(barrect.right+trunc(barw*cos(theta)), barrect.Top-trunc(barw*sin(theta))),
                               point(barrect.Right ,barrect.Top) ])
      else
          rcan.Polygon([ point(barrect.Left,barrect.Bottom),
                               point(barrect.Left+trunc(barw*cos(theta)), barrect.Bottom-trunc(barw*sin(theta))),
                               point(barrect.right+trunc(barw*cos(theta)), barrect.Bottom-trunc(barw*sin(theta))),
                               point(barrect.Right ,barrect.Bottom) ]);

      rcan.Brush.Color := darkc;
      rcan.Polygon([ point(barrect.right,barrect.bottom),
                               point(barrect.right+trunc(barw*cos(theta)), barrect.bottom-trunc(barw*sin(theta))),
                               point(barrect.right+trunc(barw*cos(theta)), barrect.Top-trunc(barw*sin(theta))),
                               point(barrect.right, barrect.Top)]);

end;

function roundToTenMult( val : double; out multfact : double) : integer;
var
    n1 : integer;
    logv : double;
begin
     logv := log10(val);
     multfact := 1.0;
     if logv < 1.0 then
     begin
         n1 := round(2.0 - logv);
         multfact := power(10,n1);
         logv := logv + n1;
     end;

     n1 := round(logv);
     result := round(power(10, n1));
end;


procedure CrossHatch(pcanvas:TCanvas; prect:TRect; FromColor, ToColor:TColor; spacing : integer);
{var
   X, Y :integer; }
begin

end;

procedure GradHorizontal(pcanvas:TCanvas; prect:TRect; FromColor, ToColor:TColor) ;
var
   X:integer;
   dr,dg,db:double;
   C1,C2:TColor;
   r1,r2,g1,g2,b1,b2:Byte;
   R,G,B:Byte;
   cnt:integer;
begin

   C1 := FromColor;
   R1 := GetRValue(C1) ;
   G1 := GetGValue(C1) ;
   B1 := GetBValue(C1) ;

   C2 := ToColor;
   R2 := GetRValue(C2) ;
   G2 := GetGValue(C2) ;
   B2 := GetBValue(C2) ;

   dr := (R2-R1) / prect.Width;//(prect.Right-prect.Left);
   dg := (G2-G1) /  prect.Width;
   db := (B2-B1) /  prect.Width;

   pcanvas.Pen.Style := psSolid;
   pcanvas.pen.width := 2;
   cnt := 0;
   for X := prect.Left to prect.Right-1 do
   begin
     R := R1+round(dr*cnt) ;
     G := G1+round(dg*cnt) ;
     B := B1+round(db*cnt) ;
     pcanvas.Pen.Color := RGB(R,G,B) ;
     //pcanvas.Pen.Color := RGB(255,255, B) ;
     pcanvas.MoveTo(X,prect.Top) ;
     pcanvas.LineTo(X,prect.Bottom) ;
     inc(cnt) ;
   end;
   //pcanvas.TextOut( 20,20,'hello');
end;

procedure GradVertical(pCanvas:TCanvas; pRect:TRect; FromColor, ToColor:TColor) ;
var
   Y:integer;
   dr,dg,db:Extended;
   C1,C2:TColor;
   r1,r2,g1,g2,b1,b2:Byte;
   R,G,B:Byte;
   cnt:Integer;
begin
    C1 := FromColor;
    R1 := GetRValue(C1) ;
    G1 := GetGValue(C1) ;
    B1 := GetBValue(C1) ;

    C2 := ToColor;
    R2 := GetRValue(C2) ;
    G2 := GetGValue(C2) ;
    B2 := GetBValue(C2) ;

    dr := (R2-R1) / prect.Height;
    dg := (G2-G1) / prect.Height;
    db := (B2-B1) / prect.Height;

    pcanvas.Pen.Style := psSolid;
    pcanvas.pen.width := 2;
    cnt := 0;
    for Y := pRect.Top to pRect.Bottom-1 do
    begin
     R := R1+round(dr*cnt) ;
     G := G1+round(dg*cnt) ;
     B := B1+round(db*cnt) ;

       pCanvas.Pen.Color := RGB(R,G,B) ;
       pCanvas.MoveTo(pRect.Left,Y) ;
       pCanvas.LineTo(pRect.Right-1,Y) ;
       Inc(cnt) ;
    end;
end;

end.
