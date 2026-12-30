// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htxml.pas' rev: 33.00 (Windows)

#ifndef HtxmlHPP
#define HtxmlHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <System.StrUtils.hpp>
#include <System.RTLConsts.hpp>
#include <htmlpars.hpp>
#include <htutils.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htxml
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS EHtXML;
class DELPHICLASS THtXMLNode;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM THtXMLFlag : unsigned char { xfSkipBlans };

typedef System::Set<THtXMLFlag, THtXMLFlag::xfSkipBlans, THtXMLFlag::xfSkipBlans> THtXMLFlags;

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI EHtXML : public System::Sysutils::Exception
{
	typedef System::Sysutils::Exception inherited;
	
public:
	/* Exception.Create */ inline __fastcall EHtXML(const System::UnicodeString Msg) : System::Sysutils::Exception(Msg) { }
	/* Exception.CreateFmt */ inline __fastcall EHtXML(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High) : System::Sysutils::Exception(Msg, Args, Args_High) { }
	/* Exception.CreateRes */ inline __fastcall EHtXML(NativeUInt Ident)/* overload */ : System::Sysutils::Exception(Ident) { }
	/* Exception.CreateRes */ inline __fastcall EHtXML(System::PResStringRec ResStringRec)/* overload */ : System::Sysutils::Exception(ResStringRec) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtXML(NativeUInt Ident, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtXML(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High) { }
	/* Exception.CreateHelp */ inline __fastcall EHtXML(const System::UnicodeString Msg, int AHelpContext) : System::Sysutils::Exception(Msg, AHelpContext) { }
	/* Exception.CreateFmtHelp */ inline __fastcall EHtXML(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High, int AHelpContext) : System::Sysutils::Exception(Msg, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtXML(NativeUInt Ident, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtXML(System::PResStringRec ResStringRec, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtXML(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtXML(NativeUInt Ident, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High, AHelpContext) { }
	/* Exception.Destroy */ inline __fastcall virtual ~EHtXML() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtXMLNode : public Htmlpars::THtNode
{
	typedef Htmlpars::THtNode inherited;
	
private:
	bool fIsArray;
	bool fPreserveSpace;
	System::TObject* fTagObject;
	System::Classes::TStringList* fProcessingInstructions;
	void __fastcall SetNode(const System::UnicodeString Name, const System::UnicodeString Value);
	System::UnicodeString __fastcall GetNode1(const System::UnicodeString Name);
	System::UnicodeString __fastcall GetValue();
	void __fastcall SetValue(const System::UnicodeString AValue);
	THtXMLNode* __fastcall GetParent();
	System::UnicodeString __fastcall GetLocalName();
	System::UnicodeString __fastcall GetPrefix();
	bool __fastcall GetIsTextElement();
	bool __fastcall GetHasChildNodes();
	void __fastcall SetParent2(THtXMLNode* const Value);
	
protected:
	void __fastcall Parse(Htmlpars::THtmlParser* const P);
	void __fastcall ParseJSON(Htmlpars::THtJSONParser* const P);
	HIDESBASE THtXMLNode* __fastcall GetNode(int Index);
	void __fastcall InternalXPathSet(Htmlpars::PXPathNode XP, const System::UnicodeString AValue);
	void __fastcall FastCode(Htutils::TFastString* FS);
	void __fastcall FastFormatCode(Htutils::TFastString* FS, int Level);
	void __fastcall FastUTF8Code(Htutils::TFastRawString* const FS);
	void __fastcall FastUTF8FormatCode(Htutils::TFastRawString* FS, int Level);
	
public:
	__fastcall THtXMLNode(const System::UnicodeString XML)/* overload */;
	__fastcall virtual ~THtXMLNode();
	virtual void __fastcall CreateAttributes();
	__fastcall THtXMLNode(const System::UnicodeString AName, const System::UnicodeString AValue, THtXMLNode* AParent);
	__fastcall THtXMLNode(const System::UnicodeString FileName, Htmlpars::THtmlEncoding Encoding);
	__fastcall THtXMLNode(const System::UnicodeString JSON, int dummy)/* overload */;
	THtXMLNode* __fastcall Add(const System::UnicodeString AName);
	HIDESBASE THtXMLNode* __fastcall AddNode(THtXMLNode* const Node);
	THtXMLNode* __fastcall InsertNode(int Index, THtXMLNode* const Node);
	HIDESBASE THtXMLNode* __fastcall NodebyName(const System::UnicodeString NodeName);
	THtXMLNode* __fastcall GetCreateNode(const System::UnicodeString NodeName);
	HIDESBASE THtXMLNode* __fastcall NodebyAttr(const System::UnicodeString AttrName, const System::UnicodeString AttrValue);
	void __fastcall XPathSet(const System::UnicodeString APath, const System::UnicodeString AValue);
	void __fastcall Delete(int index);
	void __fastcall Extract(THtXMLNode* Node);
	System::UnicodeString __fastcall Code();
	System::UnicodeString __fastcall FormattedCode();
	System::UTF8String __fastcall UTF8Code(bool AddHeader = false);
	System::UTF8String __fastcall UTF8FormattedCode(bool AddHeader = false);
	void __fastcall Assign(THtXMLNode* Source);
	void __fastcall LowerAttributes();
	HIDESBASE void __fastcall CopyAttributesFrom(THtXMLNode* const XN);
	System::UnicodeString __fastcall InnerCode();
	void __fastcall SortbyAttr(const System::UnicodeString AttrName, bool Asc = true);
	THtXMLNode* __fastcall AddObject(System::TObject* const O, const System::UnicodeString TagName = System::UnicodeString(), bool AsChild = true, bool ClassProp = false, bool UpperCaseName = true);
	THtXMLNode* __fastcall AddRecord(const void *R, void * RecTypeInfo, const System::UnicodeString TagName = System::UnicodeString(), bool AsChild = true, bool ClassProp = false);
	System::UnicodeString __fastcall GetPIAttribute(const System::UnicodeString PIName, const System::UnicodeString AttrName);
	void __fastcall AddProcessingInstruction(const System::UnicodeString PI);
	THtXMLNode* __fastcall Clone();
	void __fastcall SaveToFileANSI(const System::UnicodeString FileName);
	void __fastcall SaveToFileUTF8(const System::UnicodeString FileName);
	void __fastcall SaveToFileUTF8Format(const System::UnicodeString FileName);
	__property bool HasChildNodes = {read=GetHasChildNodes, nodefault};
	__property bool IsTextElement = {read=GetIsTextElement, nodefault};
	__property System::UnicodeString Node[const System::UnicodeString Name] = {read=GetNode1, write=SetNode};
	__property THtXMLNode* Nodes[int index] = {read=GetNode};
	__property System::UnicodeString Value = {read=GetValue, write=SetValue};
	__property THtXMLNode* Parent = {read=GetParent, write=SetParent2};
	__property System::UnicodeString LocalName = {read=GetLocalName};
	__property System::UnicodeString Prefix = {read=GetPrefix};
	__property System::UnicodeString XML = {read=Code};
	__property System::TObject* TagObject = {read=fTagObject, write=fTagObject};
	__property System::Classes::TStringList* ProcessingInstructins = {read=fProcessingInstructions};
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE THtXMLNode* __fastcall ObjecttoXML(System::TObject* const O, bool ClassProp = false, THtXMLNode* Node = (THtXMLNode*)(0x0), bool UpperCaseName = true);
extern DELPHI_PACKAGE THtXMLNode* __fastcall RecordtoXML(const void *R, void * RecTypeInfo, bool ClassProp = false);
}	/* namespace Htxml */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTXML)
using namespace Htxml;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtxmlHPP
