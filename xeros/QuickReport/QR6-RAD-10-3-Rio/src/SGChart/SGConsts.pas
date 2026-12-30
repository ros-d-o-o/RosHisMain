unit SGConsts;

interface
uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons,  Vcl.ExtCtrls;

const
      MAXBARPOINTS = 20;
      MAXBARSERIES = 10;

type
   TKeyPosition = ( NoKey, AtLeft, AtRight, AtBottom, AtTop, AtXY);
   TKeyStyle = (Horiz, Vertical);
   TSGBarMode = ( serial, stacked );
   TSGColor = type string;
   TSGLinestyle = type string;

   TSGSeriesData = array[0..MAXBARPOINTS] of double;

   TSGPatternStyle = (fsSolid, fsVertGradient, fsHorizGradient);

   TSGKeyPropertyObj = class(TPersistent)
     private
      FOwner : TControl;
        // Key properties
       FKeyPosition : TKeyPosition;
       FKeyBackGround : TSGColor;
       FKeyBorder : TSGLinestyle;
       FKeyTextColor : TColor;
       FKeyXY : TPoint;
       FKeyStyle : TKeyStyle;
       FKeyTitle : string;
       FKeyTransparent : boolean;

       procedure setKeyPosition( value : TKeyPosition);
       procedure setKeyBackGround( value : TSGColor);
       procedure setKeyTextColor( value : TColor);
       procedure setKeyBorder( value : TSGLinestyle);
       procedure setKeyTransparent( value : boolean);
       procedure setKeyTitle( value : string);
     public
       constructor Create( Owner : TControl);

     published
       property KeyPosition : TKeyPosition read FKeyPosition write setKeyPosition;
       property KeyBackGround : TSGColor read FKeyBackGround write setKeyBackGround;
       property KeyTextColor : TColor read FKeyTextColor write setKeyTextColor;
       property KeyBorder : TSGLinestyle read FKeyBorder write setKeyBorder;
       property KeyXY : TPoint read FKeyXY write FKeyXY;
       property KeyStyle : TKeyStyle read FKeyStyle write FKeyStyle;
       property KeyTransparent : boolean read FKeyTransparent write setKeyTransparent;
       property KeyTitle : string read FKeyTitle write setKeyTitle;

   end;

   TBarInfoRec = record
         barRect : TRect;
         barname : string;
         seriesNum : integer;
         serisName : string;
         barValueStr : string;
   end;

   TSGLayoutObject = class(TPersistent)
   private
      FOwner : TControl;
      FbarFillStyle : TSGPatternStyle;
      FouterBGColor1 : TSGColor;
      FouterBGColor2 : TSGColor;
      FouterFillStyle : TSGPatternStyle;
      FinnerBGColor1 : TSGColor;
      FinnerBGColor2 : TSGColor;
      FinnerFillStyle : TSGPatternStyle;
      //FnumSeries : integer;
      FBarGap : integer;
      FInnerTransparent : boolean;
      FOuterTransparent : boolean;
      FBarMode : TSGBarmode;
      FShowData : boolean;
      FShowYAxisValues : boolean;
      FShowSeriesNames : boolean;
      FAllowNegativeData : boolean;
      FBars3D : boolean;
      procedure setBargap( value : integer);
      procedure setShowData( value : boolean);
      procedure setShowYAxisValues( value : boolean);
      procedure setShowSeriesNames( value : boolean);

      procedure setAllowNegativeData( value : boolean);
      procedure setBars3D( value : boolean);

      procedure setbarFillStyle( value : TSGPatternStyle);
      procedure setInnerFillStyle( value : TSGPatternStyle);
      procedure setOuterFillStyle( value : TSGPatternStyle);

      procedure setouterBGColor1( value : TSGColor);
      procedure setouterBGColor2( value : TSGColor);
      procedure setinnerBGColor1( value : TSGColor);
      procedure setinnerBGColor2( value : TSGColor);

      procedure setBarMode( value : TSGBarmode);

      procedure setInnerTransparent( value : boolean);
      procedure setOuterTransparent( value : boolean);


   public
       constructor Create( Owner : TControl);

   published
     property barFillStyle : TSGPatternStyle read FbarFillStyle  write setbarFillStyle;
     property outerFillStyle : TSGPatternStyle read FouterFillStyle  write setOuterFillStyle;
     property innerFillStyle : TSGPatternStyle read FinnerFillStyle  write setInnerFillStyle;
     //property NumSeries : integer read FnumSeries  write FnumSeries;
     property BarGap : integer read FBarGap  write setBarGap;
     property outerBGColor1 : TSGColor  read FouterBGColor1  write setouterBGColor1;
     property outerBGColor2 : TSGColor  read FouterBGColor2  write setouterBGColor2;
     property innerBGColor1 : TSGColor  read FinnerBGColor1  write setinnerBGColor1;
     property innerBGColor2 : TSGColor  read FinnerBGColor2  write setinnerBGColor2;
     property InnerTransparent : boolean  read FInnerTransparent  write setInnerTransparent;
     property OuterTransparent : boolean  read FOuterTransparent  write setOuterTransparent;
     property BarMode : TSGBarmode  read FBarMode  write setBarMode;
     property ShowData : boolean  read FShowData  write setShowData;
     property ShowYAxisValues : boolean  read FShowYAxisValues  write setShowYAxisValues;
     property ShowSeriesNames : boolean  read FShowSeriesNames  write setShowSeriesNames;
     property AllowNegativeData : boolean  read FAllowNegativeData  write setAllowNegativeData;
     property Bars3D : boolean  read FBars3D  write setBars3D;

   end;

var
   globFormatSettings : TFormatSettings;
   function SGColorToVCLColor( wc : string ) : integer;
   function LinestyleColor( ls : TSGLinestyle ) : TSGColor;


implementation

function LinestyleColor( ls : TSGLinestyle ) : TSGColor;
var
   p : integer;
begin
   // [ color, width, style]
   result := '$C0C0C0';
   ls := trim(ls);
   p := pos(',', ls);
   if p < 3 then  exit;
   result := trim(copy(ls, 2, p-1));
end;


constructor TSGLayoutObject.Create( Owner : TControl);
begin
      inherited create;
      FOwner := Owner;
      FouterBGColor1 := '$C0C0C0';
      FouterBGColor2 := '$C0C0C0';
      FinnerBGColor1 := '$C0C0C0';
      FinnerBGColor2 := '$C0C0C0';
      //FnumSeries := 1;
      FBarGap := 2;
end;

// keyparams setters
constructor TSGKeyPropertyObj.Create( Owner : TControl);
begin
      inherited create;
      FOwner := Owner;
end;

procedure TSGKeyPropertyObj.setKeyPosition( value : TKeyPosition);
begin
      if value <> FKeyPosition then
      begin
          FKeyPosition := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGKeyPropertyObj.setKeyBackGround( value : TSGColor);
begin
      if value <> FKeyBackGround then
      begin
          FKeyBackGround := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGKeyPropertyObj.setKeyTextColor( value : TColor);
begin
      if value <> FKeyTextColor then
      begin
          FKeyTextColor := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGKeyPropertyObj.setKeyBorder( value : TSGLinestyle);
begin
      if value <> FKeyBorder then
      begin
          FKeyBorder := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGKeyPropertyObj.setKeyTransparent( value : boolean);
begin
      if value <> FKeyTransparent then
      begin
          FKeyTransparent := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGKeyPropertyObj.setKeyTitle( value : string);
begin
      if value <> FKeyTitle then
      begin
          FKeyTitle := value;
          FOwner.Invalidate;
      end;
end;


// Chartparams Setters
procedure TSGLayoutObject.setInnerTransparent( value : boolean);
begin
      if value <> FInnerTransparent then
      begin
          FInnerTransparent := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setOuterTransparent( value : boolean);
begin
      if value <> FOuterTransparent then
      begin
          FOuterTransparent := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setBarmode( value : TSGBarmode);
begin
      if value <> FBarmode then
      begin
          FBarmode := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setouterBGColor1( value : TSGColor);
begin
      if value <> FouterBGColor1 then
      begin
          FouterBGColor1 := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setouterBGColor2( value : TSGColor);
begin
      if value <> FouterBGColor2 then
      begin
          FouterBGColor2 := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setinnerBGColor1( value : TSGColor);
begin
      if value <> FinnerBGColor1 then
      begin
          FinnerBGColor1 := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setinnerBGColor2( value : TSGColor);
begin
      if value <> FinnerBGColor2 then
      begin
          FinnerBGColor2 := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setbarFillStyle( value : TSGPatternStyle);
begin
      if value <> FbarFillStyle then
      begin
          FbarFillStyle := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setInnerFillStyle( value : TSGPatternStyle);
begin
      if value <> FInnerFillStyle then
      begin
          FInnerFillStyle := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setOuterFillStyle( value : TSGPatternStyle);
begin
      if value <> FOuterFillStyle then
      begin
          FOuterFillStyle := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setBargap( value : integer);
begin
      if value <> FBargap then
      begin
          FBargap := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setShowData( value : boolean);
begin
      if value <> FShowData then
      begin
          FShowData := value;
          FOwner.Invalidate;
      end;
end;


procedure TSGLayoutObject.setAllowNegativeData( value : boolean);
begin
      if value <> FAllowNegativeData then
      begin
          FAllowNegativeData := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setBars3D( value : boolean);
begin
      if value <> FBars3D then
      begin
          FBars3D := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setShowYAxisValues( value : boolean);
begin
      if value <> FShowYAxisValues then
      begin
          FShowYAxisValues := value;
          FOwner.Invalidate;
      end;
end;

procedure TSGLayoutObject.setShowSeriesNames( value : boolean);
begin
      if value <> FShowSeriesNames then
      begin
          FShowSeriesNames := value;
          FOwner.Invalidate;
      end;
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


end.
