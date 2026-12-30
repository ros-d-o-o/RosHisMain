// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htmlgraph.pas' rev: 33.00 (Windows)

#ifndef HtmlgraphHPP
#define HtmlgraphHPP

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
#include <Vcl.Controls.hpp>
#include <Vcl.Themes.hpp>
#include <Vcl.Graphics.hpp>
#include <htutils.hpp>
#include <htmlcss.hpp>
#include <htcanvas.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htmlgraph
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TSurface;
class DELPHICLASS THtImages;
//-- type declarations -------------------------------------------------------
typedef TSurface* *PSurface;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TSurface : public Htmlcss::TBaseSurface
{
	typedef Htmlcss::TBaseSurface inherited;
	
private:
	System::TObject* fCanvas;
	Htcanvas::THtCanvasClass FCanvasClass;
	void __fastcall SetCanvas(System::TObject* NewCanvas);
	void __fastcall SetCanvasClass(const Htcanvas::THtCanvasClass Value);
	
protected:
	Htcanvas::THtPen* fPen;
	Htcanvas::THtBrush* fBrush;
	virtual void __fastcall SetScale(const float s);
	
public:
	Htcanvas::THtCanvas* G;
	float ScreenScale;
	__fastcall virtual TSurface(const Htcanvas::THtCanvasClass ACanvasClass);
	__fastcall virtual ~TSurface();
	virtual bool __fastcall InView(const System::Types::TRectF &R)/* overload */;
	virtual void __fastcall RegisterCustomFont(const System::UnicodeString FontName, const System::UnicodeString FontUrl);
	int __fastcall Scale(float x);
	void __fastcall DrawText(const System::UnicodeString Text, const System::Types::TRectF &R, Htcanvas::THtFont* Font, bool RTL = false, bool Ellipsis = false);
	float __fastcall TextWidth(const System::UnicodeString s, Htcanvas::THtFont* Font, int ALength);
	void __fastcall BeginPaging(float PageWidthMM, float PageHeightMM);
	void __fastcall NewPage(Htmlcss::TCSSOrientation Orientation = (Htmlcss::TCSSOrientation)(0x2));
	Htcanvas::THtPen* __fastcall GetPen(unsigned Color);
	Htcanvas::THtBrush* __fastcall GetBrush(unsigned Color);
	virtual void __fastcall ClearCache();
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


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE System::UnicodeString __fastcall BitmaptoString(Vcl::Graphics::TBitmap* B);
extern DELPHI_PACKAGE System::DynamicArray<System::Byte> __fastcall BitmaptoBytes(Vcl::Graphics::TBitmap* B);
extern DELPHI_PACKAGE unsigned __fastcall ColorRefToARGB(unsigned rgb);
extern DELPHI_PACKAGE unsigned __fastcall ControlColortoARGB(Vcl::Controls::TControl* Control, System::Uitypes::TColor Color);
extern DELPHI_PACKAGE void __fastcall GFillRect(Vcl::Graphics::TBitmap* const B, const System::Types::TRect &R, unsigned Color);
extern DELPHI_PACKAGE void __fastcall GSetAlpha(Vcl::Graphics::TBitmap* B, System::Byte alpha);
extern DELPHI_PACKAGE void __fastcall GSetAlphaColor(Vcl::Graphics::TBitmap* B, System::Byte alpha, unsigned Color);
extern DELPHI_PACKAGE void __fastcall BlurRect(Vcl::Graphics::TBitmap* B, const System::Types::TRect &R, float radius, unsigned color, int MaxBorderRadius = 0x0, bool SameRadius = true);
extern DELPHI_PACKAGE Vcl::Graphics::TBitmap* __fastcall CreateEmptyBitmap(int width = 0x0, int height = 0x0, unsigned Color = (unsigned)(0x0));
}	/* namespace Htmlgraph */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTMLGRAPH)
using namespace Htmlgraph;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtmlgraphHPP
