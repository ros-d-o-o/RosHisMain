// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htprofiler.pas' rev: 33.00 (Windows)

#ifndef HtprofilerHPP
#define HtprofilerHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <htdictionary.hpp>
#include <System.Diagnostics.hpp>
#include <System.Generics.Collections.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htprofiler
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TProfileRec;
class DELPHICLASS TProfileList;
class DELPHICLASS THtProfiler;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION TProfileRec : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString Name;
	int Count;
	int Time;
	__int64 Last;
public:
	/* TObject.Create */ inline __fastcall TProfileRec() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TProfileRec() { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TProfileList : public Htdictionary::THtObjectDictionary
{
	typedef Htdictionary::THtObjectDictionary inherited;
	
public:
	/* THtObjectDictionary.Create */ inline __fastcall TProfileList(int Capacity, bool OwnsObjects, int NameOffset, Htdictionary::THtStringHashFunc HashFunc) : Htdictionary::THtObjectDictionary(Capacity, OwnsObjects, NameOffset, HashFunc) { }
	
public:
	/* THtIdObjectDictionary.Destroy */ inline __fastcall virtual ~TProfileList() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtProfiler : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	System::Diagnostics::TStopwatch SW;
	TProfileList* L;
	TProfileRec* PR;
	
public:
	__fastcall THtProfiler();
	__fastcall virtual ~THtProfiler();
	void __fastcall Start(const System::UnicodeString name);
	void __fastcall Stop(const System::UnicodeString name);
	System::UnicodeString __fastcall AsString();
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE THtProfiler* HtDefaultProfiler;
}	/* namespace Htprofiler */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTPROFILER)
using namespace Htprofiler;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtprofilerHPP
