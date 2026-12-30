// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htutils.pas' rev: 33.00 (Windows)

#ifndef HtutilsHPP
#define HtutilsHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <System.Types.hpp>
#include <Winapi.Windows.hpp>
#include <System.TypInfo.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htutils
{
//-- forward type declarations -----------------------------------------------
struct TIDItem;
class DELPHICLASS TIDList;
struct THtLeaf;
struct TFSNode;
class DELPHICLASS TFastString;
class DELPHICLASS TFastRawString;
class DELPHICLASS TStringListHack;
class DELPHICLASS TFastStringList;
class DELPHICLASS THtObjectList;
class DELPHICLASS THtPointerList;
class DELPHICLASS MethodDesc;
class DELPHICLASS THtStringTrieItem;
class DELPHICLASS THtStringTrie;
struct TRGBA;
struct TRGBTriple;
struct THSBColor;
struct TKernel;
//-- type declarations -------------------------------------------------------
typedef System::Classes::TStrings THStrings;

typedef System::Classes::TStringList THStringList;

typedef System::UnicodeString hstring;

typedef System::WideChar hchar;

typedef System::WideChar * phchar;

typedef System::DynamicArray<unsigned> TCardinalArray;

typedef TCardinalArray *PCardinalArray;

enum DECLSPEC_DENUM THtFontStyle : unsigned char { hfsBold, hfsItalic, hfsUnderline, hfsStrikeOut, hfsLight, hfsUltraLight };

typedef System::Set<THtFontStyle, THtFontStyle::hfsBold, THtFontStyle::hfsUltraLight> THtFontStyles;

enum DECLSPEC_DENUM THtLogEventType : unsigned char { leInfo, leWarning, leError };

typedef void __fastcall (__closure *THtLogEvent)(System::TObject* Sender, const System::UnicodeString s, THtLogEventType EventType/* = (THtLogEventType)(0x0)*/);

typedef NativeUInt IntPtr;

typedef TIDItem *PIDItem;

struct DECLSPEC_DRECORD TIDItem
{
public:
	int FID;
	void *FObject;
	unsigned FTag;
};


typedef System::StaticArray<TIDItem, 10000001> TIDItemList;

typedef TIDItemList *PIDItemList;

typedef int __fastcall (*TIDListSortCompare)(TIDList* List, int Index1, int Index2);

#pragma pack(push,4)
class PASCALIMPLEMENTATION TIDList : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	int operator[](int Index) { return this->Ids[Index]; }
	
protected:
	TIDItemList *FList;
	int FCapacity;
	bool FSorted;
	System::Types::TDuplicates FDuplicates;
	int FCount;
	void __fastcall ExchangeItems(int Index1, int Index2);
	void __fastcall Grow();
	void __fastcall QuickSort(int L, int R);
	void __fastcall SetSorted(bool Value);
	void __fastcall Error(const System::UnicodeString Msg, int Data);
	int __fastcall Get(int Index);
	int __fastcall GetCapacity();
	virtual void * __fastcall GetObject(int Index);
	virtual void __fastcall Put(int Index, int ID);
	virtual void __fastcall PutObject(int Index, void * APointer);
	virtual void __fastcall SetCapacity(int NewCapacity);
	void __fastcall InsertItem(int Index, int ID);
	
public:
	int Tag;
	__fastcall virtual TIDList(int ACapacity);
	__fastcall virtual ~TIDList();
	virtual int __fastcall Add(const int ID);
	int __fastcall AddObject(const int ID, void * APointer);
	virtual void __fastcall Clear();
	virtual void __fastcall Delete(int Index);
	virtual void __fastcall Exchange(int Index1, int Index2);
	virtual bool __fastcall Find(int ID, /* out */ int &Index);
	virtual bool __fastcall FindCardinal(unsigned ID, int &Index);
	virtual int __fastcall IndexOf(int ID);
	int __fastcall IndexOfObject(void * AObject);
	virtual void __fastcall Insert(int Index, int ID);
	void __fastcall InsertObject(int Index, int ID, void * AObject);
	virtual void __fastcall Sort();
	void __fastcall FreeObjects();
	__property int Capacity = {read=GetCapacity, write=SetCapacity, nodefault};
	__property int Count = {read=FCount, nodefault};
	__property void * Objects[int Index] = {read=GetObject, write=PutObject};
	__property int Ids[int Index] = {read=Get, write=Put/*, default*/};
	__property System::Types::TDuplicates Duplicates = {read=FDuplicates, write=FDuplicates, nodefault};
	__property bool Sorted = {read=FSorted, write=SetSorted, nodefault};
	__property PIDItemList List = {read=FList};
};

#pragma pack(pop)

typedef THtLeaf *PHtLeaf;

struct DECLSPEC_DRECORD THtLeaf
{
public:
	unsigned Hash;
	System::UnicodeString Name;
	System::TObject* Value;
	THtLeaf *Left;
	THtLeaf *Right;
};


typedef TFSNode *PFSNode;

struct DECLSPEC_DRECORD TFSNode
{
public:
	void *Data;
	int Size;
	int Len;
	TFSNode *Next;
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TFastString : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	void * __fastcall AddSpace(int ASize);
	int __fastcall GetTotalLen();
	
protected:
	TFSNode First;
	TFSNode *Last;
	int TotalLen;
	int Delta;
	System::UnicodeString __fastcall GetAsString();
	
public:
	System::UnicodeString Charset;
	__fastcall TFastString(const int ADelta);
	__fastcall virtual ~TFastString();
	TFastString* __fastcall Add(const System::UnicodeString s);
	TFastString* __fastcall AddChar(System::WideChar c);
	TFastString* __fastcall Add2Char(System::WideChar c1, System::WideChar c2);
	TFastString* __fastcall AddSpaces(int SpaceCount);
	HIDESBASE void __fastcall ToString(/* out */ System::UnicodeString &s);
	void __fastcall Clear();
	void __fastcall DeletefromEnd(int ACount);
	bool __fastcall StartsWith(const System::UnicodeString s);
	bool __fastcall EndsWith(const System::UnicodeString s);
	int __fastcall PosOf(const System::UnicodeString s);
	System::WideChar __fastcall LastChar();
	__property System::UnicodeString AsString = {read=GetAsString};
	__property int TotalLength = {read=GetTotalLen, nodefault};
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TFastRawString : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	void * __fastcall AddSpace(int ASize);
	int __fastcall GetTotalLen();
	
protected:
	TFSNode First;
	TFSNode *Last;
	int TotalLen;
	int Delta;
	System::RawByteString __fastcall GetAsString();
	
public:
	__fastcall TFastRawString(const int ADelta);
	__fastcall virtual ~TFastRawString();
	TFastRawString* __fastcall Add(const System::RawByteString s);
	TFastRawString* __fastcall AddChar(char c);
	TFastRawString* __fastcall Add2Char(char c1, char c2);
	TFastRawString* __fastcall AddUTF8(const System::UnicodeString s);
	TFastRawString* __fastcall AddSpaces(int SpaceCount);
	HIDESBASE void __fastcall ToString(/* out */ System::RawByteString &s);
	void __fastcall ToUTF8String(/* out */ System::UTF8String &s);
	void __fastcall Clear();
	bool __fastcall StartsWith(const System::RawByteString s);
	int __fastcall PosOf(const System::RawByteString s);
	__property System::RawByteString AsString = {read=GetAsString};
	__property int TotalLength = {read=GetTotalLen, nodefault};
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TStringListHack : public System::Classes::TStrings
{
	typedef System::Classes::TStrings inherited;
	
public:
	System::Classes::TStringItemList FList;
	int FCount;
public:
	/* TStrings.Create */ inline __fastcall TStringListHack() : System::Classes::TStrings() { }
	/* TStrings.Destroy */ inline __fastcall virtual ~TStringListHack() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION TFastStringList : public System::Classes::TStringList
{
	typedef System::Classes::TStringList inherited;
	
private:
	System::Classes::PStringItemList __fastcall GetList();
	
public:
	bool OwnsObjects;
	virtual int __fastcall CompareStrings(const System::UnicodeString S1, const System::UnicodeString S2);
	__fastcall virtual ~TFastStringList();
	virtual bool __fastcall Find(const System::UnicodeString s, int &Index);
	bool __fastcall FindPChar(System::WideChar * p, int Len, int &Index);
	void __fastcall FreeListObjects();
	__property System::Classes::PStringItemList List = {read=GetList};
public:
	/* TStringList.Create */ inline __fastcall TFastStringList()/* overload */ : System::Classes::TStringList() { }
	/* TStringList.Create */ inline __fastcall TFastStringList(bool OwnsObjects)/* overload */ : System::Classes::TStringList(OwnsObjects) { }
	/* TStringList.Create */ inline __fastcall TFastStringList(System::WideChar QuoteChar, System::WideChar Delimiter)/* overload */ : System::Classes::TStringList(QuoteChar, Delimiter) { }
	/* TStringList.Create */ inline __fastcall TFastStringList(System::WideChar QuoteChar, System::WideChar Delimiter, System::Classes::TStringsOptions Options)/* overload */ : System::Classes::TStringList(QuoteChar, Delimiter, Options) { }
	/* TStringList.Create */ inline __fastcall TFastStringList(System::Types::TDuplicates Duplicates, bool Sorted, bool CaseSensitive)/* overload */ : System::Classes::TStringList(Duplicates, Sorted, CaseSensitive) { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtObjectList : public System::Classes::TList
{
	typedef System::Classes::TList inherited;
	
private:
	bool fOwnsObjects;
	
public:
	__fastcall virtual THtObjectList(bool AOwnsObjects);
	HIDESBASE void __fastcall Clear();
	__fastcall virtual ~THtObjectList();
	__property bool OwnsObjects = {read=fOwnsObjects, write=fOwnsObjects, nodefault};
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtPointerList : public System::Classes::TList
{
	typedef System::Classes::TList inherited;
	
public:
	/* TList.Destroy */ inline __fastcall virtual ~THtPointerList() { }
	
public:
	/* TObject.Create */ inline __fastcall THtPointerList() : System::Classes::TList() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION MethodDesc : public System::TCustomAttribute
{
	typedef System::TCustomAttribute inherited;
	
public:
	System::UnicodeString Name;
	__fastcall MethodDesc(const System::UnicodeString AName);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~MethodDesc() { }
	
};

#pragma pack(pop)

typedef System::StaticArray<THtStringTrieItem*, 256> THtStringTrieItems;

typedef THtStringTrieItems *PHtStringTrieItems;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtStringTrieItem : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	bool fOwnsObjects;
	
public:
	System::TObject* Value;
	THtStringTrieItems *Items;
	__fastcall virtual ~THtStringTrieItem();
	void __fastcall Assign(THtStringTrieItem* const Source);
public:
	/* TObject.Create */ inline __fastcall THtStringTrieItem() : System::TObject() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtStringTrie : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	THtStringTrieItem* Root;
	bool fOwnsObjects;
	
public:
	__fastcall virtual THtStringTrie(bool AOwnsObjects);
	__fastcall virtual ~THtStringTrie();
	void __fastcall Add(const System::UnicodeString Key, System::TObject* const Value);
	bool __fastcall Find(const System::UnicodeString Key, /* out */ System::TObject* &Value);
	bool __fastcall ContainsKey(const System::UnicodeString Key);
	bool __fastcall FindPChar(System::WideChar * p, int Len, /* out */ System::TObject* &Value);
	void __fastcall Assign(THtStringTrie* const Source);
};

#pragma pack(pop)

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
static const System::Int8 StringStart = System::Int8(0x1);
#define CRLF L"\r\n"
static const System::WideChar NBSP = (System::WideChar)(0xa0);
static const System::Int8 MaxKernelSize = System::Int8(0x1e);
static const int clNone = int(0x1fffffff);
extern DELPHI_PACKAGE unsigned __fastcall CalcStrCRC32(const System::UnicodeString S);
extern DELPHI_PACKAGE unsigned __fastcall CalcBytesCRC32(const System::DynamicArray<System::Byte> B);
extern DELPHI_PACKAGE System::UnicodeString __fastcall CombineUrl(const System::UnicodeString AMain, const System::UnicodeString AUrl);
extern DELPHI_PACKAGE int __fastcall HexToDec(const System::UnicodeString p_str);
extern DELPHI_PACKAGE void __fastcall FreeListObjects(System::Classes::TList* const List);
extern DELPHI_PACKAGE void __fastcall FreeStringListObjects(System::Classes::TStringList* const List);
extern DELPHI_PACKAGE bool __fastcall IsEnum(const System::UnicodeString Name, System::Typinfo::PTypeInfo TypeInfo, int &n);
extern DELPHI_PACKAGE bool __fastcall IsEnum2(const System::UnicodeString Prefix, const System::UnicodeString Name, System::Typinfo::PTypeInfo TypeInfo, /* out */ int &n);
extern DELPHI_PACKAGE bool __fastcall AnsiStartsWith(const System::UnicodeString s, const System::UnicodeString start)/* overload */;
extern DELPHI_PACKAGE bool __fastcall AnsiStartsWith(const System::RawByteString s, const System::RawByteString start)/* overload */;
extern DELPHI_PACKAGE bool __fastcall AnsiEndsWith(const System::UnicodeString s, const System::UnicodeString send);
extern DELPHI_PACKAGE int __fastcall CompCardinal(unsigned C1, unsigned C2);
extern DELPHI_PACKAGE int __fastcall FindChar(System::WideChar Find, const System::UnicodeString s, int Start = 0x1)/* overload */;
extern DELPHI_PACKAGE int __fastcall FindChar(char Find, const System::AnsiString s, int start = 0x1)/* overload */;
extern DELPHI_PACKAGE System::UnicodeString __fastcall Q_StrTok(System::UnicodeString &s, const System::UnicodeString Delimiters, bool SkipDelims = true)/* overload */;
extern DELPHI_PACKAGE System::UnicodeString __fastcall Q_StrTok(System::WideString &s, const System::UnicodeString Delimiters, bool SkipDelims = true)/* overload */;
extern DELPHI_PACKAGE double __fastcall iStrtoFloat(const System::UnicodeString s);
extern DELPHI_PACKAGE int __fastcall iStrtoInt(const System::UnicodeString s);
extern DELPHI_PACKAGE bool __fastcall StrIn(const System::UnicodeString s, const System::UnicodeString *values, const int values_High);
extern DELPHI_PACKAGE System::AnsiString __fastcall FileToStrA(const System::UnicodeString FileName);
extern DELPHI_PACKAGE System::UnicodeString __fastcall FileToStr(const System::UnicodeString FileName);
extern DELPHI_PACKAGE void __fastcall ReplaceChar(System::UnicodeString &s, System::WideChar C1, System::WideChar C2);
extern DELPHI_PACKAGE System::UnicodeString __fastcall ReplaceStr(const System::UnicodeString s, const System::UnicodeString OldPattern, const System::UnicodeString NewPattern);
extern DELPHI_PACKAGE void __fastcall StrtoFile(const System::UnicodeString s, const System::UnicodeString FileName)/* overload */;
extern DELPHI_PACKAGE void __fastcall StrtoFileA(const System::AnsiString s, const System::UnicodeString FileName)/* overload */;
extern DELPHI_PACKAGE void __fastcall StrtoFileR(const System::RawByteString s, const System::UnicodeString FileName);
extern DELPHI_PACKAGE System::UnicodeString __fastcall HTTPDecode(System::UnicodeString AStr);
extern DELPHI_PACKAGE System::TDateTime __fastcall StrtoDateFmt(const System::UnicodeString s, const System::UnicodeString format = L"dd.mm.yyyy");
extern DELPHI_PACKAGE bool __fastcall BlankString(const System::UnicodeString s)/* overload */;
extern DELPHI_PACKAGE bool __fastcall BlankString(const System::AnsiString s)/* overload */;
extern DELPHI_PACKAGE bool __fastcall BlankOrNBSP(const System::UnicodeString s);
extern DELPHI_PACKAGE System::AnsiString __fastcall Base64EncodeString(const System::AnsiString InText)/* overload */;
extern DELPHI_PACKAGE System::UnicodeString __fastcall Base64EncodeBytes(const System::DynamicArray<System::Byte> InText);
extern DELPHI_PACKAGE System::DynamicArray<System::Byte> __fastcall Base64DecodetoBytes(const System::UnicodeString InText);
extern DELPHI_PACKAGE System::UnicodeString __fastcall Base64DecodeString(const System::UnicodeString InText);
extern DELPHI_PACKAGE System::UnicodeString __fastcall Base64EncodeString(const System::UnicodeString InText)/* overload */;
extern DELPHI_PACKAGE void __fastcall Q_FillLong(unsigned Value, void * p, unsigned Count);
extern DELPHI_PACKAGE int __fastcall MathRound(const double AValue);
extern DELPHI_PACKAGE bool __fastcall Between(int AValue, int v1, int v2)/* overload */;
extern DELPHI_PACKAGE bool __fastcall Between(float AValue, float v1, float v2)/* overload */;
extern DELPHI_PACKAGE System::RawByteString __fastcall HTMLClipboardHeader(const System::RawByteString s);
extern DELPHI_PACKAGE void __fastcall CopyHTMLToClipBoard(const System::UnicodeString Text, const System::RawByteString HTML = System::RawByteString());
extern DELPHI_PACKAGE System::UnicodeString __fastcall HtEncodeUrl(const System::UnicodeString URL);
extern DELPHI_PACKAGE void __fastcall AddStr(System::UnicodeString &s, const System::UnicodeString s1, const System::UnicodeString delimiter = L",");
extern DELPHI_PACKAGE System::WideChar __fastcall CharLower(System::WideChar c);
extern DELPHI_PACKAGE System::WideChar __fastcall AnsiCharLower(System::WideChar c);
extern DELPHI_PACKAGE System::UnicodeString __fastcall SplitEmailAdress(const System::UnicodeString s, System::UnicodeString &Name, System::UnicodeString &EMail);
extern DELPHI_PACKAGE int __fastcall RW(const System::Types::TRect &R)/* overload */;
extern DELPHI_PACKAGE float __fastcall RW(const System::Types::TRectF &R)/* overload */;
extern DELPHI_PACKAGE int __fastcall RH(const System::Types::TRect &R)/* overload */;
extern DELPHI_PACKAGE float __fastcall RH(const System::Types::TRectF &R)/* overload */;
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
}	/* namespace Htutils */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTUTILS)
using namespace Htutils;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtutilsHPP
