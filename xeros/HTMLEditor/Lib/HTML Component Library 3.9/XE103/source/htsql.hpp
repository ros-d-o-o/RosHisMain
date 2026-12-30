// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htsql.pas' rev: 33.00 (Windows)

#ifndef HtsqlHPP
#define HtsqlHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <System.Classes.hpp>
#include <System.StrUtils.hpp>
#include <Data.DB.hpp>
#include <System.IniFiles.hpp>
#include <System.IOUtils.hpp>
#include <System.Generics.Collections.hpp>
#include <System.SyncObjs.hpp>
#include <htmlpars.hpp>
#include <htxml.hpp>
#include <htutils.hpp>
#include <htdictionary.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htsql
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS ETooManyFields;
class DELPHICLASS THtSQLAdapter;
class DELPHICLASS THtDesignSQLAdapter;
class DELPHICLASS THtDirectoryAdapter;
class DELPHICLASS THtSQLAdapterClassContainer;
//-- type declarations -------------------------------------------------------
typedef System::UnicodeString __fastcall (__closure *TBlobEncodeFunction)(Data::Db::TField* const F);

typedef void __fastcall (__closure *THtAdapterReadyEvent)(THtSQLAdapter* Sender, Htxml::THtXMLNode* XML, System::TObject* UserData, const System::UnicodeString LoadError);

typedef void __fastcall (__closure *THtAdapterProgressEvent)(THtSQLAdapter* Sender, Htxml::THtXMLNode* XML, int StartRow, int EndRow, System::TObject* UserData);

#pragma pack(push,4)
class PASCALIMPLEMENTATION ETooManyFields : public System::Sysutils::Exception
{
	typedef System::Sysutils::Exception inherited;
	
public:
	/* Exception.Create */ inline __fastcall ETooManyFields(const System::UnicodeString Msg) : System::Sysutils::Exception(Msg) { }
	/* Exception.CreateFmt */ inline __fastcall ETooManyFields(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High) : System::Sysutils::Exception(Msg, Args, Args_High) { }
	/* Exception.CreateRes */ inline __fastcall ETooManyFields(NativeUInt Ident)/* overload */ : System::Sysutils::Exception(Ident) { }
	/* Exception.CreateRes */ inline __fastcall ETooManyFields(System::PResStringRec ResStringRec)/* overload */ : System::Sysutils::Exception(ResStringRec) { }
	/* Exception.CreateResFmt */ inline __fastcall ETooManyFields(NativeUInt Ident, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High) { }
	/* Exception.CreateResFmt */ inline __fastcall ETooManyFields(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High) { }
	/* Exception.CreateHelp */ inline __fastcall ETooManyFields(const System::UnicodeString Msg, int AHelpContext) : System::Sysutils::Exception(Msg, AHelpContext) { }
	/* Exception.CreateFmtHelp */ inline __fastcall ETooManyFields(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High, int AHelpContext) : System::Sysutils::Exception(Msg, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall ETooManyFields(NativeUInt Ident, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall ETooManyFields(System::PResStringRec ResStringRec, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall ETooManyFields(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall ETooManyFields(NativeUInt Ident, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High, AHelpContext) { }
	/* Exception.Destroy */ inline __fastcall virtual ~ETooManyFields() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtSQLAdapter : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	TBlobEncodeFunction fBlobEncoder;
	THtAdapterProgressEvent fOnProgress;
	bool fLoading;
	bool fAddEmptyValues;
	bool FPreserveAttributeCase;
	
protected:
	Data::Db::TDataSet* fDataset;
	int LastProgressRow;
	System::Classes::TNotifyEvent fInternalOnProgress;
	Htxml::THtXMLNode* fRows;
	System::Classes::TThread* fThread;
	int LastStartRow;
	Htxml::THtXMLNode* __fastcall DatasettoXML(Data::Db::TDataSet* Dataset, int Limit = 0x0);
	void __fastcall DoProgress();
	virtual System::UnicodeString __fastcall DefaultBlobEncoder(Data::Db::TField* const F);
	
public:
	int ProgressDelta;
	Htxml::THtXMLNode* ReportContext;
	Htxml::THtXMLNode* MasterData;
	int RowLimit;
	__fastcall virtual THtSQLAdapter();
	__fastcall virtual ~THtSQLAdapter();
	virtual Data::Db::TDataSet* __fastcall CreateDataset(const System::UnicodeString SQL, const System::Variant *Params, const int Params_High, Data::Db::TDataSet* D = (Data::Db::TDataSet*)(0x0)) = 0 ;
	virtual void __fastcall DestroyDataset(Data::Db::TDataSet* D) = 0 ;
	virtual Htxml::THtXMLNode* __fastcall GetXML(const System::UnicodeString SQL, const System::Variant *Params, const int Params_High);
	void __fastcall GetXMLAsync(const System::UnicodeString SQL, const System::Variant *Params, const int Params_High, THtAdapterReadyEvent ReadyEvent, THtAdapterProgressEvent ProgressEvent = 0x0, System::TObject* const UserData = (System::TObject*)(0x0));
	virtual System::UnicodeString __fastcall Select(const System::UnicodeString SQL, const System::Variant *Params, const int Params_High);
	__property TBlobEncodeFunction BlobEncoder = {read=fBlobEncoder, write=fBlobEncoder};
	__property THtAdapterProgressEvent OnProgress = {read=fOnProgress, write=fOnProgress};
	__property bool Loading = {read=fLoading, write=fLoading, nodefault};
	__property bool AddEmptyValues = {read=fAddEmptyValues, write=fAddEmptyValues, nodefault};
	__property bool PreserveAttributeCase = {read=FPreserveAttributeCase, write=FPreserveAttributeCase, nodefault};
};


class PASCALIMPLEMENTATION THtDesignSQLAdapter : public THtSQLAdapter
{
	typedef THtSQLAdapter inherited;
	
public:
	Htmlpars::THtNode* Fields;
	virtual Htxml::THtXMLNode* __fastcall GetXML(const System::UnicodeString SQL, const System::Variant *Params, const int Params_High);
	virtual Data::Db::TDataSet* __fastcall CreateDataset(const System::UnicodeString SQL, const System::Variant *Params, const int Params_High, Data::Db::TDataSet* D = (Data::Db::TDataSet*)(0x0));
	virtual void __fastcall DestroyDataset(Data::Db::TDataSet* D);
public:
	/* THtSQLAdapter.Create */ inline __fastcall virtual THtDesignSQLAdapter() : THtSQLAdapter() { }
	/* THtSQLAdapter.Destroy */ inline __fastcall virtual ~THtDesignSQLAdapter() { }
	
};


class PASCALIMPLEMENTATION THtDirectoryAdapter : public THtSQLAdapter
{
	typedef THtSQLAdapter inherited;
	
public:
	virtual Htxml::THtXMLNode* __fastcall GetXML(const System::UnicodeString SQL, const System::Variant *Params, const int Params_High);
public:
	/* THtSQLAdapter.Create */ inline __fastcall virtual THtDirectoryAdapter() : THtSQLAdapter() { }
	/* THtSQLAdapter.Destroy */ inline __fastcall virtual ~THtDirectoryAdapter() { }
	
};


typedef System::TMetaClass* THtSQLAdapterClass;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtSQLAdapterClassContainer : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	THtSQLAdapterClass AdapterClass;
public:
	/* TObject.Create */ inline __fastcall THtSQLAdapterClassContainer() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtSQLAdapterClassContainer() { }
	
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE void __fastcall RegisterSQLAdapterClass(const System::UnicodeString Name, THtSQLAdapterClass AClass);
extern DELPHI_PACKAGE THtSQLAdapterClass __fastcall GetHtSQLAdapterClass(const System::UnicodeString Name);
}	/* namespace Htsql */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTSQL)
using namespace Htsql;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtsqlHPP
