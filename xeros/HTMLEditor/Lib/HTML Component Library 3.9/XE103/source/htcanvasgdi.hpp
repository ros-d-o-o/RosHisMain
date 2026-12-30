// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htcanvasGDI.pas' rev: 33.00 (Windows)

#ifndef HtcanvasgdiHPP
#define HtcanvasgdiHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <Winapi.Windows.hpp>
#include <System.Classes.hpp>
#include <System.Math.hpp>
#include <System.SysUtils.hpp>
#include <Vcl.Graphics.hpp>
#include <Vcl.Controls.hpp>
#include <Vcl.Themes.hpp>
#include <Vcl.Dialogs.hpp>
#include <Winapi.CommCtrl.hpp>
#include <Vcl.ImgList.hpp>
#include <Vcl.Printers.hpp>
#include <System.Types.hpp>
#include <Vcl.Imaging.jpeg.hpp>
#include <Vcl.Imaging.pngimage.hpp>
#include <Vcl.Imaging.GIFImg.hpp>
#include <System.UITypes.hpp>
#include <Winapi.GDIPAPI.hpp>
#include <Winapi.GDIPOBJ.hpp>
#include <htutils.hpp>
#include <htmlcss.hpp>
#include <htmlgraph.hpp>
#include <htcanvas.hpp>
#include <htmlpars.hpp>
#include <htdictionary.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htcanvasgdi
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtCanvasGDI;
class DELPHICLASS THtCanvasGDIV;
class DELPHICLASS THtCanvasGDISVG;
class DELPHICLASS THtImageGDI;
class DELPHICLASS THtPageGDI;
class DELPHICLASS THtMetaCanvasGDI;
class DELPHICLASS THtMetaCanvasGDIV;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION THtCanvasGDI : public Htcanvas::THtCanvas
{
	typedef Htcanvas::THtCanvas inherited;
	
	
private:
	typedef System::DynamicArray<unsigned> _THtCanvasGDI__1;
	
	
private:
	Vcl::Graphics::TCanvas* Canvas;
	_THtCanvasGDI__1 StateStack;
	bool FSmoothing;
	Winapi::Gdipobj::TGPGraphics* G;
	bool Painting;
	bool FAllowGDIP;
	void __fastcall AssignPen(Htcanvas::THtPen* const Pen);
	void __fastcall AssignBrush(Htcanvas::THtBrush* const Brush, Vcl::Graphics::TCanvas* ACanvas = (Vcl::Graphics::TCanvas*)(0x0));
	void __fastcall InternalFillPath(Htcanvas::THtBrush* const Brush, Htcanvas::THtPath* const Path, Vcl::Graphics::TCanvas* ACanvas);
	void __fastcall CheckTransformMode();
	void __fastcall FillGDIPath(Htcanvas::THtBrush* const Brush, Htcanvas::THtPath* const Path);
	void __fastcall DrawGDIPath(Htcanvas::THtPen* const Pen, Htcanvas::THtPath* const Path);
	void __fastcall CheckG();
	
protected:
	virtual void __fastcall InternalDrawImage(Htcanvas::THtImage* Image, Vcl::Graphics::TCanvas* ACanvas, const System::Types::TRect &R);
	virtual void __fastcall DoFillImage(Htcanvas::THtImage* const Image, const float ImageWidth, const float ImageHeight, const System::Types::TRectF &R, const System::Types::TPointF &Origin, bool RepeatX, bool RepeatY, const float Opacity, const float Radius);
	void __fastcall ResetTransform();
	
public:
	__fastcall virtual THtCanvasGDI(System::TObject* const ACanvas);
	__classmethod virtual Htcanvas::THtPenClass __fastcall PenClass();
	__classmethod virtual Htcanvas::THtFontClass __fastcall FontClass();
	__classmethod virtual Htcanvas::THtImageClass __fastcall ImageClass();
	__classmethod virtual Htcanvas::THtMatrixClass __fastcall MatrixClass();
	__classmethod virtual Htcanvas::THtPathClass __fastcall PathClass();
	__classmethod virtual Htcanvas::THtCanvasClass __fastcall PrintCanvasClass();
	__classmethod virtual Htcanvas::THtBitmapClass __fastcall BitmapClass();
	__classmethod virtual Htcanvas::THtCanvasFlags __fastcall GetFlags();
	__classmethod virtual void __fastcall RegisterCustomFont(const System::UnicodeString FontName, const System::UnicodeString FontFile);
	__classmethod virtual void __fastcall RegisterCustomFontData(const System::UnicodeString FontName, System::Classes::TStream* const FontStream);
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
	virtual void __fastcall DrawCheck(const System::Types::TRectF &R, bool Checked, bool Active, bool Hover, bool Disabled);
	virtual void __fastcall DrawRadio(const System::Types::TRectF &R, bool Checked, bool Active, bool Hover, bool Disabled);
	virtual void __fastcall DrawButton(const System::Types::TRectF &R, bool Checked, bool Active, bool Hover, bool Disabled);
	virtual void __fastcall RoundRect(Htcanvas::THtPen* const Pen, const System::Types::TRectF &R, const float RadiusX, const float RadiusY);
	virtual void __fastcall DrawString(const System::UnicodeString s, const System::Types::TRectF &R, Htcanvas::THtFont* const Font, int AFirstChar = 0x1, int ALength = 0xffffffff, bool RTL = false, bool Ellipsis = false);
	__classmethod virtual float __fastcall MeasureString(const System::UnicodeString s, Htcanvas::THtFont* const Font, const float Scale = 1.000000E+00f, int AFirstChar = 0x1, int ALength = 0xffffffff);
	virtual void __fastcall ScaleTransform(const float XScale, const float YScale);
	virtual void __fastcall MatrixTransform(Htcanvas::THtMatrix* const M, bool Add = false);
	virtual void __fastcall DrawShadow(Htcanvas::THtPath* const Path, const Htcanvas::THtShadowProps &Props);
	virtual void __fastcall BlurRect(const System::Types::TRectF &R, Htcanvas::THtPath* const BorderPath, const float BlurRadius);
	virtual void __fastcall CopyRect(const System::Types::TRectF &RSource, const System::Types::TRectF &RDest);
	virtual bool __fastcall Print(System::TObject* PrintDialog, const System::UnicodeString Title = System::UnicodeString());
	__property bool AllowGDIP = {read=FAllowGDIP, write=FAllowGDIP, nodefault};
public:
	/* THtCanvas.Destroy */ inline __fastcall virtual ~THtCanvasGDI() { }
	
public:
	/* TObject.Create */ inline __fastcall THtCanvasGDI() : Htcanvas::THtCanvas() { }
	
	/* Hoisted overloads: */
	
public:
	inline void __fastcall  FillRectangle(Htcanvas::THtBrush* const Brush, const System::Types::TRectF &R){ Htcanvas::THtCanvas::FillRectangle(Brush, R); }
	inline void __fastcall  DrawRectangle(Htcanvas::THtPen* const Pen, const System::Types::TRectF &R){ Htcanvas::THtCanvas::DrawRectangle(Pen, R); }
	
};


class PASCALIMPLEMENTATION THtCanvasGDIV : public THtCanvasGDI
{
	typedef THtCanvasGDI inherited;
	
public:
	__classmethod virtual Htcanvas::THtCanvasClass __fastcall PrintCanvasClass();
	virtual void __fastcall DrawString(const System::UnicodeString s, const System::Types::TRectF &R, Htcanvas::THtFont* const Font, int AFirstChar = 0x1, int ALength = 0xffffffff, bool RTL = false, bool Ellipsis = false);
	__classmethod virtual float __fastcall MeasureString(const System::UnicodeString s, Htcanvas::THtFont* const Font, const float Scale = 1.000000E+00f, int AFirstChar = 0x1, int ALength = 0xffffffff);
public:
	/* THtCanvasGDI.CreateFromCanvas */ inline __fastcall virtual THtCanvasGDIV(System::TObject* const ACanvas) : THtCanvasGDI(ACanvas) { }
	
public:
	/* THtCanvas.Destroy */ inline __fastcall virtual ~THtCanvasGDIV() { }
	
public:
	/* TObject.Create */ inline __fastcall THtCanvasGDIV() : THtCanvasGDI() { }
	
};


class PASCALIMPLEMENTATION THtCanvasGDISVG : public THtCanvasGDI
{
	typedef THtCanvasGDI inherited;
	
private:
	Htcanvas::THtSVGWriter* Buf;
	
public:
	virtual void __fastcall BeginScene(const System::Types::TRect &AViewPort, const System::Types::TRect &AClipRect, const float OffsetX, const float OffsetY, const float AScale);
	virtual void __fastcall EndScene();
	virtual void __fastcall DrawPath(Htcanvas::THtPen* const Pen, Htcanvas::THtPath* const Path);
	virtual void __fastcall FillPath(Htcanvas::THtBrush* const Brush, Htcanvas::THtPath* const Path);
	virtual void __fastcall DrawLine(Htcanvas::THtPen* const Pen, float x1, float y1, float x2, float y2);
	virtual void __fastcall DrawArc(Htcanvas::THtPen* const Pen, float x, float y, float w, float h, float StartAngle, float SweepAngle);
	virtual void __fastcall DrawImage(Htcanvas::THtImage* const Image, const System::Types::TRectF &R, const float Opacity = 1.000000E+00f);
	virtual void __fastcall FillEllipse(Htcanvas::THtBrush* const Brush, const float x, const float y, const float w, const float h);
	virtual void __fastcall DrawEllipse(Htcanvas::THtPen* const Pen, const float x, const float y, const float w, const float h);
	virtual void __fastcall FillRectangle(Htcanvas::THtBrush* const Brush, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall DrawRectangle(Htcanvas::THtPen* const Pen, const float x, const float y, const float w, const float h)/* overload */;
	virtual void __fastcall RoundRect(Htcanvas::THtPen* const Pen, const System::Types::TRectF &R, const float RadiusX, const float RadiusY);
	virtual void __fastcall DrawString(const System::UnicodeString s, const System::Types::TRectF &R, Htcanvas::THtFont* const Font, int AFirstChar = 0x1, int ALength = 0xffffffff, bool RTL = false, bool Ellipsis = false);
	void __fastcall SavetoFile(const System::UnicodeString FileName, int AWidth, int AHeight);
public:
	/* THtCanvasGDI.CreateFromCanvas */ inline __fastcall virtual THtCanvasGDISVG(System::TObject* const ACanvas) : THtCanvasGDI(ACanvas) { }
	
public:
	/* THtCanvas.Destroy */ inline __fastcall virtual ~THtCanvasGDISVG() { }
	
public:
	/* TObject.Create */ inline __fastcall THtCanvasGDISVG() : THtCanvasGDI() { }
	
	/* Hoisted overloads: */
	
public:
	inline void __fastcall  FillRectangle(Htcanvas::THtBrush* const Brush, const System::Types::TRectF &R){ Htcanvas::THtCanvas::FillRectangle(Brush, R); }
	inline void __fastcall  DrawRectangle(Htcanvas::THtPen* const Pen, const System::Types::TRectF &R){ Htcanvas::THtCanvas::DrawRectangle(Pen, R); }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtImageGDI : public Htcanvas::THtImage
{
	typedef Htcanvas::THtImage inherited;
	
protected:
	int LastSizeX;
	int LastSizeY;
	int FrameCount;
	int CurrentFrame;
	int NewFrame;
	int TimeSummator;
	float LastOpacity;
	int AniDelay;
	bool fExternal;
	System::Classes::TBytesStream* SB;
	int __fastcall FrameDelay(int Index);
	
public:
	Vcl::Graphics::TGraphic* Image;
	__fastcall virtual ~THtImageGDI();
	virtual bool __fastcall NextFrame(int StepTime);
	virtual void __fastcall OnLoaded(const System::UnicodeString Data)/* overload */;
	virtual void __fastcall OnLoaded(const System::DynamicArray<System::Byte> Data)/* overload */;
	void __fastcall Assign(Vcl::Graphics::TGraphic* const Source);
	virtual System::Classes::TStream* __fastcall GetImageData();
public:
	/* THtImage.Create */ inline __fastcall THtImageGDI(const System::DynamicArray<System::Byte> s)/* overload */ : Htcanvas::THtImage(s) { }
	/* THtImage.Create */ inline __fastcall THtImageGDI(const System::UnicodeString s)/* overload */ : Htcanvas::THtImage(s) { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtPageGDI : public Htcanvas::THtPageMeta
{
	typedef Htcanvas::THtPageMeta inherited;
	
protected:
	Vcl::Graphics::TMetafile* MetaFile;
	void __fastcall CreateMetaFile();
	
public:
	__fastcall virtual ~THtPageGDI();
	virtual System::DynamicArray<System::Byte> __fastcall AsMetaFileBytes();
	virtual System::TObject* __fastcall AsMetaFile();
public:
	/* THtPageMeta.Create */ inline __fastcall virtual THtPageGDI(const float AWidthMM, const float AHeightMM, int ANumber, int DPI) : Htcanvas::THtPageMeta(AWidthMM, AHeightMM, ANumber, DPI) { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtMetaCanvasGDI : public Htcanvas::THtMetaCanvas
{
	typedef Htcanvas::THtMetaCanvas inherited;
	
public:
	__classmethod virtual Htcanvas::THtCanvasClass __fastcall RefCanvas();
	__classmethod virtual Htcanvas::THtPageClass __fastcall PageClass();
	virtual void __fastcall SavetoPDFStream(System::Classes::TStream* const AStream);
	virtual bool __fastcall Print(System::TObject* PrintDialog, const System::UnicodeString Title = System::UnicodeString());
public:
	/* THtMetaCanvas.CreateFromCanvas */ inline __fastcall virtual THtMetaCanvasGDI(System::TObject* const ACanvas) : Htcanvas::THtMetaCanvas(ACanvas) { }
	/* THtMetaCanvas.Destroy */ inline __fastcall virtual ~THtMetaCanvasGDI() { }
	
public:
	/* TObject.Create */ inline __fastcall THtMetaCanvasGDI() : Htcanvas::THtMetaCanvas() { }
	
};


class PASCALIMPLEMENTATION THtMetaCanvasGDIV : public THtMetaCanvasGDI
{
	typedef THtMetaCanvasGDI inherited;
	
public:
	__classmethod virtual Htcanvas::THtCanvasClass __fastcall RefCanvas();
public:
	/* THtMetaCanvas.CreateFromCanvas */ inline __fastcall virtual THtMetaCanvasGDIV(System::TObject* const ACanvas) : THtMetaCanvasGDI(ACanvas) { }
	/* THtMetaCanvas.Destroy */ inline __fastcall virtual ~THtMetaCanvasGDIV() { }
	
public:
	/* TObject.Create */ inline __fastcall THtMetaCanvasGDIV() : THtMetaCanvasGDI() { }
	
};


//-- var, const, procedure ---------------------------------------------------
}	/* namespace Htcanvasgdi */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTCANVASGDI)
using namespace Htcanvasgdi;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtcanvasgdiHPP
