// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'fmx.fhttables.pas' rev: 33.00 (Windows)

#ifndef Fmx_FhttablesHPP
#define Fmx_FhttablesHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.Types.hpp>
#include <FMX.Types.hpp>
#include <System.Generics.Defaults.hpp>
#include <System.Generics.Collections.hpp>
#include <System.RTLConsts.hpp>
#include <FMX.Graphics.hpp>
#include <fmx.fhtmldraw.hpp>
#include <fmx.fhtmlgraph.hpp>
#include <htutils.hpp>
#include <htmlcss.hpp>
#include <htmlpars.hpp>

//-- user supplied -----------------------------------------------------------

namespace Fmx
{
namespace Fhttables
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TTableRow;
struct TTableColumn;
class DELPHICLASS TTableColumns;
class DELPHICLASS TTableElement;
class DELPHICLASS TTableCell;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM TTableFlag : unsigned char { tfHasColspans, tfHasRowspans, tfHasAutoColumns, tfNeedPrepare };

typedef System::Set<TTableFlag, TTableFlag::tfHasColspans, TTableFlag::tfNeedPrepare> TTableFlags;

class PASCALIMPLEMENTATION DECLSPEC_DRTTI TTableRow : public Fmx::Fhtmldraw::TElement
{
	typedef Fmx::Fhtmldraw::TElement inherited;
	
	
private:
	typedef System::DynamicArray<float> _TTableRow__1;
	
	
private:
	float __fastcall GetSpanHeight(int ARowSpan);
	void __fastcall SetSpanHeight(int ARowSpan, const float Value);
	
protected:
	_TTableRow__1 FSpanHeights;
	bool __fastcall AllowVSizing(const float X, const float Y);
	virtual bool __fastcall InternalHitTest(const float X, const float Y, const float RL, const float RT, bool SelfOnly = false, bool Outside = false);
	
public:
	int Row;
	TTableElement* Table;
	__fastcall virtual TTableRow()/* overload */;
	virtual bool __fastcall InView();
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	void __fastcall UpdateHeight(const float NewHeight);
	void __fastcall MoveCell(int Index, int NewIndex);
	TTableCell* __fastcall Cells(int Index);
	virtual bool __fastcall CalcLayout();
	virtual void __fastcall DrawInnerElements(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	virtual bool __fastcall MouseMove(int X, int Y, System::Classes::TShiftState State, int ZIndex, bool Outside);
	virtual void __fastcall BeginSizing(bool Horizontal, bool Vertical, const float X = 0.000000E+00f, const float Y = 0.000000E+00f);
	int __fastcall MaxRowSpan();
	float __fastcall MaxSpanHeight();
	__property float SpanHeight[int ARowSpan] = {read=GetSpanHeight, write=SetSpanHeight};
public:
	/* TElement.Destroy */ inline __fastcall virtual ~TTableRow() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TTableRow(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TElement(ATag) { }
	
};


enum DECLSPEC_DENUM TColumnFlag : unsigned char { cfAuto, cfPercent, cfFixed, cfEmpty };

typedef System::Set<TColumnFlag, TColumnFlag::cfAuto, TColumnFlag::cfEmpty> TColumnFlags;

struct DECLSPEC_DRECORD TTableColumn
{
	
private:
	typedef System::DynamicArray<float> _TTableColumn__1;
	
	typedef System::DynamicArray<bool> _TTableColumn__2;
	
	
private:
	_TTableColumn__1 fSpanContentWidths;
	_TTableColumn__1 fSpanMinWidths;
	_TTableColumn__1 fSpanWidths;
	_TTableColumn__2 fFixedSpanWidth;
	TColumnFlags fFlag;
	float __fastcall GetSpanContentWidth(int Span);
	void __fastcall SetSpanContentWidth(int Span, const float Value);
	bool __fastcall GetFixedSpanWidth(int Span);
	void __fastcall SetFixedSpanWidth(int Span, const bool Value);
	float __fastcall GetPixels();
	float __fastcall GetMinSpanWidth(int Span);
	void __fastcall SetMinSpanWidth(int Span, const float Value);
	float __fastcall GetMaxPixels();
	float __fastcall GetSpanWidth(int Span);
	void __fastcall SetSpanWidth(int Span, const float Value);
	
public:
	float MinWidth;
	float MaxWidth;
	float MaxContentWidth;
	float DefaultPixels;
	Htmlcss::TMeasureUnit DefaultUnit;
	bool Auto;
	Htmlcss::TMeasure Width;
	Fmx::Fhtmldraw::TElement* ColDesc;
	__property float SpanWidth[int Span] = {read=GetSpanWidth, write=SetSpanWidth};
	__property float MaxSpanWidth[int Span] = {read=GetSpanContentWidth, write=SetSpanContentWidth};
	__property float MinSpanWidth[int Span] = {read=GetMinSpanWidth, write=SetMinSpanWidth};
	__property bool FixedSpanWidth[int Span] = {read=GetFixedSpanWidth, write=SetFixedSpanWidth};
	__property float Pixels = {read=GetPixels};
	__property float MaxPixels = {read=GetMaxPixels};
	__property TColumnFlags Flag = {read=fFlag};
};


typedef TTableColumn *PTableColumn;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TTableColumns : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<TTableColumn> _TTableColumns__1;
	
	
private:
	System::Word fPercentCount;
	System::Word fAutoCount;
	float fPercentSum;
	int __fastcall GetCount();
	int __fastcall GetFixedCount();
	float __fastcall GetAutoPixels();
	float __fastcall GetFixedSum();
	float __fastcall GetPercentPixels();
	float __fastcall GetTotalPixels();
	float __fastcall GetTotalMinWidth();
	float __fastcall GetTotalMaxWidth();
	void __fastcall ApplySpanUserWidth();
	float __fastcall GetMaxPixelsInPercent();
	float __fastcall GetTotalAutoMaxWidth();
	float __fastcall GrowRange(int StartCol, int EndCol, const float Delta);
	float __fastcall ColWidth(int Col, int Span);
	float __fastcall ColPos(int Col, int Span);
	float __fastcall GetTotalMaxContentWidth();
	void __fastcall UpdateColDesc();
	void __fastcall ApplyMinSpanWidths();
	void __fastcall CheckSpanWidth(int Col, TColumnFlags Flags = (TColumnFlags() << TColumnFlag::cfAuto << TColumnFlag::cfPercent << TColumnFlag::cfFixed ));
	
public:
	_TTableColumns__1 Cols;
	TTableElement* Table;
	void __fastcall UpdateFlags();
	void __fastcall SetToMinWidths(TColumnFlags Flags);
	void __fastcall SetToMaxWidths(TColumnFlags Flags);
	float __fastcall ColRangeWidth(int StartCol, int EndCol);
	void __fastcall ShrinkAutoColumns(float Delta);
	void __fastcall GrowColumns(float Delta, TColumnFlags Flags, bool ToMaxWidthOnly = false);
	void __fastcall ShrinkColumns(float Delta, TColumnFlags Flags);
	void __fastcall ShrinkPercentColumns(float Delta);
	void __fastcall Set100Percent();
	float __fastcall FlagTotalMaxWidth(TColumnFlags Flags);
	float __fastcall FlagTotalPixels(TColumnFlags Flags);
	int __fastcall FlagCount(TColumnFlags Flags);
	void __fastcall PrepareColTags();
	void __fastcall SetColumnWidth(int Col, float NewWidth);
	__property int Count = {read=GetCount, nodefault};
	__property System::Word AutoCount = {read=fAutoCount, nodefault};
	__property int FixedCount = {read=GetFixedCount, nodefault};
	__property System::Word PercentCount = {read=fPercentCount, nodefault};
	__property float AutoPixels = {read=GetAutoPixels};
	__property float FixedPixels = {read=GetFixedSum};
	__property float PercentPixels = {read=GetPercentPixels};
	__property float PercentSum = {read=fPercentSum};
	__property float TotalPixels = {read=GetTotalPixels};
	__property float TotalMinWidth = {read=GetTotalMinWidth};
	__property float TotalMaxWidth = {read=GetTotalMaxWidth};
	__property float TotalAutoMaxWidth = {read=GetTotalAutoMaxWidth};
	__property float MaxPixelsInPercent = {read=GetMaxPixelsInPercent};
	__property float TotalMaxContentWidth = {read=GetTotalMaxContentWidth};
public:
	/* TObject.Create */ inline __fastcall TTableColumns() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TTableColumns() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION DECLSPEC_DRTTI TTableElement : public Fmx::Fhtmldraw::TElement
{
	typedef Fmx::Fhtmldraw::TElement inherited;
	
	
private:
	typedef System::DynamicArray<Fmx::Fhtmldraw::TElement*> _TTableElement__1;
	
	
private:
	short fSortCellIndex;
	System::Word fColCount;
	bool fSortAsc;
	bool fSorted;
	bool BorderCollapse;
	bool LastPageRowFit;
	bool LastHeaderRowFit;
	int FirstRowtoPrint;
	int LastPageRow;
	int LastPrintedRow;
	int FirstHeaderRowtoPrint;
	int LastHeaderPageRow;
	int LastHeaderPrintedRow;
	int fRowCount;
	void __fastcall SetSortColumn(const short Value);
	void __fastcall SetCellsColRow();
	TTableCell* __fastcall GetCells(int Col, int Row);
	bool __fastcall PrintFullRow(int row);
	void __fastcall SetColCount(const System::Word Value);
	void __fastcall FillRowsBackground(int StartRow, int EndRow);
	void __fastcall CreateColumns();
	void __fastcall CalcRowMinMax(Fmx::Fhtmldraw::TElement* const Row);
	void __fastcall CalcAutoTable(float MaxInnerWidth);
	float __fastcall SpaceDelta();
	float __fastcall RowHeight(int Row, int RowSpan);
	void __fastcall UpdateRowSpanHeight(int rowindex);
	void __fastcall GrowRows(int StartRow, int EndRow, float Delta);
	TTableCell* __fastcall GetLastCell();
	void __fastcall DrawPagedTable(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	void __fastcall ClearColWidth();
	
protected:
	virtual void __fastcall SetOuterHTML(const System::UnicodeString s);
	virtual void __fastcall CalcContentMinMax();
	virtual bool __fastcall InternalHitTest(const float X, const float Y, const float RL, const float RT, bool SelfOnly = false, bool Outside = false);
	
public:
	Fmx::Fhtmldraw::TElementList* Header;
	Fmx::Fhtmldraw::TElementList* Body;
	TTableFlags TableFlags;
	TTableColumns* Columns;
	_TTableElement__1 ColDesc;
	int CellBorderWidth;
	int ColDescCount;
	int HCellSpacing;
	int VCellSpacing;
	int CellPadding;
	int BorderHeight;
	int BorderWidth;
	int SelectedColumn;
	Fmx::Fhtmldraw::TElement* THead;
	Fmx::Fhtmldraw::TElement* TBody;
	Fmx::Fhtmldraw::TElement* TFoot;
	Fmx::Fhtmldraw::TElement* Caption;
	int AddRowMark;
	int AddColMark;
	bool HeaderFit;
	bool HeaderRepeat;
	__fastcall virtual TTableElement()/* overload */;
	__fastcall virtual ~TTableElement();
	int __fastcall StyleInnerWidth();
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	void __fastcall Prepare();
	virtual void __fastcall DrawBlock(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	virtual void __fastcall CalcBoxes(Fmx::Fhtmldraw::TFlow* const Flow);
	virtual void __fastcall CalcTableColumns();
	virtual void __fastcall BeforeCalcLayout();
	virtual bool __fastcall CalcLayout();
	virtual void __fastcall ApplyUserSize();
	virtual void __fastcall SetInnerHTML(const System::UnicodeString s);
	virtual void __fastcall FastInnerHTML(Htutils::TFastString* const FS);
	virtual void __fastcall FillBackground();
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual void __fastcall Draw(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	float __fastcall ColWidth(int Col, int Span);
	virtual void __fastcall DrawTable(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	void __fastcall Sort(int Col, bool Asc);
	void __fastcall Group(int Col);
	void __fastcall Ungroup(const System::UnicodeString ColName, int NewIndex = 0xffffffff);
	void __fastcall MoveColumn(int Index, int NewIndex);
	TTableCell* __fastcall HeaderCell(int Col);
	TTableCell* __fastcall BodyCell(int Col);
	virtual Fmx::Fhtmldraw::THtLineBlock* __fastcall GetNearestLineBlockAt(const float X, const float Y);
	void __fastcall SetColumnStyle(int ColumnIndex, const System::UnicodeString AStyle);
	int __fastcall HeaderHeight();
	TTableRow* __fastcall Row(int index);
	void __fastcall InsertRow(int NewRowIndex, const System::UnicodeString CellContent);
	void __fastcall InsertCol(int NewColIndex, const System::UnicodeString CellContent);
	void __fastcall DeleteRow(int RowIndex);
	void __fastcall DeleteCol(int ColIndex);
	System::UnicodeString __fastcall AsCSV();
	void __fastcall RemoveUnecessaryColspans();
	virtual bool __fastcall MouseMove(int X, int Y, System::Classes::TShiftState State, int ZIndex, bool Outside);
	virtual void __fastcall MouseDown(int X, int Y, bool Down, int ZIndex, System::Classes::TShiftState Shift, bool Outside);
	__property TTableCell* Cells[int Col][int Row] = {read=GetCells};
	__property TTableRow* Rows[int RowIndex] = {read=Row};
	__property System::Word ColCount = {read=fColCount, write=SetColCount, nodefault};
	__property int RowCount = {read=fRowCount, write=fRowCount, nodefault};
	__property TTableCell* LastCell = {read=GetLastCell};
	
__published:
	__property short SortColumn = {read=fSortCellIndex, write=SetSortColumn, nodefault};
public:
	/* THtmlNode.Create */ inline __fastcall TTableElement(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TTableCell : public Fmx::Fhtmldraw::TElement
{
	typedef Fmx::Fhtmldraw::TElement inherited;
	
private:
	int __fastcall GetRow();
	void __fastcall SetColSpan(System::Word Value);
	TTableCell* __fastcall GetNextRowCell();
	TTableCell* __fastcall GetPreviousRowCell();
	void __fastcall SetRowSpan(int Value);
	TTableCell* __fastcall GetNextCell();
	int __fastcall GetRowSpan();
	TTableCell* __fastcall GetPreviousCell();
	
protected:
	System::Word fCol;
	System::Word fColSpan;
	virtual void __fastcall SetUserWidth(int Value);
	void __fastcall DoSetUserWidth(int Value);
	virtual void __fastcall ResetStyle();
	virtual void __fastcall FillBackground();
	
public:
	virtual void __fastcall ApplyUserSize();
	virtual int __fastcall AbsolutePositionDelta();
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	TTableElement* __fastcall Table();
	__fastcall virtual TTableCell()/* overload */;
	virtual void __fastcall EndDrag(int X = 0x0, int y = 0x0);
	virtual bool __fastcall RelativeWidth();
	__property System::Word Col = {read=fCol, write=fCol, nodefault};
	__property int Row = {read=GetRow, nodefault};
	__property System::Word ColSpan = {read=fColSpan, write=SetColSpan, nodefault};
	__property int RowSpan = {read=GetRowSpan, write=SetRowSpan, nodefault};
	__property TTableCell* NextRowCell = {read=GetNextRowCell};
	__property TTableCell* NextCell = {read=GetNextCell};
	__property TTableCell* PreviousRowCell = {read=GetPreviousRowCell};
	__property TTableCell* PreviousCell = {read=GetPreviousCell};
public:
	/* TElement.Destroy */ inline __fastcall virtual ~TTableCell() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TTableCell(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TElement(ATag) { }
	
};


//-- var, const, procedure ---------------------------------------------------
static const System::Word MaxTableCols = System::Word(0x400);
}	/* namespace Fhttables */
}	/* namespace Fmx */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX_FHTTABLES)
using namespace Fmx::Fhttables;
#endif
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX)
using namespace Fmx;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Fmx_FhttablesHPP
