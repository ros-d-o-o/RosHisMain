// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htmarkdown.pas' rev: 33.00 (Windows)

#ifndef HtmarkdownHPP
#define HtmarkdownHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <System.Classes.hpp>
#include <htmlpars.hpp>
#include <htutils.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htmarkdown
{
//-- forward type declarations -----------------------------------------------
struct TMDLine;
class DELPHICLASS TMDParser;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM TMDLineType : unsigned char { mlNone, mlHTML, mlBlankLine, mlH1Line, mlH2Line, mlHeader, mlHRuler, mlOrderedList, mlList };

struct DECLSPEC_DRECORD TMDLine
{
public:
	System::UnicodeString s;
	TMDLineType LType;
	bool AddLineBreak;
	System::Word Param;
	System::Word QuoteLevel;
	System::Word Ident;
};


typedef TMDLine *PMDLine;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TMDParser : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<TMDLine> _TMDParser__1;
	
	
private:
	Htmlpars::TStringParser* SP;
	int LastQuoteLevel;
	bool InHTMLBlock;
	bool fEM;
	bool fBold;
	bool fStrikeout;
	System::Classes::TStringList* fLinks;
	bool __fastcall NextLine();
	void __fastcall GetLineType(TMDLine &L);
	bool __fastcall OneChar(const System::UnicodeString s, System::WideChar c);
	void __fastcall LevelUp(TMDLine &L);
	TMDLineType __fastcall LineType(int index);
	TMDLineType __fastcall PreviousLineType();
	bool __fastcall IsOrderedList(const System::UnicodeString s);
	int __fastcall Ident(const System::UnicodeString s);
	System::UnicodeString __fastcall Escape(const System::UnicodeString s);
	void __fastcall AddLinkRef(System::UnicodeString s);
	System::UnicodeString __fastcall GetLinkRef(const System::UnicodeString name, const System::UnicodeString id, bool IsImage);
	
public:
	_TMDParser__1 Lines;
	Htutils::TFastString* OutStream;
	__fastcall TMDParser(const System::UnicodeString AText);
	__fastcall virtual ~TMDParser();
	void __fastcall Render();
	int __fastcall Count();
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
}	/* namespace Htmarkdown */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTMARKDOWN)
using namespace Htmarkdown;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtmarkdownHPP
