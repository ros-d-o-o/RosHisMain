// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'fmx.fhtmldraw.pas' rev: 33.00 (Windows)

#ifndef Fmx_FhtmldrawHPP
#define Fmx_FhtmldrawHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <Winapi.Windows.hpp>
#include <Winapi.ActiveX.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <System.StrUtils.hpp>
#include <System.Variants.hpp>
#include <System.Math.hpp>
#include <System.TypInfo.hpp>
#include <System.SyncObjs.hpp>
#include <System.IniFiles.hpp>
#include <System.Generics.Collections.hpp>
#include <System.Generics.Defaults.hpp>
#include <System.Diagnostics.hpp>
#include <System.UITypes.hpp>
#include <System.Types.hpp>
#include <System.Rtti.hpp>
#include <FMX.Graphics.hpp>
#include <System.Character.hpp>
#include <FMX.StdCtrls.hpp>
#include <FMX.Controls.hpp>
#include <FMX.Types.hpp>
#include <System.RTLConsts.hpp>
#include <htmlpars.hpp>
#include <htmlcss.hpp>
#include <htutils.hpp>
#include <htmlani.hpp>
#include <htxml.hpp>
#include <htcanvas.hpp>
#include <htdictionary.hpp>
#include <fmx.fhtmlgraph.hpp>
#include <fmx.htcanvasfmx.hpp>

//-- user supplied -----------------------------------------------------------

namespace Fmx
{
namespace Fhtmldraw
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TElementStyle;
class DELPHICLASS TElementList;
struct TLineInfo;
struct THtWord;
class DELPHICLASS THtLineBlock;
class DELPHICLASS THtLineBlocks;
class DELPHICLASS TFlow;
class DELPHICLASS TOverflowData;
class DELPHICLASS THtScriptAdapter;
class DELPHICLASS TElement;
class DELPHICLASS TImageElement;
class DELPHICLASS TIFrameElement;
class DELPHICLASS TBaseInputElement;
class DELPHICLASS TControlElement;
class DELPHICLASS TTextElement;
class DELPHICLASS TDocSelection;
class DELPHICLASS THtMouseEvent;
struct THtTextRec;
class DELPHICLASS TFormValuesList;
struct THtElementEvent;
class DELPHICLASS THtDocument;
class DELPHICLASS TAnimationThread;
class DELPHICLASS THtVirtualImageSource;
class DELPHICLASS THtVirtualImageRes;
__interface DELPHIINTERFACE IHtGlobal;
typedef System::DelphiInterface<IHtGlobal> _di_IHtGlobal;
class DELPHICLASS THtGlobal;
class DELPHICLASS TImageLoadRec;
class DELPHICLASS THtImageLoader;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM TSizingPointType : unsigned char { spNone, spLT, spMT, spRT, spLM, spRM, spLB, spMB, spRB };

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TElementStyle : public Htmlcss::TBaseElementStyle
{
	typedef Htmlcss::TBaseElementStyle inherited;
	
private:
	Fmx::Fhtmlgraph::PSurface __fastcall GetSurface();
	void __fastcall SetSurface(const Fmx::Fhtmlgraph::PSurface Value);
	TElement* __fastcall GetElement();
	void __fastcall SetElement2(TElement* const Value);
	
protected:
	virtual void __fastcall SetPointers();
	
public:
	int __fastcall SetFloat(Winapi::Windows::PSingle Prop, Winapi::Windows::PSingle OldProp, const System::UnicodeString PropName, const Htmlcss::TFloatSetter Setter, bool ANeedRecalc = false, bool AChangeStyle = false, float AutoValue = -1.000000E+00f, float OldAutoValue = -1.000000E+00f, bool ANeedDoubleRecalc = false, bool PropAuto = false, bool OldPropAuto = false);
	int __fastcall SetColor(System::PCardinal Prop, System::PCardinal OldProp, const System::UnicodeString PropName, const Htmlcss::TColorSetter Setter, bool ANeedRecalc = false, bool AChangeStyle = false);
	virtual int __fastcall ApplyTransitions();
	Htcanvas::THtBrush* __fastcall CreateBGColorBrush(unsigned BGColor);
	Htcanvas::THtFont* __fastcall GetFont();
	__property Fmx::Fhtmlgraph::PSurface Surface = {read=GetSurface, write=SetSurface};
	__property TElement* Element = {read=GetElement, write=SetElement2};
public:
	/* TBaseElementStyle.Create */ inline __fastcall virtual TElementStyle() : Htmlcss::TBaseElementStyle() { }
	/* TBaseElementStyle.Destroy */ inline __fastcall virtual ~TElementStyle() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TElementList : public Htmlpars::THtNodeList
{
	typedef Htmlpars::THtNodeList inherited;
	
public:
	TElement* operator[](int Index) { return this->Elements[Index]; }
	
private:
	TElement* __fastcall GetElement(int Index);
	
public:
	__property TElement* Elements[int Index] = {read=GetElement/*, default*/};
public:
	/* THtNodeList.Create */ inline __fastcall TElementList(bool AOwnsObjects, bool AIsRefCounted) : Htmlpars::THtNodeList(AOwnsObjects, AIsRefCounted) { }
	
public:
	/* THtObjectList.Destroy */ inline __fastcall virtual ~TElementList() { }
	
};

#pragma pack(pop)

struct DECLSPEC_DRECORD TLineInfo
{
public:
	float Y;
	float Height;
	int Width;
	int LeftOffset;
	int RightOffset;
	int TopMargin;
	int BottomMargin;
	float Ascent;
	float Descent;
	float Leading;
	float Trailing;
	Htmlcss::THAlign Align;
	TElement* Block;
};


typedef TLineInfo *PLineInfo;

struct DECLSPEC_DRECORD THtWord
{
public:
	THtLineBlock* StartBlock;
	THtLineBlock* EndBlock;
	System::UnicodeString __fastcall Text();
	bool __fastcall InSelection();
	int __fastcall AbsoluteStart();
	int __fastcall AbsoluteEnd();
	void __fastcall Select();
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtLineBlock : public Htcanvas::THtTextRun
{
	typedef Htcanvas::THtTextRun inherited;
	
private:
	void __fastcall SetNextBlock(THtLineBlock* const Value);
	void __fastcall SetPreviousBlock(THtLineBlock* const Value);
	
protected:
	THtLineBlock* fNextBlock;
	THtLineBlock* fPreviousBlock;
	
public:
	TElement* E;
	float Left;
	float Top;
	float Height;
	float Ascent;
	Htmlcss::TVAlign VAlign;
	Htcanvas::THtTextRun* TextRun;
	__fastcall virtual ~THtLineBlock();
	System::Types::TRectF __fastcall R();
	System::Types::TRectF __fastcall RealRect();
	THtLineBlock* __fastcall Next();
	THtLineBlock* __fastcall Previous();
	bool __fastcall SameLine(THtLineBlock* const Block);
	bool __fastcall SameBlock(THtLineBlock* const Block);
	THtLineBlock* __fastcall Last();
	bool __fastcall IsLineElement();
	THtLineBlock* __fastcall LineStart();
	THtLineBlock* __fastcall LineEnd();
	THtLineBlock* __fastcall Nearestto(int x);
	bool __fastcall IsLineBreak();
	bool __fastcall IsText();
	void __fastcall SelectWordAt(int CharPos, bool Left = true, bool Right = true);
	THtLineBlock* __fastcall PreviousVisible();
	THtLineBlock* __fastcall NextVisible();
	int __fastcall LastChar();
	System::UnicodeString __fastcall FullLineText();
	bool __fastcall CanBreakBefore();
	bool __fastcall CanBreakAfter();
	float __fastcall Descent();
	Htmlcss::TWhiteSpace __fastcall WhiteSpace();
	System::UnicodeString __fastcall Text();
	System::UnicodeString __fastcall DisplayText();
	bool __fastcall IsLetters();
	bool __fastcall InFlow();
	bool __fastcall GetWord(/* out */ THtWord &W);
	void __fastcall RemoveFromFlow();
	void __fastcall UpdateFlags();
	int __fastcall VisibleLength();
	__property THtLineBlock* NextBlock = {read=fNextBlock, write=SetNextBlock};
	__property THtLineBlock* PreviousBlock = {read=fPreviousBlock, write=SetPreviousBlock};
public:
	/* TObject.Create */ inline __fastcall THtLineBlock() : Htcanvas::THtTextRun() { }
	
};

#pragma pack(pop)

typedef THtLineBlock* *PHtLineBlock;

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtLineBlocks : public Htutils::THtObjectList
{
	typedef Htutils::THtObjectList inherited;
	
public:
	THtLineBlock* operator[](int index) { return this->Blocks[index]; }
	
private:
	THtLineBlock* __fastcall GetBlock(int index);
	THtLineBlock* __fastcall GetLineBlock(int Line);
	
public:
	THtLineBlock* __fastcall CreateBlock(TElement* const E);
	__property THtLineBlock* Blocks[int index] = {read=GetBlock/*, default*/};
	__property THtLineBlock* LineFirstBlock[int Line] = {read=GetLineBlock};
public:
	/* THtObjectList.Create */ inline __fastcall virtual THtLineBlocks(bool AOwnsObjects) : Htutils::THtObjectList(AOwnsObjects) { }
	/* THtObjectList.Destroy */ inline __fastcall virtual ~THtLineBlocks() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TFlow : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<TLineInfo> _TFlow__1;
	
	
private:
	_TFlow__1 fLines;
	float fTempMinWidth;
	float fTempMaxWidth;
	float fTempFloatLeft;
	PLineInfo __fastcall GetLine(int Index);
	PLineInfo __fastcall GetCurrentLine();
	void __fastcall UpdateLineHeight(PLineInfo PL, THtLineBlock* const LB);
	void __fastcall ProcessBiDi(THtLineBlock* First, THtLineBlock* Last);
	
protected:
	float X;
	float Y;
	float Height;
	
public:
	int Line;
	TElement* Owner;
	float MaxContentWidth;
	float MinWidth;
	int ContentWidth;
	int StartY;
	THtLineBlock* FirstBlock;
	THtLineBlock* LastBlock;
	THtLineBlock* FirstBlocktoPrint;
	THtLineBlock* LastBlocktoPrint;
	THtLineBlock* FirstNonPrintedBlock;
	System::Types::TRectF ContentRect;
	__fastcall TFlow(TElement* const AContainer);
	bool __fastcall AddBlock(THtLineBlock* const ABlock);
	void __fastcall UpdateMinMax();
	bool __fastcall CalcCurrentLine(THtLineBlock* FirstBox, THtLineBlock* LastBox, int StartX = 0x0, bool IsLastLine = false);
	void __fastcall NextLine();
	void __fastcall Reset();
	void __fastcall UpdateContentRect(const System::Types::TRectF &R);
	bool __fastcall IsLineStart();
	int __fastcall LineCount();
	TElement* __fastcall GetLineElement(int Line, const float x);
	bool __fastcall CalcLines();
	__property PLineInfo Lines[int Index] = {read=GetLine};
	__property PLineInfo CurrentLine = {read=GetCurrentLine};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~TFlow() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TOverflowData : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	int fHOffset;
	int fVOffset;
	void __fastcall SetHOffset(int O);
	void __fastcall SetVOffset(int O);
	
public:
	Fmx::Stdctrls::TScrollBar* HBar;
	Fmx::Stdctrls::TScrollBar* VBar;
	TElement* Element;
	bool VVisible;
	bool HVisible;
	__fastcall TOverflowData(TElement* const E);
	__fastcall virtual ~TOverflowData();
	void __fastcall Change(System::TObject* Sender);
	void __fastcall Updatepos();
	__property int HOffset = {read=fHOffset, write=SetHOffset, nodefault};
	__property int VOffset = {read=fVOffset, write=SetVOffset, nodefault};
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtScriptAdapter : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	__fastcall virtual THtScriptAdapter();
	virtual void __fastcall AddScript(const System::UnicodeString Script, const System::UnicodeString ScriptType);
	virtual void __fastcall Compile();
	virtual void __fastcall Clear();
	virtual void __fastcall OnLoad(THtDocument* const ADocument);
	virtual void __fastcall Run(TElement* Element, const System::UnicodeString Event, const System::UnicodeString Script);
	virtual void __fastcall RegisterObject(const System::UnicodeString Name, System::TObject* Value);
	virtual System::Variant __fastcall RunFunction(TElement* const Element, System::TObject* Func, const System::Variant *Params, const int Params_High);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtScriptAdapter() { }
	
};

#pragma pack(pop)

typedef System::TMetaClass* CHtScriptAdapter;

enum DECLSPEC_DENUM THitTestArea : unsigned char { htOutside, htBefore, htInside, htAfter };

enum DECLSPEC_DENUM THtSelectHandleStyle : unsigned char { shPlatform, shiOS, shWindows };

enum DECLSPEC_DENUM THtTextFlag : unsigned char { tfFontChanged, tfLeftIsBlock, tfRightIsBlock, tfTextPrepared, tfSpaceElement, tfSingleWord, tfNearBlock, tfInSelection };

typedef System::Set<THtTextFlag, THtTextFlag::tfFontChanged, THtTextFlag::tfInSelection> THtTextFlags;

enum DECLSPEC_DENUM THtChangeOperation : unsigned char { hcoContent, hcoSize, hcoStyle, hcoColumnAdded, hcoColumnDeleted, hcoRowAdded, hcoRowDeleted };

class PASCALIMPLEMENTATION DECLSPEC_DRTTI TElement : public Htmlcss::TStyledHTMLNode
{
	typedef Htmlcss::TStyledHTMLNode inherited;
	
private:
	TElement* __fastcall GetParentElement();
	void __fastcall SetParentElement(TElement* const Value);
	void __fastcall DrawDesignerBorder();
	void __fastcall DrawBoxReflect();
	TElementStyle* __fastcall GetStyle();
	void __fastcall SetStyle(TElementStyle* const Value);
	void __fastcall CalcOverflow();
	void __fastcall FillBackgroundImage(const System::Types::TRectF &BGRect, TElementStyle* const AStyle, bool UseOld);
	int __fastcall CollapseTopMargin(TFlow* const Flow);
	int __fastcall CollapseBottomMargin(TFlow* const Flow);
	void __fastcall CheckOrientation();
	System::Types::TRect __fastcall GetDesignerRect();
	void __fastcall DrawBall(const float x, const float y, int Radius = 0x5, unsigned Color = (unsigned)(0xffaaaafe), THtSelectHandleStyle RStyle = (THtSelectHandleStyle)(0x1));
	bool __fastcall GetStyleCalculated();
	void __fastcall SetStyleCalculated(const bool Value);
	void __fastcall ProcessSortable(int x, int y);
	void __fastcall DrawListItemMark();
	void __fastcall CalcMinMax();
	void __fastcall CalcBlockSizes(int DeltaX);
	bool __fastcall CalcTransformMatrix();
	void __fastcall ProcessSpellcheck();
	void __fastcall DrawLinks();
	void __fastcall DrawAnchor();
	bool __fastcall CheckPage();
	System::Types::TPointF __fastcall DocumenttoClient(const System::Types::TPointF &P);
	virtual void __fastcall DoMouseEnter(int X, int Y, System::Classes::TShiftState Shift);
	void __fastcall DoMouseLeave(int X, int Y, System::Classes::TShiftState Shift);
	void __fastcall ProcessDrag(int X, int Y, System::Classes::TShiftState State);
	void __fastcall ProcessSizing(int X, int Y, System::Classes::TShiftState State);
	void __fastcall GetElementsfromPoint(const float X, const float Y, int ZIndex, bool Outside, const Htmlpars::_di_IHtNodeList AList);
	
protected:
	TOverflowData* OverflowData;
	System::Classes::TStringList* fEventListeners;
	bool __fastcall IsFirstPage();
	virtual System::Types::PRectF __fastcall GetDrawRect();
	TElement* __fastcall _E(int index);
	TElementList* __fastcall GetElements();
	virtual Htmlpars::THtNodeList* __fastcall GetNodes();
	virtual float __fastcall GetRealLeft();
	virtual float __fastcall GetRealTop();
	virtual float __fastcall GetSurfaceLeft();
	virtual float __fastcall GetSurfaceTop();
	virtual int __fastcall GetScrollLeft();
	virtual int __fastcall GetScrollTop();
	virtual void __fastcall SetScrollLeft(const int Value);
	virtual void __fastcall SetScrollTop(const int Value);
	void __fastcall GetParentJointMatrix();
	bool __fastcall ApplyTransform();
	void __fastcall ResetTransform();
	virtual void __fastcall GetTransformOrigin(/* out */ float &OX, /* out */ float &OY);
	virtual void __fastcall TranslatePointtoChildren(System::Types::TPointF &P);
	bool __fastcall CalcInnerWidth(int DeltaX);
	bool __fastcall CalcInnerHeight();
	void __fastcall UpdateDocumentSize();
	virtual bool __fastcall HasIntrinsicSize(/* out */ int &Width, /* out */ int &Height, /* out */ bool &HasRatio);
	virtual void __fastcall DrawInnerElements(TFlow* const Flow, int ZIndex);
	virtual void __fastcall DrawInline(TFlow* const Flow, int ZIndex);
	virtual void __fastcall DrawTable(TFlow* const Flow, int ZIndex);
	Htcanvas::THtPath* __fastcall CreateBorderPath(const System::Types::TRectF &BGRect);
	Htcanvas::THtPath* __fastcall CreateBackgroundRegion(const System::Types::TRectF &BGRect, bool AForClip = false);
	virtual void __fastcall FillBackground();
	void __fastcall BlurBackground();
	void __fastcall DrawShadow();
	virtual void __fastcall SetContainer();
	void __fastcall CheckSelfFlow();
	virtual Htmlcss::TElementStyleClass __fastcall GetStyleClass();
	bool __fastcall IsFixed();
	virtual void __fastcall SetParent(Htmlpars::THtNode* const AParent);
	virtual Htmlpars::THtmlNodeClass __fastcall GetElementClass(const System::UnicodeString Tag, Htmlpars::THtmlNode* const ARoot = (Htmlpars::THtmlNode*)(0x0));
	void __fastcall SetIndex();
	void __fastcall FastSelectedHTML(Htutils::TFastString* FS);
	virtual void __fastcall ResetStyle();
	virtual System::UnicodeString __fastcall GetCSSContent(const System::UnicodeString s);
	virtual void __fastcall SetSelfStyle(const System::UnicodeString Value);
	virtual void __fastcall BeforeDocumentPaint();
	bool __fastcall HasAnimationsOnProperty(void * Prop, Htmlcss::TFloatSetter Setter);
	int __fastcall GetParentCanvasTop();
	int __fastcall GetParentCanvasLeft();
	virtual void __fastcall SetInnerText(const System::UnicodeString Value);
	virtual void __fastcall CallScriptFunction(System::TObject* const Func);
	virtual int __fastcall ScriptCompare(System::TObject* const Func, Htmlpars::THtNode* const Node);
	virtual void __fastcall SetOuterHTML(const System::UnicodeString s);
	void __fastcall CalcPosition(TFlow* const Flow);
	virtual void __fastcall CalcContentMinMax();
	void __fastcall UpdateOutOfFlowPosition();
	virtual void __fastcall DrawLineBlock(TFlow* const Flow, THtLineBlock* const LB, int ZIndex);
	virtual void __fastcall ChangeNotification(TElement* const Sender, THtChangeOperation Operation, int Index);
	virtual void __fastcall CanvasClassChanged();
	virtual bool __fastcall QuirksMode();
	virtual bool __fastcall InternalHitTest(const float X, const float Y, const float RL, const float RT, bool SelfOnly = false, bool Outside = false);
	
public:
	THtDocument* Document;
	TFlow* SelfFlow;
	float MinContentWidth;
	float MaxContentWidth;
	THtLineBlocks* LineBlocks;
	Htcanvas::THtMatrix* M;
	Htcanvas::THtMatrix* MJoint;
	__fastcall virtual TElement()/* overload */;
	__fastcall virtual ~TElement();
	virtual void __fastcall SetInnerHTML(const System::UnicodeString s);
	virtual void __fastcall FastInnerHTML(Htutils::TFastString* const FS);
	virtual void __fastcall RunEvent(const System::UnicodeString Event, System::Classes::TShiftState Shift);
	virtual void __fastcall RunImmediateEvent(const System::UnicodeString Event);
	virtual int __fastcall StartLine();
	virtual int __fastcall EndLine();
	virtual int __fastcall AbsolutePositionDelta();
	bool __fastcall RectInView(const System::Types::TRectF &R)/* overload */;
	bool __fastcall RectInView(const System::Types::TRect &R)/* overload */;
	virtual int __fastcall VScrollBarWidth();
	float __fastcall MinWidth();
	float __fastcall MaxWidth();
	float __fastcall MinHeight();
	float __fastcall MaxHeight();
	void __fastcall SetTextFlag(THtTextFlag TextFlag, bool Value = true, bool RecursiveUp = false, bool RecursiveDown = false, Htmlcss::TStyledHTMLNode* const StopElement = (Htmlcss::TStyledHTMLNode*)(0x0));
	virtual void __fastcall DrawBlock(TFlow* const Flow, int ZIndex);
	virtual void __fastcall StyleChanged();
	virtual void __fastcall ParseAttributes(Htmlpars::THtmlParser* const HP)/* overload */;
	virtual void __fastcall ParseAttribute(const System::UnicodeString Param, const System::UnicodeString Value);
	virtual Htmlpars::THtmlNode* __fastcall AddChild(const Htmlpars::THtmlNodeClass ElementClass);
	virtual void __fastcall CalcBoxes(TFlow* const Flow);
	void __fastcall CalcInlineBoxes(TFlow* const Flow);
	void __fastcall CalcBlockBoxes(TFlow* const Flow);
	virtual void __fastcall CalcTableColumns();
	virtual void __fastcall BeforeCalcLayout();
	virtual bool __fastcall CalcLayout();
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall DrawBorder();
	virtual void __fastcall Draw(TFlow* const Flow, int ZIndex);
	virtual bool __fastcall InView();
	void __fastcall DrawDesignerSelection();
	virtual int __fastcall LastChar();
	virtual bool __fastcall HitTest(float X, float Y, bool SelfOnly = false, bool Outside = false);
	THitTestArea __fastcall HitTestEx(int X, int Y);
	void __fastcall DeleteAllAnimations();
	void __fastcall ScrollIntoView(TElement* const E);
	virtual void __fastcall CalcElementHeight();
	virtual void __fastcall UpdateVAlign();
	System::Variant __fastcall GetTargetValueforProperty(Htmlcss::PMeasure Prop);
	virtual void __fastcall DoMouseDown(int X, int Y, bool Down, bool &Ignore, System::Classes::TShiftState Shift);
	virtual bool __fastcall MouseMove(int X, int Y, System::Classes::TShiftState State, int ZIndex, bool Outside);
	virtual void __fastcall MouseDown(int X, int Y, bool Down, int ZIndex, System::Classes::TShiftState Shift, bool Outside);
	void __fastcall MouseWheel(System::Classes::TShiftState Shift, int WheelDelta, const System::Types::TPoint &MousePos);
	TElement* __fastcall Add(TElement* const E);
	TElement* __fastcall InsertAfter(TElement* const EAfter, TElement* const E);
	TElement* __fastcall InsertBefore(TElement* const EBefore, TElement* const E);
	virtual System::Types::TRectF __fastcall Rects(int Line);
	System::Types::TPoint __fastcall AbsolutePosition();
	System::Types::TPoint __fastcall ClienttoDocument(const System::Types::TPoint &p);
	System::Types::TPoint __fastcall ClientToDestCanvas(const System::Types::TPoint &p);
	void __fastcall BeginDrag(int X, int Y);
	virtual void __fastcall EndDrag(int X = 0x0, int Y = 0x0);
	virtual void __fastcall BeginSizing(bool Horizontal, bool Vertical, const float X = 0.000000E+00f, const float Y = 0.000000E+00f);
	void __fastcall EndSizing();
	virtual void __fastcall ApplyUserSize();
	void __fastcall GetLineBlockAt(const float X, const float Y, const System::UnicodeString ATag, const System::UnicodeString AStyleClass, THtLineBlock* &Res, bool Outside = false);
	virtual THtLineBlock* __fastcall GetNearestLineBlockAt(const float X, const float Y);
	TElement* __fastcall Previous();
	TElement* __fastcall Next();
	TElement* __fastcall NextElement();
	TElement* __fastcall NextVisibleElement();
	TElement* __fastcall PreviousElement();
	bool __fastcall IsLineElement();
	TElement* __fastcall NextLineElement();
	TElement* __fastcall PreviousLineElement();
	virtual System::Types::TPointF __fastcall CharPoint(int CharIndex, bool AfterPrevious = false);
	virtual THtLineBlock* __fastcall FirstRun();
	virtual THtLineBlock* __fastcall LastRun();
	TElement* __fastcall NextNonEmptySibling();
	TElement* __fastcall PreviousNonEmptySibling();
	int __fastcall AbsoluteLinePosition();
	HIDESBASE int __fastcall AbsoluteTagIndex();
	virtual Htmlpars::THtmlNode* __fastcall AddHTML(const System::UnicodeString HTML);
	void __fastcall AddEventListener(const System::UnicodeString Event, System::TObject* const AHandler);
	virtual void __fastcall Focus();
	virtual bool __fastcall GetFirstWord(/* out */ THtWord &W);
	bool __fastcall GetNextSiblingWord(THtWord &W, bool LettersOnly = true);
	void __fastcall SetPseudoClass(Htmlcss::TCSSPseudoClass PClass, bool Add, bool Recursive = false);
	
__published:
	__property TElementList* Elements = {read=GetElements};
	__property TElement* Parent = {read=GetParentElement, write=SetParentElement};
	__property TElementStyle* Style = {read=GetStyle, write=SetStyle};
	__property bool StyleCalculated = {read=GetStyleCalculated, write=SetStyleCalculated, nodefault};
	__property int ScrollLeft = {read=GetScrollLeft, write=SetScrollLeft, nodefault};
	__property int ScrollTop = {read=GetScrollTop, write=SetScrollTop, nodefault};
public:
	/* THtmlNode.Create */ inline __fastcall TElement(const System::UnicodeString ATag)/* overload */ : Htmlcss::TStyledHTMLNode(ATag) { }
	
	/* Hoisted overloads: */
	
public:
	inline void __fastcall  ParseAttributes(const System::UnicodeString s){ Htmlpars::THtmlNode::ParseAttributes(s); }
	
};


typedef TElement* *PElement;

typedef System::TMetaClass* THtElementClass;

class PASCALIMPLEMENTATION DECLSPEC_DRTTI TImageElement : public TElement
{
	typedef TElement inherited;
	
private:
	bool BorderFlag;
	void __fastcall DrawSizingImage();
	void __fastcall SetUrl(const System::UnicodeString Value);
	
protected:
	System::UnicodeString fUrl;
	virtual void __fastcall LoadImage();
	virtual void __fastcall CalcImageSize();
	bool __fastcall NextFrame(int StepTime);
	virtual System::UnicodeString __fastcall GetRawInnerText();
	virtual bool __fastcall HasIntrinsicSize(/* out */ int &IWidth, /* out */ int &IHeight, /* out */ bool &HasRatio);
	virtual void __fastcall CanvasClassChanged();
	virtual void __fastcall DrawPlaceholder(const System::Types::TRectF &R);
	
public:
	Htcanvas::THtImage* HI;
	virtual bool __fastcall IsReplacedElement();
	virtual int __fastcall AbsolutePositionDelta();
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall ApplyUserSize();
	virtual void __fastcall DrawBlock(TFlow* const Flow, int ZIndex);
	virtual void __fastcall DrawInline(TFlow* const Flow, int ZIndex);
	virtual void __fastcall DrawInnerElements(TFlow* const Flow, int ZIndex);
	virtual void __fastcall DrawImage(const System::Types::TRectF &R);
	bool __fastcall Embedded();
	virtual bool __fastcall Loaded();
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual int __fastcall LastChar();
	virtual void __fastcall DrawBorder();
	__property System::UnicodeString Url = {read=fUrl, write=SetUrl};
public:
	/* TElement.Create */ inline __fastcall virtual TImageElement()/* overload */ : TElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TImageElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TImageElement(const System::UnicodeString ATag)/* overload */ : TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TIFrameElement : public TImageElement
{
	typedef TImageElement inherited;
	
protected:
	THtDocument* HDoc;
	virtual void __fastcall LoadImage();
	virtual void __fastcall CalcImageSize();
	
public:
	__fastcall virtual ~TIFrameElement();
	virtual bool __fastcall Loaded();
	virtual void __fastcall DrawImage(const System::Types::TRectF &R);
public:
	/* TElement.Create */ inline __fastcall virtual TIFrameElement()/* overload */ : TImageElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TIFrameElement(const System::UnicodeString ATag)/* overload */ : TImageElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TBaseInputElement : public TElement
{
	typedef TElement inherited;
	
protected:
	virtual System::UnicodeString __fastcall GetValue();
	virtual void __fastcall SetValue(const System::UnicodeString Value);
	virtual bool __fastcall GetDisabled();
	virtual void __fastcall SetDisabled(const bool Value);
	virtual System::UnicodeString __fastcall GetDisplayValue();
	
public:
	virtual bool __fastcall IsReplacedElement();
	__property System::UnicodeString Value = {read=GetValue, write=SetValue};
	__property System::UnicodeString DisplayValue = {read=GetDisplayValue};
	__property bool Disabled = {read=GetDisabled, write=SetDisabled, nodefault};
public:
	/* TElement.Create */ inline __fastcall virtual TBaseInputElement()/* overload */ : TElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TBaseInputElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TBaseInputElement(const System::UnicodeString ATag)/* overload */ : TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TControlElement : public TElement
{
	typedef TElement inherited;
	
private:
	int FOriginalHeight;
	void __fastcall CreateControl();
	void __fastcall ApplyFont();
	
protected:
	bool fSelfCreated;
	virtual void __fastcall BeforeDocumentPaint();
	virtual bool __fastcall HasIntrinsicSize(/* out */ int &Width, /* out */ int &Height, /* out */ bool &HasRatio);
	void __fastcall StoreProperties();
	
public:
	Fmx::Controls::TControl* Control;
	System::UnicodeString Name;
	__fastcall virtual TControlElement()/* overload */;
	__fastcall virtual ~TControlElement();
	virtual void __fastcall CalcBoxes(TFlow* const Flow);
	virtual void __fastcall FastInnerHTML(Htutils::TFastString* const FS);
	virtual bool __fastcall IsReplacedElement();
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
public:
	/* THtmlNode.Create */ inline __fastcall TControlElement(const System::UnicodeString ATag)/* overload */ : TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TTextElement : public TElement
{
	typedef TElement inherited;
	
private:
	System::UnicodeString fTemplate;
	System::UnicodeString fText;
	void __fastcall CalcNormal(TFlow* const Flow);
	Htmlcss::TWhiteSpace __fastcall GetWhiteSpace();
	System::UnicodeString __fastcall GetText();
	void __fastcall DrawSpellChecking(THtLineBlock* const LB, const System::Types::TRectF &R, const float h);
	void __fastcall DrawMagnifier(const System::Types::TRectF &R);
	void __fastcall PrepareRuns();
	void __fastcall CalcRuns();
	void __fastcall CalcRunWidths();
	void __fastcall DrawHighlight(THtLineBlock* const LB, const System::Types::TRectF &R, TFlow* const Flow);
	void __fastcall DrawSelection(THtLineBlock* const LB, TFlow* const Flow, const System::Types::TRectF &R, const System::Types::TRectF &TextR, bool DrawText = true);
	int __fastcall VisualPostoCharPos(int VisualPos);
	
protected:
	Htcanvas::THtTextRuns* Runs;
	int FirstVisibleRun;
	int LastVisibleRun;
	void __fastcall PrepareText();
	virtual void __fastcall SetContainer();
	virtual void __fastcall SetContent(const System::UnicodeString s);
	virtual void __fastcall CreateStyle();
	virtual float __fastcall GetSurfaceLeft();
	virtual float __fastcall GetSurfaceTop();
	void __fastcall DrawSelectionPoint(const System::Types::TRectF &R, bool Left, bool Magnifier);
	virtual System::UnicodeString __fastcall GetInnerText();
	virtual System::UnicodeString __fastcall GetRawInnerText();
	virtual void __fastcall SetParent(Htmlpars::THtNode* const AParent);
	virtual void __fastcall DrawLineBlock(TFlow* const Flow, THtLineBlock* const LB, int ZIndex);
	virtual void __fastcall BeforeDocumentPaint();
	virtual void __fastcall CanvasClassChanged();
	virtual bool __fastcall InternalHitTest(const float X, const float Y, const float RL, const float RT, bool SelfOnly = false, bool Outside = false);
	
public:
	Htcanvas::THtFont* Font;
	THtTextFlags TextFlags;
	bool Empty;
	int SelStart;
	int SelEnd;
	__fastcall virtual TTextElement()/* overload */;
	__fastcall virtual ~TTextElement();
	virtual int __fastcall AbsolutePositionDelta();
	virtual bool __fastcall IsText();
	virtual void __fastcall Draw(TFlow* const Flow, int ZIndex);
	void __fastcall DT(THtLineBlock* const LB, TFlow* const Flow, const System::Types::TRectF &R);
	void __fastcall GetSelectionRange();
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall CalcBoxes(TFlow* const Flow);
	virtual bool __fastcall CalcLayout();
	virtual void __fastcall FastInnerHTML(Htutils::TFastString* const FS);
	virtual void __fastcall MouseDown(int X, int Y, bool Down, int ZIndex, System::Classes::TShiftState Shift, bool Outside);
	virtual bool __fastcall MouseMove(int X, int Y, System::Classes::TShiftState State, int ZIndex, bool Outside);
	bool __fastcall ApplyFont();
	virtual bool __fastcall Visible();
	int __fastcall CharAtPoint(int X, int Y);
	int __fastcall NearestSpace(int X, THtLineBlock* const LB);
	virtual System::Types::TPointF __fastcall CharPoint(int CharIndex, bool AfterPrevious = false);
	THtLineBlock* __fastcall CharBlock(int CharIndex);
	int __fastcall LineAt(int X, int Y);
	int __fastcall CharBlockIndex(int n);
	float __fastcall TextWidth(const System::UnicodeString s, int AFirstChar = 0x1, int Alength = 0xffffffff);
	System::UnicodeString __fastcall SelectedText();
	System::UnicodeString __fastcall SelectedHTMLText();
	TTextElement* __fastcall NextTextElement();
	TTextElement* __fastcall PreviousTextElement();
	bool __fastcall IsNext(TTextElement* TE);
	int __fastcall FirstChar();
	virtual int __fastcall LastChar();
	int __fastcall LastVisibleChar();
	bool __fastcall IsLineStart();
	bool __fastcall IsLineEnd();
	int __fastcall VisibleCharIndex(int ACharIndex);
	virtual System::Types::TRectF __fastcall Rects(int Line);
	void __fastcall SelectWordAt(int CharPos);
	System::UnicodeString __fastcall GetWordAt(int CharPos);
	void __fastcall ReplaceWordAt(int CharPos, const System::UnicodeString NewWord);
	void __fastcall IgnoreWordAt(int CharPos);
	void __fastcall SelectPara();
	virtual THtLineBlock* __fastcall FirstRun();
	virtual THtLineBlock* __fastcall LastRun();
	void __fastcall SetAndPrepareContent(const System::UnicodeString s);
	System::UnicodeString __fastcall VisibleText();
	int __fastcall VisibleLength();
	THtLineBlock* __fastcall SplitBlock(THtLineBlock* const LB, const float Offset);
	int __fastcall AbsoluteCharPosition(int CharIndex);
	float __fastcall LineHeight();
	__property System::UnicodeString Text = {read=GetText, write=fText};
	__property Htmlcss::TWhiteSpace WhiteSpace = {read=GetWhiteSpace, nodefault};
	__property System::UnicodeString Template = {read=fTemplate};
public:
	/* THtmlNode.Create */ inline __fastcall TTextElement(const System::UnicodeString ATag)/* overload */ : TElement(ATag) { }
	
};


typedef System::UnicodeString __fastcall (__closure *TGetUrlEvent)(THtDocument* Sender, const System::UnicodeString Url, TElement* Element);

typedef System::DynamicArray<System::Byte> _dt_Fmx_Fhtmldraw_1;
typedef _dt_Fmx_Fhtmldraw_1 __fastcall (__closure *TGetImageEvent)(THtDocument* Sender, const System::UnicodeString Url, TElement* Element);

typedef Htcanvas::THtImage* __fastcall (__closure *TGetImageObject)(THtDocument* Sender, const System::UnicodeString Url, TElement* Element);

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TDocSelection : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	int fSavedStart;
	int fSavedEnd;
	TElement* fStartElement;
	TElement* fEndElement;
	int __fastcall GetAbsoluteEnd();
	int __fastcall GetAbsoluteStart();
	void __fastcall SetAbsoluteEnd(int Value);
	void __fastcall SetAbsoluteStart(int Value);
	void __fastcall SetEndElement(TElement* const Value);
	void __fastcall SetStartElement(TElement* const Value);
	void __fastcall UpdateSelection();
	bool __fastcall GetAllSelected();
	System::UnicodeString __fastcall GetText();
	void __fastcall SetText(const System::UnicodeString Value);
	
protected:
	THtDocument* Document;
	
public:
	int StartPos;
	int EndPos;
	bool CellMode;
	bool SingleTable;
	System::Types::TPointF LeftPoint;
	System::Types::TPointF RightPoint;
	__fastcall TDocSelection(THtDocument* ADocument);
	bool __fastcall InSelection(TElement* const E);
	bool __fastcall PartiallyInSelection(TElement* const E);
	bool __fastcall Empty();
	bool __fastcall Inverted();
	bool __fastcall FullSelected(TElement* const E);
	TElement* __fastcall RealStartElement();
	TElement* __fastcall RealEndElement();
	int __fastcall RealStartPos();
	int __fastcall RealEndPos();
	int __fastcall SelectedRows();
	int __fastcall SelectedCols();
	void __fastcall ShrinktoText();
	void __fastcall Clear();
	void __fastcall SelectAll();
	void __fastcall SaveSelection();
	void __fastcall RestoreSelection();
	void __fastcall Invert();
	TElement* __fastcall TopElement();
	TElement* __fastcall SelectedTable();
	bool __fastcall AtPoint(int x, int y, /* out */ bool &Left);
	bool __fastcall IsTopSelectedCell(TElement* const E);
	int __fastcall SelectedFontCount();
	TElement* __fastcall FirstCell();
	TElement* __fastcall LastCell();
	TElement* __fastcall LastSelected();
	int __fastcall VisibleLength();
	__property int AbsoluteStart = {read=GetAbsoluteStart, write=SetAbsoluteStart, nodefault};
	__property int AbsoluteEnd = {read=GetAbsoluteEnd, write=SetAbsoluteEnd, nodefault};
	__property TElement* StartElement = {read=fStartElement, write=SetStartElement};
	__property TElement* EndElement = {read=fEndElement, write=SetEndElement};
	__property bool AllSelected = {read=GetAllSelected, nodefault};
	__property System::UnicodeString Text = {read=GetText, write=SetText};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~TDocSelection() { }
	
};

#pragma pack(pop)

typedef System::UnicodeString __fastcall (__closure *THtGetParamEvent)(TElement* const Element, const System::UnicodeString Param);

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtMouseEvent : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	int fButton;
	int fPageX;
	int fClientX;
	int fPageY;
	int fClientY;
	TElement* fTarget;
	bool fStopPropagation;
	System::Classes::TShiftState fShift;
	
public:
	void __fastcall StopPropagation();
	
__published:
	__property TElement* Target = {read=fTarget, write=fTarget};
	__property int Button = {read=fButton, write=fButton, nodefault};
	__property int ClientX = {read=fClientX, write=fClientX, nodefault};
	__property int ClientY = {read=fClientY, write=fClientY, nodefault};
	__property int PageX = {read=fPageX, write=fPageX, nodefault};
	__property int PageY = {read=fPageY, write=fPageY, nodefault};
	__property System::Classes::TShiftState Shift = {read=fShift, nodefault};
public:
	/* TObject.Create */ inline __fastcall THtMouseEvent() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtMouseEvent() { }
	
};

#pragma pack(pop)

typedef void __fastcall (__closure *THtDragEndEvent)(TElement* Element, const System::Types::TPoint &Point);

typedef void __fastcall (__closure *THtTableColumnMoveEvent)(TElement* Table, int OldIndex, int NewIndex);

struct DECLSPEC_DRECORD THtTextRec
{
public:
	int Page;
	System::Types::TRect R;
	TElement* E;
};


typedef bool __fastcall (__closure *TSpellCheckEvent)(TElement* Element, const System::UnicodeString Word);

typedef void __fastcall (__closure *TElementNotifyEvent)(TElement* Sender);

enum DECLSPEC_DENUM TTouchMarkerTracking : unsigned char { tmNone, tmLeft, tmRight };

typedef void __fastcall (__closure *TAfterControlCreated)(TElement* const AElement, System::TObject* const AControl);

typedef void __fastcall (__closure *TAniNotifyEvent)(THtDocument* const Sender, System::TObject* const AAnimation);

typedef void __fastcall (__closure *TNewPageEvent)(THtDocument* Sender, int Page);

typedef void __fastcall (__closure *TAfterImageLoadedEvent)(Htcanvas::THtImage* Sender);

typedef void __fastcall (__closure *THtCreateControlEvent)(THtDocument* Sender, TElement* const Element, Fmx::Controls::TControl* &Control);

class PASCALIMPLEMENTATION DECLSPEC_DRTTI TFormValuesList : public System::Classes::TStringList
{
	typedef System::Classes::TStringList inherited;
	
protected:
	THtDocument* Document;
	bool fInUpdate;
	virtual void __fastcall Put(int Index, const System::UnicodeString S);
public:
	/* TStringList.Create */ inline __fastcall TFormValuesList()/* overload */ : System::Classes::TStringList() { }
	/* TStringList.Create */ inline __fastcall TFormValuesList(bool OwnsObjects)/* overload */ : System::Classes::TStringList(OwnsObjects) { }
	/* TStringList.Create */ inline __fastcall TFormValuesList(System::WideChar QuoteChar, System::WideChar Delimiter)/* overload */ : System::Classes::TStringList(QuoteChar, Delimiter) { }
	/* TStringList.Create */ inline __fastcall TFormValuesList(System::WideChar QuoteChar, System::WideChar Delimiter, System::Classes::TStringsOptions Options)/* overload */ : System::Classes::TStringList(QuoteChar, Delimiter, Options) { }
	/* TStringList.Create */ inline __fastcall TFormValuesList(System::Types::TDuplicates Duplicates, bool Sorted, bool CaseSensitive)/* overload */ : System::Classes::TStringList(Duplicates, Sorted, CaseSensitive) { }
	/* TStringList.Destroy */ inline __fastcall virtual ~TFormValuesList() { }
	
};


struct DECLSPEC_DRECORD THtElementEvent
{
public:
	TElement* E;
	System::UnicodeString Event;
	System::Classes::TShiftState Shift;
};


typedef System::DynamicArray<THtElementEvent> THtElementEvents;

typedef THtElementEvent *PHtElementEvent;

enum DECLSPEC_DENUM THtDocumentOption : unsigned char { hoAddColMarks, hoAddRowMarks };

typedef System::Set<THtDocumentOption, THtDocumentOption::hoAddColMarks, THtDocumentOption::hoAddRowMarks> THtDocumentOptions;

class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtDocument : public TElement
{
	typedef TElement inherited;
	
	
private:
	typedef System::DynamicArray<THtTextRec> _THtDocument__1;
	
	
private:
	unsigned fDesignerSelectionColor;
	System::Classes::TNotifyEvent fOnClick;
	System::Classes::TNotifyEvent fOnRepaint;
	TAniNotifyEvent fOnAnimationEnd;
	TElementNotifyEvent fOnURLEnter;
	TElementNotifyEvent fOnUrlExit;
	TElementNotifyEvent fOnElementEnter;
	TElementNotifyEvent fOnElementExit;
	System::Classes::TNotifyEvent fBeforePaint;
	System::Classes::TNotifyEvent fOnSizeChanged;
	TGetUrlEvent fOnGetUrl;
	TGetImageObject fOnGetImageObject;
	TGetImageEvent fOnGetImage;
	TFlow* TempFlow;
	THtScriptAdapter* fScriptAdapter;
	bool fScriptAdapterCreated;
	Htmlcss::TCSSMedia fMedia;
	THtDragEndEvent fOnElementDragEnd;
	TElementNotifyEvent fOnElementResizeEnd;
	THtTableColumnMoveEvent fAfterTableColumnMoved;
	bool fShowImages;
	TFormValuesList* fFormValues;
	Htutils::TIDList* fZList;
	TSpellCheckEvent fOnSpellCheck;
	THtDragEndEvent fOnElementDragMoved;
	bool fTouchEnabled;
	Htcanvas::THtCanvasClass FCanvasClass;
	THtSelectHandleStyle fSelectHandleStyle;
	System::UnicodeString fTitle;
	System::TObject* fTagObject;
	System::UnicodeString fHighlightText;
	TAfterControlCreated fAfterControlCreated;
	bool fEnableAnimations;
	bool fEnableResize;
	bool fHideSelection;
	TNewPageEvent fOnNewPage;
	System::Types::TPoint fLastPaintOffset;
	bool fFullDocumentCached;
	bool fEditorMode;
	System::UnicodeString fCurrentFile;
	TAfterImageLoadedEvent fAfterImageLoaded;
	TAfterImageLoadedEvent fOnImageLoadFailed;
	THtCreateControlEvent fOnCreateControl;
	Htmlcss::THtColorConversionProc fOnColorConversion;
	bool fTransparent;
	bool fProportionalImageResize;
	TElementNotifyEvent fOnElementDeleted;
	THtDocumentOptions FOptions;
	TElement* FLastHoverElement;
	THtScriptAdapter* __fastcall GetScriptAdapter();
	System::Classes::TStringList* __fastcall GetFormValues();
	void __fastcall DrawParentBackground(System::TObject* const Canvas, const System::Types::TRect &R);
	void __fastcall SetDesignerSelectionColor(unsigned AValue);
	void __fastcall SetScriptAdapter(THtScriptAdapter* const Value);
	System::UnicodeString __fastcall GenerateColumnPreview(THtDocument* const PrintDoc);
	void __fastcall FindBodyElement();
	void __fastcall SetChanged(const bool Value);
	void __fastcall ProcessDragEvents(int X, int Y, System::Classes::TShiftState State);
	void __fastcall SetColorConversion(const Htmlcss::THtColorConversionProc Value);
	void __fastcall CheckImageColorMatrix();
	void __fastcall ShowSizingElementWidth();
	TElement* __fastcall GetElementbyAbsolutePosition(int Value, bool SelectRight = false);
	void __fastcall SetCanvasClass(const Htcanvas::THtCanvasClass Value);
	void __fastcall GetOrientation();
	void __fastcall GetPageMargins();
	TElement* __fastcall GetHead();
	Htmlpars::_di_IHtNodeList __fastcall GetStyleSheets();
	void __fastcall SetTransparent(const bool Value);
	float __fastcall GetLastPageHeight();
	int __fastcall GetDocOffsetX();
	int __fastcall GetDocOffsetY();
	
protected:
	Htutils::THtObjectList* Animations;
	System::Syncobjs::TCriticalSection* Sc;
	int IndexCounter;
	Fmx::Fhtmlgraph::THtImages* ImageCache;
	THtGetParamEvent fOnGetParam;
	System::Classes::TList* RunningElements;
	bool fChanged;
	bool fProcessingElementEvents;
	TElementList* fTransitionList;
	bool NeedDoubleRecalc;
	bool fInnerHTMLSelectionOnly;
	Htmlcss::TCSSOrientation NextPageOrientation;
	TSizingPointType SizingPointType;
	Htcanvas::THtPen* fBorderPen;
	bool HasFixedAttachment;
	bool HasBoxReflect;
	System::Syncobjs::TCriticalSection* AniSection;
	float fFontScale;
	System::Types::TPoint fMouseDownOffsets;
	System::Classes::TList* fDragOverList;
	bool fOnLoadExecuted;
	bool fNeedRecalc;
	System::Classes::TStringList* fProcessingInstructions;
	Htmlcss::TCSSWeightList* SL;
	Htmlcss::TCSSWeightList* BL;
	Htmlcss::TCSSWeightList* AL;
	THtElementEvents fElementEvents;
	bool fQuirksMode;
	bool PageHasContent;
	Htmlcss::TElementPosition fDragElementSavedPosition;
	void __fastcall Paint();
	virtual void __fastcall FindContainer();
	void __fastcall AddAnimation(System::TObject* const A);
	void __fastcall DeleteAnimation(System::TObject* const A);
	virtual System::UnicodeString __fastcall GetOuterHTML();
	virtual float __fastcall GetRealTop();
	void __fastcall AddTextMap(TElement* const E, const System::Types::TRect &R);
	void __fastcall DoAnimationEnd(Htmlani::TAbstractAnimation* const A);
	virtual int __fastcall GetScrollLeft();
	virtual int __fastcall GetScrollTop();
	virtual void __fastcall SetScrollLeft(const int Value);
	virtual void __fastcall SetScrollTop(const int Value);
	void __fastcall AddElementEvent(TElement* const E, const System::UnicodeString Event, System::Classes::TShiftState Shift);
	void __fastcall RunElementEvents();
	virtual bool __fastcall QuirksMode();
	virtual void __fastcall ResetStyle();
	void __fastcall NotifyElementDeleted(TElement* const Sender);
	
public:
	Htcanvas::THtBitmap* B;
	Fmx::Fhtmlgraph::TSurface* Surface;
	bool EnableSelection;
	Htmlcss::TCSSStyleSheet* Styles;
	bool NeedRepaint;
	bool SubscribedtoAnimation;
	System::Types::TPoint DragPoint;
	System::TObject* DestCanvas;
	System::Uitypes::TCursor Cursor;
	Fmx::Controls::TControl* Control;
	TDocSelection* Selection;
	bool DesignerGrid;
	System::Types::TRect CanvasViewPort;
	System::Types::TRectF ViewPort;
	bool Painting;
	bool Calculating;
	TElement* DragElement;
	TElement* SizingElement;
	bool BackgroundImageLoading;
	bool LazyImageLoading;
	float FDocOffsetX;
	float FDocOffsetY;
	bool fCacheReady;
	int DragX;
	int DragY;
	float Opacity;
	bool DoubleBuffered;
	THtDocument* ParentDocument;
	bool AdaptiveZoom;
	bool Visible;
	int Page;
	int HPage;
	float PageWidthMM;
	float PageHeightMM;
	Htmlcss::TCSSOrientation Orientation;
	THtMouseEvent* Event;
	int ClientWidth;
	int ClientHeight;
	int ScaledClientWidth;
	int ScaledClientHeight;
	int AdaptiveClientHeight;
	int DeviceWidth;
	bool EnablePrintedTextMap;
	_THtDocument__1 PrintedTextMap;
	int NextRealTop;
	int CalcCounter;
	unsigned DefaultBackgroundColor;
	unsigned DefaultTextColor;
	bool DefaultColorOnly;
	float DefaultFontSize;
	System::UnicodeString DefaultFontName;
	int MaxNonBreakPart;
	bool SpellChecking;
	TElement* BodyElement;
	bool ShowPageBreaks;
	bool FitInOnePage;
	TTouchMarkerTracking TouchMarkerTracking;
	float PageWidthPixels;
	float PageHeightPixels;
	bool Paged;
	bool RepeatPage;
	System::Uitypes::TCursor DefaultCursor;
	unsigned HighlightTextColor;
	TElement* ActiveTable;
	Htmlpars::THtmlEncoding Encoding;
	int Codepage;
	System::StaticArray<int, 4> PageMargins;
	int PaintCount;
	__classmethod System::DynamicArray<System::Byte> __fastcall HTMLtoPDF(const System::UnicodeString AHTML, const System::UnicodeString AStyles = System::UnicodeString());
	__classmethod void __fastcall HTMLtoPDFFile(const System::UnicodeString AHTML, const System::UnicodeString FileName);
	__fastcall THtDocument(const Htcanvas::THtCanvasClass ACanvasClass);
	__fastcall virtual ~THtDocument();
	HIDESBASE virtual void __fastcall Parse(const System::UnicodeString HTML, Htmlpars::THtmlEncoding AEncoding = (Htmlpars::THtmlEncoding)(0x0), int ACodePage = 0x0);
	void __fastcall LoadfromFile(const System::UnicodeString FileName);
	void __fastcall LoadfromStream(System::Classes::TStream* const AStream, Htmlpars::THtmlEncoding AEncoding = (Htmlpars::THtmlEncoding)(0x0), int ACodePage = 0x0);
	HIDESBASE void __fastcall Draw(System::TObject* const Canvas, const System::Types::TRect &AViewPort, const System::Types::TRect &AClipRect, const float ADocOffsetX = 0.000000E+00f, const float ADocOffsetY = 0.000000E+00f)/* overload */;
	HIDESBASE void __fastcall Draw(System::TObject* const Canvas, const System::Types::TRect &DrawRect)/* overload */;
	void __fastcall CalcSize(int FixedWidth = 0x0, int FixedHeight = 0x0);
	void __fastcall ResetCache();
	virtual void __fastcall SetInnerHTML(const System::UnicodeString s);
	virtual void __fastcall SetOuterHTML(const System::UnicodeString s);
	void __fastcall OnMouseMove(int X, int Y, System::Classes::TShiftState State);
	void __fastcall OnMouseDown(int X, int Y, bool Down, System::Classes::TShiftState Shift);
	void __fastcall OnMouseWheel(System::Classes::TShiftState Shift, int WheelDelta, const System::Types::TPoint &MousePos);
	void __fastcall DoOnClick(TElement* const Sender, System::Classes::TShiftState Shift);
	void __fastcall DoElementEnter(TElement* const Sender);
	void __fastcall DoElementExit(TElement* const Sender);
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall Animate(int Step);
	void __fastcall DeleteElementAnimations(TElement* const E);
	void __fastcall Recalc();
	void __fastcall RecalcStyles();
	void __fastcall RecalcIndexes();
	void __fastcall Refresh();
	System::UnicodeString __fastcall GetURL(const System::UnicodeString Url, TElement* const Element = (TElement*)(0x0));
	Htcanvas::THtImage* __fastcall GetImage(System::UnicodeString Url, TElement* const Element = (TElement*)(0x0));
	int __fastcall GenIndex();
	System::UnicodeString __fastcall GetSelectedText();
	System::UnicodeString __fastcall GetSelectedHTML();
	virtual void __fastcall Repaint();
	void __fastcall SubscribetoAnimation();
	void __fastcall AddRunningElement(TElement* const E);
	TElement* __fastcall GetElementbyId(const System::UnicodeString AID);
	void __fastcall GetElementsbyID(const System::UnicodeString ID, Htmlpars::THtNodeList* const List);
	void __fastcall GetElementsbyAttr(const System::UnicodeString AttrName, const System::UnicodeString AttrValue, Htmlpars::THtNodeList* const List);
	Htmlpars::_di_IHtNodeList __fastcall ElementsFromPoint(const float x, const float y);
	THtLineBlock* __fastcall GetLineBlockbyAbsoluteCharPosition(int &CharPos);
	__classmethod System::UnicodeString __fastcall ImageFiletoString(const System::UnicodeString FileName);
	__classmethod System::DynamicArray<System::Byte> __fastcall ImageFiletoBytes(const System::UnicodeString FileName);
	System::Types::TPointF __fastcall ViewporttoDocument(const System::Types::TPointF &P);
	float __fastcall PageBottom();
	System::UnicodeString __fastcall ImageListItem(System::TObject* const ImageList, int Index);
	System::DynamicArray<System::Byte> __fastcall ImageListItemtoBytes(System::TObject* const ImageList, int Index);
	TElement* __fastcall GetElementAt(int X, int Y, const System::UnicodeString ATag = System::UnicodeString(), const System::UnicodeString AStyleClass = System::UnicodeString());
	bool __fastcall NeedFullRepaint();
	virtual Htmlpars::THtmlNodeClass __fastcall GetElementClass(const System::UnicodeString Tag, Htmlpars::THtmlNode* const ARoot = (Htmlpars::THtmlNode*)(0x0));
	void __fastcall ResetImageCache();
	void __fastcall GeneratePagesForPrint(const float APageWidthMM = 0.000000E+00f, const float APageHeightMM = 0.000000E+00f, bool AFitInOnePage = false, const int ATopOffset = 0x0);
	System::UnicodeString __fastcall GeneratePrintPreviewTemplate(THtDocument* PrintDoc, int Zoom = 0x64, int HPages = 0x1, int VPages = 0x1, bool ColumnView = false);
	void __fastcall GetPageBounds(Htmlcss::TCSSOrientation CustomOrientation = (Htmlcss::TCSSOrientation)(0x2), const System::UnicodeString CustomPageSize = System::UnicodeString(), int DefaultMarginMM = 0x4);
	void __fastcall Print(System::TObject* PrintDialog = (System::TObject*)(0x0));
	TTextElement* __fastcall GetPrintedTextAt(int page, int x, int y);
	void __fastcall SaveToFileANSI(const System::UnicodeString FileName, unsigned ACodePage = (unsigned)(0x0));
	void __fastcall SaveToFileANSIEncoded(const System::UnicodeString FileName);
	void __fastcall SaveToFileUTF8(const System::UnicodeString FileName);
	void __fastcall ClearSharedImages();
	void __fastcall SavetoFileUnicode(const System::UnicodeString FileName);
	void __fastcall SavetoFile(const System::UnicodeString FileName, Htmlpars::THtmlEncoding AEncoding = (Htmlpars::THtmlEncoding)(0x1));
	void __fastcall SavetoLocalFile(const System::UnicodeString FileName, Htmlpars::THtmlEncoding AEncoding = (Htmlpars::THtmlEncoding)(0x1));
	void __fastcall SavetoStream(System::Classes::TStream* const AStream, Htmlpars::THtmlEncoding AEncoding = (Htmlpars::THtmlEncoding)(0x1));
	void __fastcall GetNearestElement(int x, int y, /* out */ TElement* &E, /* out */ int &CharPos);
	TElement* __fastcall FindText(const System::UnicodeString Text, int &TextPos, TElement* StartElement, bool Down, bool CaseSensitive);
	bool __fastcall FormValid();
	bool __fastcall AllImagesLoaded();
	TElement* __fastcall ElementbyAbsoluteTagIndex(int AIndex);
	void __fastcall SetViewPortOrigin(const int OriginX, const int OriginY);
	virtual bool __fastcall GetFirstWord(/* out */ THtWord &W);
	bool __fastcall GetNextWord(THtWord &W, bool LettersOnly = false);
	bool __fastcall ReplaceWord(THtWord &W, const System::UnicodeString NewText);
	TElement* __fastcall AddStyleElement(const System::UnicodeString StyleContent);
	TElement* __fastcall AddScriptElement(const System::UnicodeString ScriptContent);
	virtual TElement* __fastcall CreateElement(const System::UnicodeString ATag);
	virtual TElement* __fastcall CreateTextNode(const System::UnicodeString AContent);
	void __fastcall ClearElementsEvents();
	__property THtScriptAdapter* ScriptAdapter = {read=GetScriptAdapter, write=SetScriptAdapter};
	__property System::Classes::TNotifyEvent BeforePaint = {read=fBeforePaint, write=fBeforePaint};
	__property TGetUrlEvent OnGetUrl = {read=fOnGetUrl, write=fOnGetUrl};
	__property THtGetParamEvent OnGetParam = {read=fOnGetParam, write=fOnGetParam};
	__property TGetImageEvent OnGetImage = {read=fOnGetImage, write=fOnGetImage};
	__property TGetImageObject OnGetImageObject = {read=fOnGetImageObject, write=fOnGetImageObject};
	__property System::Classes::TNotifyEvent OnRepaint = {read=fOnRepaint, write=fOnRepaint};
	__property System::Classes::TNotifyEvent OnClick = {read=fOnClick, write=fOnClick};
	__property TElementNotifyEvent OnURLEnter = {read=fOnURLEnter, write=fOnURLEnter};
	__property TElementNotifyEvent OnURLExit = {read=fOnUrlExit, write=fOnUrlExit};
	__property TElementNotifyEvent OnElementEnter = {read=fOnElementEnter, write=fOnElementEnter};
	__property TElementNotifyEvent OnElementExit = {read=fOnElementExit, write=fOnElementExit};
	__property System::Classes::TNotifyEvent OnSizeChanged = {read=fOnSizeChanged, write=fOnSizeChanged};
	__property THtDragEndEvent OnElementDragEnd = {read=fOnElementDragEnd, write=fOnElementDragEnd};
	__property THtDragEndEvent OnElementDragMoved = {read=fOnElementDragMoved, write=fOnElementDragMoved};
	__property TElementNotifyEvent OnElementResizeEnd = {read=fOnElementResizeEnd, write=fOnElementResizeEnd};
	__property TNewPageEvent OnNewPage = {read=fOnNewPage, write=fOnNewPage};
	__property THtTableColumnMoveEvent AfterTableColumnMoved = {read=fAfterTableColumnMoved, write=fAfterTableColumnMoved};
	__property TSpellCheckEvent OnSpellCheck = {read=fOnSpellCheck, write=fOnSpellCheck};
	__property THtCreateControlEvent OnCreateControl = {read=fOnCreateControl, write=fOnCreateControl};
	__property bool TouchEnabled = {read=fTouchEnabled, write=fTouchEnabled, nodefault};
	__property Htcanvas::THtCanvasClass CanvasClass = {read=FCanvasClass, write=SetCanvasClass};
	__property THtSelectHandleStyle SelectHandleStyle = {read=fSelectHandleStyle, write=fSelectHandleStyle, nodefault};
	__property System::UnicodeString Title = {read=fTitle, write=fTitle};
	__property System::TObject* TagObject = {read=fTagObject, write=fTagObject};
	__property System::UnicodeString HighlightText = {read=fHighlightText, write=fHighlightText};
	__property bool Changed = {read=fChanged, write=SetChanged, nodefault};
	__property System::UnicodeString SelectedText = {read=GetSelectedText};
	__property Htmlcss::TCSSMedia Media = {read=fMedia, write=fMedia, nodefault};
	__property bool ShowImages = {read=fShowImages, write=fShowImages, nodefault};
	__property System::Classes::TStringList* FormValues = {read=GetFormValues};
	__property TAfterControlCreated AfterControlCreated = {read=fAfterControlCreated, write=fAfterControlCreated};
	__property TAniNotifyEvent OnAnimationEnd = {read=fOnAnimationEnd, write=fOnAnimationEnd};
	__property TElementNotifyEvent OnElementDeleted = {read=fOnElementDeleted, write=fOnElementDeleted};
	__property bool EnableAnimations = {read=fEnableAnimations, write=fEnableAnimations, nodefault};
	__property bool EnableResize = {read=fEnableResize, write=fEnableResize, nodefault};
	__property bool HideSelection = {read=fHideSelection, write=fHideSelection, nodefault};
	__property bool EditorMode = {read=fEditorMode, write=fEditorMode, nodefault};
	__property System::UnicodeString CurrentFile = {read=fCurrentFile, write=fCurrentFile};
	__property TAfterImageLoadedEvent AfterImageLoaded = {read=fAfterImageLoaded, write=fAfterImageLoaded};
	__property TAfterImageLoadedEvent OnImageLoadedFailed = {read=fOnImageLoadFailed, write=fOnImageLoadFailed};
	__property bool NeedRecalc = {read=fNeedRecalc, write=fNeedRecalc, nodefault};
	__property System::Classes::TStringList* ProcessingInstructins = {read=fProcessingInstructions};
	__property Htmlcss::THtColorConversionProc OnColorConversion = {read=fOnColorConversion, write=SetColorConversion};
	__property bool Transparent = {read=fTransparent, write=SetTransparent, nodefault};
	__property bool ProportionalImageResize = {read=fProportionalImageResize, write=fProportionalImageResize, nodefault};
	__property unsigned DesignerSelectionColor = {read=fDesignerSelectionColor, write=SetDesignerSelectionColor, nodefault};
	__property TElement* Body = {read=BodyElement};
	__property TElement* Head = {read=GetHead};
	__property Htmlpars::_di_IHtNodeList StyleSheets = {read=GetStyleSheets};
	__property float LastPageHeight = {read=GetLastPageHeight};
	__property int DocOffsetX = {read=GetDocOffsetX, nodefault};
	__property int DocOffsetY = {read=GetDocOffsetY, nodefault};
	__property THtDocumentOptions Options = {read=FOptions, write=FOptions, nodefault};
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TAnimationThread : public Htmlani::TBaseAnimationThread
{
	typedef Htmlani::TBaseAnimationThread inherited;
	
protected:
	virtual bool __fastcall AnimateDoc(System::TObject* const Doc, int AStep, /* out */ bool &NeedRepaint);
	virtual void __fastcall RepaintDoc(System::TObject* const Doc);
public:
	/* TBaseAnimationThread.Create */ inline __fastcall virtual TAnimationThread() : Htmlani::TBaseAnimationThread() { }
	/* TBaseAnimationThread.Destroy */ inline __fastcall virtual ~TAnimationThread() { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtVirtualImageSource : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	virtual bool __fastcall GetImage(const System::UnicodeString URL, System::DynamicArray<System::Byte> &ImageData) = 0 ;
public:
	/* TObject.Create */ inline __fastcall THtVirtualImageSource() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtVirtualImageSource() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtVirtualImageRes : public THtVirtualImageSource
{
	typedef THtVirtualImageSource inherited;
	
public:
	virtual bool __fastcall GetImage(const System::UnicodeString URL, System::DynamicArray<System::Byte> &ImageData);
public:
	/* TObject.Create */ inline __fastcall THtVirtualImageRes() : THtVirtualImageSource() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtVirtualImageRes() { }
	
};

#pragma pack(pop)

__interface  INTERFACE_UUID("{6196871B-1E0E-4E84-BFA3-4E187A99AEB1}") IHtGlobal  : public System::IInterface 
{
	virtual CHtScriptAdapter __fastcall GetScriptAdapterClass() = 0 ;
	virtual void __fastcall SetScriptAdapterClass(CHtScriptAdapter AVal) = 0 ;
	virtual TGetUrlEvent __fastcall GetOnGetUrl() = 0 ;
	virtual void __fastcall SetOnGetUrl(TGetUrlEvent AVal) = 0 ;
	virtual System::Classes::TStrings* __fastcall GetStyles() = 0 ;
	virtual void __fastcall SetStyles(System::Classes::TStrings* L) = 0 ;
	virtual System::UnicodeString __fastcall GetURL(THtDocument* Sender, const System::UnicodeString Url, TElement* Element = (TElement*)(0x0)) = 0 ;
	virtual void __fastcall LoadImage(THtDocument* const Doc, const System::UnicodeString Url, Htcanvas::THtImage* const Image) = 0 ;
	virtual void __fastcall UnsubscribeLoads(THtDocument* const Doc) = 0 ;
	virtual Htmlcss::TCSSStyleSheet* __fastcall StyleSheet() = 0 ;
	virtual bool __fastcall IsVirtualImage(const System::UnicodeString Url) = 0 ;
	virtual bool __fastcall GetImage(const System::UnicodeString URL, System::DynamicArray<System::Byte> &ImageData) = 0 ;
	virtual void __fastcall RegisterVirtualImageSource(const System::UnicodeString SourceName, THtVirtualImageSource* const AImageSource) = 0 ;
	__property System::Classes::TStrings* Styles = {read=GetStyles, write=SetStyles};
	__property CHtScriptAdapter ScriptAdapterClass = {read=GetScriptAdapterClass, write=SetScriptAdapterClass};
	__property TGetUrlEvent OnGetUrl = {read=GetOnGetUrl, write=SetOnGetUrl};
};

class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtGlobal : public System::TInterfacedObject
{
	typedef System::TInterfacedObject inherited;
	
private:
	System::Classes::TStrings* fStyles;
	System::Classes::TStrings* fImageSources;
	Htmlcss::TCSSStyleSheet* fStyleSheet;
	TGetUrlEvent fOnGetUrl;
	CHtScriptAdapter fScriptAdapterClass;
	int lastline;
	CHtScriptAdapter __fastcall GetScriptAdapterClass();
	void __fastcall SetScriptAdapterClass(CHtScriptAdapter AVal);
	TGetUrlEvent __fastcall GetOnGetUrl();
	void __fastcall SetOnGetUrl(TGetUrlEvent AVal);
	System::Classes::TStrings* __fastcall GetStyles();
	void __fastcall SetStyles(System::Classes::TStrings* L);
	
public:
	__fastcall virtual THtGlobal();
	__fastcall virtual ~THtGlobal();
	System::UnicodeString __fastcall GetURL(THtDocument* Sender, const System::UnicodeString Url, TElement* Element = (TElement*)(0x0));
	void __fastcall LoadImage(THtDocument* const Doc, const System::UnicodeString Url, Htcanvas::THtImage* const Image);
	void __fastcall UnsubscribeLoads(THtDocument* const Doc);
	Htmlcss::TCSSStyleSheet* __fastcall StyleSheet();
	bool __fastcall IsVirtualImage(const System::UnicodeString Url);
	bool __fastcall GetImage(const System::UnicodeString URL, System::DynamicArray<System::Byte> &ImageData);
	void __fastcall RegisterVirtualImageSource(const System::UnicodeString SourceName, THtVirtualImageSource* const AImageSource);
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
	__property CHtScriptAdapter ScriptAdapterClass = {read=fScriptAdapterClass, write=fScriptAdapterClass};
	__property TGetUrlEvent OnGetUrl = {read=fOnGetUrl, write=fOnGetUrl};
private:
	void *__IHtGlobal;	// IHtGlobal 
	
public:
	#if defined(MANAGED_INTERFACE_OPERATORS)
	// {6196871B-1E0E-4E84-BFA3-4E187A99AEB1}
	operator _di_IHtGlobal()
	{
		_di_IHtGlobal intf;
		this->GetInterface(intf);
		return intf;
	}
	#else
	operator IHtGlobal*(void) { return (IHtGlobal*)&__IHtGlobal; }
	#endif
	
};


typedef void __fastcall (__closure *TImageLoadedEvent)(const System::UnicodeString Url, const System::UnicodeString ImageData);

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TImageLoadRec : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString Url;
	THtDocument* Doc;
	Htcanvas::THtImage* Image;
public:
	/* TObject.Create */ inline __fastcall TImageLoadRec() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TImageLoadRec() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtImageLoader : public System::Classes::TThread
{
	typedef System::Classes::TThread inherited;
	
private:
	Htutils::THtObjectList* FQueue;
	System::Syncobjs::TCriticalSection* fSection;
	System::Syncobjs::TCriticalSection* fQueueSection;
	TImageLoadRec* fCurrent;
	
protected:
	bool __fastcall CheckAllLoaded(THtDocument* const Doc);
	
public:
	__fastcall virtual THtImageLoader();
	__fastcall virtual ~THtImageLoader();
	virtual void __fastcall Execute();
	void __fastcall LoadImage(const System::UnicodeString Url, THtDocument* const Doc, Htcanvas::THtImage* const Image);
	void __fastcall Unsubscribe(THtDocument* const Doc);
};


//-- var, const, procedure ---------------------------------------------------
#define WordDividers L"\n\r \u00a0+-,.:;/\\=[]()!~`<>\"'|?\u2026*<>"
extern DELPHI_PACKAGE unsigned __fastcall RealColor(System::Uitypes::TColor C);
extern DELPHI_PACKAGE TAnimationThread* __fastcall HtAnimationThread(void);
extern DELPHI_PACKAGE void __fastcall HtDestroyAnimationThread(void);
extern DELPHI_PACKAGE void __fastcall HtDestroyImageThread(void);
extern DELPHI_PACKAGE _di_IHtGlobal __fastcall HtGlobal(void);
extern DELPHI_PACKAGE void __fastcall InstallHtGlobal(const _di_IHtGlobal AGlobal);
extern DELPHI_PACKAGE void __fastcall HtRegisterElementClass(const System::UnicodeString Tag, const THtElementClass ElementClass);
extern DELPHI_PACKAGE THtElementClass __fastcall HtGetElementClass(const System::UnicodeString Tag);
}	/* namespace Fhtmldraw */
}	/* namespace Fmx */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX_FHTMLDRAW)
using namespace Fmx::Fhtmldraw;
#endif
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX)
using namespace Fmx;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Fmx_FhtmldrawHPP
