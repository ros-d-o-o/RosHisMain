// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htcanvas.pas' rev: 33.00 (Windows)

#ifndef HtcanvasHPP
#define HtcanvasHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <System.SyncObjs.hpp>
#include <System.Types.hpp>
#include <htdictionary.hpp>
#include <htutils.hpp>
#include <htmlpars.hpp>
#include <htmlcss.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htcanvas
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtBrush;
class DELPHICLASS THtPen;
class DELPHICLASS THtFont;
class DELPHICLASS THtImage;
struct THtMatrixData;
class DELPHICLASS THtMatrix;
class DELPHICLASS THtCustomMatrix;
class DELPHICLASS THtCustomMatrixStack;
class DELPHICLASS THtPath;
struct THtPathRec;
class DELPHICLASS THtCustomPath;
class DELPHICLASS THtPage;
class DELPHICLASS THtBitmap;
class DELPHICLASS THtCache;
class DELPHICLASS THtStripeCache;
class DELPHICLASS THtTextRun;
class DELPHICLASS THtTextRuns;
class DELPHICLASS THtTextObject;
struct THtShadowProps;
class DELPHICLASS THtCanvas;
class DELPHICLASS THtFontCache;
class DELPHICLASS THtSVGWriter;
class DELPHICLASS THtMetaCanvasRec;
class DELPHICLASS THtMetaList;
class DELPHICLASS THtMetaTextRec;
class DELPHICLASS THtMetaPathRec;
class DELPHICLASS THtMetaImageRec;
class DELPHICLASS THtMetaFillImageRec;
class DELPHICLASS THtMetaMatrixRec;
class DELPHICLASS THtMetaStateRec;
class DELPHICLASS THtMetaClipRec;
class DELPHICLASS THtMetaEllipseRec;
class DELPHICLASS THtMetaRectRec;
class DELPHICLASS THtMetaLinkRec;
class DELPHICLASS THtMetaShadowRec;
class DELPHICLASS THtPageMeta;
class DELPHICLASS THtMetaCanvas;
class DELPHICLASS THtPagedExporter;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM THtBrushKind : unsigned char { hbSolid, hbGradient, hbRadial };

typedef System::DynamicArray<float> TSingleArray;

typedef System::DynamicArray<System::Types::TPointF> TPointFArray;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtBrush : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	unsigned fColor;
	virtual unsigned __fastcall GetColor();
	virtual void __fastcall SetColor(const unsigned Value);
	
public:
	THtBrushKind Kind;
	float OffsetX;
	float OffsetY;
	float CX;
	float CY;
	float FX;
	float FY;
	float Radius;
	THtMatrix* Matrix;
	float Angle;
	System::Types::TRectF GradientRect;
	Htutils::TCardinalArray GradientColors;
	TSingleArray GradientPositions;
	__fastcall virtual THtBrush(unsigned AColor);
	__fastcall virtual ~THtBrush();
	__fastcall virtual THtBrush(const System::Types::TRectF &R, const unsigned StartColor, const unsigned EndColor, const float AAngle);
	__fastcall virtual THtBrush(const float AOffsetX, const float AOffsetY, const float ACx, const float ACy, const float AFX, const float AFY, const float ARadius, THtMatrix* const AMatrix);
	virtual void __fastcall SetGradientColors(const TSingleArray Positions, const Htutils::TCardinalArray Colors);
	virtual THtBrush* __fastcall Clone();
	__property unsigned Color = {read=GetColor, write=SetColor, nodefault};
};

#pragma pack(pop)

typedef System::TMetaClass* THtBrushClass;

enum DECLSPEC_DENUM THtPenStyle : unsigned char { hpsSolid, hpsDash, hpsDot, hpsDashDot, hpsDashDotDot, hpsClear };

enum DECLSPEC_DENUM THtLineJoin : unsigned char { ljMiter, ljBevel, ljRound };

enum DECLSPEC_DENUM THtLineDrawMode : unsigned char { ldmCopy, ldmXOR };

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtPen : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<float> _THtPen__1;
	
	
protected:
	THtLineJoin fLineJoin;
	unsigned fColor;
	float fWidth;
	THtPenStyle fPenStyle;
	float fDashOffset;
	THtLineDrawMode fMode;
	virtual unsigned __fastcall GetColor();
	virtual float __fastcall GetWidth();
	virtual void __fastcall SetColor(const unsigned Value);
	virtual void __fastcall SetWidth(const float Value);
	virtual bool __fastcall GetAlignInset();
	virtual void __fastcall SetAlignInset(const bool Value);
	virtual THtPenStyle __fastcall GetPenStyle();
	virtual void __fastcall SetPenStyle(const THtPenStyle Value);
	virtual THtLineJoin __fastcall GetLineJoin();
	virtual void __fastcall SetLineJoin(const THtLineJoin Value);
	virtual float __fastcall GetDashOffset();
	virtual void __fastcall SetDashOffset(const float Value);
	
public:
	_THtPen__1 Dashes;
	__fastcall virtual THtPen(unsigned AColor, const float AWidth);
	virtual void __fastcall SetDashes(const float *ADashes, const int ADashes_High);
	virtual THtPen* __fastcall Clone();
	__property unsigned Color = {read=GetColor, write=SetColor, nodefault};
	__property float Width = {read=GetWidth, write=SetWidth};
	__property bool AlignInset = {read=GetAlignInset, write=SetAlignInset, nodefault};
	__property THtPenStyle Style = {read=GetPenStyle, write=SetPenStyle, nodefault};
	__property THtLineJoin LineJoin = {read=GetLineJoin, write=SetLineJoin, nodefault};
	__property float DashOffset = {read=GetDashOffset, write=SetDashOffset};
	__property THtLineDrawMode Mode = {read=fMode, write=fMode, nodefault};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtPen() { }
	
};

#pragma pack(pop)

typedef System::TMetaClass* THtPenClass;

typedef System::TMetaClass* THtCanvasClass;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtFont : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	System::UnicodeString fFontKey;
	System::UnicodeString fFamily;
	
public:
	System::UnicodeString RealName;
	float Size;
	float Height;
	float Scale;
	Htutils::THtFontStyles Style;
	unsigned Color;
	unsigned TextDecorationColor;
	float Opacity;
	float FixedCharWidth;
	float MinCharWidth;
	float SpaceWidth;
	bool Custom;
	bool Fixed;
	float Ascent;
	float Descent;
	float LineHeight;
	THtBrush* Brush;
	THtCanvasClass CanvasClass;
	__fastcall virtual THtFont(const THtCanvasClass ACanvasClass);
	__fastcall virtual ~THtFont();
	virtual void __fastcall SetFont(const System::UnicodeString NewFamily, const float NewHeight, Htutils::THtFontStyles NewStyle, const float AScale = 0.000000E+00f);
	virtual void __fastcall SetColor(unsigned NewColor, const float NewOpacity, unsigned NewTextDecorationColor);
	__property System::UnicodeString Family = {read=fFamily, write=fFamily};
};

#pragma pack(pop)

typedef System::TMetaClass* THtFontClass;

enum DECLSPEC_DENUM THtImageState : unsigned char { hisNone, hisLoading, hisLoaded, hisFailed };

enum DECLSPEC_DENUM THtImageFormat : unsigned char { hifUnknown, hifMeta, hifBitmap, hifJPEG, hifPNG, hifGIF, hifSVG, hifIcon };

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtImage : public Htmlcss::TBaseHtImage
{
	typedef Htmlcss::TBaseHtImage inherited;
	
protected:
	bool FLoaded;
	bool FShared;
	bool FIsMeta;
	bool FExternalMeta;
	THtMetaList* FMeta;
	__classmethod bool __fastcall IsJPEG(const System::DynamicArray<System::Byte> Data);
	__classmethod bool __fastcall IsPNG(const System::DynamicArray<System::Byte> Data);
	__classmethod bool __fastcall IsGIF(const System::DynamicArray<System::Byte> Data);
	__classmethod bool __fastcall IsBMP(const System::DynamicArray<System::Byte> Data);
	__classmethod bool __fastcall IsSVG(const System::DynamicArray<System::Byte> Data);
	__classmethod bool __fastcall IsTIFF(const System::DynamicArray<System::Byte> Data);
	void __fastcall GetFormat(const System::DynamicArray<System::Byte> Data);
	virtual System::Classes::TStream* __fastcall GetImageData();
	
public:
	bool Animated;
	int TotalTime;
	THtImageState State;
	THtImageFormat Format;
	__classmethod bool __fastcall IsImage(const System::DynamicArray<System::Byte> Data);
	__fastcall THtImage(const System::DynamicArray<System::Byte> s)/* overload */;
	__fastcall THtImage(const System::UnicodeString s)/* overload */;
	__fastcall virtual ~THtImage();
	virtual void __fastcall OnLoaded(const System::UnicodeString Data)/* overload */;
	virtual void __fastcall OnLoaded(const System::DynamicArray<System::Byte> Data)/* overload */;
	virtual bool __fastcall NextFrame(int StepTime);
	virtual void __fastcall CheckFrame();
	__property bool Loaded = {read=FLoaded, write=FLoaded, nodefault};
	__property bool Shared = {read=FShared, write=FShared, nodefault};
	__property System::Classes::TStream* Data = {read=GetImageData};
	__property bool IsMeta = {read=FIsMeta, write=FIsMeta, nodefault};
	__property THtMetaList* Meta = {read=FMeta, write=FMeta};
};

#pragma pack(pop)

typedef System::TMetaClass* THtImageClass;

struct DECLSPEC_DRECORD THtMatrixData
{
public:
	float m11;
	float m12;
	float m21;
	float m22;
	float m31;
	float m32;
};


typedef THtMatrixData *PHtMatrixData;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMatrix : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	__fastcall virtual THtMatrix(const float m11, const float m12, const float m21, const float m22, const float dx, const float dy) = 0 ;
	__fastcall THtMatrix(const float ScaleX, const float ScaleY);
	__fastcall THtMatrix(const float AAngle);
	virtual void __fastcall Reset();
	virtual void __fastcall Translate(const float dx, const float dy);
	virtual void __fastcall Scale(const float ScaleX, const float ScaleY);
	virtual void __fastcall Rotate(const float Angle);
	virtual System::Types::TPointF __fastcall TransformPoint(const System::Types::TPointF &P) = 0 ;
	virtual System::Types::TRectF __fastcall TransformRect(const System::Types::TRectF &R);
	virtual bool __fastcall Inverse() = 0 ;
	virtual bool __fastcall IsIdentity();
	virtual THtMatrix* __fastcall Clone();
	virtual void __fastcall Multiply(THtMatrix* const M) = 0 ;
	virtual void __fastcall Assign(THtMatrix* const M) = 0 ;
	virtual void __fastcall GetMatrixData(THtMatrixData &Data);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtMatrix() { }
	
};

#pragma pack(pop)

typedef System::TMetaClass* THtMatrixClass;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtCustomMatrix : public THtMatrix
{
	typedef THtMatrix inherited;
	
private:
	void __fastcall Adjoint();
	
public:
	THtMatrixData Matrix;
	__fastcall virtual THtCustomMatrix(const float m11, const float m12, const float m21, const float m22, const float dx, const float dy);
	virtual void __fastcall Reset();
	float __fastcall Determinant();
	virtual bool __fastcall Inverse();
	virtual bool __fastcall IsIdentity();
	virtual THtMatrix* __fastcall Clone();
	virtual System::Types::TPointF __fastcall TransformPoint(const System::Types::TPointF &P);
	virtual void __fastcall Multiply(THtMatrix* const M);
	virtual void __fastcall Assign(THtMatrix* const M);
public:
	/* THtMatrix.CreateScaled */ inline __fastcall THtCustomMatrix(const float ScaleX, const float ScaleY) : THtMatrix(ScaleX, ScaleY) { }
	/* THtMatrix.CreateRotation */ inline __fastcall THtCustomMatrix(const float AAngle) : THtMatrix(AAngle) { }
	
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtCustomMatrix() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtCustomMatrixStack : public Htutils::THtObjectList
{
	typedef Htutils::THtObjectList inherited;
	
public:
	THtCustomMatrix* CurrentMatrix;
	__fastcall virtual THtCustomMatrixStack(bool AOwnsObjects);
	__fastcall virtual ~THtCustomMatrixStack();
	void __fastcall Multiply(THtMatrix* const M);
	void __fastcall SaveState();
	void __fastcall RestoreState();
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtPath : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	bool fForClip;
	bool fFillModeWindings;
	THtCustomPath* fCustomPath;
	virtual bool __fastcall GetFillModeWinding();
	virtual void __fastcall SetFillModeWinding(const bool Value);
	__classmethod void __fastcall CalcArc(const float X0, const float Y0, const float X, const float Y, float Rx, float Ry, const float Phi, bool LargeFlag, bool SweepFlag, /* out */ float &cx, /* out */ float &cy, /* out */ float &AStart, /* out */ float &ASweep);
	
public:
	__classmethod virtual float __fastcall XEllipse(float angle, const float rx, const float ry);
	__classmethod float __fastcall XCircle(float angle, const float rx, const float ry);
	__fastcall virtual THtPath(bool AForClip);
	__fastcall virtual ~THtPath();
	virtual void __fastcall BeginPath();
	virtual void __fastcall EndPath();
	virtual void __fastcall Clear() = 0 ;
	virtual THtPath* __fastcall Clone() = 0 ;
	virtual void __fastcall StartFigure();
	virtual void __fastcall CloseFigure();
	virtual void __fastcall AddLine(const float x1, const float y1, const float x2, const float y2);
	virtual void __fastcall AddArc(const float x, const float y, const float w, const float h, const float StartAngle, const float SweepAngle, const float Width = 1.000000E+00f) = 0 ;
	virtual void __fastcall AddRectangle(const float x, const float y, const float w, const float h)/* overload */;
	void __fastcall AddRectangle(const System::Types::TRectF &R)/* overload */;
	virtual void __fastcall AddRoundRect(const float x, const float y, const float w, const float h, const float RadiusX, const float RadiusY)/* overload */;
	void __fastcall AddRoundRect(const System::Types::TRectF &R, const float RadiusX, const float RadiusY)/* overload */;
	virtual void __fastcall AddBeziers(const TPointFArray Points);
	virtual void __fastcall AddQBeziers(const TPointFArray Points);
	virtual void __fastcall AddPath(THtPath* const APath) = 0 ;
	virtual void __fastcall GetBounds(System::Types::TRectF &R, THtMatrix* const M = (THtMatrix*)(0x0)) = 0 ;
	virtual void __fastcall Transform(THtMatrix* const M) = 0 ;
	virtual void __fastcall MoveTo(const float cx, const float cy) = 0 ;
	virtual void __fastcall LineTo(const float x, const float y) = 0 ;
	virtual void __fastcall AddEllipse(const float x, const float y, const float w, const float h);
	virtual void __fastcall Parse(const System::UnicodeString s, THtMatrixClass MatrixClass);
	virtual bool __fastcall Empty();
	virtual System::UnicodeString __fastcall AsString();
	__property bool FillModeWinding = {read=GetFillModeWinding, write=SetFillModeWinding, nodefault};
	__property THtCustomPath* CustomPath = {read=fCustomPath};
};

#pragma pack(pop)

typedef System::TMetaClass* THtPathClass;

enum DECLSPEC_DENUM THtPathRecKind : unsigned char { prMoveTo, prLineTo, prCurveTo, prArc, prStartFigure, prCloseFigure, prEllipse };

struct DECLSPEC_DRECORD THtPathRec
{
	
private:
	typedef System::DynamicArray<System::Types::TPointF> _THtPathRec__1;
	
	
public:
	THtPathRecKind Kind;
	_THtPathRec__1 Points;
};


typedef THtPathRec *PHtPathRec;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtCustomPath : public THtPath
{
	typedef THtPath inherited;
	
	
private:
	typedef System::DynamicArray<THtPathRec> _THtCustomPath__1;
	
	
public:
	_THtCustomPath__1 Recs;
	PHtPathRec __fastcall Add();
	virtual void __fastcall Clear();
	virtual THtPath* __fastcall Clone();
	virtual void __fastcall StartFigure();
	virtual void __fastcall CloseFigure();
	virtual void __fastcall AddArc(const float x, const float y, const float w, const float h, const float StartAngle, const float SweepAngle, const float Width = 1.000000E+00f);
	virtual void __fastcall AddBeziers(const TPointFArray APoints);
	virtual void __fastcall AddPath(THtPath* const APath);
	virtual void __fastcall GetBounds(System::Types::TRectF &R, THtMatrix* const M = (THtMatrix*)(0x0));
	virtual void __fastcall Transform(THtMatrix* const M);
	virtual void __fastcall MoveTo(const float cx, const float cy);
	virtual void __fastcall LineTo(const float x, const float y);
	virtual void __fastcall AddEllipse(const float x, const float y, const float w, const float h);
	void __fastcall DrawPath(THtCanvas* const Canvas, THtPen* const Pen);
	virtual System::UnicodeString __fastcall AsString();
public:
	/* THtPath.Create */ inline __fastcall virtual THtCustomPath(bool AForClip) : THtPath(AForClip) { }
	/* THtPath.Destroy */ inline __fastcall virtual ~THtCustomPath() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtPage : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	int Number;
	float WidthMM;
	float HeightMM;
	int WidthPx;
	int HeightPx;
	int DPI;
	Htmlcss::TCSSOrientation Orientation;
	__fastcall virtual THtPage(const float AWidthMM, const float AHeightMM, int ANumber, int ADPI);
	virtual THtImage* __fastcall AsImage(int AWidth, int DPI);
	virtual System::DynamicArray<System::Byte> __fastcall AsMetaFileBytes();
	virtual System::TObject* __fastcall AsMetaFile();
	void __fastcall SavetoFile(const System::UnicodeString FileName, const System::UnicodeString FileFormat);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtPage() { }
	
};

#pragma pack(pop)

typedef System::TMetaClass* THtPageClass;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtBitmap : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	virtual int __fastcall GetHeight() = 0 ;
	virtual int __fastcall GetWidth() = 0 ;
	virtual System::TObject* __fastcall GetCanvas() = 0 ;
	
public:
	__fastcall virtual THtBitmap(int AWidth, int AHeight, bool DIB);
	virtual void __fastcall FillRect(const System::Types::TRect &R, unsigned Color) = 0 ;
	virtual void __fastcall CopyFromCanvas(System::TObject* const Canvas, const System::Types::TRect &R);
	virtual void __fastcall DrawOnCanvas(System::TObject* const Canvas, const System::Types::TRectF &R, System::Byte Alpha = (System::Byte)(0xff), bool AlphaBlend = false) = 0 ;
	virtual void __fastcall SetSize(const int NewWidth, const int NewHeight) = 0 ;
	__property int Width = {read=GetWidth, nodefault};
	__property int Height = {read=GetHeight, nodefault};
	__property System::TObject* Canvas = {read=GetCanvas};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtBitmap() { }
	
};

#pragma pack(pop)

typedef System::TMetaClass* THtBitmapClass;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtCache : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	/* TObject.Create */ inline __fastcall THtCache() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtCache() { }
	
};

#pragma pack(pop)

typedef System::DynamicArray<System::TObject*> TStripeArray;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtStripeCache : public THtCache
{
	typedef THtCache inherited;
	
protected:
	void __fastcall ShiftStripes(int n);
	System::Types::TRectF __fastcall StripeDocRect(int Index);
	
public:
	TStripeArray Stripes;
	int ScreenHeight;
	int ScreenWidth;
	int StripeWidth;
	int StripeHeight;
	int DocWidth;
	int DocHeight;
	int TotalStripeHeight;
	float StripesDocTop;
	float StripesDocLeft;
	float DocScale;
	float StripeScale;
	unsigned BackgroundColor;
	virtual void __fastcall Init(const int AScreenWidth, const int AScreenHeight, const int AStripeHeight, const int ADocWidth, const int ADocHeight, const float ADocScale);
	void __fastcall Reset();
	virtual System::TObject* __fastcall CreateStripe() = 0 ;
	virtual void __fastcall UpdateStripeSize(int Index) = 0 ;
	virtual void __fastcall PaintStripe(int StartIndex, int EndIndex, System::TObject* const ACanvas, const float CanvasLeft, const float CanvasTop) = 0 ;
	virtual void __fastcall PaintOnCanvas(System::TObject* const ACanvas, const int ScreenX, const int ScreenY, const float DocOffsetX, const float DocOffsetY);
	void __fastcall Update(System::TObject* const Source, const int AScreenWidth, const int AScreenHeight, const int AStripeHeight, const int ADocWidth, const int ADocHeight, const float ADocScale, const float ADocOffsetX, const float ADocOffsetY);
	virtual void __fastcall FillStripes(System::TObject* const Source, int StartIndex, int EndIndex) = 0 ;
	virtual void __fastcall CheckStripes(System::TObject* const Source, int StartIndex, int EndIndex);
public:
	/* TObject.Create */ inline __fastcall THtStripeCache() : THtCache() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtStripeCache() { }
	
};

#pragma pack(pop)

typedef System::StaticArray<System::StaticArray<float, 5>, 5> THtColorMatrix;

typedef THtColorMatrix *PHtColorMatrix;

enum DECLSPEC_DENUM THtCanvasFlag : unsigned char { hcfNeedBuffer, hcfCacheTextWidth, hcfScaleCanvasDrawing, hcfSupportsTextLayouts, hcfSupportsSimpleLayouts, hcfFullRepaint };

typedef System::Set<THtCanvasFlag, THtCanvasFlag::hcfNeedBuffer, THtCanvasFlag::hcfFullRepaint> THtCanvasFlags;

enum DECLSPEC_DENUM THtTextRunFlag : unsigned char { trfSpace, trfBlank, trfRTL, trfBreakBefore, trfBreakAfter, trfLineBreak, trfProhibitRightBreak, trfProhibitLeftBreak, trfHidden, trfProcessed, trfBlock, trfOutofFlow, trfInlineStart, trfInlineEnd, trfCollapsible, trfText, trfSpellIncorrect };

typedef System::Set<THtTextRunFlag, THtTextRunFlag::trfSpace, THtTextRunFlag::trfSpellIncorrect> THtTextRunFlags;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtTextRun : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	int Start;
	int Count;
	int Line;
	float Width;
	THtTextRunFlags Flags;
	Htmlpars::THtTextRunBidi Bidi;
	System::TObject* Layout;
	__fastcall virtual ~THtTextRun();
public:
	/* TObject.Create */ inline __fastcall THtTextRun() : System::TObject() { }
	
};

#pragma pack(pop)

typedef THtTextRun* *PHtTextRun;

typedef System::TMetaClass* THtTextRunClass;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtTextRuns : public Htutils::THtObjectList
{
	typedef Htutils::THtObjectList inherited;
	
public:
	THtTextRun* operator[](int index) { return this->Runs[index]; }
	
private:
	THtTextRun* __fastcall GetRun(int index);
	
public:
	__property THtTextRun* Runs[int index] = {read=GetRun/*, default*/};
public:
	/* THtObjectList.Create */ inline __fastcall virtual THtTextRuns(bool AOwnsObjects) : Htutils::THtObjectList(AOwnsObjects) { }
	/* THtObjectList.Destroy */ inline __fastcall virtual ~THtTextRuns() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtTextObject : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	virtual void __fastcall SetColor(unsigned Color, int FirstChar, int Length) = 0 ;
	virtual void __fastcall SetStyle(Htutils::THtFontStyles Style, int FirstChar, int Length, unsigned AUnderlineColor) = 0 ;
	virtual void __fastcall SetAlignment(Htmlcss::THAlign Align) = 0 ;
public:
	/* TObject.Create */ inline __fastcall THtTextObject() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtTextObject() { }
	
};

#pragma pack(pop)

typedef void __fastcall (__closure *TRenderPDFPageEvent)(System::TObject* Sender, int Page);

struct DECLSPEC_DRECORD THtShadowProps
{
public:
	System::Types::TRectF R;
	float MaxBorderRadius;
	bool OneBorderRadius;
	float HOffset;
	float VOffset;
	float Blur;
	unsigned Color;
	System::Byte Opacity;
	bool Inset;
};


class PASCALIMPLEMENTATION THtCanvas : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<THtPage*> _THtCanvas__1;
	
	
private:
	int __fastcall GetPageCount();
	
protected:
	int FPageHeightPixels;
	int FPageWidthPixels;
	float FPageWidthMM;
	float FPageHeightMM;
	int FDPI;
	bool fPaged;
	_THtCanvas__1 fPages;
	bool fCached;
	bool fNeedCacheUpdate;
	THtColorMatrix *fImageColorMatrix;
	float FScale;
	float FOffsetX;
	float FOffsetY;
	TRenderPDFPageEvent fOnRenderPDFPage;
	virtual THtPage* __fastcall GetPage(int Index);
	virtual void __fastcall DoFillImage(THtImage* const Image, const float ImageWidth, const float ImageHeight, const System::Types::TRectF &R, const System::Types::TPointF &Origin, bool RepeatX, bool RepeatY, const float Opacity, const float Radius);
	bool __fastcall HasImageMatrix();
	
public:
	THtMatrix* RootMatrix;
	System::Types::TPointF RootOffset;
	__fastcall virtual THtCanvas(System::TObject* const ACanvas);
	__fastcall virtual ~THtCanvas();
	__classmethod virtual THtBrushClass __fastcall BrushClass();
	__classmethod virtual THtPenClass __fastcall PenClass();
	__classmethod virtual THtFontClass __fastcall FontClass();
	__classmethod virtual THtImageClass __fastcall ImageClass();
	__classmethod virtual THtMatrixClass __fastcall MatrixClass();
	__classmethod virtual THtPathClass __fastcall PathClass();
	__classmethod virtual THtPageClass __fastcall PageClass();
	__classmethod virtual THtCanvasClass __fastcall PrintCanvasClass();
	__classmethod virtual THtBitmapClass __fastcall BitmapClass();
	__classmethod virtual THtCanvasFlags __fastcall GetFlags();
	__classmethod virtual void __fastcall RegisterCustomFont(const System::UnicodeString FontName, const System::UnicodeString FontFile);
	__classmethod virtual void __fastcall RegisterCustomFontData(const System::UnicodeString FontName, System::Classes::TStream* const FontStream);
	__classmethod virtual void __fastcall GetFonts(System::Classes::TStrings* const List);
	virtual __classmethod THtFont* __fastcall GetFont(const System::UnicodeString FontName, int Size, Htutils::THtFontStyles Style, const float ScaleFactor) = 0 ;
	virtual __classmethod bool __fastcall HasFont(const System::UnicodeString FontName) = 0 ;
	__classmethod virtual System::DynamicArray<System::Byte> __fastcall ImageListItemtoBytes(System::TObject* const ImageList, int Index);
	__classmethod virtual System::UnicodeString __fastcall ImageListItemtoString(System::TObject* const ImageList, int Index);
	virtual __classmethod float __fastcall MeasureString(const System::UnicodeString s, THtFont* const Font, const float Scale = 1.000000E+00f, int AFirstChar = 0x1, int ALength = 0xffffffff) = 0 ;
	__classmethod virtual void __fastcall SplitString(const System::UnicodeString s, THtTextRuns* const Runs, THtTextRunClass RunClass);
	virtual void __fastcall BeginScene(const System::Types::TRect &AViewPort, const System::Types::TRect &AClipRect, const float OffsetX, const float OffsetY, const float AScale);
	virtual void __fastcall EndScene();
	virtual void __fastcall UpdateRootMatrix(const System::Types::TRect &AViewPort, const float OffsetX, const float OffsetY, const float AScale);
	virtual void __fastcall CachedDraw(System::TObject* const Canvas, const System::Types::TRectF &R, const float DocOffsetX, const float DocOffsetY, unsigned BackgroundColor, const float ADocScale);
	virtual void __fastcall SaveState();
	virtual void __fastcall RestoreState();
	virtual void __fastcall IntersectClip(const System::Types::TRectF &R)/* overload */;
	virtual void __fastcall IntersectClip(THtPath* const ClipPath)/* overload */;
	virtual void __fastcall SetClip(const System::Types::TRectF &R);
	virtual void __fastcall SetSmoothingMode(bool Smooth);
	virtual void __fastcall SetCompositingMode(bool ModeOver);
	virtual void __fastcall DrawPath(THtPen* const Pen, THtPath* const Path) = 0 ;
	virtual void __fastcall FillPath(THtBrush* const Brush, THtPath* const Path) = 0 ;
	__classmethod virtual bool __fastcall PointInPath(const float x, const float y, THtPath* const Path);
	__classmethod virtual bool __fastcall PointOnPath(const float x, const float y, THtPath* const Path, const float w);
	virtual void __fastcall DrawLine(THtPen* const Pen, float x1, float y1, float x2, float y2);
	virtual void __fastcall DrawArc(THtPen* const Pen, float x, float y, float w, float h, float StartAngle, float SweepAngle);
	virtual void __fastcall DrawImage(THtImage* const Image, const System::Types::TRectF &R, const float Opacity = 1.000000E+00f);
	virtual void __fastcall FillEllipse(THtBrush* const Brush, const float x, const float y, const float w, const float h);
	virtual void __fastcall DrawEllipse(THtPen* const Pen, const float x, const float y, const float w, const float h);
	virtual void __fastcall FillRectangle(THtBrush* const Brush, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall DrawRectangle(THtPen* const Pen, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall RoundRect(THtPen* const Pen, const System::Types::TRectF &R, const float RadiusX, const float RadiusY);
	virtual void __fastcall FillRoundRect(THtBrush* const Brush, const System::Types::TRectF &R, const float RadiusX, const float RadiusY);
	virtual void __fastcall DrawCheck(const System::Types::TRectF &R, bool Checked, bool Active, bool HOver, bool Disabled);
	virtual void __fastcall DrawRadio(const System::Types::TRectF &R, bool Checked, bool Active, bool Hover, bool Disabled);
	virtual void __fastcall DrawButton(const System::Types::TRectF &R, bool Checked, bool Active, bool Hover, bool Disabled);
	virtual void __fastcall DrawWavyLine(const float x1, const float y1, const float x2, const float y2, THtPen* const Pen);
	virtual void __fastcall DrawString(const System::UnicodeString s, const System::Types::TRectF &R, THtFont* const Font, int AFirstChar = 0x1, int ALength = 0xffffffff, bool RTL = false, bool Ellipsis = false) = 0 ;
	virtual THtTextObject* __fastcall CreateTextObject(const System::UnicodeString s, THtFont* const Font, const System::Types::TRectF &R, int AFirstChar = 0x1, int ALength = 0x0, bool RTL = false, bool Ellipsis = false);
	virtual void __fastcall DrawTextObject(THtTextObject* const TextObject, const System::Types::TRectF &R, THtFont* const Font);
	virtual void __fastcall DrawLink(const System::Types::TRectF &R, const System::UnicodeString Href, bool IsAnchor);
	virtual void __fastcall ScaleTransform(const float XScale, const float YScale);
	virtual void __fastcall TranslateTransform(const float XOffset, const float YOffset);
	virtual void __fastcall RotateTransform(const float Angle);
	virtual void __fastcall MatrixTransform(THtMatrix* const M, bool Add = false);
	virtual void __fastcall DrawShadow(THtPath* const Path, const THtShadowProps &Props);
	virtual void __fastcall DrawTextShadow(const System::UnicodeString s, const System::Types::TRectF &R, THtFont* const Font, bool RTL, bool Ellipsis, const float HOffset, const float VOffset, const float Blur, unsigned ShadowColor);
	virtual void __fastcall BlurRect(const System::Types::TRectF &R, THtPath* const BorderPath, const float BlurRadius);
	virtual void __fastcall FillImage(const System::Types::TRectF &R, THtImage* const Image, const float OriginDeltaX, const float OriginDeltaY, Htmlcss::TElementBackground* const Background, const float Opacity = 1.000000E+00f, const float Radius = 0.000000E+00f);
	virtual void __fastcall CopyRect(const System::Types::TRectF &RSource, const System::Types::TRectF &RDest);
	void __fastcall FillRectangle(THtBrush* const Brush, const System::Types::TRectF &R)/* overload */;
	void __fastcall DrawRectangle(THtPen* const Pen, const System::Types::TRectF &R)/* overload */;
	virtual void __fastcall SetImageColorMatrix(const THtColorMatrix &CM);
	virtual void __fastcall BeginPaging(const float APageWidthMM, const float APageHeightMM, int ADPI);
	virtual void __fastcall EndPaging();
	virtual void __fastcall NewPage(Htmlcss::TCSSOrientation Orientation = (Htmlcss::TCSSOrientation)(0x2));
	virtual bool __fastcall Print(System::TObject* PrintDialog, const System::UnicodeString Title = System::UnicodeString()) = 0 ;
	virtual void __fastcall SavetoPDF(const System::UnicodeString FileName);
	virtual void __fastcall SavetoPDFStream(System::Classes::TStream* const Stream);
	__property TRenderPDFPageEvent OnRenderPDFPage = {read=fOnRenderPDFPage, write=fOnRenderPDFPage};
	__property int PageWidthPixels = {read=FPageWidthPixels, nodefault};
	__property int PageHeightPixels = {read=FPageHeightPixels, nodefault};
	__property bool Paged = {read=fPaged, nodefault};
	__property int DPI = {read=FDPI, nodefault};
	__property int PageCount = {read=GetPageCount, nodefault};
	__property THtPage* Pages[int Index] = {read=GetPage};
	__property bool Cached = {read=fCached, nodefault};
	__property bool NeedCacheUpdate = {read=fNeedCacheUpdate, write=fNeedCacheUpdate, nodefault};
public:
	/* TObject.Create */ inline __fastcall THtCanvas() : System::TObject() { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtFontCache : public Htdictionary::THtObjectDictionary
{
	typedef Htdictionary::THtObjectDictionary inherited;
	
private:
	THtCanvasClass CanvasClass;
	System::Syncobjs::TCriticalSection* fSection;
	
public:
	__fastcall THtFontCache(THtCanvasClass ACanvasClass);
	THtFont* __fastcall GetFont(const System::UnicodeString FontName, int Size, Htutils::THtFontStyles Style, const float ScaleFactor);
	bool __fastcall HasFont(const System::UnicodeString FontName);
	__fastcall virtual ~THtFontCache();
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtSVGWriter : public Htutils::TFastString
{
	typedef Htutils::TFastString inherited;
	
private:
	bool __fastcall GetEmpty();
	
protected:
	void __fastcall AddFillStroke(unsigned Fill, unsigned Stroke, const float StrokeWidth = 0.000000E+00f);
	
public:
	THtSVGWriter* __fastcall Move(const float x, const float y);
	THtSVGWriter* __fastcall MoveRel(const float dx, const float dy);
	THtSVGWriter* __fastcall Arc(const float rx, const float ry, const float angle, int large, int sweep, const float x, const float y);
	THtSVGWriter* __fastcall LineTo(const float x, const float y);
	THtSVGWriter* __fastcall LineRel(const float dx, const float dy);
	THtSVGWriter* __fastcall Line(const float x1, const float y1, const float x2, const float y2, unsigned Stroke, const float StrokeWidth = 0.000000E+00f);
	THtSVGWriter* __fastcall F(const float Value);
	THtSVGWriter* __fastcall V(const float Value);
	THtSVGWriter* __fastcall VRel(const float Delta);
	THtSVGWriter* __fastcall H(const float Value);
	THtSVGWriter* __fastcall HRel(const float Delta);
	THtSVGWriter* __fastcall FS(const float Value);
	THtSVGWriter* __fastcall S(const System::UnicodeString Value);
	THtSVGWriter* __fastcall Color(unsigned AColor);
	THtSVGWriter* __fastcall Stroke(THtPen* const APen)/* overload */;
	THtSVGWriter* __fastcall Stroke(unsigned AColor, const float AWidth = 1.000000E+00f)/* overload */;
	THtSVGWriter* __fastcall Path(const System::UnicodeString APath, unsigned Fill, unsigned Stroke, const float StrokeWidth = 0.000000E+00f);
	THtSVGWriter* __fastcall BeginPath(unsigned Fill, unsigned Stroke, const float StrokeWidth = 0.000000E+00f, const System::UnicodeString Style = System::UnicodeString(), bool CrispEdges = false, const System::UnicodeString Attr = System::UnicodeString());
	THtSVGWriter* __fastcall EndPath();
	THtSVGWriter* __fastcall Z();
	THtSVGWriter* __fastcall Text(const float x, const float y, const System::UnicodeString Anchor, const System::UnicodeString Value, const System::UnicodeString Style = System::UnicodeString(), const System::UnicodeString Transform = System::UnicodeString(), const System::UnicodeString Attrs = System::UnicodeString());
	THtSVGWriter* __fastcall Circle(const float cx, const float cy, const float r, unsigned Fill, unsigned Stroke, const float StrokeWidth = 0.000000E+00f);
	THtSVGWriter* __fastcall Rect(const float x, const float y, const float w, const float h, unsigned Fill, unsigned Stroke, const float StrokeWidth = 0.000000E+00f, const System::UnicodeString Style = System::UnicodeString());
	__property bool Empty = {read=GetEmpty, nodefault};
public:
	/* TFastString.Create */ inline __fastcall THtSVGWriter(const int ADelta) : Htutils::TFastString(ADelta) { }
	/* TFastString.Destroy */ inline __fastcall virtual ~THtSVGWriter() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaCanvasRec : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	virtual void __fastcall Draw(THtCanvas* const Canvas) = 0 ;
public:
	/* TObject.Create */ inline __fastcall THtMetaCanvasRec() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtMetaCanvasRec() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaList : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	THtMetaCanvasRec* __fastcall GetRec(int Index);
	
protected:
	Htutils::THtObjectList* fRecs;
	
public:
	__fastcall THtMetaList();
	__fastcall virtual ~THtMetaList();
	THtMetaCanvasRec* __fastcall Add(THtMetaCanvasRec* const ARec);
	void __fastcall Play(THtCanvas* const ACanvas);
	int __fastcall Count();
	__property THtMetaCanvasRec* Recs[int Index] = {read=GetRec};
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaTextRec : public THtMetaCanvasRec
{
	typedef THtMetaCanvasRec inherited;
	
public:
	System::UnicodeString Text;
	THtFont* Font;
	bool RTL;
	bool Ellipsis;
	System::Types::TRectF R;
	unsigned Color;
	unsigned UnderlineColor;
	float Opacity;
	__fastcall THtMetaTextRec(const System::UnicodeString s, const System::Types::TRectF &AR, THtFont* const AFont, bool ARTL, bool AEllipsis);
	virtual void __fastcall Draw(THtCanvas* const Canvas);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtMetaTextRec() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaPathRec : public THtMetaCanvasRec
{
	typedef THtMetaCanvasRec inherited;
	
public:
	THtPath* Path;
	THtBrush* Brush;
	THtPen* Pen;
	bool Fill;
	__fastcall THtMetaPathRec(THtPath* const APath, THtBrush* const ABrush, THtPen* const APen, bool AFill);
	__fastcall virtual ~THtMetaPathRec();
	virtual void __fastcall Draw(THtCanvas* const Canvas);
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaImageRec : public THtMetaCanvasRec
{
	typedef THtMetaCanvasRec inherited;
	
public:
	THtImage* Image;
	System::Types::TRectF RSource;
	System::Types::TRectF RDest;
	float Opacity;
	__fastcall THtMetaImageRec(THtImage* const AImage, const System::Types::TRectF &ARSource, const System::Types::TRectF &ARDest, const float AOpacity);
	virtual void __fastcall Draw(THtCanvas* const Canvas);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtMetaImageRec() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaFillImageRec : public THtMetaImageRec
{
	typedef THtMetaImageRec inherited;
	
public:
	float OriginDeltaX;
	float OriginDeltaY;
	float Radius;
	Htmlcss::TElementBackground* Background;
	__fastcall THtMetaFillImageRec(const System::Types::TRectF &AR, THtImage* const AImage, const float AOriginDeltaX, const float AOriginDeltaY, Htmlcss::TElementBackground* const ABackground, const float AOpacity, const float ARadius);
	virtual void __fastcall Draw(THtCanvas* const Canvas);
	__fastcall virtual ~THtMetaFillImageRec();
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaMatrixRec : public THtMetaCanvasRec
{
	typedef THtMetaCanvasRec inherited;
	
public:
	THtMatrix* M;
	__fastcall THtMetaMatrixRec(THtMatrix* const AMatrix);
	__fastcall virtual ~THtMetaMatrixRec();
	virtual void __fastcall Draw(THtCanvas* const Canvas);
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaStateRec : public THtMetaCanvasRec
{
	typedef THtMetaCanvasRec inherited;
	
public:
	bool Save;
	__fastcall THtMetaStateRec(const bool ASave);
	virtual void __fastcall Draw(THtCanvas* const Canvas);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtMetaStateRec() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaClipRec : public THtMetaCanvasRec
{
	typedef THtMetaCanvasRec inherited;
	
public:
	System::Types::TRectF Clip;
	THtPath* Path;
	__fastcall THtMetaClipRec(const System::Types::TRectF &AClip, THtPath* const APath);
	__fastcall virtual ~THtMetaClipRec();
	virtual void __fastcall Draw(THtCanvas* const Canvas);
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaEllipseRec : public THtMetaCanvasRec
{
	typedef THtMetaCanvasRec inherited;
	
public:
	float x;
	float y;
	float w;
	float h;
	THtBrush* Brush;
	THtPen* Pen;
	__fastcall THtMetaEllipseRec(const float ax, const float ay, const float aw, const float ah, THtBrush* const ABrush, THtPen* const APen);
	__fastcall virtual ~THtMetaEllipseRec();
	virtual void __fastcall Draw(THtCanvas* const Canvas);
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaRectRec : public THtMetaCanvasRec
{
	typedef THtMetaCanvasRec inherited;
	
public:
	float x;
	float y;
	float w;
	float h;
	float rx;
	float ry;
	bool Rounded;
	THtPen* Pen;
	THtBrush* Brush;
	__fastcall THtMetaRectRec(const float ax, const float ay, const float aw, const float ah, THtBrush* const ABrush, THtPen* const APen);
	__fastcall virtual ~THtMetaRectRec();
	virtual void __fastcall Draw(THtCanvas* const Canvas);
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaLinkRec : public THtMetaCanvasRec
{
	typedef THtMetaCanvasRec inherited;
	
public:
	System::Types::TRectF R;
	System::UnicodeString HRef;
	bool IsAnchor;
	__fastcall THtMetaLinkRec(const System::Types::TRectF &AR, const System::UnicodeString AHRef, bool AIsAnchor);
	virtual void __fastcall Draw(THtCanvas* const Canvas);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtMetaLinkRec() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetaShadowRec : public THtMetaCanvasRec
{
	typedef THtMetaCanvasRec inherited;
	
protected:
	System::UnicodeString PathData;
	THtShadowProps Props;
	
public:
	__fastcall THtMetaShadowRec(THtPath* const APath, const THtShadowProps &AProps);
	virtual void __fastcall Draw(THtCanvas* const Canvas);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtMetaShadowRec() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtPageMeta : public THtPage
{
	typedef THtPage inherited;
	
public:
	THtMetaList* Meta;
	__fastcall virtual THtPageMeta(const float AWidthMM, const float AHeightMM, int ANumber, int DPI);
	__fastcall virtual ~THtPageMeta();
	virtual System::DynamicArray<System::Byte> __fastcall AsMetaFileBytes();
	virtual THtImage* __fastcall AsImage(int AWidth, int DPI);
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtMetaCanvas : public THtCanvas
{
	typedef THtCanvas inherited;
	
protected:
	THtMetaList* fList;
	THtCanvas* fCanvas;
	
public:
	__fastcall virtual THtMetaCanvas(System::TObject* const ACanvas);
	__fastcall virtual ~THtMetaCanvas();
	__classmethod virtual THtCanvasClass __fastcall RefCanvas();
	__classmethod virtual THtBrushClass __fastcall BrushClass();
	__classmethod virtual THtPenClass __fastcall PenClass();
	__classmethod virtual THtFontClass __fastcall FontClass();
	__classmethod virtual THtImageClass __fastcall ImageClass();
	__classmethod virtual THtMatrixClass __fastcall MatrixClass();
	__classmethod virtual THtPathClass __fastcall PathClass();
	__classmethod virtual THtPageClass __fastcall PageClass();
	__classmethod virtual THtBitmapClass __fastcall BitmapClass();
	__classmethod virtual THtCanvasFlags __fastcall GetFlags();
	__classmethod virtual void __fastcall RegisterCustomFont(const System::UnicodeString FontName, const System::UnicodeString FontFile);
	__classmethod virtual void __fastcall RegisterCustomFontData(const System::UnicodeString FontName, System::Classes::TStream* const FontStream);
	__classmethod virtual void __fastcall GetFonts(System::Classes::TStrings* const List);
	__classmethod virtual THtFont* __fastcall GetFont(const System::UnicodeString FontName, int Size, Htutils::THtFontStyles Style, const float ScaleFactor);
	__classmethod virtual bool __fastcall HasFont(const System::UnicodeString FontName);
	__classmethod virtual System::DynamicArray<System::Byte> __fastcall ImageListItemtoBytes(System::TObject* const ImageList, int Index);
	__classmethod virtual System::UnicodeString __fastcall ImageListItemtoString(System::TObject* const ImageList, int Index);
	__classmethod virtual float __fastcall MeasureString(const System::UnicodeString s, THtFont* const Font, const float Scale = 1.000000E+00f, int AFirstChar = 0x1, int ALength = 0xffffffff);
	virtual void __fastcall BeginScene(const System::Types::TRect &AViewPort, const System::Types::TRect &AClipRect, const float OffsetX, const float OffsetY, const float AScale);
	virtual void __fastcall SaveState();
	virtual void __fastcall RestoreState();
	virtual void __fastcall MatrixTransform(THtMatrix* const M, bool Add = false);
	virtual void __fastcall DrawPath(THtPen* const Pen, THtPath* const Path);
	virtual void __fastcall FillPath(THtBrush* const Brush, THtPath* const Path);
	__classmethod virtual bool __fastcall PointInPath(const float x, const float y, THtPath* const Path);
	__classmethod virtual bool __fastcall PointOnPath(const float x, const float y, THtPath* const Path, const float w);
	virtual void __fastcall IntersectClip(const System::Types::TRectF &R)/* overload */;
	virtual void __fastcall IntersectClip(THtPath* const ClipPath)/* overload */;
	virtual void __fastcall FillEllipse(THtBrush* const Brush, const float x, const float y, const float w, const float h);
	virtual void __fastcall DrawEllipse(THtPen* const Pen, const float x, const float y, const float w, const float h);
	virtual void __fastcall FillRectangle(THtBrush* const Brush, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall DrawRectangle(THtPen* const Pen, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall RoundRect(THtPen* const Pen, const System::Types::TRectF &R, const float RadiusX, const float RadiusY);
	virtual void __fastcall FillRoundRect(THtBrush* const Brush, const System::Types::TRectF &R, const float RadiusX, const float RadiusY);
	virtual void __fastcall DrawImage(THtImage* const Image, const System::Types::TRectF &R, const float Opacity = 1.000000E+00f);
	virtual void __fastcall FillImage(const System::Types::TRectF &R, THtImage* const Image, const float OriginDeltaX, const float OriginDeltaY, Htmlcss::TElementBackground* const Background, const float Opacity = 1.000000E+00f, const float Radius = 0.000000E+00f);
	virtual void __fastcall DrawString(const System::UnicodeString s, const System::Types::TRectF &R, THtFont* const Font, int AFirstChar = 0x1, int ALength = 0xffffffff, bool RTL = false, bool Ellipsis = false);
	virtual void __fastcall DrawLink(const System::Types::TRectF &R, const System::UnicodeString Href, bool IsAnchor);
	virtual void __fastcall DrawShadow(THtPath* const Path, const THtShadowProps &Props);
	virtual void __fastcall NewPage(Htmlcss::TCSSOrientation Orientation);
	void __fastcall ExportTo(THtPagedExporter* const AExporter);
	virtual void __fastcall EndPaging();
	__property THtMetaList* Meta = {read=fList, write=fList};
public:
	/* TObject.Create */ inline __fastcall THtMetaCanvas() : THtCanvas() { }
	
	/* Hoisted overloads: */
	
public:
	inline void __fastcall  FillRectangle(THtBrush* const Brush, const System::Types::TRectF &R){ THtCanvas::FillRectangle(Brush, R); }
	inline void __fastcall  DrawRectangle(THtPen* const Pen, const System::Types::TRectF &R){ THtCanvas::DrawRectangle(Pen, R); }
	
};


typedef System::TMetaClass* THtMetaCanvasClass;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtPagedExporter : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	int fPage;
	float FPageWidthPixels;
	float FPageHeightPixels;
	
public:
	virtual __classmethod System::UnicodeString __fastcall FileFormat() = 0 ;
	__fastcall virtual THtPagedExporter();
	virtual void __fastcall BeginDocument() = 0 ;
	virtual void __fastcall EndDocument() = 0 ;
	virtual bool __fastcall RenderPage(THtMetaList* const AMeta, const int APageWidthPixels, const int APageHeightPixels);
	virtual void __fastcall SavetoStream(System::Classes::TStream* const AStream) = 0 ;
	virtual void __fastcall SavetoFile(const System::UnicodeString AFileName);
	__property int Page = {read=fPage, nodefault};
	__property float PageWidthPixels = {read=FPageWidthPixels};
	__property float PageHeightPixels = {read=FPageHeightPixels};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtPagedExporter() { }
	
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE THtCanvasClass HtDefaultCanvasClass;
extern DELPHI_PACKAGE THtCanvasClass HtFMXDefaultCanvasClass;
extern DELPHI_PACKAGE System::Types::TRectF __fastcall MakeRectF(const float x, const float y, const float w, const float h);
extern DELPHI_PACKAGE THtShadowProps __fastcall CreateShadowProps(const System::Types::TRectF &R, const float MaxBorderRadius, bool OneBorderRadius, const float HOffset, const float VOffset, const float Blur, unsigned Color, System::Byte Opacity, bool Inset);
}	/* namespace Htcanvas */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTCANVAS)
using namespace Htcanvas;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtcanvasHPP
