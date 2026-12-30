// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htgutils.pas' rev: 33.00 (Windows)

#ifndef HtgutilsHPP
#define HtgutilsHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <System.Math.hpp>
#include <System.Types.hpp>
#include <htutils.hpp>
#include <Winapi.Windows.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htgutils
{
//-- forward type declarations -----------------------------------------------
struct TRGBA;
struct TRGBTriple;
struct THSBColor;
struct TKernel;
//-- type declarations -------------------------------------------------------
#pragma pack(push,1)
struct DECLSPEC_DRECORD TRGBA
{
public:
	System::Byte b;
	System::Byte g;
	System::Byte r;
	System::Byte a;
};
#pragma pack(pop)


typedef TRGBTriple *PRGBTriple;

#pragma pack(push,1)
struct DECLSPEC_DRECORD TRGBTriple
{
public:
	System::Byte b;
	System::Byte g;
	System::Byte r;
	System::Byte a;
};
#pragma pack(pop)


typedef System::StaticArray<TRGBTriple, 1000001> TRow;

typedef TRow *PRow;

typedef System::StaticArray<PRow, 1000001> TPRows;

typedef TPRows *PPRows;

struct DECLSPEC_DRECORD THSBColor
{
public:
	double Hue;
	double Saturnation;
	double Brightness;
};


typedef System::Int8 TKernelSize;

struct DECLSPEC_DRECORD TKernel
{
public:
	int Size;
	System::StaticArray<float, 61> Weights;
	System::StaticArray<unsigned, 61> IWeights;
};


//-- var, const, procedure ---------------------------------------------------
static const System::Int8 MaxKernelSize = System::Int8(0x1e);
static const int clNone = int(0x1fffffff);
extern DELPHI_PACKAGE int __fastcall RW(System::Types::TRect &R)/* overload */;
extern DELPHI_PACKAGE float __fastcall RW(System::Types::TRectF &R)/* overload */;
extern DELPHI_PACKAGE int __fastcall RH(System::Types::TRect &R)/* overload */;
extern DELPHI_PACKAGE float __fastcall RH(System::Types::TRectF &R)/* overload */;
extern DELPHI_PACKAGE float __fastcall RWF(const System::Types::TRectF &R);
extern DELPHI_PACKAGE float __fastcall RHF(const System::Types::TRectF &R);
extern DELPHI_PACKAGE void __fastcall RSetLocation(System::Types::TRect &R, int x, int y)/* overload */;
extern DELPHI_PACKAGE void __fastcall RSetLocation(System::Types::TRectF &R, float x, float y)/* overload */;
extern DELPHI_PACKAGE void __fastcall ROffset(System::Types::TRect &R, int dx, int dy)/* overload */;
extern DELPHI_PACKAGE void __fastcall ROffset(System::Types::TRectF &R, const float dx, const float dy)/* overload */;
extern DELPHI_PACKAGE void __fastcall RInflate(System::Types::TRect &R, int dx, int dy);
extern DELPHI_PACKAGE System::Types::TRect __fastcall RIntersect(const System::Types::TRect &R1, const System::Types::TRect &R2);
extern DELPHI_PACKAGE bool __fastcall RContains(const System::Types::TRect &R, const System::Types::TPoint &P)/* overload */;
extern DELPHI_PACKAGE bool __fastcall RContains(const System::Types::TRectF &r, const System::Types::TPoint &P)/* overload */;
extern DELPHI_PACKAGE bool __fastcall RContains(const System::Types::TRectF &r, const System::Types::TPointF &P)/* overload */;
extern DELPHI_PACKAGE bool __fastcall RSame(const System::Types::TRect &R1, const System::Types::TRect &R2);
extern DELPHI_PACKAGE System::Types::TRect __fastcall R2R(const System::Types::TRectF &R);
extern DELPHI_PACKAGE System::Types::TRectF __fastcall R2F(const System::Types::TRect &R);
extern DELPHI_PACKAGE System::Types::TPoint __fastcall P2P(const System::Types::TPointF &P);
extern DELPHI_PACKAGE unsigned __fastcall Lighter(unsigned Color, System::Byte Percent);
extern DELPHI_PACKAGE unsigned __fastcall Darker(unsigned Color, System::Byte Percent);
extern DELPHI_PACKAGE void __fastcall MakeGaussianKernel(/* out */ TKernel &K, const System::Currency radius, const float MaxData, const float DataGranularity);
extern DELPHI_PACKAGE int __fastcall OneColor(System::PCardinal P, unsigned c, int ASize);
extern DELPHI_PACKAGE void __fastcall BlurRow(TRGBTriple *Row, const int Row_High, TKernel &K, PRow P, int x1, int x2, int ix1, int ix2);
extern DELPHI_PACKAGE THSBColor __fastcall RGBToHSB(const TRGBA rgb);
extern DELPHI_PACKAGE TRGBA __fastcall HSVToRGB(const THSBColor &HSV);
extern DELPHI_PACKAGE unsigned __fastcall HSBtoRGBColor(const double Hue, const double Saturnation, const double Brightness);
extern DELPHI_PACKAGE unsigned __fastcall AddOpacity(unsigned c, const float Opacity);
extern DELPHI_PACKAGE unsigned __fastcall Color2Win(unsigned c);
extern DELPHI_PACKAGE unsigned __fastcall Win2Color(int c);
}	/* namespace Htgutils */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTGUTILS)
using namespace Htgutils;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtgutilsHPP
