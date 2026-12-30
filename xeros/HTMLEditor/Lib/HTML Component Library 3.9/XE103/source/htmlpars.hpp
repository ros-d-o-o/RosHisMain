// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htmlpars.pas' rev: 33.00 (Windows)

#ifndef HtmlparsHPP
#define HtmlparsHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <System.Classes.hpp>
#include <System.SyncObjs.hpp>
#include <System.Character.hpp>
#include <Winapi.Windows.hpp>
#include <htdictionary.hpp>
#include <htutils.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htmlpars
{
//-- forward type declarations -----------------------------------------------
__interface DELPHIINTERFACE IStringParser;
typedef System::DelphiInterface<IStringParser> _di_IStringParser;
class DELPHICLASS TStringParser;
struct THTMLToken;
struct THtmlEntity;
class DELPHICLASS THtEntityDictionary;
class DELPHICLASS THtEntityReverseDictionary;
class DELPHICLASS THTMLTokenizer;
struct THtAttribute;
class DELPHICLASS THtAttributes;
class DELPHICLASS THtmlParser;
struct THtJSONToken;
class DELPHICLASS THtJSONTokenizer;
class DELPHICLASS EHtmlParserException;
class DELPHICLASS EHtJSONParserException;
class DELPHICLASS THtJSONParser;
struct THtNodeListEnumerator;
__interface DELPHIINTERFACE IHtNodeList;
typedef System::DelphiInterface<IHtNodeList> _di_IHtNodeList;
class DELPHICLASS THtNodeList;
struct TXCondition;
struct TXPathNode;
class DELPHICLASS TXPathProcessor;
__interface DELPHIINTERFACE THtNodeProcRef;
typedef System::DelphiInterface<THtNodeProcRef> _di_THtNodeProcRef;
class DELPHICLASS THtStringRec;
class DELPHICLASS THtNode;
class DELPHICLASS THtmlNode;
class DELPHICLASS THtElementClassContainer;
class DELPHICLASS TElementClasses;
//-- type declarations -------------------------------------------------------
__interface  INTERFACE_UUID("{2C0A530B-7C43-4E3B-84CA-957E715AAE63}") IStringParser  : public System::IInterface 
{
	virtual System::WideChar __fastcall GetCurrent() = 0 ;
	virtual void __fastcall Init(const System::UnicodeString A) = 0 ;
	virtual void __fastcall ReadWord(/* out */ System::UnicodeString &s, bool DoSkipBlanks = true) = 0 ;
	virtual bool __fastcall ReadParam(/* out */ System::UnicodeString &s) = 0 ;
	virtual void __fastcall ReadtoChar(System::WideChar c, /* out */ System::UnicodeString &s, bool DoSkipBlanks = true) = 0 ;
	virtual void __fastcall ReadtoWordBreak(/* out */ System::UnicodeString &s) = 0 ;
	virtual void __fastcall ReadtoChars(const System::Sysutils::TSysCharSet &sc, /* out */ System::UnicodeString &s1) = 0 ;
	virtual bool __fastcall Empty() = 0 ;
	virtual void __fastcall Skip(int n) = 0 ;
	virtual void __fastcall Skipto(System::WideChar c) = 0 ;
	virtual void __fastcall ReadLn(/* out */ System::UnicodeString &s) = 0 ;
	virtual int __fastcall ReadInt() = 0 ;
	virtual __int64 __fastcall ReadHex() = 0 ;
	virtual double __fastcall ReadNum() = 0 ;
	virtual System::Extended __fastcall ReadNumEx() = 0 ;
	virtual int __fastcall Pos() = 0 ;
	virtual void __fastcall SkipBlanks() = 0 ;
	virtual void __fastcall SkipEndBlanks() = 0 ;
	virtual System::UnicodeString __fastcall Tail() = 0 ;
	virtual System::WideChar * __fastcall PTail() = 0 ;
	virtual int __fastcall CharPos(System::WideChar c) = 0 ;
	virtual System::WideChar __fastcall Next() = 0 ;
	__property System::WideChar Current = {read=GetCurrent};
};

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TStringParser : public System::TInterfacedObject
{
	typedef System::TInterfacedObject inherited;
	
private:
	System::UnicodeString s;
	System::WideChar fNull;
	System::WideChar __fastcall GetCurrent();
	
public:
	System::WideChar *p;
	System::WideChar *pend;
	bool RaiseException;
	__fastcall TStringParser(const System::UnicodeString A);
	void __fastcall Init(const System::UnicodeString A);
	void __fastcall ReadWord(/* out */ System::UnicodeString &s, bool DoSkipBlanks = true);
	bool __fastcall ReadParam(/* out */ System::UnicodeString &s);
	void __fastcall ReadtoChar(System::WideChar c, /* out */ System::UnicodeString &s, bool DoSkipBlanks = true);
	void __fastcall ReadtoWordBreak(/* out */ System::UnicodeString &s);
	void __fastcall ReadtoChars(const System::Sysutils::TSysCharSet &sc, /* out */ System::UnicodeString &s1);
	void __fastcall ReadLn(/* out */ System::UnicodeString &s);
	bool __fastcall Empty();
	void __fastcall Skip(int n);
	void __fastcall Skipto(System::WideChar c);
	int __fastcall ReadInt();
	__int64 __fastcall ReadHex();
	__int64 __fastcall ReadBin();
	double __fastcall ReadNum();
	System::Extended __fastcall ReadNumEx();
	bool __fastcall ReadIntOrFloat(__int64 &IntValue, System::Extended &ExtValue);
	int __fastcall Pos();
	int __fastcall Line();
	void __fastcall SkipBlanks();
	void __fastcall SkipEndBlanks();
	System::UnicodeString __fastcall Tail();
	System::WideChar * __fastcall PTail();
	int __fastcall CharPos(System::WideChar c);
	System::WideChar __fastcall Next();
	bool __fastcall StartsWith(const System::UnicodeString s);
	bool __fastcall First();
	__property System::WideChar Current = {read=GetCurrent, nodefault};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~TStringParser() { }
	
private:
	void *__IStringParser;	// IStringParser 
	
public:
	#if defined(MANAGED_INTERFACE_OPERATORS)
	// {2C0A530B-7C43-4E3B-84CA-957E715AAE63}
	operator _di_IStringParser()
	{
		_di_IStringParser intf;
		this->GetInterface(intf);
		return intf;
	}
	#else
	operator IStringParser*(void) { return (IStringParser*)&__IStringParser; }
	#endif
	
};

#pragma pack(pop)

enum DECLSPEC_DENUM THTMLTokenType : unsigned char { htUnknown, htIdent, htSpace, htString, htTagStart, htTagEnd, htTagClose, htEq, htScript, htStyle, htComment, htDirective, htCData, htCustom };

struct DECLSPEC_DRECORD THTMLToken
{
public:
	THTMLTokenType CType;
	System::UnicodeString Name;
	int StartPos;
	int EndPos;
};


enum DECLSPEC_DENUM THtmlEncoding : unsigned char { heDefault, heUTF8, heUTF16, heANSI };

struct DECLSPEC_DRECORD THtmlEntity
{
public:
	System::UnicodeString Name;
	unsigned Value;
};


typedef THtmlEntity *PHtmlEntity;

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtEntityDictionary : public Htdictionary::THtPointerDictionary
{
	typedef Htdictionary::THtPointerDictionary inherited;
	
public:
	__fastcall THtEntityDictionary();
	unsigned __fastcall FindEntity(const System::WideChar * p, int CharCount);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtEntityDictionary() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtEntityReverseDictionary : public Htdictionary::THtIdPointerDictionary
{
	typedef Htdictionary::THtIdPointerDictionary inherited;
	
public:
	__fastcall THtEntityReverseDictionary();
	PHtmlEntity __fastcall FindEntity(System::WideChar c);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtEntityReverseDictionary() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THTMLTokenizer : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	TStringParser* SP;
	System::UnicodeString FCurrentTag;
	bool FInTag;
	THtEntityDictionary* EntityDictionary;
	void __fastcall Next2(THTMLTokenType TT);
	void __fastcall ReadString();
	void __fastcall ReadComment();
	void __fastcall ReadCData();
	void __fastcall ReadScript();
	void __fastcall ReadText();
	void __fastcall ReadStyle();
	void __fastcall ReadIdent();
	unsigned __fastcall Escape();
	void __fastcall ReadCustom();
	void __fastcall ReadDirective();
	void __fastcall ReadTag();
	
public:
	THTMLToken Token;
	bool Empty;
	bool XMLMode;
	Htutils::THtStringTrie* TagList;
	__fastcall THTMLTokenizer(const System::UnicodeString s);
	__fastcall virtual ~THTMLTokenizer();
	bool __fastcall NextToken(bool AllowString = true);
};

#pragma pack(pop)

struct DECLSPEC_DRECORD THtAttribute
{
public:
	System::UnicodeString Name;
	System::UnicodeString Value;
};


typedef THtAttribute *PHtAttribute;

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtAttributes : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<THtAttribute> _THtAttributes__1;
	
	
public:
	PHtAttribute operator[](int index) { return this->Items[index]; }
	
protected:
	System::UnicodeString __fastcall GetAttribute(const System::UnicodeString Name);
	void __fastcall SetAttribute(const System::UnicodeString Name, const System::UnicodeString Value);
	System::UnicodeString __fastcall GetValue(int Index);
	void __fastcall SetValue(int Index, const System::UnicodeString Value);
	System::UnicodeString __fastcall GetName(int Index);
	PHtAttribute __fastcall GetItem(int index);
	
public:
	bool CaseSensitive;
	int Count;
	_THtAttributes__1 List;
	void __fastcall Add(const System::UnicodeString AttrName, const System::UnicodeString AttrValue);
	System::UnicodeString __fastcall AsString();
	void __fastcall FastAsString(Htutils::TFastString* const FS);
	void __fastcall FastAsUTF8String(Htutils::TFastRawString* const FS);
	void __fastcall Clear();
	void __fastcall ClearAttr(const System::UnicodeString Name);
	bool __fastcall Find(const System::UnicodeString AttrName, /* out */ int &Index);
	int __fastcall Indexof(const System::UnicodeString AttrName);
	__property System::UnicodeString Names[int index] = {read=GetName};
	__property System::UnicodeString Values[int index] = {read=GetValue, write=SetValue};
	__property System::UnicodeString Attr[const System::UnicodeString Name] = {read=GetAttribute, write=SetAttribute};
	__property PHtAttribute Items[int index] = {read=GetItem/*, default*/};
public:
	/* TObject.Create */ inline __fastcall THtAttributes() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtAttributes() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtmlParser : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	System::UnicodeString attrname;
	System::UnicodeString attrvalue;
	THTMLTokenizer* Tokenizer;
	bool XMLMode;
	bool FEncodingProcessed;
	void __fastcall vLower(System::UnicodeString &s);
	
public:
	THTMLTokenType TagType;
	System::UnicodeString Tag;
	System::UnicodeString Value;
	bool TagClosed;
	bool IsCloseTag;
	bool RepeatCurrent;
	THtAttributes* Attributes;
	bool CaseSensitive;
	THtmlNode* Root;
	THtmlNode* GlobalRoot;
	THtmlEncoding Encoding;
	unsigned Codepage;
	int StartPos;
	Htutils::THtStringTrie* TagList;
	Htutils::THtStringTrie* AttrList;
	Htutils::THtObjectList* IncorrectStack;
	bool IgnoreMetaEncoding;
	__fastcall virtual THtmlParser(const System::UnicodeString s, bool AXMLMode);
	__fastcall virtual ~THtmlParser();
	void __fastcall ChangeEncoding(THtmlEncoding NewEncoding, int NewCodePage = 0x0);
	bool __fastcall NextItem();
};

#pragma pack(pop)

enum DECLSPEC_DENUM THtJSONTokenType : unsigned char { jtUnknown, jtIdent, jtValue, jtSpace, jtString, jtComma, jtObjectStart, jtObjectEnd, jtArrayStart, jtArrayEnd, jtColon, jtNumber, jtComment };

struct DECLSPEC_DRECORD THtJSONToken
{
public:
	THtJSONTokenType CType;
	System::UnicodeString Name;
	double AsFloat;
	int StartPos;
	int EndPos;
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtJSONTokenizer : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	TStringParser* SP;
	System::WideChar __fastcall Escape();
	void __fastcall Next2(THtJSONTokenType TT);
	
public:
	THtJSONToken Token;
	bool Empty;
	__fastcall THtJSONTokenizer(const System::UnicodeString s);
	__fastcall virtual ~THtJSONTokenizer();
	void __fastcall ReadString();
	void __fastcall ReadComment();
	void __fastcall ReadIdent();
	bool __fastcall NextToken();
	bool __fastcall NextNSToken();
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI EHtmlParserException : public System::Sysutils::Exception
{
	typedef System::Sysutils::Exception inherited;
	
public:
	/* Exception.Create */ inline __fastcall EHtmlParserException(const System::UnicodeString Msg) : System::Sysutils::Exception(Msg) { }
	/* Exception.CreateFmt */ inline __fastcall EHtmlParserException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High) : System::Sysutils::Exception(Msg, Args, Args_High) { }
	/* Exception.CreateRes */ inline __fastcall EHtmlParserException(NativeUInt Ident)/* overload */ : System::Sysutils::Exception(Ident) { }
	/* Exception.CreateRes */ inline __fastcall EHtmlParserException(System::PResStringRec ResStringRec)/* overload */ : System::Sysutils::Exception(ResStringRec) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtmlParserException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtmlParserException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High) { }
	/* Exception.CreateHelp */ inline __fastcall EHtmlParserException(const System::UnicodeString Msg, int AHelpContext) : System::Sysutils::Exception(Msg, AHelpContext) { }
	/* Exception.CreateFmtHelp */ inline __fastcall EHtmlParserException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High, int AHelpContext) : System::Sysutils::Exception(Msg, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtmlParserException(NativeUInt Ident, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtmlParserException(System::PResStringRec ResStringRec, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtmlParserException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtmlParserException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High, AHelpContext) { }
	/* Exception.Destroy */ inline __fastcall virtual ~EHtmlParserException() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI EHtJSONParserException : public System::Sysutils::Exception
{
	typedef System::Sysutils::Exception inherited;
	
public:
	/* Exception.Create */ inline __fastcall EHtJSONParserException(const System::UnicodeString Msg) : System::Sysutils::Exception(Msg) { }
	/* Exception.CreateFmt */ inline __fastcall EHtJSONParserException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High) : System::Sysutils::Exception(Msg, Args, Args_High) { }
	/* Exception.CreateRes */ inline __fastcall EHtJSONParserException(NativeUInt Ident)/* overload */ : System::Sysutils::Exception(Ident) { }
	/* Exception.CreateRes */ inline __fastcall EHtJSONParserException(System::PResStringRec ResStringRec)/* overload */ : System::Sysutils::Exception(ResStringRec) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtJSONParserException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtJSONParserException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High) { }
	/* Exception.CreateHelp */ inline __fastcall EHtJSONParserException(const System::UnicodeString Msg, int AHelpContext) : System::Sysutils::Exception(Msg, AHelpContext) { }
	/* Exception.CreateFmtHelp */ inline __fastcall EHtJSONParserException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High, int AHelpContext) : System::Sysutils::Exception(Msg, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtJSONParserException(NativeUInt Ident, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtJSONParserException(System::PResStringRec ResStringRec, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtJSONParserException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtJSONParserException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High, AHelpContext) { }
	/* Exception.Destroy */ inline __fastcall virtual ~EHtJSONParserException() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtJSONParser : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString Name;
	THtJSONTokenizer* Tokenizer;
	int Level;
	__fastcall THtJSONParser(const System::UnicodeString s);
	__fastcall virtual ~THtJSONParser();
	THtJSONTokenType __fastcall NextNameValue();
};

#pragma pack(pop)

typedef System::TMetaClass* THtNodeClass;

typedef System::TMetaClass* THtmlNodeClass;

struct DECLSPEC_DRECORD THtNodeListEnumerator
{
private:
	int FIndex;
	THtNodeList* FList;
	
public:
	__fastcall THtNodeListEnumerator(THtNodeList* AList);
	THtNode* __fastcall GetCurrent();
	bool __fastcall MoveNext();
	__property THtNode* Current = {read=GetCurrent};
	THtNodeListEnumerator() {}
};


__interface  INTERFACE_UUID("{AEEFC0DB-4582-447D-99CD-80B6399CC63D}") IHtNodeList  : public System::IInterface 
{
	
public:
	THtNode* operator[](int Index) { return this->Nodes[Index]; }
	virtual THtNode* __fastcall GetNode(int Index) = 0 ;
	virtual int __fastcall GetCount() = 0 ;
	virtual THtNodeListEnumerator __fastcall GetEnumerator() = 0 ;
	virtual THtNode* __fastcall AddNode(THtNode* Node) = 0 ;
	virtual System::UnicodeString __fastcall GetAttr(const System::UnicodeString Name) = 0 ;
	virtual void __fastcall SetAttr(const System::UnicodeString Name, const System::UnicodeString Value) = 0 ;
	virtual System::UnicodeString __fastcall GetCSS(const System::UnicodeString Name) = 0 ;
	virtual void __fastcall SetCSS(const System::UnicodeString Name, const System::UnicodeString Value) = 0 ;
	virtual System::UnicodeString __fastcall GetHTML() = 0 ;
	virtual void __fastcall SetHTML(const System::UnicodeString Value) = 0 ;
	virtual _di_IHtNodeList __fastcall AddClass(const System::UnicodeString ClassName) = 0 ;
	virtual _di_IHtNodeList __fastcall RemoveClass(const System::UnicodeString ClassName) = 0 ;
	virtual _di_IHtNodeList __fastcall ToggleClass(const System::UnicodeString ClassName) = 0 ;
	__property THtNode* Nodes[int Index] = {read=GetNode/*, default*/};
	__property System::UnicodeString Attr[const System::UnicodeString Name] = {read=GetAttr, write=SetAttr};
	__property System::UnicodeString html = {read=GetHTML, write=SetHTML};
	__property System::UnicodeString css[const System::UnicodeString Name] = {read=GetCSS, write=SetCSS};
};

typedef int __fastcall (*THtNodeCompareAttrProc)(THtNode* N1, THtNode* N2, const System::UnicodeString Attr);

enum DECLSPEC_DENUM THtSortCompareType : unsigned char { scCaseSensitive, scCaseInsensitive, scFloat, scDate };

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtNodeList : public Htutils::THtObjectList
{
	typedef Htutils::THtObjectList inherited;
	
public:
	THtNode* operator[](int Index) { return this->Nodes[Index]; }
	
private:
	THtNode* __fastcall GetNode(int Index);
	
protected:
	int FRefCount;
	bool IsRefCounted;
	HRESULT __stdcall QueryInterface(const GUID &IID, /* out */ void *Obj);
	int __stdcall _AddRef();
	int __stdcall _Release();
	void __fastcall AddProc(THtNode* Node);
	int __fastcall GetCount();
	THtNode* __fastcall AddNode(THtNode* Node);
	System::UnicodeString __fastcall GetHTML();
	void __fastcall SetHTML(const System::UnicodeString Value);
	_di_IHtNodeList __fastcall AddClass2(const System::UnicodeString ClassName);
	_di_IHtNodeList __fastcall RemoveClass2(const System::UnicodeString ClassName);
	_di_IHtNodeList __fastcall ToggleClass2(const System::UnicodeString ClassName);
	
public:
	__fastcall THtNodeList(bool AOwnsObjects, bool AIsRefCounted);
	System::UnicodeString __fastcall GetAttr(const System::UnicodeString Name);
	void __fastcall SetAttr(const System::UnicodeString Name, const System::UnicodeString Value);
	System::UnicodeString __fastcall GetCSS(const System::UnicodeString Name);
	void __fastcall SetCSS(const System::UnicodeString Name, const System::UnicodeString Value);
	HIDESBASE THtNodeListEnumerator __fastcall GetEnumerator();
	void __fastcall SortbyAttr(const System::UnicodeString AttrName, THtSortCompareType Compare, bool Asc = true);
	THtNodeList* __fastcall AddClass(const System::UnicodeString ClassName);
	THtNodeList* __fastcall RemoveClass(const System::UnicodeString ClassName);
	THtNodeList* __fastcall ToggleClass(const System::UnicodeString ClassName);
	THtNodeList* __fastcall on(const System::UnicodeString EventName, const System::UnicodeString Func);
	HIDESBASE THtNodeList* __fastcall First();
	HIDESBASE THtNodeList* __fastcall Last();
	THtNodeList* __fastcall Parent();
	THtNodeList* __fastcall Each(System::TObject* Func);
	THtNodeList* __fastcall Children();
	THtNodeList* __fastcall Append(const System::UnicodeString Tag);
	THtNodeList* __fastcall Attribute(const System::UnicodeString Name, const System::UnicodeString Value);
	THtNodeList* __fastcall Style(const System::UnicodeString StyleName, const System::UnicodeString StyleValue);
	void __fastcall SortElements(System::TObject* Compare, bool Asc);
	THtNodeList* __fastcall Text(const System::UnicodeString s);
	virtual void __fastcall AfterConstruction();
	virtual void __fastcall BeforeDestruction();
	__classmethod virtual System::TObject* __fastcall NewInstance();
	__property int RefCount = {read=FRefCount, nodefault};
	__property THtNode* Nodes[int Index] = {read=GetNode/*, default*/};
	__property System::UnicodeString Attr[const System::UnicodeString Name] = {read=GetAttr, write=SetAttr};
	__property System::UnicodeString css[const System::UnicodeString Name] = {read=GetCSS, write=SetCSS};
	__property System::UnicodeString html = {read=GetHTML, write=SetHTML};
	__property Count;
public:
	/* THtObjectList.Destroy */ inline __fastcall virtual ~THtNodeList() { }
	
private:
	void *__IHtNodeList;	// IHtNodeList 
	
public:
	#if defined(MANAGED_INTERFACE_OPERATORS)
	// {AEEFC0DB-4582-447D-99CD-80B6399CC63D}
	operator _di_IHtNodeList()
	{
		_di_IHtNodeList intf;
		this->GetInterface(intf);
		return intf;
	}
	#else
	operator IHtNodeList*(void) { return (IHtNodeList*)&__IHtNodeList; }
	#endif
	
};

#pragma pack(pop)

enum DECLSPEC_DENUM TXConditionType : unsigned char { ctEQ, ctNotEQ, ctLess, ctAbove, ctLessEQ, ctAboveEQ, ctIndex };

enum DECLSPEC_DENUM TXBoolOp : unsigned char { boAnd, boOr, boNot };

typedef TXCondition *PXCondition;

struct DECLSPEC_DRECORD TXCondition
{
public:
	System::UnicodeString left;
	System::UnicodeString right;
	bool leftstr;
	bool rightstr;
	bool leftattr;
	bool rightattr;
	TXConditionType ctype;
	int index;
	TXBoolOp Op;
};


enum DECLSPEC_DENUM TXPathNodeKind : unsigned char { xkTag, xkAttr, xkAsterisk, xkParent, xkCurrent };

typedef TXPathNode *PXPathNode;

struct DECLSPEC_DRECORD TXPathNode
{
	
private:
	typedef System::DynamicArray<TXCondition> _TXPathNode__1;
	
	
public:
	TXPathNodeKind Kind;
	bool All;
	System::UnicodeString Tag;
	_TXPathNode__1 Conditions;
	TXPathNode *Next;
	TXPathProcessor* Processor;
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TXPathProcessor : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<TXPathNode> _TXPathProcessor__1;
	
	
public:
	bool Root;
	System::UnicodeString Value;
	_TXPathProcessor__1 Nodes;
	THtNode* Current;
	__fastcall TXPathProcessor(const System::UnicodeString xpath);
	void __fastcall ExtractPathPart(System::WideChar * &p, PXPathNode PN);
	void __fastcall ParseConditions(const System::UnicodeString s, PXPathNode PN);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~TXPathProcessor() { }
	
};

#pragma pack(pop)

typedef void __fastcall (__closure *THtNodeProc)(THtNode* Node);

__interface THtNodeProcRef  : public System::IInterface 
{
	virtual void __fastcall Invoke(THtNode* Node, bool &ContinueFlag) = 0 ;
};

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtStringRec : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString Value;
	int Hash;
	__fastcall THtStringRec(const System::UnicodeString AValue);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtStringRec() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtNode : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString operator[](const System::UnicodeString Name) { return this->Attr[Name]; }
	
private:
	int __fastcall GetCount();
	int __fastcall GetAttrI(const System::UnicodeString AttrName);
	void __fastcall SetAttrI(const System::UnicodeString AttrName, int AttrValue);
	void __fastcall InternalXPath(PXPathNode XP, THtNodeList* L, bool FirstOnly = false);
	bool __fastcall InternalXPathRef(PXPathNode XP, _di_THtNodeProcRef P);
	System::TDate __fastcall GetDate(const System::UnicodeString AttrName);
	System::TDateTime __fastcall GetDateTime(const System::UnicodeString AttrName);
	void __fastcall SetDate(const System::UnicodeString AttrName, const System::TDate Value);
	void __fastcall SetDateTime(const System::UnicodeString AttrName, const System::TDateTime Value);
	System::TTime __fastcall GetTime(const System::UnicodeString AttrName);
	void __fastcall SetTime(const System::UnicodeString AttrName, const System::TTime Value);
	double __fastcall GetFloat(const System::UnicodeString AttrName);
	void __fastcall SetFloat(const System::UnicodeString AttrName, const double Value);
	
protected:
	System::UnicodeString fTag;
	THtNodeList* fNodes;
	THtAttributes* fAttributes;
	System::UnicodeString fContent;
	THtNode* fParent;
	virtual THtNodeList* __fastcall GetNodes();
	virtual void __fastcall SetParent(THtNode* const AParent);
	virtual void __fastcall SetContent(const System::UnicodeString s);
	bool __fastcall EvaluateCondition(PXPathNode XP);
	virtual void __fastcall CallScriptFunction(System::TObject* const Func);
	virtual int __fastcall ScriptCompare(System::TObject* const Func, THtNode* const Node);
	
public:
	THTMLTokenType TagType;
	__fastcall virtual ~THtNode();
	virtual void __fastcall CreateAttributes();
	THtNode* __fastcall GetNode(int Index);
	THtNode* __fastcall AddNode(THtNode* Node);
	virtual void __fastcall DeleteChild(THtNode* const E);
	THtNode* __fastcall NextNode();
	THtNode* __fastcall NextSibling();
	THtNode* __fastcall PreviousSibling();
	THtNode* __fastcall Last();
	THtNode* __fastcall FirstChildTag();
	THtNode* __fastcall LastChildTag();
	THtNode* __fastcall LastChild();
	int __fastcall ChildIndex();
	int __fastcall Countof(const System::UnicodeString ATag);
	bool __fastcall HasAsParent(THtNode* const E);
	bool __fastcall HasParentTag(const System::UnicodeString ATag);
	THtNode* __fastcall Root();
	System::UnicodeString __fastcall Path();
	THtNode* __fastcall UpTo(const System::UnicodeString ATag)/* overload */;
	THtNode* __fastcall UpTo(const System::UnicodeString *ATags, const int ATags_High)/* overload */;
	int __fastcall TagIndex();
	int __fastcall NodeIndex();
	THtNode* __fastcall NodebyName(const System::UnicodeString NodeName);
	THtNode* __fastcall FindNode(const System::UnicodeString NodeName);
	THtNode* __fastcall NodebyAttr(const System::UnicodeString AttrName, const System::UnicodeString AttrValue);
	THtNode* __fastcall NodebyNameAttr(const System::UnicodeString NodeName, const System::UnicodeString AttrName, const System::UnicodeString AttrValue);
	THtNode* __fastcall FindNodebyAttr(const System::UnicodeString NodeName, const System::UnicodeString AttrName, const System::UnicodeString AttrValue);
	THtNode* __fastcall NodebyNameIndex(const System::UnicodeString AName, int Index);
	_di_IHtNodeList __fastcall XPath(const System::UnicodeString path, bool FirstOnly = false, THtNode* const Current = (THtNode*)(0x0))/* overload */;
	void __fastcall XPath(const System::UnicodeString path, _di_THtNodeProcRef Proc)/* overload */;
	virtual THtNodeList* __fastcall GetJQueryList(const System::UnicodeString Query, bool FirstOnly = false);
	System::UnicodeString __fastcall XPathValue(const System::UnicodeString path, THtNode* const Current = (THtNode*)(0x0));
	virtual System::UnicodeString __fastcall TextContent();
	bool __fastcall HasAttribute(const System::UnicodeString AttrName);
	bool __fastcall HasAttributeValue(const System::UnicodeString AttrName, const System::UnicodeString AttrValue);
	void __fastcall CopyAttributesFrom(THtNode* Source);
	virtual System::UnicodeString __fastcall GetAttribute(const System::UnicodeString Name);
	void __fastcall SetAttr(const System::UnicodeString Name, const System::UnicodeString Value);
	virtual void __fastcall SetAttribute(const System::UnicodeString Name, const System::UnicodeString Value);
	void __fastcall Exchange(THtNode* const Node1, THtNode* const Node2);
	__property THtAttributes* Attributes = {read=fAttributes};
	__property THtNode* ChildNodes[int Index] = {read=GetNode};
	__property THtNodeList* ChildNodeList = {read=fNodes};
	__property System::UnicodeString Attr[const System::UnicodeString Name] = {read=GetAttribute, write=SetAttr/*, default*/};
	__property System::UnicodeString A[const System::UnicodeString Name] = {read=GetAttribute, write=SetAttr};
	__property int AttrI[const System::UnicodeString Name] = {read=GetAttrI, write=SetAttrI};
	__property System::TDateTime DateTime[const System::UnicodeString AttrName] = {read=GetDateTime, write=SetDateTime};
	__property System::TDateTime AsDateTime[const System::UnicodeString AttrName] = {read=GetDateTime, write=SetDateTime};
	__property System::TDate Date[const System::UnicodeString AttrName] = {read=GetDate, write=SetDate};
	__property System::TDate AsDate[const System::UnicodeString AttrName] = {read=GetDate, write=SetDate};
	__property System::TTime Time[const System::UnicodeString AttrName] = {read=GetTime, write=SetTime};
	__property System::TTime AsTime[const System::UnicodeString AttrName] = {read=GetTime, write=SetTime};
	__property double AsFloat[const System::UnicodeString AttrName] = {read=GetFloat, write=SetFloat};
	__property THtNode* Parent = {read=fParent, write=SetParent};
	__property THtNodeList* Nodes = {read=GetNodes};
	__property int Count = {read=GetCount, nodefault};
	__property System::UnicodeString Content = {read=fContent, write=SetContent};
	__property System::UnicodeString Tag = {read=fTag, write=fTag};
public:
	/* TObject.Create */ inline __fastcall THtNode() : System::TObject() { }
	
};

#pragma pack(pop)

typedef THtNode* *PHtNode;

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtmlNode : public THtNode
{
	typedef THtNode inherited;
	
private:
	System::UnicodeString __fastcall GetId();
	void __fastcall SetId(const System::UnicodeString Value);
	System::UnicodeString __fastcall GetStyleClassStr();
	System::UnicodeString __fastcall GetSelfStyle();
	HIDESBASE THtmlNode* __fastcall GetNode(int index);
	THtmlNode* __fastcall GetParent();
	void __fastcall SetParent2(THtmlNode* const AParent);
	
protected:
	virtual THtmlNode* __fastcall InternalParse(THtmlParser* const HP);
	virtual void __fastcall AfterParse();
	virtual THtmlNodeClass __fastcall GetElementClass(const System::UnicodeString Tag, THtmlNode* const ARoot = (THtmlNode*)(0x0));
	THtmlNode* __fastcall FloatUpOver(const System::UnicodeString *ParentTags, const int ParentTags_High, THtmlNode* const ARoot, bool IgnoreTableTags = false);
	THtmlNode* __fastcall FloatUpTo(const System::UnicodeString *ParentTags, const int ParentTags_High, THtmlNode* ARoot);
	virtual System::UnicodeString __fastcall GetInnerHTML();
	virtual void __fastcall SetInnerHTML(const System::UnicodeString s);
	virtual System::UnicodeString __fastcall GetOuterHTML();
	virtual void __fastcall SetOuterHTML(const System::UnicodeString s);
	virtual void __fastcall SetStyleClass(const System::UnicodeString Value);
	virtual THtmlNode* __fastcall CheckTagOrder(const System::UnicodeString XTag, THtmlNode* const XRoot);
	virtual void __fastcall SetSelfStyle(const System::UnicodeString Value);
	virtual System::UnicodeString __fastcall GetInnerText();
	virtual void __fastcall SetInnerText(const System::UnicodeString Value);
	virtual System::UnicodeString __fastcall GetRawInnerText();
	void __fastcall ChangeEncoding(THtmlEncoding NewEncoding, unsigned NewCodepage);
	
public:
	__fastcall virtual THtmlNode()/* overload */;
	__fastcall THtmlNode(const System::UnicodeString ATag)/* overload */;
	virtual THtmlNode* __fastcall AddChild(const THtmlNodeClass NodeClass);
	virtual void __fastcall Parse(const System::UnicodeString html);
	virtual void __fastcall FastInnerHTML(Htutils::TFastString* const FS);
	void __fastcall MoveNode(THtmlNode* const OldNode, THtmlNode* const NewNode);
	int __fastcall AbsoluteTagIndex();
	void __fastcall EnumerateElements();
	void __fastcall ParseAttributes(const System::UnicodeString s)/* overload */;
	virtual void __fastcall ParseAttributes(THtmlParser* const HP)/* overload */;
	virtual void __fastcall MoveChildrentoParent(bool ABefore = true);
	void __fastcall MoveChildrento(THtmlNode* const E, int Index = 0xffffffff);
	HIDESBASE THtmlNode* __fastcall FindNode(const System::UnicodeString NodeName);
	virtual THtmlNode* __fastcall AddHTML(const System::UnicodeString HTML);
	virtual void __fastcall CSS(const System::UnicodeString Value);
	virtual void __fastcall AddClass(const System::UnicodeString CSSClass);
	virtual void __fastcall RemoveClass(const System::UnicodeString CSSClass);
	virtual bool __fastcall HasClass(const System::UnicodeString CSSClass);
	void __fastcall ToggleClass(const System::UnicodeString CSSClass);
	__property THtmlNode* Node[int index] = {read=GetNode};
	__property THtmlNode* Parent = {read=GetParent, write=SetParent2};
	__property System::UnicodeString InnerHTML = {read=GetInnerHTML, write=SetInnerHTML};
	__property System::UnicodeString OuterHTML = {read=GetOuterHTML, write=SetOuterHTML};
	__property System::UnicodeString InnerText = {read=GetInnerText, write=SetInnerText};
	__property System::UnicodeString RawInnerText = {read=GetRawInnerText};
	__property System::UnicodeString Id = {read=GetId, write=SetId};
	__property System::UnicodeString StyleClass = {read=GetStyleClassStr, write=SetStyleClass};
	__property System::UnicodeString ClassName = {read=GetStyleClassStr, write=SetStyleClass};
	__property System::UnicodeString SelfStyle = {read=GetSelfStyle, write=SetSelfStyle};
public:
	/* THtNode.Destroy */ inline __fastcall virtual ~THtmlNode() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtElementClassContainer : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString Tag;
	THtmlNodeClass ElementClass;
	__fastcall THtElementClassContainer(const System::UnicodeString ATag, const THtmlNodeClass C);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtElementClassContainer() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TElementClasses : public Htdictionary::THtObjectDictionary
{
	typedef Htdictionary::THtObjectDictionary inherited;
	
public:
	THtmlNodeClass Asterisk;
	THtmlNodeClass Empty;
	System::UnicodeString CachedTag;
	THtmlNodeClass CachedClass;
	THtmlNodeClass DefaultClass;
	__fastcall TElementClasses();
	THtmlNodeClass __fastcall GetElementClass(const System::UnicodeString Tag);
public:
	/* THtIdObjectDictionary.Destroy */ inline __fastcall virtual ~TElementClasses() { }
	
};

#pragma pack(pop)

typedef System::UnicodeString __fastcall (__closure *TURLReplaceProc)(const System::UnicodeString URL);

enum DECLSPEC_DENUM THtTextRunBidi : unsigned char { bdLTR, bdRTL, bdWeakLRT, bdNeutral };

//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE System::StaticArray<System::Byte, 256> HtmlEncodeTable;
extern DELPHI_PACKAGE System::StaticArray<System::Byte, 256> HtmlEncodeAttrTable;
extern DELPHI_PACKAGE System::UnicodeString HtClassStr;
extern DELPHI_PACKAGE System::UnicodeString sScript;
extern DELPHI_PACKAGE System::UnicodeString sStyle;
extern DELPHI_PACKAGE System::UnicodeString sAsterisk;
#define ChineseLeadSymbols L"([{\u2018\u201c"
extern DELPHI_PACKAGE System::StaticArray<unsigned, 12> ArabicSymbols;
extern DELPHI_PACKAGE System::StaticArray<unsigned, 9> ArabicModifiers;
#define ChineseTailSymbols L"!),.:;?]}\uff0c\u3001\u3002\u2014\u02c7\u0401\u3003\u3005\uff5e"\
	L"\u2026\u2019\u201d\u3015\u3009\u300b\u300d\u300f\u3017\u3011"
extern DELPHI_PACKAGE Htutils::THtStringTrie* HtGlobalTagList;
extern DELPHI_PACKAGE System::Syncobjs::TCriticalSection* HtGlobalTagListSection;
extern DELPHI_PACKAGE void __fastcall vLower(System::UnicodeString &s);
extern DELPHI_PACKAGE void __fastcall hLower(System::UnicodeString &s);
extern DELPHI_PACKAGE unsigned __fastcall htmlHextoColor(const System::UnicodeString s);
extern DELPHI_PACKAGE unsigned __fastcall htmlHextoColorSys(const System::UnicodeString s, /* out */ int &SysColorFlag);
extern DELPHI_PACKAGE System::UnicodeString __fastcall htmlColortoHex(unsigned C);
extern DELPHI_PACKAGE System::UnicodeString __fastcall htmlColortoStr(unsigned C);
extern DELPHI_PACKAGE System::UnicodeString __fastcall ReplaceTextURLs(const System::UnicodeString Text, TURLReplaceProc ReplaceProc);
extern DELPHI_PACKAGE bool __fastcall IsChinese(const System::WideChar c);
extern DELPHI_PACKAGE bool __fastcall HasChinese(const System::UnicodeString s);
extern DELPHI_PACKAGE bool __fastcall IsLetter(System::WideChar c);
extern DELPHI_PACKAGE bool __fastcall IsHighSurrogate(System::WideChar c);
extern DELPHI_PACKAGE int __fastcall HtmlEncodeNodeOverhead(const System::UnicodeString s);
extern DELPHI_PACKAGE System::UnicodeString __fastcall HtmlEncodeAttr(const System::UnicodeString s, int NewLen = 0xffffffff);
extern DELPHI_PACKAGE bool __fastcall IsUTF8(System::WideChar * px);
extern DELPHI_PACKAGE System::UnicodeString __fastcall HtmlEncode(const System::UnicodeString s, int NewLen = 0xffffffff);
extern DELPHI_PACKAGE THtTextRunBidi __fastcall CharBidi(System::WideChar c);
extern DELPHI_PACKAGE bool __fastcall IsCharModifier(System::WideChar c);
}	/* namespace Htmlpars */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTMLPARS)
using namespace Htmlpars;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtmlparsHPP
