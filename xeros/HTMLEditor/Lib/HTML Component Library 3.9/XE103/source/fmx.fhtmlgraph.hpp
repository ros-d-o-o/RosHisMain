// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'fmx.fhtmlgraph.pas' rev: 33.00 (Windows)

#ifndef Fmx_FhtmlgraphHPP
#define Fmx_FhtmlgraphHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <System.StrUtils.hpp>
#include <System.Math.hpp>
#include <System.IniFiles.hpp>
#include <System.Generics.Collections.hpp>
#include <System.Rtti.hpp>
#include <System.Types.hpp>
#include <System.UITypes.hpp>
#include <Winapi.Windows.hpp>
#include <Winapi.GDIPAPI.hpp>
#include <Winapi.GDIPOBJ.hpp>
#include <FMX.Types.hpp>
#include <FMX.Controls.hpp>
#include <FMX.Objects.hpp>
#include <FMX.Graphics.hpp>
#include <FMX.TextLayout.hpp>
#include <FMX.Platform.hpp>
#include <FMX.Printer.hpp>
#include <System.Math.Vectors.hpp>
#include <htutils.hpp>
#include <htmlcss.hpp>
#include <htcanvas.hpp>
#include <System.Generics.Defaults.hpp>

//-- user supplied -----------------------------------------------------------

namespace Fmx
{
namespace Fhtmlgraph
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TFontCache;
class DELPHICLASS TSurface;
class DELPHICLASS THtImages;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION TFontCache : public System::Generics::Collections::TDictionary__2<System::UnicodeString,Htcanvas::THtFont*>
{
	typedef System::Generics::Collections::TDictionary__2<System::UnicodeString,Htcanvas::THtFont*> inherited;
	
public:
	TSurface* Surface;
	__fastcall TFontCache(TSurface* const ASurface);
	Htcanvas::THtFont* __fastcall GetFont(const System::UnicodeString FontName, int Size, Htutils::THtFontStyles Style);
	__fastcall virtual ~TFontCache();
};


typedef TSurface* *PSurface;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TSurface : public Htmlcss::TBaseSurface
{
	typedef Htmlcss::TBaseSurface inherited;
	
private:
	System::TObject* fCanvas;
	float fRotation;
	float fPageWidthMM;
	float fPageHeightMM;
	Htcanvas::THtPen* fPen;
	Htcanvas::THtBrush* fBrush;
	void __fastcall SetCanvas(System::TObject* const NewCanvas);
	void __fastcall SetRotation(const float s);
	void __fastcall SetCanvasClass(const Htcanvas::THtCanvasClass Value);
	
protected:
	Htcanvas::THtCanvasClass FCanvasClass;
	virtual void __fastcall SetScale(const float s);
	
public:
	Htcanvas::THtCanvas* G;
	int OffsetX;
	int OffsetY;
	float ScreenScale;
	TFontCache* FontCache;
	System::Types::TPoint Translated;
	__fastcall virtual TSurface(const Htcanvas::THtCanvasClass ACanvasClass);
	__fastcall virtual ~TSurface();
	int __fastcall Scale(const float x);
	virtual bool __fastcall InView(const System::Types::TRectF &R)/* overload */;
	virtual void __fastcall RegisterCustomFont(const System::UnicodeString FontName, const System::UnicodeString FontUrl);
	void __fastcall DrawText(const System::UnicodeString Text, const System::Types::TRectF &R, Htcanvas::THtFont* const Font, bool RTL, bool Ellipsis = false);
	float __fastcall TextWidth(const System::UnicodeString s, Htcanvas::THtFont* const Font, int n);
	void __fastcall SetOffset(int dx, int dy);
	void __fastcall NewPage(Htmlcss::TCSSOrientation Orientation = (Htmlcss::TCSSOrientation)(0x2));
	void __fastcall BeginPaging(float APageWidthMM, float APageHeightMM);
	void __fastcall EndPaging();
	Htcanvas::THtPen* __fastcall GetPen(unsigned Color);
	Htcanvas::THtBrush* __fastcall GetBrush(unsigned Color);
	virtual void __fastcall ClearCache();
	__property float Rotation = {read=fRotation, write=SetRotation};
	__property System::TObject* Canvas = {read=fCanvas, write=SetCanvas};
	__property Htcanvas::THtCanvasClass CanvasClass = {read=FCanvasClass, write=SetCanvasClass};
	/* Hoisted overloads: */
	
public:
	inline bool __fastcall  InView(const System::Types::TRect &R){ return Htmlcss::TBaseSurface::InView(R); }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtImages : public System::Classes::TStringList
{
	typedef System::Classes::TStringList inherited;
	
public:
	__fastcall THtImages();
	__fastcall virtual ~THtImages();
	Htcanvas::THtImage* __fastcall FindImage(const System::UnicodeString Url);
};


typedef System::Currency greal;

//-- var, const, procedure ---------------------------------------------------
static const System::WideChar NBSP = (System::WideChar)(0xa0);
static const System::Uitypes::TColor clNone = System::Uitypes::TColor(536870911);
static const unsigned clBlack = unsigned(0xff000000);
static const System::Uitypes::TColor clHighlight = System::Uitypes::TColor(-16777203);
static const System::Uitypes::TColor clHighlightText = System::Uitypes::TColor(-16777202);
static const Fmx::Types::TPixelFormat pf32bit = (Fmx::Types::TPixelFormat)(2);
extern DELPHI_PACKAGE float GlobalScreenScale;
extern DELPHI_PACKAGE void __fastcall GetFontNames(System::Classes::TStrings* const SL);
extern DELPHI_PACKAGE unsigned __fastcall ColortoRGB(unsigned Color);
extern DELPHI_PACKAGE unsigned __fastcall ColorReftoARGB(unsigned Color);
extern DELPHI_PACKAGE unsigned __fastcall ControlColortoARGB(Fmx::Controls::TControl* Control, System::Uitypes::TColor Color);
extern DELPHI_PACKAGE void __fastcall BlurShadow(Fmx::Graphics::TBitmap* const B, Fmx::Graphics::TCanvas* const Dest, int x, int y, const double Radius, const System::Types::TRect &Ignore);
extern DELPHI_PACKAGE void __fastcall GFillRect(Fmx::Graphics::TBitmap* const B, const System::Types::TRect &R, unsigned Color);
extern DELPHI_PACKAGE void __fastcall GBlur(Fmx::Graphics::TBitmap* const theBitmap, const System::Currency radius, const System::Types::TRect &IgnoreRect, const System::Types::TRect &BlurRect);
extern DELPHI_PACKAGE void __fastcall BlurRect(Fmx::Graphics::TBitmap* const B, const System::Types::TRect &R, const float radius, unsigned color, int MaxBorderRadius = 0x0, bool SameRadius = true);
extern DELPHI_PACKAGE Fmx::Graphics::TBitmap* __fastcall CreateEmptyBitmap(int width = 0x1, int height = 0x1, unsigned AColor = (unsigned)(0x0));
extern DELPHI_PACKAGE System::DynamicArray<System::Byte> __fastcall BitmaptoString(Fmx::Graphics::TBitmap* const B);
}	/* namespace Fhtmlgraph */
}	/* namespace Fmx */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX_FHTMLGRAPH)
using namespace Fmx::Fhtmlgraph;
#endif
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX)
using namespace Fmx;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Fmx_FhtmlgraphHPP
