// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htcanvasGDIP.pas' rev: 33.00 (Windows)

#ifndef HtcanvasgdipHPP
#define HtcanvasgdipHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <Winapi.Windows.hpp>
#include <System.Classes.hpp>
#include <Winapi.ActiveX.hpp>
#include <System.Math.hpp>
#include <System.SysUtils.hpp>
#include <Winapi.CommCtrl.hpp>
#include <System.Types.hpp>
#include <Vcl.Controls.hpp>
#include <Vcl.Graphics.hpp>
#include <Vcl.ImgList.hpp>
#include <Vcl.Themes.hpp>
#include <Vcl.Dialogs.hpp>
#include <Vcl.Printers.hpp>
#include <htmlgraph.hpp>
#include <htcanvas.hpp>
#include <htmlcss.hpp>
#include <Winapi.GDIPAPI.hpp>
#include <Winapi.GDIPOBJ.hpp>
#include <htutils.hpp>
#include <htdictionary.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htcanvasgdip
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtCanvasGP;
class DELPHICLASS THtCanvasGPMeta;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION THtCanvasGP : public Htcanvas::THtCanvas
{
	typedef Htcanvas::THtCanvas inherited;
	
	
private:
	typedef System::DynamicArray<unsigned> _THtCanvasGP__1;
	
	
private:
	Winapi::Gdipobj::TGPGraphics* G;
	Vcl::Graphics::TCanvas* Canvas;
	Winapi::Gdipobj::TGPStringFormat* SF;
	bool LastRTL;
	_THtCanvasGP__1 StateStack;
	bool fExternalG;
	ColorMatrix fImageMatrix;
	void __fastcall Prepare();
	
protected:
	virtual void __fastcall DoFillImage(Htcanvas::THtImage* const Image, const float ImageWidth, const float ImageHeight, const System::Types::TRectF &R, const System::Types::TPointF &Origin, bool RepeatX, bool RepeatY, const float Opacity, const float Radius);
	
public:
	__fastcall virtual THtCanvasGP(System::TObject* const ACanvas);
	__fastcall virtual ~THtCanvasGP();
	__classmethod virtual Htcanvas::THtBrushClass __fastcall BrushClass();
	__classmethod virtual Htcanvas::THtPenClass __fastcall PenClass();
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
	virtual void __fastcall DrawImage(Htcanvas::THtImage* const Image, const System::Types::TRectF &R, const float Opacity = 1.000000E+00f);
	virtual void __fastcall FillEllipse(Htcanvas::THtBrush* const Brush, const float x, const float y, const float w, const float h);
	virtual void __fastcall DrawEllipse(Htcanvas::THtPen* const Pen, const float x, const float y, const float w, const float h);
	virtual void __fastcall FillRectangle(Htcanvas::THtBrush* const Brush, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall DrawRectangle(Htcanvas::THtPen* const Pen, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall DrawCheck(const System::Types::TRectF &R, bool Checked, bool Active, bool HOver, bool Disabled);
	virtual void __fastcall DrawButton(const System::Types::TRectF &R, bool Checked, bool Active, bool Hover, bool Disabled);
	virtual void __fastcall DrawString(const System::UnicodeString s, const System::Types::TRectF &R, Htcanvas::THtFont* const Font, int AFirstChar = 0x1, int ALength = 0xffffffff, bool RTL = false, bool Ellipsis = false);
	__classmethod virtual float __fastcall MeasureString(const System::UnicodeString s, Htcanvas::THtFont* const Font, const float Scale = 0.000000E+00f, int AFirstChar = 0x1, int ALength = 0xffffffff);
	__classmethod virtual void __fastcall RegisterCustomFont(const System::UnicodeString FontName, const System::UnicodeString FontFile);
	__classmethod virtual void __fastcall RegisterCustomFontData(const System::UnicodeString FontName, System::Classes::TStream* const FontStream);
	virtual void __fastcall ScaleTransform(const float XScale, const float YScale);
	virtual void __fastcall MatrixTransform(Htcanvas::THtMatrix* const M, bool Add = false);
	virtual void __fastcall DrawShadow(Htcanvas::THtPath* const Path, const Htcanvas::THtShadowProps &Props);
	virtual void __fastcall CopyRect(const System::Types::TRectF &RSource, const System::Types::TRectF &RDest);
	virtual void __fastcall BlurRect(const System::Types::TRectF &R, Htcanvas::THtPath* const BorderPath, const float BlurRadius);
	virtual void __fastcall EndPaging();
	virtual bool __fastcall Print(System::TObject* PrintDialog, const System::UnicodeString Title = System::UnicodeString());
	virtual void __fastcall SetImageColorMatrix(const Htcanvas::THtColorMatrix &CM);
public:
	/* TObject.Create */ inline __fastcall THtCanvasGP() : Htcanvas::THtCanvas() { }
	
	/* Hoisted overloads: */
	
public:
	inline void __fastcall  FillRectangle(Htcanvas::THtBrush* const Brush, const System::Types::TRectF &R){ Htcanvas::THtCanvas::FillRectangle(Brush, R); }
	inline void __fastcall  DrawRectangle(Htcanvas::THtPen* const Pen, const System::Types::TRectF &R){ Htcanvas::THtCanvas::DrawRectangle(Pen, R); }
	
};


typedef void __fastcall (__closure *TRenderPDFPageEvent)(System::TObject* Sender, int Page);

class PASCALIMPLEMENTATION THtCanvasGPMeta : public THtCanvasGP
{
	typedef THtCanvasGP inherited;
	
private:
	TRenderPDFPageEvent fOnRenderPDFPage;
	
public:
	virtual void __fastcall NewPage(Htmlcss::TCSSOrientation Orientation = (Htmlcss::TCSSOrientation)(0x2));
	virtual void __fastcall DrawCheck(const System::Types::TRectF &R, bool Checked, bool Active, bool Hover, bool Disabled);
	virtual void __fastcall DrawRectangle(Htcanvas::THtPen* const Pen, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall SavetoPDFStream(System::Classes::TStream* const Stream);
	__property TRenderPDFPageEvent OnRenderPDFPage = {read=fOnRenderPDFPage, write=fOnRenderPDFPage};
public:
	/* THtCanvasGP.CreateFromCanvas */ inline __fastcall virtual THtCanvasGPMeta(System::TObject* const ACanvas) : THtCanvasGP(ACanvas) { }
	/* THtCanvasGP.Destroy */ inline __fastcall virtual ~THtCanvasGPMeta() { }
	
public:
	/* TObject.Create */ inline __fastcall THtCanvasGPMeta() : THtCanvasGP() { }
	
	/* Hoisted overloads: */
	
public:
	inline void __fastcall  DrawRectangle(Htcanvas::THtPen* const Pen, const System::Types::TRectF &R){ Htcanvas::THtCanvas::DrawRectangle(Pen, R); }
	
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE void __fastcall GPClearGlobals(void);
}	/* namespace Htcanvasgdip */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTCANVASGDIP)
using namespace Htcanvasgdip;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtcanvasgdipHPP
