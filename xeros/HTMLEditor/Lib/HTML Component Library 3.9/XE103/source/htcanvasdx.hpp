// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htcanvasdx.pas' rev: 33.00 (Windows)

#ifndef HtcanvasdxHPP
#define HtcanvasdxHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <Winapi.Windows.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <System.Types.hpp>
#include <Winapi.ActiveX.hpp>
#include <Vcl.Graphics.hpp>
#include <htdirect2d.hpp>
#include <htutils.hpp>
#include <htcanvas.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htcanvasdx
{
//-- forward type declarations -----------------------------------------------
struct THtDXState;
class DELPHICLASS THtCanvasDX;
class DELPHICLASS THtMetaCanvasDX;
//-- type declarations -------------------------------------------------------
struct DECLSPEC_DRECORD THtDXState
{
public:
	Htdirect2d::TD2D_MATRIX_3X2_F Matrix;
	Htdirect2d::_di_ID2D1DrawingStateBlock State;
	int ClipCount;
};


class PASCALIMPLEMENTATION THtCanvasDX : public Htcanvas::THtCanvas
{
	typedef Htcanvas::THtCanvas inherited;
	
	
private:
	typedef System::DynamicArray<THtDXState> _THtCanvasDX__1;
	
	
protected:
	Vcl::Graphics::TCanvas* fCanvas;
	Htdirect2d::_di_ID2D1RenderTarget FContext;
	_THtCanvasDX__1 StateStack;
	Htdirect2d::_di_ID2D1RenderTarget fShadowTarget;
	Vcl::Graphics::TBitmap* fShadowBitmap;
	Htdirect2d::_di_ID2D1Bitmap fShadowIBitmap;
	unsigned fLastShadowColor;
	System::Types::TRect fLastClipRect;
	Htdirect2d::_di_ID2D1Bitmap1 fTargetBitmap;
	HWND FWindowDC;
	Htdirect2d::_di_ID2D1SolidColorBrush FSolidBrush;
	void __fastcall GetImageBitmap(Htcanvas::THtImage* Image);
	Htdirect2d::_di_ID2D1Brush __fastcall GetBrushBrush(Htcanvas::THtBrush* const Brush);
	Htdirect2d::_di_ID2D1Brush __fastcall GetLinearBrush(Htcanvas::THtBrush* const Brush);
	Htdirect2d::_di_ID2D1Brush __fastcall GetRadialBrush(Htcanvas::THtBrush* const Brush);
	Htdirect2d::_di_ID2D1StrokeStyle __fastcall GetPenStyle(Htcanvas::THtPen* const Pen);
	
private:
	Htdirect2d::_di_ID2D1Bitmap __fastcall CreateBitmap(Vcl::Graphics::TBitmap* Bitmap);
	__classmethod void __fastcall CreateGlobalContext();
	void __fastcall EndScene2();
	
protected:
	bool IsDeviceContext;
	virtual void __fastcall DoFillImage(Htcanvas::THtImage* const Image, const float ImageWidth, const float ImageHeight, const System::Types::TRectF &R, const System::Types::TPointF &Origin, bool RepeatX, bool RepeatY, const float Opacity, const float Radius);
	
public:
	__classmethod bool __fastcall IsDirectXSupported();
	__fastcall virtual THtCanvasDX(System::TObject* const ACanvas);
	__fastcall virtual ~THtCanvasDX();
	__classmethod virtual Htcanvas::THtFontClass __fastcall FontClass();
	__classmethod virtual Htcanvas::THtImageClass __fastcall ImageClass();
	__classmethod virtual Htcanvas::THtMatrixClass __fastcall MatrixClass();
	__classmethod virtual Htcanvas::THtPathClass __fastcall PathClass();
	__classmethod virtual Htcanvas::THtPageClass __fastcall PageClass();
	__classmethod virtual Htcanvas::THtCanvasClass __fastcall PrintCanvasClass();
	__classmethod virtual Htcanvas::THtBitmapClass __fastcall BitmapClass();
	__classmethod virtual Htcanvas::THtCanvasFlags __fastcall GetFlags();
	__classmethod virtual void __fastcall GetFonts(System::Classes::TStrings* const List);
	__classmethod virtual Htcanvas::THtFont* __fastcall GetFont(const System::UnicodeString FontName, int Size, Htutils::THtFontStyles Style, const float ScaleFactor);
	__classmethod virtual bool __fastcall HasFont(const System::UnicodeString FontName);
	__classmethod virtual System::DynamicArray<System::Byte> __fastcall ImageListItemtoBytes(System::TObject* const ImageList, int Index);
	__classmethod virtual System::UnicodeString __fastcall ImageListItemtoString(System::TObject* const ImageList, int Index);
	virtual void __fastcall BeginScene(const System::Types::TRect &AViewPort, const System::Types::TRect &AClipRect, const float OffsetX, const float OffsetY, const float AScale);
	void __fastcall BeginScene2(const System::Types::TRect &AViewPort, const System::Types::TRect &AClipRect, const float OffsetX, const float OffsetY, const float AScale);
	virtual void __fastcall EndScene();
	virtual void __fastcall SaveState();
	virtual void __fastcall RestoreState();
	virtual void __fastcall IntersectClip(const System::Types::TRectF &R)/* overload */;
	virtual void __fastcall IntersectClip(Htcanvas::THtPath* const ClipPath)/* overload */;
	virtual void __fastcall SetClip(const System::Types::TRectF &R);
	virtual void __fastcall SetSmoothingMode(bool Smooth);
	virtual void __fastcall SetCompositingMode(bool ModeOver);
	virtual void __fastcall DrawPath(Htcanvas::THtPen* const Pen, Htcanvas::THtPath* const Path);
	virtual void __fastcall FillPath(Htcanvas::THtBrush* const Brush, Htcanvas::THtPath* const Path);
	__classmethod virtual bool __fastcall PointInPath(const float x, const float y, Htcanvas::THtPath* const Path);
	virtual void __fastcall DrawLine(Htcanvas::THtPen* const Pen, float x1, float y1, float x2, float y2);
	virtual void __fastcall DrawArc(Htcanvas::THtPen* const Pen, float x, float y, float w, float h, float StartAngle, float SweepAngle);
	virtual void __fastcall DrawEllipse(Htcanvas::THtPen* const Pen, const float x, const float y, const float w, const float h);
	virtual void __fastcall FillEllipse(Htcanvas::THtBrush* const Brush, const float x, const float y, const float w, const float h);
	virtual void __fastcall DrawRectangle(Htcanvas::THtPen* const Pen, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall FillRectangle(Htcanvas::THtBrush* const Brush, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall RoundRect(Htcanvas::THtPen* const Pen, const System::Types::TRectF &R, const float RadiusX, const float RadiusY);
	virtual void __fastcall FillRoundRect(Htcanvas::THtBrush* const Brush, const System::Types::TRectF &R, const float RadiusX, const float RadiusY);
	virtual void __fastcall DrawImage(Htcanvas::THtImage* const Image, const System::Types::TRectF &R, const float Opacity = 1.000000E+00f);
	virtual void __fastcall DrawCheck(const System::Types::TRectF &R, bool Checked, bool Active, bool HOver, bool Disabled);
	virtual void __fastcall DrawRadio(const System::Types::TRectF &R, bool Checked, bool Active, bool HOver, bool Disabled);
	virtual void __fastcall DrawString(const System::UnicodeString s, const System::Types::TRectF &R, Htcanvas::THtFont* const Font, int AFirstChar = 0x1, int ALength = 0xffffffff, bool RTL = false, bool Ellipsis = false);
	virtual Htcanvas::THtTextObject* __fastcall CreateTextObject(const System::UnicodeString s, Htcanvas::THtFont* const Font, const System::Types::TRectF &R, int AFirstChar = 0x1, int ALength = 0x0, bool RTL = false, bool Ellipsis = false);
	virtual void __fastcall DrawTextObject(Htcanvas::THtTextObject* const TextObject, const System::Types::TRectF &R, Htcanvas::THtFont* const Font);
	__classmethod virtual float __fastcall MeasureString(const System::UnicodeString s, Htcanvas::THtFont* const Font, const float Scale = 0.000000E+00f, int AFirstChar = 0x1, int ALength = 0xffffffff);
	__classmethod virtual void __fastcall RegisterCustomFontData(const System::UnicodeString FontName, System::Classes::TStream* const FontStream);
	virtual void __fastcall ScaleTransform(const float XScale, const float YScale);
	virtual void __fastcall MatrixTransform(Htcanvas::THtMatrix* const M, bool Add = false);
	virtual void __fastcall DrawShadow(Htcanvas::THtPath* const Path, const Htcanvas::THtShadowProps &Props);
	virtual void __fastcall CopyRect(const System::Types::TRectF &RSource, const System::Types::TRectF &RDest);
	virtual void __fastcall BlurRect(const System::Types::TRectF &R, Htcanvas::THtPath* const BorderPath, const float BlurRadius);
	virtual bool __fastcall Print(System::TObject* PrintDialog, const System::UnicodeString Title = System::UnicodeString());
public:
	/* TObject.Create */ inline __fastcall THtCanvasDX() : Htcanvas::THtCanvas() { }
	
	/* Hoisted overloads: */
	
public:
	inline void __fastcall  DrawRectangle(Htcanvas::THtPen* const Pen, const System::Types::TRectF &R){ Htcanvas::THtCanvas::DrawRectangle(Pen, R); }
	inline void __fastcall  FillRectangle(Htcanvas::THtBrush* const Brush, const System::Types::TRectF &R){ Htcanvas::THtCanvas::FillRectangle(Brush, R); }
	
};


class PASCALIMPLEMENTATION THtMetaCanvasDX : public Htcanvas::THtMetaCanvas
{
	typedef Htcanvas::THtMetaCanvas inherited;
	
public:
	__classmethod virtual Htcanvas::THtCanvasClass __fastcall RefCanvas();
	__classmethod virtual Htcanvas::THtPageClass __fastcall PageClass();
	virtual void __fastcall SavetoPDFStream(System::Classes::TStream* const AStream);
	virtual bool __fastcall Print(System::TObject* PrintDialog, const System::UnicodeString Title = System::UnicodeString());
public:
	/* THtMetaCanvas.CreateFromCanvas */ inline __fastcall virtual THtMetaCanvasDX(System::TObject* const ACanvas) : Htcanvas::THtMetaCanvas(ACanvas) { }
	/* THtMetaCanvas.Destroy */ inline __fastcall virtual ~THtMetaCanvasDX() { }
	
public:
	/* TObject.Create */ inline __fastcall THtMetaCanvasDX() : Htcanvas::THtMetaCanvas() { }
	
};


//-- var, const, procedure ---------------------------------------------------
}	/* namespace Htcanvasdx */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTCANVASDX)
using namespace Htcanvasdx;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtcanvasdxHPP
