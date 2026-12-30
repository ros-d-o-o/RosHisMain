// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htsyntax.pas' rev: 33.00 (Windows)

#ifndef HtsyntaxHPP
#define HtsyntaxHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <htutils.hpp>
#include <htmlpars.hpp>
#include <htscriptparse.hpp>
#include <htmarkdown.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htsyntax
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtSyntaxHighlight;
class DELPHICLASS THtPascalHighlight;
class DELPHICLASS THtMarkdownHighlight;
class DELPHICLASS THtHTMLHighlight;
//-- type declarations -------------------------------------------------------
#pragma pack(push,4)
class PASCALIMPLEMENTATION THtSyntaxHighlight : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	__fastcall virtual THtSyntaxHighlight(const System::UnicodeString ACode) = 0 ;
	virtual System::UnicodeString __fastcall Render() = 0 ;
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtSyntaxHighlight() { }
	
};

#pragma pack(pop)

typedef System::TMetaClass* THtSyntaxHighlightClass;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtPascalHighlight : public THtSyntaxHighlight
{
	typedef THtSyntaxHighlight inherited;
	
private:
	Htscriptparse::TScriptTokenizer* ST;
	System::UnicodeString Code;
	
public:
	__fastcall virtual THtPascalHighlight(const System::UnicodeString ACode);
	__fastcall virtual ~THtPascalHighlight();
	virtual System::UnicodeString __fastcall Render();
	__classmethod System::UnicodeString __fastcall Convert(const System::UnicodeString ACode);
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMarkdownHighlight : public THtSyntaxHighlight
{
	typedef THtSyntaxHighlight inherited;
	
private:
	Htmarkdown::TMDParser* MD;
	System::UnicodeString Code;
	
public:
	__fastcall virtual THtMarkdownHighlight(const System::UnicodeString ACode);
	__fastcall virtual ~THtMarkdownHighlight();
	virtual System::UnicodeString __fastcall Render();
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtHTMLHighlight : public THtSyntaxHighlight
{
	typedef THtSyntaxHighlight inherited;
	
private:
	Htmlpars::THTMLTokenizer* HP;
	Htutils::THtStringTrie* TagList;
	System::UnicodeString Code;
	
public:
	__fastcall virtual THtHTMLHighlight(const System::UnicodeString ACode);
	__fastcall virtual ~THtHTMLHighlight();
	virtual System::UnicodeString __fastcall Render();
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
}	/* namespace Htsyntax */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTSYNTAX)
using namespace Htsyntax;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtsyntaxHPP
