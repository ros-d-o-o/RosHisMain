// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'fmx.htcanvasfmx.pas' rev: 33.00 (Windows)

#ifndef Fmx_HtcanvasfmxHPP
#define Fmx_HtcanvasfmxHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <Winapi.Windows.hpp>
#include <Winapi.GDIPAPI.hpp>
#include <Winapi.GDIPOBJ.hpp>
#include <FMX.Canvas.GDIP.hpp>
#include <System.Types.hpp>
#include <System.UITypes.hpp>
#include <System.UIConsts.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <System.Generics.Collections.hpp>
#include <System.Rtti.hpp>
#include <System.Character.hpp>
#include <FMX.Forms.hpp>
#include <FMX.Platform.hpp>
#include <FMX.Types.hpp>
#include <FMX.Objects.hpp>
#include <FMX.Controls.hpp>
#include <System.StrUtils.hpp>
#include <FMX.FontGlyphs.hpp>
#include <FMX.Graphics.hpp>
#include <FMX.Printer.hpp>
#include <FMX.TextLayout.hpp>
#include <System.Math.Vectors.hpp>
#include <FMX.ImgList.hpp>
#include <htcanvas.hpp>
#include <fmx.fhtmlgraph.hpp>
#include <htutils.hpp>
#include <htmlcss.hpp>
#include <htmlpars.hpp>

//-- user supplied -----------------------------------------------------------

namespace Fmx
{
namespace Htcanvasfmx
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtCanvasFMX;
class DELPHICLASS THtImageFMX;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION THtCanvasFMX : public Htcanvas::THtCanvas
{
	typedef Htcanvas::THtCanvas inherited;
	
	
private:
	typedef System::DynamicArray<Fmx::Graphics::TCanvasSaveState*> _THtCanvasFMX__1;
	
	
private:
	Fmx::Graphics::TCanvas* Canvas;
	_THtCanvasFMX__1 StateStack;
	Winapi::Gdipobj::TGPGraphics* GPGraphics;
	bool IsGDIP;
	System::UnicodeString fClipRegionData;
	
protected:
	virtual void __fastcall DoFillImage(Htcanvas::THtImage* const Image, const float ImageWidth, const float ImageHeight, const System::Types::TRectF &R, const System::Types::TPointF &Origin, bool RepeatX, bool RepeatY, const float Opacity, const float Radius);
	virtual void __fastcall InternalMultiplyMatrix(const System::Math::Vectors::TMatrix &M);
	
public:
	__fastcall virtual THtCanvasFMX(System::TObject* const ACanvas);
	__classmethod virtual Htcanvas::THtBrushClass __fastcall BrushClass();
	__classmethod virtual Htcanvas::THtPenClass __fastcall PenClass();
	__classmethod virtual Htcanvas::THtFontClass __fastcall FontClass();
	__classmethod virtual Htcanvas::THtImageClass __fastcall ImageClass();
	__classmethod virtual Htcanvas::THtMatrixClass __fastcall MatrixClass();
	__classmethod virtual Htcanvas::THtPathClass __fastcall PathClass();
	__classmethod virtual Htcanvas::THtCanvasClass __fastcall PrintCanvasClass();
	__classmethod virtual Htcanvas::THtBitmapClass __fastcall BitmapClass();
	__classmethod virtual void __fastcall RegisterCustomFont(const System::UnicodeString FontName, const System::UnicodeString FontFile);
	__classmethod virtual float __fastcall MeasureString(const System::UnicodeString s, Htcanvas::THtFont* const AFont, const float Scale = 0.000000E+00f, int AFirstChar = 0x1, int ALength = 0xffffffff);
	__classmethod virtual void __fastcall GetFonts(System::Classes::TStrings* const List);
	__classmethod virtual Htcanvas::THtFont* __fastcall GetFont(const System::UnicodeString FontName, int Size, Htutils::THtFontStyles Style, const float ScaleFactor);
	__classmethod virtual bool __fastcall HasFont(const System::UnicodeString FontName);
	__classmethod virtual System::DynamicArray<System::Byte> __fastcall ImageListItemtoBytes(System::TObject* const ImageList, int Index);
	__classmethod virtual Htcanvas::THtCanvasFlags __fastcall GetFlags();
	virtual void __fastcall BeginScene(const System::Types::TRect &AViewPort, const System::Types::TRect &AClipRect, const float OffsetX, const float OffsetY, const float AScale);
	virtual void __fastcall EndScene();
	virtual void __fastcall SaveState();
	virtual void __fastcall RestoreState();
	virtual void __fastcall IntersectClip(const System::Types::TRectF &R)/* overload */;
	virtual void __fastcall IntersectClip(Htcanvas::THtPath* const ClipPath)/* overload */;
	virtual void __fastcall SetSmoothingMode(bool Smooth);
	virtual void __fastcall SetCompositingMode(bool ModeOver);
	virtual void __fastcall DrawPath(Htcanvas::THtPen* const Pen, Htcanvas::THtPath* const Path);
	virtual void __fastcall FillPath(Htcanvas::THtBrush* const Brush, Htcanvas::THtPath* const Path);
	__classmethod virtual bool __fastcall PointInPath(const float x, const float y, Htcanvas::THtPath* const Path);
	__classmethod virtual bool __fastcall PointOnPath(const float x, const float y, Htcanvas::THtPath* const Path, const float w);
	virtual void __fastcall DrawLine(Htcanvas::THtPen* const Pen, float x1, float y1, float x2, float y2);
	virtual void __fastcall DrawArc(Htcanvas::THtPen* const Pen, float x, float y, float w, float h, float StartAngle, float SweepAngle);
	virtual void __fastcall DrawImage(Htcanvas::THtImage* const Image, const System::Types::TRectF &R, const float Opacity = 1.000000E+00f);
	virtual void __fastcall FillEllipse(Htcanvas::THtBrush* const Brush, const float x, const float y, const float w, const float h);
	virtual void __fastcall DrawEllipse(Htcanvas::THtPen* const Pen, const float x, const float y, const float w, const float h);
	virtual void __fastcall FillRectangle(Htcanvas::THtBrush* const Brush, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall DrawRectangle(Htcanvas::THtPen* const Pen, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall DrawString(const System::UnicodeString s, const System::Types::TRectF &R, Htcanvas::THtFont* const Font, int AFirstChar = 0x1, int ALength = 0xffffffff, bool RTL = false, bool Ellipsis = false);
	virtual void __fastcall MatrixTransform(Htcanvas::THtMatrix* const M, bool Add = false);
	virtual void __fastcall DrawShadow(Htcanvas::THtPath* const Path, const Htcanvas::THtShadowProps &Props);
	virtual void __fastcall BlurRect(const System::Types::TRectF &R, Htcanvas::THtPath* const BorderPath, const float BlurRadius);
	virtual void __fastcall CopyRect(const System::Types::TRectF &RSource, const System::Types::TRectF &RDest);
	virtual bool __fastcall Print(System::TObject* PrintDialog, const System::UnicodeString Title = System::UnicodeString());
	virtual void __fastcall RoundRect(Htcanvas::THtPen* const Pen, const System::Types::TRectF &R, const float RadiusX, const float RadiusY);
public:
	/* THtCanvas.Destroy */ inline __fastcall virtual ~THtCanvasFMX() { }
	
public:
	/* TObject.Create */ inline __fastcall THtCanvasFMX() : Htcanvas::THtCanvas() { }
	
	/* Hoisted overloads: */
	
public:
	inline void __fastcall  FillRectangle(Htcanvas::THtBrush* const Brush, const System::Types::TRectF &R){ Htcanvas::THtCanvas::FillRectangle(Brush, R); }
	inline void __fastcall  DrawRectangle(Htcanvas::THtPen* const Pen, const System::Types::TRectF &R){ Htcanvas::THtCanvas::DrawRectangle(Pen, R); }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtImageFMX : public Htcanvas::THtImage
{
	typedef Htcanvas::THtImage inherited;
	
protected:
	System::Classes::TBytesStream* BS;
	Fmx::Graphics::TBitmap* Image;
	virtual System::Classes::TStream* __fastcall GetImageData();
	
public:
	__fastcall virtual ~THtImageFMX();
	virtual bool __fastcall NextFrame(int StepTime);
	virtual void __fastcall OnLoaded(const System::UnicodeString Data)/* overload */;
	virtual void __fastcall OnLoaded(const System::DynamicArray<System::Byte> Data)/* overload */;
public:
	/* THtImage.Create */ inline __fastcall THtImageFMX(const System::DynamicArray<System::Byte> s)/* overload */ : Htcanvas::THtImage(s) { }
	/* THtImage.Create */ inline __fastcall THtImageFMX(const System::UnicodeString s)/* overload */ : Htcanvas::THtImage(s) { }
	
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
}	/* namespace Htcanvasfmx */
}	/* namespace Fmx */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX_HTCANVASFMX)
using namespace Fmx::Htcanvasfmx;
#endif
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX)
using namespace Fmx;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Fmx_HtcanvasfmxHPP
