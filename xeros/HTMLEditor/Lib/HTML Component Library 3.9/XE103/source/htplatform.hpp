// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htplatform.pas' rev: 33.00 (Windows)

#ifndef HtplatformHPP
#define HtplatformHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <System.Classes.hpp>
#include <htutils.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htplatform
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtClipboard;
//-- type declarations -------------------------------------------------------
#pragma pack(push,4)
class PASCALIMPLEMENTATION THtClipboard : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	__classmethod void __fastcall SetHTML(const System::UnicodeString AHTML, const System::UnicodeString AText);
	__classmethod bool __fastcall HasHTML();
	__classmethod bool __fastcall HasText();
	__classmethod bool __fastcall HasImage();
	__classmethod System::UnicodeString __fastcall GetHTML();
	__classmethod System::UnicodeString __fastcall GetText();
	__classmethod System::DynamicArray<System::Byte> __fastcall GetBitmap();
public:
	/* TObject.Create */ inline __fastcall THtClipboard() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtClipboard() { }
	
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
}	/* namespace Htplatform */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTPLATFORM)
using namespace Htplatform;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtplatformHPP
