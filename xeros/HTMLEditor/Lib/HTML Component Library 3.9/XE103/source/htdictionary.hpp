// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htdictionary.pas' rev: 33.00 (Windows)

#ifndef HtdictionaryHPP
#define HtdictionaryHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <htutils.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htdictionary
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TShaIntegerBox;
struct TShaObjectDictionaryItem;
struct THtPointerDictionaryItem;
class DELPHICLASS THtIdObjectDictionary;
class DELPHICLASS THtIdPointerDictionary;
class DELPHICLASS THtNameObjectPair;
class DELPHICLASS THtObjectDictionary;
class DELPHICLASS THtPointerDictionary;
class DELPHICLASS THtStringList;
class DELPHICLASS THtSingleRec;
class DELPHICLASS THtSingleList;
//-- type declarations -------------------------------------------------------
typedef System::DynamicArray<int> TShaIntegerBoxItems;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TShaIntegerBox : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	TShaIntegerBoxItems FItems;
	int FCount;
	int FMaxCount;
	int FLast;
	int FCode;
	bool FShakes;
	
public:
	__fastcall TShaIntegerBox(int Capacity, bool ShakesIds);
	void __fastcall Clear(int Capacity = 0x0);
	void __fastcall SetCapacity(int Capacity);
	int __fastcall Find(int Id);
	int __fastcall Add(int Id);
	void __fastcall Remove(int Id);
	int __fastcall GetNext(int &AFromIndex);
	__property int Count = {read=FCount, nodefault};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~TShaIntegerBox() { }
	
};

#pragma pack(pop)

struct DECLSPEC_DRECORD TShaObjectDictionaryItem
{
public:
	int Key;
	System::TObject* Obj;
};


typedef TShaObjectDictionaryItem *PShaObjectDictionaryItem;

typedef System::DynamicArray<TShaObjectDictionaryItem> TShaObjectDictionaryItems;

struct DECLSPEC_DRECORD THtPointerDictionaryItem
{
public:
	int Key;
	void *Obj;
};


typedef THtPointerDictionaryItem *PHtPointerDictionaryItem;

typedef System::DynamicArray<THtPointerDictionaryItem> THtPointerDictionaryItems;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtIdObjectDictionary : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	TShaObjectDictionaryItems FItems;
	int FCount;
	int FMaxCount;
	int FLast;
	int FCode;
	bool FShakes;
	bool FOwns;
	
protected:
	__property TShaObjectDictionaryItems Items = {read=FItems};
	int __fastcall InternalFind(int Id);
	
public:
	__fastcall THtIdObjectDictionary(int Capacity, bool OwnsObjects, bool ShakesIds);
	__fastcall virtual ~THtIdObjectDictionary();
	void __fastcall Clear(int Capacity = 0x0);
	void __fastcall SetCapacity(int Capacity);
	int __fastcall Add(int Id, System::TObject* const AObject);
	void __fastcall Put(int Id, System::TObject* const AObject);
	System::TObject* __fastcall Extract(int Id);
	void __fastcall Remove(int Id);
	System::TObject* __fastcall Get(int Id);
	System::TObject* __fastcall GetNext(int &AFromIndex);
	bool __fastcall ContainsKey(int Key);
	__property System::TObject* Objects[int Id] = {read=Get, write=Put};
	__property int Count = {read=FCount, nodefault};
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtIdPointerDictionary : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	THtPointerDictionaryItems FItems;
	int FCount;
	int FMaxCount;
	int FLast;
	int FCode;
	bool FShakes;
	
protected:
	__property THtPointerDictionaryItems Items = {read=FItems};
	int __fastcall InternalFind(int Id);
	
public:
	__fastcall THtIdPointerDictionary(int Capacity, bool ShakesIds);
	void __fastcall Clear(int Capacity = 0x0);
	void __fastcall SetCapacity(int Capacity);
	int __fastcall Add(int Id, const void * AValue);
	void __fastcall Put(int Id, const void * AValue);
	void * __fastcall Extract(int Id);
	void __fastcall Remove(int Id);
	void * __fastcall Get(int Id);
	void * __fastcall GetNext(int &AFromIndex);
	bool __fastcall ContainsKey(int Key);
	__property void * Objects[int Id] = {read=Get, write=Put};
	__property int Count = {read=FCount, nodefault};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtIdPointerDictionary() { }
	
};

#pragma pack(pop)

typedef int __fastcall (*THtStringHashFunc)(const System::UnicodeString Name);

typedef void __fastcall (__closure *THtTraverseProc)(System::TObject* const UserData, System::TObject* const Value);

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtNameObjectPair : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString Name;
	System::TObject* Value;
	__fastcall THtNameObjectPair(const System::UnicodeString AName, System::TObject* const AValue);
	__classmethod int __fastcall NameOffset();
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtNameObjectPair() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtObjectDictionary : public THtIdObjectDictionary
{
	typedef THtIdObjectDictionary inherited;
	
private:
	THtStringHashFunc FHash;
	int FNameOfs;
	
protected:
	int __fastcall FindHashed(int HashCode, const System::UnicodeString Name);
	int __fastcall AddHashed(int HashCode, const System::UnicodeString Name, System::TObject* const AObject);
	void __fastcall PutHashed(int HashCode, const System::UnicodeString Name, System::TObject* const AObject);
	System::TObject* __fastcall ExtractHashed(int HashCode, const System::UnicodeString Name);
	void __fastcall RemoveHashed(int HashCode, const System::UnicodeString Name);
	void * __fastcall GetHashed(int HashCode, const System::UnicodeString Name);
	HIDESBASE void __fastcall Put(const System::UnicodeString Name, System::TObject* const AObject);
	HIDESBASE System::TObject* __fastcall Get(const System::UnicodeString Name);
	
public:
	__fastcall THtObjectDictionary(int Capacity, bool OwnsObjects, int NameOffset, THtStringHashFunc HashFunc);
	bool __fastcall Find(const System::UnicodeString Name, /* out */ System::TObject* &Value);
	HIDESBASE int __fastcall Add(const System::UnicodeString Name, System::TObject* const AObject);
	System::TObject* __fastcall AddObject(System::TObject* const AObject);
	HIDESBASE System::TObject* __fastcall Extract(const System::UnicodeString Name);
	HIDESBASE void __fastcall Remove(const System::UnicodeString Name);
	HIDESBASE bool __fastcall ContainsKey(const System::UnicodeString Name);
	void __fastcall Traverse(System::TObject* const UserData, THtTraverseProc TraverseProc);
	__property System::TObject* Objects[const System::UnicodeString Name] = {read=Get, write=Put};
public:
	/* THtIdObjectDictionary.Destroy */ inline __fastcall virtual ~THtObjectDictionary() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtPointerDictionary : public THtIdPointerDictionary
{
	typedef THtIdPointerDictionary inherited;
	
private:
	THtStringHashFunc FHash;
	int FNameOfs;
	
protected:
	int __fastcall FindHashed(int HashCode, const System::UnicodeString Name);
	int __fastcall AddHashed(int HashCode, const System::UnicodeString Name, const void * AValue);
	void __fastcall PutHashed(int HashCode, const System::UnicodeString Name, const void * AValue);
	void * __fastcall ExtractHashed(int HashCode, const System::UnicodeString Name);
	void __fastcall RemoveHashed(int HashCode, const System::UnicodeString Name);
	void * __fastcall GetHashed(int HashCode, const System::UnicodeString Name);
	HIDESBASE void __fastcall Put(const System::UnicodeString Name, const void * AValue);
	HIDESBASE void * __fastcall Get(const System::UnicodeString Name);
	
public:
	__fastcall THtPointerDictionary(int Capacity, int NameOffset, THtStringHashFunc HashFunc);
	bool __fastcall Find(const System::UnicodeString Name, /* out */ void * &Value);
	HIDESBASE int __fastcall Add(const System::UnicodeString Name, const void * AValue);
	void * __fastcall AddPointer(const void * AValue);
	HIDESBASE void * __fastcall Extract(const System::UnicodeString Name);
	HIDESBASE void __fastcall Remove(const System::UnicodeString Name);
	HIDESBASE bool __fastcall ContainsKey(const System::UnicodeString Name);
	void __fastcall Traverse(const void * UserData, THtTraverseProc TraverseProc);
	__property void * Pointers[const System::UnicodeString Name] = {read=Get, write=Put};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtPointerDictionary() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtStringList : public THtObjectDictionary
{
	typedef THtObjectDictionary inherited;
	
private:
	System::TObject* __fastcall GetObject(const System::UnicodeString Name);
	
public:
	__fastcall THtStringList()/* overload */;
	HIDESBASE void __fastcall Add(const System::UnicodeString Name, System::TObject* const AObject = (System::TObject*)(0x0))/* overload */;
	void __fastcall AddKey(const System::UnicodeString Name);
	bool __fastcall HasKey(const System::UnicodeString Name);
	__property System::TObject* Values[const System::UnicodeString Name] = {read=GetObject};
public:
	/* THtIdObjectDictionary.Destroy */ inline __fastcall virtual ~THtStringList() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtSingleRec : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString Name;
	float Value;
public:
	/* TObject.Create */ inline __fastcall THtSingleRec() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtSingleRec() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtSingleList : public THtObjectDictionary
{
	typedef THtObjectDictionary inherited;
	
public:
	__fastcall THtSingleList()/* overload */;
	float __fastcall GetWidth(const System::UnicodeString s);
	void __fastcall AddWidth(const System::UnicodeString s, const float w);
public:
	/* THtIdObjectDictionary.Destroy */ inline __fastcall virtual ~THtSingleList() { }
	
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE int __fastcall HtClassFieldOffset(void * p);
extern DELPHI_PACKAGE int __fastcall ShaPerfectHashAsm(const System::UnicodeString Name);
extern DELPHI_PACKAGE int __fastcall ShaPerfectHash(const System::UnicodeString Name);
extern DELPHI_PACKAGE int __fastcall JenkinsHash(const System::UnicodeString Name);
extern DELPHI_PACKAGE int __fastcall RSHash(const System::UnicodeString Name);
}	/* namespace Htdictionary */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTDICTIONARY)
using namespace Htdictionary;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtdictionaryHPP
