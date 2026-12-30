// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htresource.pas' rev: 33.00 (Windows)

#ifndef HtresourceHPP
#define HtresourceHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <htutils.hpp>
#include <htxml.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htresource
{
//-- forward type declarations -----------------------------------------------
//-- type declarations -------------------------------------------------------
//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE void __fastcall HtRegisterResource(const System::UnicodeString Res);
extern DELPHI_PACKAGE Htxml::THtXMLNode* __fastcall HtGetResource(int codepage);
}	/* namespace Htresource */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTRESOURCE)
using namespace Htresource;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtresourceHPP
