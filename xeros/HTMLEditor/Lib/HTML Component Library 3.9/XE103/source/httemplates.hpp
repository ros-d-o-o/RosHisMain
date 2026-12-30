// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'httemplates.pas' rev: 33.00 (Windows)

#ifndef HttemplatesHPP
#define HttemplatesHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <System.Classes.hpp>
#include <System.Math.hpp>
#include <htmlpars.hpp>
#include <htxml.hpp>
#include <htutils.hpp>
#include <htdictionary.hpp>

//-- user supplied -----------------------------------------------------------

namespace Httemplates
{
//-- forward type declarations -----------------------------------------------
struct THtTemplateToken;
class DELPHICLASS THtTemplateTokenizer;
class DELPHICLASS EHtTemplate;
class DELPHICLASS THtContext;
class DELPHICLASS THtContextStack;
struct THtTemplateItem;
class DELPHICLASS THtTemplate;
class DELPHICLASS THtTemplateFunctionContainer;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM THtTemplateTokenKind : unsigned char { ttkVariable, ttkVarHTML, ttkText, ttkTemplate };

struct DECLSPEC_DRECORD THtTemplateToken
{
public:
	THtTemplateTokenKind Kind;
	System::UnicodeString Name;
	int StartPos;
	int EndPos;
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtTemplateTokenizer : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	Htmlpars::TStringParser* SP;
	void __fastcall ReadText();
	void __fastcall ReadVar();
	void __fastcall ReadTemplate();
	
public:
	THtTemplateToken Token;
	bool Empty;
	__fastcall THtTemplateTokenizer(const System::UnicodeString s);
	__fastcall virtual ~THtTemplateTokenizer();
	bool __fastcall NextToken();
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION EHtTemplate : public System::Sysutils::Exception
{
	typedef System::Sysutils::Exception inherited;
	
public:
	/* Exception.Create */ inline __fastcall EHtTemplate(const System::UnicodeString Msg) : System::Sysutils::Exception(Msg) { }
	/* Exception.CreateFmt */ inline __fastcall EHtTemplate(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High) : System::Sysutils::Exception(Msg, Args, Args_High) { }
	/* Exception.CreateRes */ inline __fastcall EHtTemplate(NativeUInt Ident)/* overload */ : System::Sysutils::Exception(Ident) { }
	/* Exception.CreateRes */ inline __fastcall EHtTemplate(System::PResStringRec ResStringRec)/* overload */ : System::Sysutils::Exception(ResStringRec) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtTemplate(NativeUInt Ident, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtTemplate(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High) { }
	/* Exception.CreateHelp */ inline __fastcall EHtTemplate(const System::UnicodeString Msg, int AHelpContext) : System::Sysutils::Exception(Msg, AHelpContext) { }
	/* Exception.CreateFmtHelp */ inline __fastcall EHtTemplate(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High, int AHelpContext) : System::Sysutils::Exception(Msg, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtTemplate(NativeUInt Ident, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtTemplate(System::PResStringRec ResStringRec, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtTemplate(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtTemplate(NativeUInt Ident, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High, AHelpContext) { }
	/* Exception.Destroy */ inline __fastcall virtual ~EHtTemplate() { }
	
};

#pragma pack(pop)

enum DECLSPEC_DENUM THtTemplateItemKind : unsigned char { tiSection, tiVariable, tiText, tiComment };

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtContext : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	int IndexVar;
	int IndexCount;
	Htxml::THtXMLNode* Context;
public:
	/* TObject.Create */ inline __fastcall THtContext() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtContext() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtContextStack : public System::Classes::TList
{
	typedef System::Classes::TList inherited;
	
public:
	void __fastcall Push(THtContext* &CT);
	void __fastcall Pop(THtContext* &CT);
	HIDESBASE THtContext* __fastcall Last();
public:
	/* TList.Destroy */ inline __fastcall virtual ~THtContextStack() { }
	
public:
	/* TObject.Create */ inline __fastcall THtContextStack() : System::Classes::TList() { }
	
};

#pragma pack(pop)

typedef System::UnicodeString __fastcall (*THtTemplateFunction)(const System::UnicodeString text);

typedef THtTemplateItem *PHtTemplateItem;

struct DECLSPEC_DRECORD THtTemplateItem
{
public:
	THtTemplateItemKind Kind;
	bool Escape;
	bool Inverted;
	bool Nested;
	System::UnicodeString Name;
	THtTemplateFunction func;
	THtTemplateItem *Items;
	THtTemplateItem *Next;
	void __fastcall Clear();
	void __fastcall Parse(THtTemplateTokenizer* TP);
	void __fastcall Render(THtTemplate* const T, Htutils::TFastString* const FS);
	void __fastcall RenderChildItems(THtTemplate* const T, Htutils::TFastString* const FS);
	THtTemplateFunction __fastcall GetFunction(const System::UnicodeString fname);
};


typedef void __fastcall (__closure *THtUpdateSectionEvent)(THtTemplate* Sender, const System::UnicodeString SectionName);

typedef System::UnicodeString __fastcall (__closure *THtGetVarEvent)(THtTemplate* Sender, const System::UnicodeString AVarName);

class PASCALIMPLEMENTATION THtTemplate : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	THtUpdateSectionEvent fOnUpdateSection;
	THtGetVarEvent fOnGetVar;
	
protected:
	Htdictionary::THtStringList* Vars;
	THtContextStack* Stack;
	System::UnicodeString FTemplate;
	bool NoTemplate;
	THtTemplateItem *Items;
	int TemplateSize;
	Htmlpars::_di_IHtNodeList __fastcall GetSection(const System::UnicodeString name);
	System::UnicodeString __fastcall GetVar(const System::UnicodeString Name);
	void __fastcall Parse(const System::UnicodeString ATemplate);
	
public:
	THtContext* Context;
	__fastcall THtTemplate(const System::UnicodeString ATemplate);
	__fastcall virtual ~THtTemplate();
	void __fastcall SetVariable(const System::UnicodeString name, System::TObject* const V);
	System::UnicodeString __fastcall Render();
	__property THtUpdateSectionEvent OnUpdateSection = {read=fOnUpdateSection, write=fOnUpdateSection};
	__property THtGetVarEvent OnGetVariable = {read=fOnGetVar, write=fOnGetVar};
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtTemplateFunctionContainer : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString Name;
	THtTemplateFunction F;
	System::UnicodeString Caption;
	__fastcall THtTemplateFunctionContainer(const System::UnicodeString AName, const THtTemplateFunction AFunction);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtTemplateFunctionContainer() { }
	
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE Htdictionary::THtObjectDictionary* HtTemplateFunctions;
extern DELPHI_PACKAGE void __fastcall RegisterHtTemplateFunction(const System::UnicodeString Name, THtTemplateFunction TF);
}	/* namespace Httemplates */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTTEMPLATES)
using namespace Httemplates;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HttemplatesHPP
