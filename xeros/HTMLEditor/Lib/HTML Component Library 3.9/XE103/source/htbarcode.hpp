// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htbarcode.pas' rev: 33.00 (Windows)

#ifndef HtbarcodeHPP
#define HtbarcodeHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.Types.hpp>
#include <System.SysUtils.hpp>
#include <System.TypInfo.hpp>
#include <htutils.hpp>
#include <htmlcss.hpp>
#include <htmlpars.hpp>
#include <System.UITypes.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htbarcode
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS EBarcodeException;
class DELPHICLASS TBarCode;
class DELPHICLASS TBarcodeElement;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM TBarcodeKind : unsigned char { bkCode25interleaved, bkCode25industrial, bkCode25matrix, bkCode39, bkCode39Extended, bkCode128A, bkCode128B, bkCode128C, bkCode93, bkCode93Extended, bkCodeMSI, bkCodePostNet, bkCodeCodabar, bkCodeEAN8, bkCodeEAN13, bkCodeUPC_A, bkCodeUPC_E0, bkCodeUPC_E1, bkCodeUPC_Supp2, bkCodeUPC_Supp5, bkCodeEAN128A, bkCodeEAN128B, bkCodeEAN128C };

#pragma pack(push,4)
class PASCALIMPLEMENTATION EBarcodeException : public System::Sysutils::Exception
{
	typedef System::Sysutils::Exception inherited;
	
public:
	/* Exception.Create */ inline __fastcall EBarcodeException(const System::UnicodeString Msg) : System::Sysutils::Exception(Msg) { }
	/* Exception.CreateFmt */ inline __fastcall EBarcodeException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High) : System::Sysutils::Exception(Msg, Args, Args_High) { }
	/* Exception.CreateRes */ inline __fastcall EBarcodeException(NativeUInt Ident)/* overload */ : System::Sysutils::Exception(Ident) { }
	/* Exception.CreateRes */ inline __fastcall EBarcodeException(System::PResStringRec ResStringRec)/* overload */ : System::Sysutils::Exception(ResStringRec) { }
	/* Exception.CreateResFmt */ inline __fastcall EBarcodeException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High) { }
	/* Exception.CreateResFmt */ inline __fastcall EBarcodeException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High) { }
	/* Exception.CreateHelp */ inline __fastcall EBarcodeException(const System::UnicodeString Msg, int AHelpContext) : System::Sysutils::Exception(Msg, AHelpContext) { }
	/* Exception.CreateFmtHelp */ inline __fastcall EBarcodeException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High, int AHelpContext) : System::Sysutils::Exception(Msg, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EBarcodeException(NativeUInt Ident, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EBarcodeException(System::PResStringRec ResStringRec, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EBarcodeException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EBarcodeException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High, AHelpContext) { }
	/* Exception.Destroy */ inline __fastcall virtual ~EBarcodeException() { }
	
};

#pragma pack(pop)

enum DECLSPEC_DENUM TBarcodeChecksum : unsigned char { bsNone, bsModule10 };

typedef System::StaticArray<System::Byte, 4> TBarLineProps;

enum DECLSPEC_DENUM TBarLine : unsigned char { blWhite, blBlack, blHalfBlack };

#pragma pack(push,4)
class PASCALIMPLEMENTATION TBarCode : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	TBarLineProps M;
	System::UnicodeString __fastcall CreateInfo(TBarcodeKind Kind, const System::UnicodeString Code, System::UnicodeString &CheckNum);
	void __fastcall GetLineSize(System::WideChar Code, int &Width, TBarLine &LineType);
	System::UnicodeString __fastcall DoSVG(const System::UnicodeString Info, int x, int y, int w, int h);
	
public:
	int BarUnit;
	float BarRatio;
	TBarcodeChecksum CheckSum;
	unsigned BarColor;
	unsigned BackgroundColor;
	__fastcall TBarCode();
	int __fastcall BarWidth(TBarcodeKind Kind, const System::UnicodeString Code);
	System::UnicodeString __fastcall AsSVG(TBarcodeKind Kind, const System::UnicodeString Code, int x, int y, int height);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~TBarCode() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TBarcodeElement : public Htmlpars::THtmlNode
{
	typedef Htmlpars::THtmlNode inherited;
	
public:
	virtual void __fastcall FastInnerHTML(Htutils::TFastString* const FS);
public:
	/* THtmlNode.Create */ inline __fastcall virtual TBarcodeElement()/* overload */ : Htmlpars::THtmlNode() { }
	/* THtmlNode.Create */ inline __fastcall TBarcodeElement(const System::UnicodeString ATag)/* overload */ : Htmlpars::THtmlNode(ATag) { }
	
public:
	/* THtNode.Destroy */ inline __fastcall virtual ~TBarcodeElement() { }
	
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
}	/* namespace Htbarcode */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTBARCODE)
using namespace Htbarcode;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtbarcodeHPP
