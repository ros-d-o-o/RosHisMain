// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'fmx.fhtsvg.pas' rev: 33.00 (Windows)

#ifndef Fmx_FhtsvgHPP
#define Fmx_FhtsvgHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <FMX.Types.hpp>
#include <System.Types.hpp>
#include <System.Generics.Collections.hpp>
#include <htmlcss.hpp>
#include <System.RTLConsts.hpp>
#include <FMX.Graphics.hpp>
#include <fmx.fhtmldraw.hpp>
#include <htmlpars.hpp>
#include <htutils.hpp>
#include <htcanvas.hpp>

//-- user supplied -----------------------------------------------------------

namespace Fmx
{
namespace Fhtsvg
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TSVGElementStyle;
class DELPHICLASS TSVGElement;
class DELPHICLASS TSVGBaseElement;
class DELPHICLASS TSVGAElement;
class DELPHICLASS TSVGGElement;
class DELPHICLASS TSVGRectElement;
class DELPHICLASS TSVGEllipseElement;
class DELPHICLASS TSVGCircleElement;
class DELPHICLASS TSVGLineElement;
class DELPHICLASS TSVGPathElement;
class DELPHICLASS TSVGUseElement;
class DELPHICLASS TSVGPolyLineElement;
class DELPHICLASS TSVGArcElement;
class DELPHICLASS TSVGTextElement;
class DELPHICLASS TSVGImageElement;
class DELPHICLASS TSVGForeignObject;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM THtTextAnchor : unsigned char { taStart, taEnd, taMiddle };

enum DECLSPEC_DENUM THtFillRule : unsigned char { frNonZero, frEvenOdd };

enum DECLSPEC_DENUM TSVGDominantBaseline : unsigned char { dbAuto, dbAlphabetic, dbCentral, dbMiddle };

enum DECLSPEC_DENUM TSVGShapeRendering : unsigned char { srDefault, srCrispEdges };

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGElementStyle : public Fmx::Fhtmldraw::TElementStyle
{
	typedef Fmx::Fhtmldraw::TElementStyle inherited;
	
	
private:
	typedef System::DynamicArray<float> _TSVGElementStyle__1;
	
	
private:
	void __fastcall SetFillOpacity(const float aValue);
	
protected:
	virtual void __fastcall DoApplyValue(const Htmlcss::PCSSValue Value, Htmlcss::TCSSTokenSequence &TS);
	virtual void __fastcall SetPointers();
	virtual bool __fastcall Same(Htmlcss::TBaseElementStyle* const ES, bool RecalcProps);
	
public:
	unsigned Fill;
	unsigned Stroke;
	unsigned StopColor;
	Htmlcss::TMeasure StopOffset;
	Htmlcss::TMeasure DX;
	Htmlcss::TMeasure DY;
	Htmlcss::TMeasure StrokeDashOffset;
	System::UnicodeString FillUrl;
	Htmlcss::TMeasure StrokeWidth;
	float StrokeOpacity;
	float FillOpacity;
	float StopOpacity;
	THtTextAnchor TextAnchor;
	THtFillRule FillRule;
	TSVGDominantBaseline DominantBaseline;
	_TSVGElementStyle__1 StrokeDashArray;
	__fastcall virtual TSVGElementStyle();
	virtual void __fastcall Inherit(Htmlcss::TBaseElementStyle* const s);
	virtual void __fastcall Assign(Htmlcss::TBaseElementStyle* const s);
	virtual void __fastcall Reset();
	virtual void __fastcall CreateTransform();
	virtual int __fastcall ApplyTransitions();
public:
	/* TBaseElementStyle.Destroy */ inline __fastcall virtual ~TSVGElementStyle() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGElement : public Fmx::Fhtmldraw::TElement
{
	typedef Fmx::Fhtmldraw::TElement inherited;
	
protected:
	Htcanvas::THtMatrix* M;
	bool fNested;
	virtual Htmlcss::TElementStyleClass __fastcall GetStyleClass();
	virtual void __fastcall TranslatePointtoChildren(System::Types::TPointF &P);
	void __fastcall TranslatetoCanvas(System::Types::TRectF &R);
	virtual bool __fastcall HasIntrinsicSize(/* out */ int &Width, /* out */ int &Height, /* out */ bool &HasRatio);
	virtual float __fastcall GetSurfaceLeft();
	virtual float __fastcall GetSurfaceTop();
	virtual Htmlpars::THtmlNodeClass __fastcall GetElementClass(const System::UnicodeString Tag, Htmlpars::THtmlNode* const ARoot = (Htmlpars::THtmlNode*)(0x0));
	virtual void __fastcall CanvasClassChanged();
	
public:
	System::Types::TRectF ViewBox;
	double VXRatio;
	double VYRatio;
	TSVGShapeRendering ShapeRendering;
	__fastcall virtual ~TSVGElement();
	virtual void __fastcall Draw(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	virtual void __fastcall DrawInnerElements(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	virtual bool __fastcall IsReplacedElement();
	virtual bool __fastcall CalcLayout();
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual void __fastcall ApplyUserSize();
	virtual bool __fastcall InView();
public:
	/* TElement.Create */ inline __fastcall virtual TSVGElement()/* overload */ : Fmx::Fhtmldraw::TElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGElement(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGBaseElement : public Fmx::Fhtmldraw::TElement
{
	typedef Fmx::Fhtmldraw::TElement inherited;
	
private:
	Htcanvas::THtBrush* __fastcall CreateRadialBrush();
	Htcanvas::THtMatrix* __fastcall CreateTransformMatrix(const System::UnicodeString Transform);
	
protected:
	TSVGPathElement* ClipPath;
	System::UnicodeString ClipPathUrl;
	System::Types::TRectF OuterRectF;
	virtual Htmlcss::TElementStyleClass __fastcall GetStyleClass();
	virtual void __fastcall FindContainer();
	unsigned __fastcall BrushColor();
	void __fastcall CheckBrush(Htcanvas::THtBrush* &B);
	bool __fastcall HasFill();
	void __fastcall CheckPen(Htcanvas::THtPen* &P);
	bool __fastcall HasStroke();
	virtual void __fastcall GetTransformOrigin(/* out */ float &OX, /* out */ float &OY);
	
public:
	virtual void __fastcall DrawInline(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual void __fastcall CalcBoxes(Fmx::Fhtmldraw::TFlow* const Flow);
	virtual bool __fastcall CalcLayout();
	virtual bool __fastcall IsReplacedElement();
public:
	/* TElement.Create */ inline __fastcall virtual TSVGBaseElement()/* overload */ : Fmx::Fhtmldraw::TElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TSVGBaseElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGBaseElement(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGAElement : public TSVGBaseElement
{
	typedef TSVGBaseElement inherited;
	
public:
	/* TElement.Create */ inline __fastcall virtual TSVGAElement()/* overload */ : TSVGBaseElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TSVGAElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGAElement(const System::UnicodeString ATag)/* overload */ : TSVGBaseElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGGElement : public TSVGBaseElement
{
	typedef TSVGBaseElement inherited;
	
protected:
	virtual bool __fastcall InternalHitTest(const float X, const float Y, const float RL, const float RT, bool SelfOnly = false, bool Outside = false);
	
public:
	virtual bool __fastcall IsReplacedElement();
	virtual void __fastcall DrawInnerElements(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
public:
	/* TElement.Create */ inline __fastcall virtual TSVGGElement()/* overload */ : TSVGBaseElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TSVGGElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGGElement(const System::UnicodeString ATag)/* overload */ : TSVGBaseElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGRectElement : public TSVGBaseElement
{
	typedef TSVGBaseElement inherited;
	
private:
	float rx;
	float ry;
	
protected:
	virtual bool __fastcall InternalHitTest(const float X, const float Y, const float RL, const float RT, bool SelfOnly = false, bool Outside = false);
	
public:
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual void __fastcall Draw(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
public:
	/* TElement.Create */ inline __fastcall virtual TSVGRectElement()/* overload */ : TSVGBaseElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TSVGRectElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGRectElement(const System::UnicodeString ATag)/* overload */ : TSVGBaseElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGEllipseElement : public TSVGBaseElement
{
	typedef TSVGBaseElement inherited;
	
protected:
	Htcanvas::THtBrush* B;
	Htcanvas::THtPen* P;
	float fRX;
	float fRY;
	virtual void __fastcall CanvasClassChanged();
	virtual bool __fastcall InternalHitTest(const float X, const float Y, const float RL, const float RT, bool SelfOnly = false, bool Outside = false);
	
public:
	__fastcall virtual ~TSVGEllipseElement();
	virtual void __fastcall ParseAttribute(const System::UnicodeString Param, const System::UnicodeString Value);
	virtual void __fastcall DrawInline(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	virtual void __fastcall CalcBoxes(Fmx::Fhtmldraw::TFlow* const Flow);
public:
	/* TElement.Create */ inline __fastcall virtual TSVGEllipseElement()/* overload */ : TSVGBaseElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGEllipseElement(const System::UnicodeString ATag)/* overload */ : TSVGBaseElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGCircleElement : public TSVGEllipseElement
{
	typedef TSVGEllipseElement inherited;
	
public:
	virtual void __fastcall ParseAttribute(const System::UnicodeString Param, const System::UnicodeString Value);
public:
	/* TSVGEllipseElement.Destroy */ inline __fastcall virtual ~TSVGCircleElement() { }
	
public:
	/* TElement.Create */ inline __fastcall virtual TSVGCircleElement()/* overload */ : TSVGEllipseElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGCircleElement(const System::UnicodeString ATag)/* overload */ : TSVGEllipseElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGLineElement : public TSVGBaseElement
{
	typedef TSVGBaseElement inherited;
	
protected:
	Htcanvas::THtBrush* B;
	Htcanvas::THtPen* P;
	float x1;
	float y1;
	float x2;
	float y2;
	virtual void __fastcall CanvasClassChanged();
	virtual bool __fastcall InternalHitTest(const float X, const float Y, const float RL, const float RT, bool SelfOnly = false, bool Outside = false);
	
public:
	__fastcall virtual ~TSVGLineElement();
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual void __fastcall Draw(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
public:
	/* TElement.Create */ inline __fastcall virtual TSVGLineElement()/* overload */ : TSVGBaseElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGLineElement(const System::UnicodeString ATag)/* overload */ : TSVGBaseElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGPathElement : public TSVGBaseElement
{
	typedef TSVGBaseElement inherited;
	
private:
	Htcanvas::THtBrush* B;
	Htcanvas::THtPen* P;
	float LastHitX;
	float LastHitY;
	bool LastHitResult;
	
protected:
	virtual void __fastcall CanvasClassChanged();
	virtual bool __fastcall InternalHitTest(const float X, const float Y, const float RL, const float RT, bool SelfOnly = false, bool Outside = false);
	
public:
	Htcanvas::THtPath* BasePath;
	__fastcall virtual ~TSVGPathElement();
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall ParseAttributes(Htmlpars::THtmlParser* const HP)/* overload */;
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual void __fastcall DrawInline(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	void __fastcall ParsePath(const System::UnicodeString APath);
public:
	/* TElement.Create */ inline __fastcall virtual TSVGPathElement()/* overload */ : TSVGBaseElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGPathElement(const System::UnicodeString ATag)/* overload */ : TSVGBaseElement(ATag) { }
	
	/* Hoisted overloads: */
	
public:
	inline void __fastcall  ParseAttributes(const System::UnicodeString s){ Htmlpars::THtmlNode::ParseAttributes(s); }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGUseElement : public TSVGBaseElement
{
	typedef TSVGBaseElement inherited;
	
public:
	virtual void __fastcall DrawInline(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
public:
	/* TElement.Create */ inline __fastcall virtual TSVGUseElement()/* overload */ : TSVGBaseElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TSVGUseElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGUseElement(const System::UnicodeString ATag)/* overload */ : TSVGBaseElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGPolyLineElement : public TSVGPathElement
{
	typedef TSVGPathElement inherited;
	
public:
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
public:
	/* TSVGPathElement.Destroy */ inline __fastcall virtual ~TSVGPolyLineElement() { }
	
public:
	/* TElement.Create */ inline __fastcall virtual TSVGPolyLineElement()/* overload */ : TSVGPathElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGPolyLineElement(const System::UnicodeString ATag)/* overload */ : TSVGPathElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGArcElement : public TSVGBaseElement
{
	typedef TSVGBaseElement inherited;
	
public:
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual void __fastcall Draw(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
public:
	/* TElement.Create */ inline __fastcall virtual TSVGArcElement()/* overload */ : TSVGBaseElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TSVGArcElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGArcElement(const System::UnicodeString ATag)/* overload */ : TSVGBaseElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGTextElement : public TSVGBaseElement
{
	typedef TSVGBaseElement inherited;
	
protected:
	virtual bool __fastcall InternalHitTest(const float X, const float Y, const float RL, const float RT, bool SelfOnly = false, bool Outside = false);
	
public:
	virtual void __fastcall Draw(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	virtual void __fastcall CalcBoxes(Fmx::Fhtmldraw::TFlow* const Flow);
public:
	/* TElement.Create */ inline __fastcall virtual TSVGTextElement()/* overload */ : TSVGBaseElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TSVGTextElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGTextElement(const System::UnicodeString ATag)/* overload */ : TSVGBaseElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGImageElement : public TSVGBaseElement
{
	typedef TSVGBaseElement inherited;
	
private:
	void __fastcall LoadImage();
	
protected:
	void __fastcall CalcImageSize();
	bool __fastcall NextFrame(int StepTime);
	virtual void __fastcall CanvasClassChanged();
	virtual bool __fastcall InternalHitTest(const float X, const float Y, const float RL, const float RT, bool SelfOnly = false, bool Outside = false);
	
public:
	System::UnicodeString Url;
	Htcanvas::THtImage* HI;
	virtual void __fastcall CalcBoxes(Fmx::Fhtmldraw::TFlow* const Flow);
	virtual void __fastcall Draw(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	virtual void __fastcall DrawInnerElements(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	virtual void __fastcall DrawImage(const System::Types::TRectF &R);
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual bool __fastcall IsReplacedElement();
public:
	/* TElement.Create */ inline __fastcall virtual TSVGImageElement()/* overload */ : TSVGBaseElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TSVGImageElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGImageElement(const System::UnicodeString ATag)/* overload */ : TSVGBaseElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSVGForeignObject : public Fmx::Fhtmldraw::TElement
{
	typedef Fmx::Fhtmldraw::TElement inherited;
	
protected:
	virtual float __fastcall GetRealLeft();
	virtual float __fastcall GetRealTop();
	
public:
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall FindContainer();
	virtual void __fastcall GetTransformOrigin(/* out */ float &OX, /* out */ float &OY);
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
public:
	/* TElement.Create */ inline __fastcall virtual TSVGForeignObject()/* overload */ : Fmx::Fhtmldraw::TElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TSVGForeignObject() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TSVGForeignObject(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TElement(ATag) { }
	
};


//-- var, const, procedure ---------------------------------------------------
}	/* namespace Fhtsvg */
}	/* namespace Fmx */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX_FHTSVG)
using namespace Fmx::Fhtsvg;
#endif
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX)
using namespace Fmx;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Fmx_FhtsvgHPP
