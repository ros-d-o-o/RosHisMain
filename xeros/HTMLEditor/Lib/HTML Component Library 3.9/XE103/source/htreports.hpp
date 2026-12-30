// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htreports.pas' rev: 33.00 (Windows)

#ifndef HtreportsHPP
#define HtreportsHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <System.Math.hpp>
#include <Data.DB.hpp>
#include <System.SyncObjs.hpp>
#include <System.TypInfo.hpp>
#include <System.IniFiles.hpp>
#include <System.StrUtils.hpp>
#include <System.Types.hpp>
#include <htutils.hpp>
#include <htxml.hpp>
#include <htmlpars.hpp>
#include <htmlcss.hpp>
#include <htbarcode.hpp>
#include <htdictionary.hpp>
#include <htsql.hpp>
#include <httemplates.hpp>
#include <htscriptparse.hpp>
#include <htcanvas.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htreports
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS EHtReportException;
class DELPHICLASS THtSQLAdapterPool;
class DELPHICLASS THtReportDocument;
class DELPHICLASS TTotalRec;
class DELPHICLASS TTotalRecs;
class DELPHICLASS TTotalList;
struct TDatapacketFieldDesc;
class DELPHICLASS TDatapacketProcessor;
class DELPHICLASS TDatapacketElement;
struct THtChartLegend;
class DELPHICLASS THtChartType;
class DELPHICLASS THtChartTypePie;
class DELPHICLASS THtChartTypeBar;
class DELPHICLASS THtChartTypeMap;
class DELPHICLASS THtChartTypeLine;
class DELPHICLASS THtChartProcessor;
class DELPHICLASS TChartElement;
class DELPHICLASS THtChartTransformer;
class DELPHICLASS THtChartColors;
class DELPHICLASS THtChartSeries;
class DELPHICLASS THtChart;
class DELPHICLASS THtXMLAdapter;
//-- type declarations -------------------------------------------------------
typedef Htsql::THtSQLAdapter* __fastcall (__closure *THtCreateAdapterEvent)(const System::UnicodeString Connection);

#pragma pack(push,4)
class PASCALIMPLEMENTATION EHtReportException : public System::Sysutils::Exception
{
	typedef System::Sysutils::Exception inherited;
	
public:
	/* Exception.Create */ inline __fastcall EHtReportException(const System::UnicodeString Msg) : System::Sysutils::Exception(Msg) { }
	/* Exception.CreateFmt */ inline __fastcall EHtReportException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High) : System::Sysutils::Exception(Msg, Args, Args_High) { }
	/* Exception.CreateRes */ inline __fastcall EHtReportException(NativeUInt Ident)/* overload */ : System::Sysutils::Exception(Ident) { }
	/* Exception.CreateRes */ inline __fastcall EHtReportException(System::PResStringRec ResStringRec)/* overload */ : System::Sysutils::Exception(ResStringRec) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtReportException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtReportException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High) { }
	/* Exception.CreateHelp */ inline __fastcall EHtReportException(const System::UnicodeString Msg, int AHelpContext) : System::Sysutils::Exception(Msg, AHelpContext) { }
	/* Exception.CreateFmtHelp */ inline __fastcall EHtReportException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High, int AHelpContext) : System::Sysutils::Exception(Msg, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtReportException(NativeUInt Ident, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtReportException(System::PResStringRec ResStringRec, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtReportException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtReportException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High, AHelpContext) { }
	/* Exception.Destroy */ inline __fastcall virtual ~EHtReportException() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtSQLAdapterPool : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	System::Syncobjs::TCriticalSection* FSection;
	Htutils::THtObjectList* FList;
	THtCreateAdapterEvent fCreateAdapter;
	
public:
	System::UnicodeString Connection;
	int Created;
	__fastcall THtSQLAdapterPool(const System::UnicodeString AConnection);
	__fastcall virtual ~THtSQLAdapterPool();
	Htsql::THtSQLAdapter* __fastcall GetAdapter();
	void __fastcall ReleaseAdapter(Htsql::THtSQLAdapter* A);
	__property THtCreateAdapterEvent OnCreateAdapter = {read=fCreateAdapter, write=fCreateAdapter};
};


typedef System::UnicodeString __fastcall (*THtGetReportParamEvent)(TDatapacketProcessor* Sender, const System::UnicodeString ParamName);

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtReportDocument : public Htmlpars::THtmlNode
{
	typedef Htmlpars::THtmlNode inherited;
	
private:
	THtGetReportParamEvent fOnGetParam;
	System::UnicodeString fText;
	System::UnicodeString FName;
	
protected:
	void __fastcall OnGetScriptVar(Htscriptparse::TExVariable* const V);
	void __fastcall AddReportObject(System::TObject* O);
	void __fastcall UpdateSection(Httemplates::THtTemplate* Sender, const System::UnicodeString SectionName);
	
public:
	Htutils::THtObjectList* ReportObjects;
	System::Classes::TStringList* ReportScriptObjects;
	System::Classes::TStringList* Vars;
	Htsql::THtSQLAdapter* SQLAdapter;
	Htxml::THtXMLNode* ReportContext;
	int RowLimit;
	bool DesignerMode;
	__fastcall virtual THtReportDocument()/* overload */;
	__fastcall THtReportDocument(const System::UnicodeString AText);
	__fastcall THtReportDocument(const System::Sysutils::TFileName FileName);
	__fastcall virtual ~THtReportDocument();
	void __fastcall CalcReportObjects();
	virtual void __fastcall Parse(const System::UnicodeString html);
	void __fastcall RegisterVariable(const System::UnicodeString Name, Htxml::THtXMLNode* const V, bool FreeAfterUse = false);
	void __fastcall RegisterScriptObject(const System::UnicodeString Name, System::TObject* const AObject, bool FreeAfterUse = false);
	Htsql::THtSQLAdapter* __fastcall GetAdapter(const System::UnicodeString AdapterName);
	virtual Htmlpars::THtmlNodeClass __fastcall GetElementClass(const System::UnicodeString Tag, Htmlpars::THtmlNode* const ARoot = (Htmlpars::THtmlNode*)(0x0));
	System::UnicodeString __fastcall Render();
	System::UnicodeString __fastcall ProcessTemplate(const System::UnicodeString Template);
	void __fastcall ApplyParameters(System::Classes::TStringList* ParamList);
	__property THtGetReportParamEvent OnGetParam = {read=fOnGetParam, write=fOnGetParam};
	__property System::UnicodeString Name = {read=FName, write=FName};
};

#pragma pack(pop)

class PASCALIMPLEMENTATION TTotalRec : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	bool Incorrect;
	int ColType;
	System::Extended vMax;
	System::Extended vMin;
	System::Extended vSum;
	System::Extended vAvg;
	System::Extended vRoundSum;
	System::Inifiles::THashedStringList* List;
	__fastcall TTotalRec();
	__fastcall virtual ~TTotalRec();
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TTotalRecs : public Htutils::THtObjectList
{
	typedef Htutils::THtObjectList inherited;
	
public:
	TTotalRec* operator[](int index) { return this->Recs[index]; }
	
private:
	TTotalRec* __fastcall GetRec(int index);
	
public:
	void __fastcall SetLength(int ALength);
	__property TTotalRec* Recs[int index] = {read=GetRec/*, default*/};
public:
	/* THtObjectList.Create */ inline __fastcall virtual TTotalRecs(bool AOwnsObjects) : Htutils::THtObjectList(AOwnsObjects) { }
	/* THtObjectList.Destroy */ inline __fastcall virtual ~TTotalRecs() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TTotalList : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	TTotalRecs* GRecs;
	TTotalRecs* AllRecs;
	TTotalRecs* XRecs;
	Htxml::THtXMLNode* Fields;
	Htxml::THtXMLNode* Rows;
	Htxml::THtXMLNode* TotalNode;
	Htxml::THtXMLNode* Meta;
	int Count;
	int AllCount;
	System::Classes::TStringList* LGroupCols;
	bool HasTotals;
	bool FirstRow;
	TDatapacketProcessor* DP;
	void __fastcall Clear(TTotalRecs* Recs);
	System::UnicodeString __fastcall GetGroupValue(int irow);
	int __fastcall InsertTotals(int index, const System::UnicodeString TotalType = System::UnicodeString(), const System::UnicodeString RowType = System::UnicodeString());
	void __fastcall Prepare(Htxml::THtXMLNode* AFields, Htxml::THtXMLNode* ARows, Htxml::THtXMLNode* AMeta, System::Classes::TStringList* AGroupCols);
	void __fastcall ProcessRow(int irow);
	
public:
	__fastcall TTotalList(TDatapacketProcessor* const ADP);
	__fastcall virtual ~TTotalList();
	void __fastcall Calculate(Htxml::THtXMLNode* AFields, Htxml::THtXMLNode* ARows, Htxml::THtXMLNode* AMeta, Htxml::THtXMLNode* ATotalNode, System::Classes::TStringList* AGroupCols, bool HeaderTotals = false);
	System::Extended __fastcall TotalValue(int FieldIndex, const System::UnicodeString TotalType);
	System::UnicodeString __fastcall TotalStringValue(int FieldIndex, const System::UnicodeString TotalType);
	System::Extended __fastcall Totals(const System::UnicodeString FieldName, const System::UnicodeString TotalType);
};

#pragma pack(pop)

typedef Htxml::THtXMLNode* __fastcall (__closure *TXSU)(const System::UnicodeString Database, const System::UnicodeString SQL, System::Classes::TStringList* Params/* = (System::Classes::TStringList*)(0x0)*/);

struct DECLSPEC_DRECORD TDatapacketFieldDesc
{
public:
	System::UnicodeString Name;
	System::UnicodeString Path;
	bool HasPrecision;
	int Precision;
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TDatapacketProcessor : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<TDatapacketFieldDesc> _TDatapacketProcessor__1;
	
	
private:
	System::Classes::TStringList* LGroupCols;
	System::UnicodeString LastGroupValue;
	Htxml::THtXMLNode* SQLPacket;
	Htxml::THtXMLNode* GroupData;
	Htxml::THtXMLNode* fScriptVarsNode;
	System::StaticArray<int, 513> RowSpans;
	Htsql::THtSQLAdapter* Adapter;
	_TDatapacketProcessor__1 FieldDesc;
	bool Minimize;
	System::UnicodeString __fastcall GenerateHeader();
	System::UnicodeString __fastcall ProcessTemplate(Htxml::THtXMLNode* const F, const System::UnicodeString Template, const System::UnicodeString Value, const System::UnicodeString FieldName, Htxml::THtXMLNode* Row, const System::UnicodeString Detail, const System::UnicodeString CellAttributes);
	System::UnicodeString __fastcall GetGroupValue(Htxml::THtXMLNode* Row);
	System::UnicodeString __fastcall CreateGroupRow(Htxml::THtXMLNode* Row);
	void __fastcall TransformRowset(int RangeStart, int RangeEnd);
	void __fastcall CrossRowset(const System::UnicodeString CrossField);
	void __fastcall CreateRows();
	void __fastcall ProcessCalculatedFields();
	void __fastcall OnGetScriptVar(Htscriptparse::TExVariable* const V);
	System::UnicodeString __fastcall CalcCellExpression(const System::UnicodeString AExpression, Htxml::THtXMLNode* const Row);
	void __fastcall ProcessMaxCount(int MaxCount);
	void __fastcall ProcessTransform();
	void __fastcall PrepareFieldDesc();
	THtReportDocument* __fastcall GetReport();
	
public:
	Htxml::THtXMLNode* Packet;
	Htxml::THtXMLNode* Rows;
	Htxml::THtXMLNode* Meta;
	Htxml::THtXMLNode* Fields;
	TDatapacketProcessor* Master;
	Htutils::THtObjectList* DetailPackets;
	Htxml::THtXMLNode* CurrentRow;
	Htxml::THtXMLNode* CurrentField;
	Htmlpars::THtmlNode* Document;
	bool NoHeader;
	int RowNum;
	Httemplates::THtTemplate* TableTemplate;
	Httemplates::THtTemplate* RowTemplate;
	Httemplates::THtTemplate* GroupRowTemplate;
	Httemplates::THtTemplate* GroupTotalsTemplate;
	TTotalList* Totals;
	__fastcall virtual ~TDatapacketProcessor();
	void __fastcall Parse(Htmlpars::THtmlNode* const APacket, const System::UnicodeString html);
	System::UnicodeString __fastcall GenerateHTML();
	System::UnicodeString __fastcall FieldValue(Htxml::THtXMLNode* const R, int FieldIndex);
	System::UnicodeString __fastcall ProcessRow(Htxml::THtXMLNode* Row, System::UnicodeString &rowattr, const System::UnicodeString detail);
	void __fastcall ProcessTotals();
	System::UnicodeString __fastcall ParseTableTemplate(const System::UnicodeString table, const System::UnicodeString attrs, const System::UnicodeString header, const System::UnicodeString footer);
	System::UnicodeString __fastcall ParseRowTemplate(const System::UnicodeString Row, Htxml::THtXMLNode* RN, const System::UnicodeString tableattr, const System::UnicodeString rowattr, const System::UnicodeString detail, bool IsGroup, bool IsTotals);
	Httemplates::THtTemplate* __fastcall NodetoTemplate(Htxml::THtXMLNode* const XN, const System::UnicodeString Default, const System::UnicodeString CStart, const System::UnicodeString CEnd);
	__property THtReportDocument* Report = {read=GetReport};
public:
	/* TObject.Create */ inline __fastcall TDatapacketProcessor() : System::TObject() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TDatapacketElement : public Htmlpars::THtmlNode
{
	typedef Htmlpars::THtmlNode inherited;
	
public:
	TDatapacketProcessor* Processor;
	bool Processed;
	virtual void __fastcall CreateTable();
	void __fastcall Process();
	virtual void __fastcall FastInnerHTML(Htutils::TFastString* const FS);
public:
	/* THtmlNode.Create */ inline __fastcall virtual TDatapacketElement()/* overload */ : Htmlpars::THtmlNode() { }
	/* THtmlNode.Create */ inline __fastcall TDatapacketElement(const System::UnicodeString ATag)/* overload */ : Htmlpars::THtmlNode(ATag) { }
	
public:
	/* THtNode.Destroy */ inline __fastcall virtual ~TDatapacketElement() { }
	
};

#pragma pack(pop)

enum DECLSPEC_DENUM TLegendPosition : unsigned char { lpNone, lpLeft, lpRight, lpTop, lpBottom };

struct DECLSPEC_DRECORD THtChartLegend
{
public:
	TLegendPosition Position;
	System::Types::TRectF R;
	int Cols;
	int Lines;
	int Count;
	int ItemWidth;
	int ItemHeight;
	int ValueWidth;
	bool Visible;
	void __fastcall CalcLegendRect(Htxml::THtXMLNode* const Chart, System::Types::TRectF &SR, int ACount, int AItemWidth, int AItemHeight, Htmlcss::TCSSDirection Direction);
};


typedef System::TMetaClass* CHtChartType;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtChartType : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	__classmethod void __fastcall RegisterChartType(const System::UnicodeString Name, CHtChartType ChartTypeClass, const System::UnicodeString ATitle = System::UnicodeString());
	__fastcall virtual THtChartType();
	__classmethod virtual bool __fastcall ShowLegend(THtChartProcessor* const Chart);
	__classmethod virtual void __fastcall CalcLegend(THtChartProcessor* const Chart, Htxml::THtXMLNode* const Series);
	virtual void __fastcall Process(THtChartProcessor* const Chart, Htxml::THtXMLNode* const Series, Htxml::THtXMLNode* const Data, const System::UnicodeString xfield, const System::UnicodeString yfield, const System::UnicodeString stackfield, Htcanvas::THtSVGWriter* SVG, const System::Types::TRectF &R) = 0 ;
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtChartType() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtChartTypePie : public THtChartType
{
	typedef THtChartType inherited;
	
public:
	__classmethod virtual bool __fastcall ShowLegend(THtChartProcessor* const Chart);
	virtual void __fastcall Process(THtChartProcessor* const Chart, Htxml::THtXMLNode* const Series, Htxml::THtXMLNode* const Data, const System::UnicodeString xfield, const System::UnicodeString yfield, const System::UnicodeString stackfield, Htcanvas::THtSVGWriter* SVG, const System::Types::TRectF &R);
public:
	/* THtChartType.Create */ inline __fastcall virtual THtChartTypePie() : THtChartType() { }
	
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtChartTypePie() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtChartTypeBar : public THtChartType
{
	typedef THtChartType inherited;
	
protected:
	System::UnicodeString errorfield;
	System::UnicodeString q1field;
	System::UnicodeString q2field;
	System::UnicodeString q3field;
	System::UnicodeString qminfield;
	System::UnicodeString qmaxfield;
	System::UnicodeString pathstyle;
	float xstep;
	float xscale;
	float ystep;
	float yscale;
	float ytop;
	float ybottom;
	float y3d;
	float bmargin;
	int percent3d;
	virtual void __fastcall DrawError(const float x, const float y, const float v);
	virtual void __fastcall DrawBoxPlot(int row, const float x, const float bottomy, unsigned color, const System::UnicodeString IdValue = System::UnicodeString());
	virtual void __fastcall DrawBar(float x, float y, float v1, float v2, const unsigned color, const System::UnicodeString StackValue = System::UnicodeString(), const System::UnicodeString IdValue = System::UnicodeString());
	float __fastcall ScaleValue(const float V);
	float __fastcall ValuetoY(const float V);
	
public:
	bool Vertical;
	bool BoxPlot;
	bool SidebySide;
	Htcanvas::THtSVGWriter* SVG;
	THtChartProcessor* Chart;
	virtual void __fastcall Process(THtChartProcessor* const AChart, Htxml::THtXMLNode* const Series, Htxml::THtXMLNode* const Data, const System::UnicodeString xfield, const System::UnicodeString yfield, const System::UnicodeString stackfield, Htcanvas::THtSVGWriter* ASVG, const System::Types::TRectF &R);
public:
	/* THtChartType.Create */ inline __fastcall virtual THtChartTypeBar() : THtChartType() { }
	
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtChartTypeBar() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtChartTypeMap : public THtChartType
{
	typedef THtChartType inherited;
	
public:
	__classmethod virtual bool __fastcall ShowLegend(THtChartProcessor* const Chart);
	__classmethod virtual void __fastcall CalcLegend(THtChartProcessor* const Chart, Htxml::THtXMLNode* const Series);
	virtual void __fastcall Process(THtChartProcessor* const Chart, Htxml::THtXMLNode* const Series, Htxml::THtXMLNode* const Data, const System::UnicodeString xfield, const System::UnicodeString yfield, const System::UnicodeString stackfield, Htcanvas::THtSVGWriter* SVG, const System::Types::TRectF &R);
public:
	/* THtChartType.Create */ inline __fastcall virtual THtChartTypeMap() : THtChartType() { }
	
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtChartTypeMap() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtChartTypeLine : public THtChartType
{
	typedef THtChartType inherited;
	
protected:
	System::UnicodeString zfield;
	
public:
	virtual void __fastcall Process(THtChartProcessor* const Chart, Htxml::THtXMLNode* const Series, Htxml::THtXMLNode* const Data, const System::UnicodeString xfield, const System::UnicodeString yfield, const System::UnicodeString stackfield, Htcanvas::THtSVGWriter* SVG, const System::Types::TRectF &R);
public:
	/* THtChartType.Create */ inline __fastcall virtual THtChartTypeLine() : THtChartType() { }
	
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtChartTypeLine() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtChartProcessor : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<unsigned> _THtChartProcessor__1;
	
	
private:
	Htxml::THtXMLNode* SQLPacket;
	Htsql::THtSQLAdapter* Adapter;
	int SeriesCount;
	int SeriesIndex;
	int fDefIds;
	float minx;
	float maxx;
	float miny;
	float maxy;
	System::Types::TRectF DefaultChartRect;
	bool RowsPresent;
	void __fastcall CreateRows();
	void __fastcall PrepareColors(int step = 0xa);
	System::UnicodeString __fastcall CreateLegend(Htxml::THtXMLNode* const SR, System::Classes::TStringList* L = (System::Classes::TStringList*)(0x0));
	unsigned __fastcall cl(int i);
	void __fastcall PrepareStack(System::Classes::TStringList* &XList, Htxml::THtXMLNode* const SR, bool SidebySide = false);
	double __fastcall Value(int i, const System::UnicodeString Field);
	int __fastcall CalcLegendWidth(Htxml::THtXMLNode* const SR, System::Classes::TStringList* L = (System::Classes::TStringList*)(0x0));
	System::UnicodeString __fastcall svalue(int i, const System::UnicodeString Field);
	void __fastcall ScriptSortStringList(System::Classes::TStringList* const List, Htscriptparse::TScriptExpression* const SE);
	void __fastcall XMark(Htcanvas::THtSVGWriter* const SVG, bool Vertical, int Index, const float xstep, const float xscale, const float y3d, const float xx, int xmarksstep, const System::UnicodeString XValue, const System::UnicodeString ts);
	void __fastcall DrawAxes(bool Vertical, const float xstep, const float xscale, const float ystep, const float yscale, const float y3d, const float xtop, const float xbottom, const float ytop, const float ybottom, int xcount, bool XIsNumeric, bool XReverse, bool YReverse, Htcanvas::THtSVGWriter* SVG);
	void __fastcall CheckMaxCount(System::UnicodeString &XField, System::UnicodeString &YField, int MaxCount, System::Classes::TStringList* const XList, System::Classes::TStringList* const StackList, const System::UnicodeString StackField, bool SidebySide);
	void __fastcall SortXList(System::Classes::TStringList* const List);
	void __fastcall SortRows(const System::UnicodeString SortExpression);
	void __fastcall AddXList(System::TObject* const UserData, System::TObject* const Value);
	void __fastcall GetMinMax(const System::UnicodeString Field, float &minvalue, float &maxvalue);
	
protected:
	Htxml::THtXMLNode* fScriptVarsNode;
	System::UnicodeString xfield;
	System::UnicodeString yfield;
	System::UnicodeString stackfield;
	System::UnicodeString hintfield;
	System::UnicodeString zfield;
	_THtChartProcessor__1 ccolors;
	void __fastcall OnGetScriptVar(Htscriptparse::TExVariable* const V);
	System::UnicodeString __fastcall ValueMark(const float x, const float y, const float value, const System::UnicodeString TextAnchor);
	int __fastcall DefID();
	
public:
	Htmlpars::THtNode* Element;
	Htmlpars::THtNode* Document;
	Htxml::THtXMLNode* Packet;
	Htxml::THtXMLNode* Rows;
	Htxml::THtXMLNode* Series;
	int Width;
	int Height;
	unsigned GridColor;
	Htmlcss::TCSSDirection Direction;
	System::UnicodeString ValueFormat;
	THtChartLegend Legend;
	System::Classes::TStringList* StackList;
	System::Types::TRectF AxesRect;
	bool IsActive;
	bool IsSidebySide;
	bool Is3d;
	System::Classes::TStringList* StackFilterList;
	__fastcall virtual ~THtChartProcessor();
	void __fastcall Parse(Htmlpars::THtNode* const APacket, const System::UnicodeString html);
	System::UnicodeString __fastcall GenerateHTML();
	void __fastcall GetYScale(Htxml::THtXMLNode* const SR, /* out */ float &ytop, /* out */ float &ybottom, /* out */ float &ystep);
	void __fastcall GetXScale(Htxml::THtXMLNode* const SR, /* out */ float &xtop, /* out */ float &xbottom, /* out */ float &xstep);
	bool __fastcall FilterRecord(const System::UnicodeString AStackValue);
public:
	/* TObject.Create */ inline __fastcall THtChartProcessor() : System::TObject() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TChartElement : public Htmlpars::THtmlNode
{
	typedef Htmlpars::THtmlNode inherited;
	
public:
	THtChartProcessor* Processor;
	bool Processed;
	virtual void __fastcall CreateChart();
	virtual void __fastcall FastInnerHTML(Htutils::TFastString* const FS);
public:
	/* THtmlNode.Create */ inline __fastcall virtual TChartElement()/* overload */ : Htmlpars::THtmlNode() { }
	/* THtmlNode.Create */ inline __fastcall TChartElement(const System::UnicodeString ATag)/* overload */ : Htmlpars::THtmlNode(ATag) { }
	
public:
	/* THtNode.Destroy */ inline __fastcall virtual ~TChartElement() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtChartTransformer : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	__classmethod void __fastcall UpdateChart(Htmlcss::TStyledHTMLNode* SVGElement, Htxml::THtXMLNode* ChartNode);
	__classmethod Htxml::THtXMLNode* __fastcall LoadChartfromSVG(Htmlpars::THtNode* Sender, /* out */ Htmlcss::TStyledHTMLNode* &SVGElement);
	
public:
	__classmethod void __fastcall SetType(Htmlpars::THtmlNode* Sender, const System::UnicodeString ChartType);
	__classmethod void __fastcall ToggleMarks(Htmlpars::THtNode* Sender);
	__classmethod void __fastcall Toggle3d(Htmlpars::THtmlNode* Sender);
	__classmethod void __fastcall ToggleSidebySide(Htmlpars::THtmlNode* Sender);
	__classmethod void __fastcall ToggleStack(Htmlpars::THtmlNode* Sender);
	__classmethod void __fastcall ToggleLegend(Htmlpars::THtmlNode* Sender, const System::UnicodeString AStackValue);
	__classmethod void __fastcall Resize(Htmlcss::TStyledHTMLNode* Sender);
	__classmethod void __fastcall SetLegendPos(Htmlpars::THtmlNode* Sender, const System::UnicodeString APos);
public:
	/* TObject.Create */ inline __fastcall THtChartTransformer() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtChartTransformer() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtChartColors : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	int __fastcall GetHueStep();
	int __fastcall GetSaturationStep();
	System::UnicodeString __fastcall GetStart();
	void __fastcall SetHueStep(const int Value);
	void __fastcall SetSaturationStep(const int Value);
	void __fastcall SetStart(const System::UnicodeString Value);
	
protected:
	THtChart* Chart;
	Htxml::THtXMLNode* Node;
	__fastcall THtChartColors(THtChart* const AChart);
	
public:
	__property System::UnicodeString Start = {read=GetStart, write=SetStart};
	__property int HueStep = {read=GetHueStep, write=SetHueStep, nodefault};
	__property int SaturationStep = {read=GetSaturationStep, write=SetSaturationStep, nodefault};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtChartColors() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtChartSeries : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	int __fastcall GetDonut();
	void __fastcall SetDonut(const int Value);
	int __fastcall GetPercent3d();
	void __fastcall SetPercent3d(const int Value);
	
protected:
	THtChart* Chart;
	int Index;
	System::UnicodeString sType;
	Htxml::THtXMLNode* Node;
	System::UnicodeString XField;
	System::UnicodeString YField;
	__fastcall THtChartSeries(THtChart* const AChart, const System::UnicodeString AName, int AIndex, const System::UnicodeString AType);
	
public:
	THtChartSeries* __fastcall AddStringFloat(const System::UnicodeString *XValues, const int XValues_High, const double *YValues, const int YValues_High);
	THtChartSeries* __fastcall AddFloatFloat(const double *XValues, const int XValues_High, const double *YValues, const int YValues_High);
	__property int Donut = {read=GetDonut, write=SetDonut, nodefault};
	__property int Percent3d = {read=GetPercent3d, write=SetPercent3d, nodefault};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtChartSeries() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtChart : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	float __fastcall GetHeight();
	float __fastcall GetWidth();
	void __fastcall SetHeight(const float Value);
	void __fastcall SetWidth(const float Value);
	THtChartColors* __fastcall GetChartColors();
	
protected:
	Htxml::THtXMLNode* CN;
	Htxml::THtXMLNode* Data;
	Htxml::THtXMLNode* SeriesNode;
	THtChartColors* fChartColors;
	Htutils::THtObjectList* fSeries;
	
public:
	__fastcall THtChart(const float AWidth, const float AHeight);
	__fastcall virtual ~THtChart();
	THtChartSeries* __fastcall AddSeries(const System::UnicodeString Name, const System::UnicodeString SeriesType);
	System::UnicodeString __fastcall Render();
	__property float Width = {read=GetWidth, write=SetWidth};
	__property float Height = {read=GetHeight, write=SetHeight};
	__property THtChartColors* Colors = {read=GetChartColors};
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtXMLAdapter : public Htsql::THtSQLAdapter
{
	typedef Htsql::THtSQLAdapter inherited;
	
public:
	THtReportDocument* Report;
	__fastcall virtual THtXMLAdapter();
	virtual Htxml::THtXMLNode* __fastcall GetXML(const System::UnicodeString SQL, const System::Variant *Params, const int Params_High);
public:
	/* THtSQLAdapter.Destroy */ inline __fastcall virtual ~THtXMLAdapter() { }
	
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE Htsql::THtSQLAdapter* HtSQLAdapter;
#define HtDefaultFloatFormat L"# ### ### ##0.##"
extern DELPHI_PACKAGE System::UnicodeString __fastcall HtReportDefaultStyle(void);
extern DELPHI_PACKAGE System::UnicodeString __fastcall RunHtReport(const System::UnicodeString Report, const System::UnicodeString Params);
}	/* namespace Htreports */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTREPORTS)
using namespace Htreports;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtreportsHPP
