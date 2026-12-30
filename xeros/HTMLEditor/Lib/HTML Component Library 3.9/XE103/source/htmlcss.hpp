// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htmlcss.pas' rev: 33.00 (Windows)

#ifndef HtmlcssHPP
#define HtmlcssHPP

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
#include <htmlpars.hpp>
#include <htutils.hpp>
#include <htdictionary.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htmlcss
{
//-- forward type declarations -----------------------------------------------
struct TCSSToken;
class DELPHICLASS TCSSTokenizer;
struct TCSSTokenSequence;
struct TCSSClassRec;
class DELPHICLASS TCSSSelector;
class DELPHICLASS TCSSSelectors;
struct TCSSValue;
class DELPHICLASS TCSSWeightList;
struct TCSSImport;
class DELPHICLASS TCSSSection;
class DELPHICLASS TCSSParser;
class DELPHICLASS TCSSStyleMap;
class DELPHICLASS TCSSKeyFrameList;
class DELPHICLASS TCSSKeyFrameMap;
class DELPHICLASS TCSSStyleSheet;
class DELPHICLASS TBaseSurface;
struct TMeasure;
struct THtBorderStyle;
class DELPHICLASS THtBorder;
struct TGradientStop;
struct TGradient;
class DELPHICLASS TBaseHtImage;
class DELPHICLASS TElementBackground;
class DELPHICLASS TCSSTransition;
class DELPHICLASS TCSSAnimation;
struct TTransformItem;
class DELPHICLASS TTransform;
class DELPHICLASS TBoxReflect;
class DELPHICLASS TElementShadow;
class DELPHICLASS THtShadowCache;
struct TCSSCounter;
class DELPHICLASS TBaseElementStyle;
struct TBlockSideRec;
class DELPHICLASS TBlockSide;
class DELPHICLASS TBlockFloats;
class DELPHICLASS TStyledHTMLNode;
class DELPHICLASS TJQueryProcessor;
class DELPHICLASS ECSSParserError;
struct TPageSize;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM TMeasureUnit : unsigned char { muPX, muPercent, muIN, muMM, muPt, muCM, muEM, muEX, muPC, muMS, muS, muREM, muVW, muVH, muDeg, muNone };

enum DECLSPEC_DENUM TVAlign : unsigned char { vaBaseLine, vaTop, vaBottom, vaMiddle, vaSub, vaSuper, vaTextTop, vaTextBottom };

enum DECLSPEC_DENUM THAlign : unsigned char { thInherit, thStart, thEnd, thLeftJustify, thRightJustify, thCenter, thJustify, thXCenter };

enum DECLSPEC_DENUM TLineStyle : unsigned char { lsNone, lsHidden, lsSolid, lsDotted, lsDashed, lsDouble, lsGroove, lsRidge, lsInset, lsOutset };

enum DECLSPEC_DENUM TDisplayStyle : unsigned char { dsInline, dsBlock, dsInlineBlock, dsNone, dsTable, dsTableRow, dsTableRowGroup, dsTableCell, dsListItem, dsFlex, dsInlineFlex, dsInlineTable };

enum DECLSPEC_DENUM TFlexDirection : unsigned char { fdRow, fdRowReverse, fdColumn, fdColumnReverse };

enum DECLSPEC_DENUM TElementClear : unsigned char { ecLeft, ecRight };

enum DECLSPEC_DENUM TElementCursor : unsigned char { ecAuto, ecCrossHair, ecDefault, ecPointer, ecText };

enum DECLSPEC_DENUM TElementPosition : unsigned char { epStatic, epRelative, epAbsolute, epFixed, epInherit, epRunning };

enum DECLSPEC_DENUM TElementResize : unsigned char { erNone, erBoth, erHorizontal, erVertical };

enum DECLSPEC_DENUM TWhiteSpace : unsigned char { wsNormal, wsNowrap, wsPre, wsPreLine, wsPreWrap, wsInherit };

enum DECLSPEC_DENUM TCSSWordWrap : unsigned char { wwNormal, wwBreakWord };

enum DECLSPEC_DENUM TTransformType : unsigned char { ttNone, ttTranslate, ttTranslateX, ttTranslateY, ttTranslateZ, ttTranslate3d, ttRotate, ttRotateX, ttSkew, ttScale, ttScaleX, ttScaleY, ttMatrix };

enum DECLSPEC_DENUM TListStyleType : unsigned char { lstCircle, lstNone, lstDisk, lstSquare, lstDecimal, lstLowerAlpha, lstUpperAlpha, lstLowerLatin, lstUpperLatin, lstLowerRoman, lstUpperRoman };

enum DECLSPEC_DENUM TElementOverflow : unsigned char { eoVisible, eoHidden, eoScroll, eoAuto, eoInherit };

enum DECLSPEC_DENUM TBorderCollapse : unsigned char { bcSeparate, bcCollapse, bcInherit };

enum DECLSPEC_DENUM TCSSAppearance : unsigned char { caNone, caButton, caCheckbox, caRadio };

enum DECLSPEC_DENUM TBackgroundSize : unsigned char { bsAuto, bsSize, bsCover, bsContain };

enum DECLSPEC_DENUM TBackgroundRepeat : unsigned char { brRepeat, brRepeatX, brRepeatY, brNoRepeat, brInherit };

enum DECLSPEC_DENUM TBackgroundOrigin : unsigned char { boPaddingBox, boBorderBox, boContentBox };

enum DECLSPEC_DENUM TBackgroundAttachment : unsigned char { baScroll, baFixed, baInherit };

enum DECLSPEC_DENUM TGradientDirection : unsigned char { gsTop, gsLeft, gsRight, gsBottom, gsTopLeft, gsTopRight, gsBottomLeft, gsBottomRight };

enum DECLSPEC_DENUM TCSSPseudoClass : unsigned char { pcNone, pcLink, pcHover, pcActive, pcVisited, pcFocus, pcBefore, pcAfter, pcFirstLetter, pcFirstChild, pcLastChild, pcOnlyChild, pcNthChild, pcFirstOfType, pcChecked, pcEmpty, pcTarget, pcValid, pcInvalid };

typedef System::Set<TCSSPseudoClass, TCSSPseudoClass::pcNone, TCSSPseudoClass::pcInvalid> TCSSPseudo;

enum DECLSPEC_DENUM TSelectorPosition : unsigned char { spDescendant, spChild, spSibling, spAllSiblings };

enum DECLSPEC_DENUM TCSSDirection : unsigned char { cdLTR, cdRTL, cdInherit };

enum DECLSPEC_DENUM TCSSPageBreak : unsigned char { pbAuto, pbAlways, pbAvoid, pbLeft, pbRight, pbInherit };

enum DECLSPEC_DENUM TCSSDraggable : unsigned char { dgFalse, dgTrue, dgAuto };

enum DECLSPEC_DENUM TCSSTiming : unsigned char { tmEase, tmEaseIn, tmEaseOut, tmEaseInOut, tmLinear };

enum DECLSPEC_DENUM TCSSMedia : unsigned char { cmAll, cmAural, cmBraille, cmHandheld, cmPrint, cmProjection, cmScreen, cmTV, cmUnknown };

typedef System::Set<TCSSMedia, TCSSMedia::cmAll, TCSSMedia::cmUnknown> TCSSMedias;

enum DECLSPEC_DENUM TCSSBoxReflect : unsigned char { brNone, brBelow, brAbove, brLeft, brRight };

enum DECLSPEC_DENUM TCSSTextTransform : unsigned char { cttNone, cttLowerCase, cttUpperCase, cttCapitalize, cttInherit };

enum DECLSPEC_DENUM TFloat : unsigned char { fNone, fLeft, fRight, fInherit };

enum DECLSPEC_DENUM TBoxSizing : unsigned char { bsContentbox, bsBorderbox, bsPaddingbox, bsInherit };

enum DECLSPEC_DENUM TCSSTextOverflow : unsigned char { toClip, toEllipsis };

enum DECLSPEC_DENUM TCSSOrientation : unsigned char { coPortrait, coLandscape, coDefault };

enum DECLSPEC_DENUM TCSSTableLayout : unsigned char { tlAuto, tlFixed };

enum DECLSPEC_DENUM TCSSVisibility : unsigned char { cvVisible, cvHidden };

enum DECLSPEC_DENUM TCSSPointerEvents : unsigned char { peAuto, peNone };

enum DECLSPEC_DENUM TCSSSizeFlag : unsigned char { sfFixedWidth, sfDefiniteWidth, sfFixedOuterDelta, sfDefiniteOuterDelta, sfFixedMinWidth, sfDefiniteMinWidth, sfFixedMaxWidth, sfDefiniteMaxWidth, sfFixedHeight, sfDefiniteHeight, sfFixedOuterVDelta, sfDefiniteOuterVDelta, sfFixedMinHeight, sfDefiniteMinHeight, sfFixedMaxHeight, sfDefiniteMaxHeight, sfGrowToContainer };

enum DECLSPEC_DENUM TCSSTokenType : unsigned char { ctUnknown, ctIdent, ctAtKeyword, ctString, ctBlockStart, ctBlockEnd, ctHash, ctNumber, ctPercentage, ctDimension, ctURI, ctCDO, ctCDC, ctComment, ctFunction, ctColon, ctSemicolon, ctComma, ctOpenPar, ctClosePar, ctDelimiter, ctOpenBr, ctCloseBr, ctSpace };

struct DECLSPEC_DRECORD TCSSToken
{
public:
	TCSSTokenType CType;
	System::UnicodeString Name;
	int StartPos;
	int EndPos;
	int Flags;
	
public:
	union
	{
		struct 
		{
			unsigned Color;
		};
		struct 
		{
			float AsFloat;
			TMeasureUnit MUnit;
		};
		
	};
};


typedef TCSSToken *PCSSToken;

typedef System::DynamicArray<TCSSToken> TCSSTokens;

typedef TCSSTokens *PCSSTokens;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TCSSTokenizer : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	Htmlpars::TStringParser* SP;
	bool fConvertNumbers;
	void __fastcall Next(TCSSTokenType TT);
	void __fastcall ReadString();
	void __fastcall ReadURI();
	void __fastcall ReadNumber();
	void __fastcall ReadComment();
	void __fastcall ReadIdent();
	void __fastcall ReadAt();
	void __fastcall ReadHash();
	unsigned __fastcall Escape();
	
public:
	TCSSToken Token;
	bool Empty;
	__fastcall TCSSTokenizer(const System::UnicodeString s, bool ConvertNumbers);
	__fastcall virtual ~TCSSTokenizer();
	bool __fastcall NextToken();
};

#pragma pack(pop)

typedef void __fastcall (*THtColorConversionProc)(unsigned &Color);

struct DECLSPEC_DRECORD TCSSTokenSequence
{
private:
	int Index;
	TCSSTokens *fPTokens;
	
public:
	int Count;
	TCSSToken *T;
	bool Eof;
	THtColorConversionProc Conversion;
	void __fastcall Init(const PCSSTokens PTokens, THtColorConversionProc AConversion);
	bool __fastcall Next(int Steps = 0x1);
	bool __fastcall ReadColor(/* out */ unsigned &Color);
};


struct DECLSPEC_DRECORD TCSSClassRec
{
public:
	System::UnicodeString s;
	int hash;
};


typedef TCSSClassRec *PCSSClassRec;

typedef System::DynamicArray<TCSSClassRec> TClassesArray;

typedef TClassesArray *PClassesArray;

typedef bool __fastcall (__closure *TCSSSelectorTestProc)(TStyledHTMLNode* const E, const TCSSPseudo APseudo);

class PASCALIMPLEMENTATION TCSSSelector : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<TCSSSelector*> _TCSSSelector__1;
	
	
private:
	TCSSPseudoClass FirstPseudo;
	int PseudoCount;
	bool __fastcall TestAll(TStyledHTMLNode* const E, const TCSSPseudo APseudo);
	bool __fastcall TestTag(TStyledHTMLNode* const E, const TCSSPseudo APseudo);
	bool __fastcall TestUniversal(TStyledHTMLNode* const E, const TCSSPseudo APseudo);
	bool __fastcall TestID(TStyledHTMLNode* const E, const TCSSPseudo APseudo);
	bool __fastcall TestClass(TStyledHTMLNode* const E, const TCSSPseudo APseudo);
	bool __fastcall TestTagClass(TStyledHTMLNode* const E, const TCSSPseudo APseudo);
	bool __fastcall TestPCCondition(TStyledHTMLNode* const E, const TCSSPseudo APseudo);
	bool __fastcall TestCondition(TStyledHTMLNode* const E);
	bool __fastcall TestPCClass(TStyledHTMLNode* const E, const TCSSPseudo APseudo);
	
protected:
	void __fastcall DetermineTestProc();
	
public:
	TSelectorPosition Position;
	System::UnicodeString Tag;
	System::UnicodeString ID;
	System::UnicodeString Condition;
	bool Universal;
	TClassesArray Classes;
	TCSSPseudo Pseudo;
	int PseudoParam;
	TCSSSelector* Child;
	TCSSSelector* Parent;
	_TCSSSelector__1 SNot;
	TCSSSection* Section;
	unsigned Weight;
	int CreationIndex;
	int StartPos;
	int EndPos;
	TCSSSelectorTestProc Test;
	__fastcall TCSSSelector(TCSSSelector* const AParent);
	__fastcall virtual ~TCSSSelector();
	int __fastcall CalcWeight();
	void __fastcall AddClass(const System::UnicodeString AClass);
	void __fastcall AddPseudo(const System::UnicodeString APseudo, const PCSSToken PValue = (PCSSToken)(0x0));
	System::UnicodeString __fastcall AsString();
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TCSSSelectors : public Htutils::THtObjectList
{
	typedef Htutils::THtObjectList inherited;
	
public:
	TCSSSelector* operator[](int Index) { return this->Selectors[Index]; }
	
private:
	TCSSSelector* __fastcall GetSelector(int Index);
	
public:
	System::UnicodeString Key;
	int StartPos;
	int EndPos;
	void __fastcall DistinctAdd(TCSSSelector* const SL);
	__property TCSSSelector* Selectors[int Index] = {read=GetSelector/*, default*/};
public:
	/* THtObjectList.Create */ inline __fastcall virtual TCSSSelectors(bool AOwnsObjects) : Htutils::THtObjectList(AOwnsObjects) { }
	/* THtObjectList.Destroy */ inline __fastcall virtual ~TCSSSelectors() { }
	
};

#pragma pack(pop)

typedef TCSSValue *PCSSValue;

typedef void __fastcall (__closure *TCSSValueProc)(const PCSSValue Value, TCSSTokenSequence &TS);

struct DECLSPEC_DRECORD TCSSValue
{
public:
	System::UnicodeString Name;
	TCSSToken Prop;
	TCSSTokens Value;
	bool Important;
	void *Proc;
};


typedef System::DynamicArray<TCSSValue> TCSSValues;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TCSSWeightList : public Htutils::TIDList
{
	typedef Htutils::TIDList inherited;
	
public:
	PCSSValue operator[](int Index) { return this->Values[Index]; }
	
private:
	PCSSValue __fastcall GetValue(int Index);
	
public:
	THtColorConversionProc ColorConversion;
	__fastcall TCSSWeightList(int ACapacity, THtColorConversionProc AColorConversion);
	void __fastcall AddValue(unsigned Weight, unsigned SelectorIndex, PCSSValue PValues);
	__property PCSSValue Values[int Index] = {read=GetValue/*, default*/};
public:
	/* TIDList.Destroy */ inline __fastcall virtual ~TCSSWeightList() { }
	
};

#pragma pack(pop)

struct DECLSPEC_DRECORD TCSSImport
{
public:
	TCSSToken URI;
	TCSSTokens Media;
};


typedef System::DynamicArray<TCSSImport> TCSSImports;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TCSSSection : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	bool __fastcall CheckMedia(const TCSSMedia M, int AMediaWidth, int AMediaDeviceWidth);
	
public:
	TCSSSelectors* Selectors;
	TCSSValues Values;
	int AtIndex;
	int BlockStartPos;
	int BlockEndPos;
	TCSSMedias Medias;
	int MinWidth;
	int MaxWidth;
	int MinDeviceWidth;
	int MaxDeviceWidth;
	bool Custom;
	bool FontFace;
	__fastcall TCSSSection(bool FOwnsSelectors);
	__fastcall virtual ~TCSSSection();
	void __fastcall AddSelector(TCSSSelector* const S);
	void __fastcall AddValue(const TCSSValue &V);
	void __fastcall DeleteValue(int Index);
	System::UnicodeString __fastcall AsString();
	System::UnicodeString __fastcall AsInlineString();
	TCSSTokens __fastcall ValuebyName(const System::UnicodeString Name);
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TCSSParser : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	TCSSTokenizer* Tokenizer;
	System::Classes::TList* L;
	int CurrentAt;
	TCSSMedias CurrentMedias;
	int CurrentMinWidth;
	int CurrentMaxWidth;
	int CurrentMinDeviceWidth;
	int CurrentMaxDeviceWidth;
	bool fConvertNumbers;
	void __fastcall SkipSection();
	void __fastcall ClearList();
	void __fastcall AddToken();
	void __fastcall AddSelector();
	void __fastcall AddValue();
	void __fastcall SkipValue();
	void __fastcall AddImport();
	void __fastcall AddAtKeyword();
	void __fastcall PrepareValue(PCSSValue PS);
	
public:
	TCSSSection* Section;
	System::Classes::TStringList* AtSelectors;
	TCSSImports Imports;
	System::UnicodeString Charset;
	System::UnicodeString KeyFrameName;
	__fastcall TCSSParser(const System::UnicodeString s, bool ConvertNumbers);
	__fastcall virtual ~TCSSParser();
	bool __fastcall NextSection();
	TCSSTokens __fastcall ParseValue();
};

#pragma pack(pop)

struct DECLSPEC_DRECORD Htmlcss__7
{
public:
	TCSSPseudoClass pc;
	TCSSSelectors* SL;
};


typedef System::DynamicArray<Htmlcss__7> TPseudoMap;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TCSSStyleMap : public Htdictionary::THtObjectDictionary
{
	typedef Htdictionary::THtObjectDictionary inherited;
	
public:
	TCSSSelectors* operator[](int Index) { return this->Selectors[Index]; }
	
private:
	bool IsPseudo;
	TPseudoMap PseudoMap;
	TCSSSelectors* __fastcall GetSelectors(int Index);
	
public:
	TCSSPseudo PseudoSet;
	__fastcall virtual TCSSStyleMap(bool APseudo);
	__fastcall virtual ~TCSSStyleMap();
	void __fastcall AddSelector(const System::UnicodeString Key, TCSSSelector* const SL, bool Distinct, TCSSPseudoClass Pseudo = (TCSSPseudoClass)(0x0));
	TCSSSelectors* __fastcall FindList(const System::UnicodeString Key);
	void __fastcall RemoveSection(TCSSSection* const SC);
	HIDESBASE void __fastcall Clear();
	HIDESBASE int __fastcall Count();
	void __fastcall GetAllClasses(System::Classes::TStringList* L);
	void __fastcall GetAllIds(System::Classes::TStringList* L);
	__property TCSSSelectors* Selectors[int Index] = {read=GetSelectors/*, default*/};
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TCSSKeyFrameList : public Htutils::TIDList
{
	typedef Htutils::TIDList inherited;
	
public:
	System::UnicodeString KeyFrameName;
	void __fastcall AddSection(TCSSSection* const ASection);
	TCSSSection* __fastcall FindSection(const float Percent);
	__fastcall virtual ~TCSSKeyFrameList();
public:
	/* TIDList.Create */ inline __fastcall virtual TCSSKeyFrameList(int ACapacity) : Htutils::TIDList(ACapacity) { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TCSSKeyFrameMap : public Htdictionary::THtObjectDictionary
{
	typedef Htdictionary::THtObjectDictionary inherited;
	
public:
	TCSSKeyFrameList* operator[](const System::UnicodeString SectionName) { return this->KeyFrameLists[SectionName]; }
	
private:
	TCSSKeyFrameList* __fastcall GetKeyFrameList(const System::UnicodeString KeyFrameName);
	
public:
	__fastcall virtual ~TCSSKeyFrameMap();
	void __fastcall AddSection(const System::UnicodeString KeyFrameName, TCSSSection* const ASection);
	__property TCSSKeyFrameList* KeyFrameLists[const System::UnicodeString SectionName] = {read=GetKeyFrameList/*, default*/};
public:
	/* THtObjectDictionary.Create */ inline __fastcall TCSSKeyFrameMap(int Capacity, bool OwnsObjects, int NameOffset, Htdictionary::THtStringHashFunc HashFunc) : Htdictionary::THtObjectDictionary(Capacity, OwnsObjects, NameOffset, HashFunc) { }
	
};

#pragma pack(pop)

typedef System::DynamicArray<int> TCSSAnimationSteps;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TCSSStyleSheet : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	#pragma pack(push,8)
	struct DECLSPEC_DRECORD _TCSSStyleSheet__1
	{
	public:
		System::UnicodeString Name;
		System::UnicodeString URL;
	};
	#pragma pack(pop)
	
	
	typedef System::DynamicArray<_TCSSStyleSheet__1> _TCSSStyleSheet__2;
	
	
private:
	void __fastcall AddSelector(TCSSSelector* const SL);
	
protected:
	Htutils::THtObjectList* fSections;
	__classmethod System::UnicodeString __fastcall InternalInlineString(TCSSStyleMap* const *Maps, const int Maps_High);
	
public:
	System::UnicodeString Key;
	TCSSStyleMap* Ids;
	TCSSStyleMap* Tags;
	TCSSStyleMap* Classes;
	TCSSStyleMap* Conditions;
	TCSSStyleMap* Pseudo;
	TCSSKeyFrameMap* KeyFrames;
	System::Classes::TStringList* fImports;
	_TCSSStyleSheet__2 CustomFonts;
	bool HasMediaQueries;
	bool HasMediaSizeQueries;
	int RefCounter;
	int SelectorCounter;
	System::UnicodeString URL;
	__fastcall TCSSStyleSheet();
	__fastcall virtual ~TCSSStyleSheet();
	void __fastcall Parse(const System::UnicodeString s, int SetWeight = 0xffffffff, bool Custom = false);
	void __fastcall Clear();
	void __fastcall ClearProp(const System::UnicodeString PropName);
	void __fastcall ClearSection(const System::UnicodeString Selector);
	void __fastcall Assign(TCSSStyleSheet* const Source);
	System::Classes::TStringList* __fastcall Imports();
	static bool __fastcall TestElement(TStyledHTMLNode* const E, TCSSSelector* const S, const TCSSPseudo Pseudo = TCSSPseudo() );
	void __fastcall GetElementSelectors(TStyledHTMLNode* const E, TCSSWeightList* const WL, const TCSSPseudo APseudo = TCSSPseudo() , TCSSMedia AMedia = (TCSSMedia)(0x0), int AMediaWidth = 0x0, int AMediaDeviceWidth = 0x0);
	void __fastcall GetAnimationSelectors(const System::UnicodeString KeyFramesName, const float Percent, TCSSWeightList* const WL);
	void __fastcall GetAnimationSteps(const System::UnicodeString KeyFramesName, TCSSAnimationSteps &Steps);
	TCSSTokens __fastcall ValuebyName(const System::UnicodeString PropName);
	System::UnicodeString __fastcall AsInlineString();
	void __fastcall GetAllClasses(System::Classes::TStringList* L);
	void __fastcall GetAllIds(System::Classes::TStringList* L);
	__property Htutils::THtObjectList* Sections = {read=fSections, write=fSections};
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TBaseSurface : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	bool fClearType;
	
protected:
	bool fPaged;
	float fScaleFactor;
	float fPageWidthMM;
	float fPageHeightMM;
	virtual void __fastcall SetScale(const float s) = 0 ;
	
public:
	int DPI;
	System::Types::TRect ClipRect;
	int PageWidthPixels;
	int PageHeightPixels;
	virtual void __fastcall SetClipRect(const float x1, const float y1, const float x2, const float y2);
	virtual bool __fastcall InView(const System::Types::TRect &R)/* overload */;
	virtual bool __fastcall InView(const System::Types::TRectF &R)/* overload */;
	virtual void __fastcall RegisterCustomFont(const System::UnicodeString FontName, const System::UnicodeString FontUrl) = 0 ;
	virtual void __fastcall ClearCache() = 0 ;
	__property bool Paged = {read=fPaged, write=fPaged, nodefault};
	__property float ScaleFactor = {read=fScaleFactor, write=SetScale};
	__property bool ClearType = {read=fClearType, write=fClearType, nodefault};
public:
	/* TObject.Create */ inline __fastcall TBaseSurface() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TBaseSurface() { }
	
};

#pragma pack(pop)

typedef TBaseSurface* *PBaseSurface;

enum DECLSPEC_DENUM TMeasureFlag : unsigned char { mfNotAuto, mfInherit, mfInitial, mfLeft, mfRight, mfCenter, mfTop, mfBottom, mfChanged, mfZero };

typedef System::Set<TMeasureFlag, TMeasureFlag::mfNotAuto, TMeasureFlag::mfZero> TMeasureFlags;

struct DECLSPEC_DRECORD TMeasure
{
private:
	float fValue;
	TMeasureUnit fMUnit;
	int __fastcall GetPixels();
	void __fastcall SetPixels(int p);
	void __fastcall SetFPixels(const float AValue);
	void __fastcall SetMUnit(const TMeasureUnit AMUnit);
	bool __fastcall GetAuto();
	void __fastcall SetAuto(bool v);
	float __fastcall GetFPixels();
	
public:
	TMeasureFlags Flags;
	TBaseElementStyle* Style;
	float *Parent;
	void __fastcall SetValue(const float AValue);
	void __fastcall Parse(const System::UnicodeString s);
	void __fastcall Decode(TCSSTokenSequence &TS);
	void __fastcall Reset();
	bool __fastcall Relative();
	void __fastcall Assign(const TMeasure &AValue);
	System::UnicodeString __fastcall AsString();
	__property int Pixels = {read=GetPixels, write=SetPixels};
	__property float FPixels = {read=GetFPixels, write=SetFPixels};
	__property float Value = {read=fValue, write=SetValue};
	__property TMeasureUnit MUnit = {read=fMUnit, write=SetMUnit};
	__property bool Auto = {read=GetAuto, write=SetAuto};
};


struct DECLSPEC_DRECORD THtBorderStyle
{
public:
	unsigned Color;
	TMeasure Width;
	TMeasure Radius;
	TMeasure Radius2;
	TLineStyle LineStyle;
	int __fastcall W();
	float __fastcall FW();
	void __fastcall Assign(const THtBorderStyle &B);
	void __fastcall DecodeStyle(TCSSTokenSequence &TS, bool Reset = true);
	System::UnicodeString __fastcall CSS();
};


typedef TMeasure *PMeasure;

typedef THtBorderStyle *PHtBorderStyle;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtBorder : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	System::StaticArray<THtBorderStyle, 4> B;
	
public:
	void __fastcall Assign(THtBorder* const A);
	void __fastcall Reset();
	void __fastcall Decode(const System::UnicodeString Param, TCSSTokenSequence &TS, TBaseElementStyle* const Style);
	System::UnicodeString __fastcall CSS();
	bool __fastcall Same(THtBorder* const A);
public:
	/* TObject.Create */ inline __fastcall THtBorder() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtBorder() { }
	
};

#pragma pack(pop)

typedef System::StaticArray<TMeasure, 4> THtMeasureRect;

typedef THtMeasureRect *PHtMeasureRect;

struct DECLSPEC_DRECORD TGradientStop
{
public:
	TMeasure Pos;
	unsigned Color;
};


struct DECLSPEC_DRECORD TGradient
{
	
private:
	typedef System::DynamicArray<TGradientStop> _TGradient__1;
	
	
public:
	TGradientDirection Direction;
	float Angle;
	_TGradient__1 Colors;
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TBaseHtImage : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	int Width;
	int Height;
public:
	/* TObject.Create */ inline __fastcall TBaseHtImage() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TBaseHtImage() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TElementBackground : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	unsigned Color;
	System::UnicodeString Image;
	System::UnicodeString fImage;
	TBaseHtImage* HI;
	TBaseHtImage* OldHI;
	TGradient Gradient;
	TBackgroundRepeat BgRepeat;
	TBackgroundOrigin Origin;
	TBackgroundAttachment Attachment;
	TBackgroundSize BackgroundSize;
	TMeasure SizeX;
	TMeasure SizeY;
	TMeasure PositionX;
	TMeasure PositionY;
	float Blur;
	void __fastcall Parse(TCSSTokenSequence &TS);
	bool __fastcall Present();
	void __fastcall Assign(TElementBackground* const B);
	void __fastcall Reset();
public:
	/* TObject.Create */ inline __fastcall TElementBackground() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TElementBackground() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TCSSTransition : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	int Time;
	int Delay;
	unsigned Color;
	float Float;
	TCSSTiming Timing;
public:
	/* TObject.Create */ inline __fastcall TCSSTransition() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TCSSTransition() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TCSSAnimation : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString Name;
	int Time;
	int Delay;
	TCSSTiming Timing;
	int TimePassed;
	int IterationCount;
	bool Present;
	TCSSAnimationSteps Steps;
	int TransitionTime;
	bool __fastcall Step(__int64 StepTime);
public:
	/* TObject.Create */ inline __fastcall TCSSAnimation() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TCSSAnimation() { }
	
};

#pragma pack(pop)

typedef void __fastcall (__closure *TFloatSetter)(const float Value);

typedef TFloatSetter *PFloatSetter;

typedef void __fastcall (__closure *TColorSetter)(unsigned Value);

struct DECLSPEC_DRECORD TTransformItem
{
	
private:
	typedef System::DynamicArray<TMeasure> _TTransformItem__1;
	
	
public:
	TTransformType TransformType;
	_TTransformItem__1 Values;
};


typedef TTransformItem *PTransformItem;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TTransform : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<TTransformItem> _TTransform__1;
	
	
public:
	_TTransform__1 Items;
	TBaseElementStyle* Style;
	TMeasure OriginX;
	TMeasure OriginY;
	void __fastcall Decode(TCSSTokenSequence &TS);
	void __fastcall DecodeOrigin(TCSSTokenSequence &TS);
	bool __fastcall Same(TTransform* const T);
	void __fastcall SetRotation(const float Value);
	void __fastcall SetRotationX(const float Value);
	void __fastcall SetScaleX(const float Value);
	void __fastcall SetScaleY(const float Value);
	void __fastcall SetTranslateX(const float Value);
	void __fastcall SetTranslateY(const float Value);
	void __fastcall Reset();
	void __fastcall Assign(TTransform* const ATransform);
	PMeasure __fastcall TranslateX(bool Required = false);
	PMeasure __fastcall TranslateY(bool Required = false);
	PMeasure __fastcall ScaleX(bool Required = false);
	PMeasure __fastcall ScaleY(bool Required = false);
	PMeasure __fastcall Rotate(bool Required = false);
	PMeasure __fastcall RotateX(bool Required = false);
public:
	/* TObject.Create */ inline __fastcall TTransform() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TTransform() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TBoxReflect : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	TCSSBoxReflect Position;
	TMeasure Offset;
	TGradient Gradient;
	void __fastcall Decode(TCSSTokenSequence &TS);
	void __fastcall Assign(TBoxReflect* const BR);
public:
	/* TObject.Create */ inline __fastcall TBoxReflect() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TBoxReflect() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TElementShadow : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	TMeasure HOffset;
	TMeasure VOffset;
	TMeasure Blur;
	unsigned Color;
	float Opacity;
	THtShadowCache* ShadowCache;
	bool Inset;
	__fastcall virtual ~TElementShadow();
	void __fastcall Parse(TCSSTokenSequence &TS);
	void __fastcall ParseTextShadow(TCSSTokenSequence &TS);
	bool __fastcall NoShadow();
	bool __fastcall Same(TElementShadow* const ES);
	void __fastcall Assign(TElementShadow* const ES);
	void __fastcall Reset();
public:
	/* TObject.Create */ inline __fastcall TElementShadow() : System::TObject() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtShadowCache : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::Types::TRect R;
	System::TObject* B;
	TElementShadow* Shadow;
	__fastcall virtual ~THtShadowCache();
public:
	/* TObject.Create */ inline __fastcall THtShadowCache() : System::TObject() { }
	
};

#pragma pack(pop)

struct DECLSPEC_DRECORD TCSSCounter
{
public:
	System::UnicodeString Name;
	int Value;
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TBaseElementStyle : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	THAlign __fastcall GetAlign();
	void __fastcall ResetMeasures(void * p1, void * p2);
	PHtBorderStyle __fastcall GetBorder(int index);
	TElementBackground* __fastcall GetBackground();
	void __fastcall FamilytoFont(System::UnicodeString &FontName);
	
protected:
	TStyledHTMLNode* fElement;
	float IntFontSize;
	TBaseSurface* *fSurface;
	THtBorder* fBorder;
	TElementBackground* fBackground;
	void __fastcall SetElement(TStyledHTMLNode* const Value);
	void __fastcall SetZoom(const float NewZoom);
	void __fastcall SetOpacity(const float aValue);
	void __fastcall SetBorderColor(unsigned AColor);
	void __fastcall SetBorderRadius(const float ARadius);
	void __fastcall SetShadowColor(unsigned AColor);
	void __fastcall DecodeFont(const System::UnicodeString param, TCSSTokenSequence &TS);
	void __fastcall DecodeMargins(const System::UnicodeString param, TCSSTokenSequence &TS);
	void __fastcall DecodePaddings(const System::UnicodeString param, TCSSTokenSequence &TS);
	void __fastcall AddTransition(TCSSTokenSequence &TS);
	void __fastcall AddAnimation(TCSSTokenSequence &TS);
	TCSSAnimation* __fastcall CreateAnimation();
	void __fastcall ApplyValue(TCSSWeightList* const Values);
	virtual void __fastcall DoApplyValue(const PCSSValue Value, TCSSTokenSequence &TS);
	void __fastcall CreateTextShadow();
	void __fastcall CreateBoxShadow();
	bool __fastcall NoShadow();
	virtual void __fastcall SetPointers();
	virtual bool __fastcall Same(TBaseElementStyle* const ES, bool RecalcProps);
	void __fastcall DoApplyDisplay(const PCSSValue Value, TCSSTokenSequence &TS);
	void __fastcall DoApplyBackground(const PCSSValue Value, TCSSTokenSequence &TS);
	void __fastcall DoApplyFontFamily(const PCSSValue Value, TCSSTokenSequence &TS);
	void __fastcall DoApplyFontSize(const PCSSValue Value, TCSSTokenSequence &TS);
	void __fastcall DoApplyMargins(const PCSSValue Value, TCSSTokenSequence &TS);
	void __fastcall DoApplyPaddings(const PCSSValue Value, TCSSTokenSequence &TS);
	void __fastcall DoApplyColor(const PCSSValue Value, TCSSTokenSequence &TS);
	void __fastcall SetBackgroundColor(unsigned AColor);
	
public:
	TBaseElementStyle* Old;
	THtMeasureRect Margin;
	System::StaticArray<TMeasure, 4> Padding;
	TMeasure FontSize;
	TMeasure Left;
	TMeasure Top;
	TMeasure Right;
	TMeasure Bottom;
	TMeasure Width;
	TMeasure Height;
	TMeasure MinHeight;
	TMeasure MaxHeight;
	TMeasure MinWidth;
	TMeasure MaxWidth;
	TMeasure LineHeight;
	TMeasure BorderSpacingX;
	TMeasure BorderSpacingY;
	TMeasure TextIndent;
	TMeasure LetterSpacing;
	TBorderCollapse BorderCollapse;
	THAlign HAlign;
	TVAlign VAlign;
	TDisplayStyle fDisplay;
	TFloat Float;
	TElementPosition fPosition;
	int ZIndex;
	System::Set<TElementClear, TElementClear::ecLeft, TElementClear::ecRight> Clear;
	Htutils::THtFontStyles TextStyle;
	TElementOverflow OverflowX;
	TElementOverflow OverflowY;
	float Zoom;
	TListStyleType ListStyleType;
	TWhiteSpace WhiteSpace;
	TCSSWordWrap WordWrap;
	TCSSTextTransform TextTransform;
	TFlexDirection FlexDirection;
	int StyleCounter;
	TBoxSizing BoxSizing;
	TElementCursor ElementCursor;
	unsigned fTextColor;
	unsigned fBorderColor;
	float fBorderRadius;
	unsigned TextDecorationColor;
	float fOpacity;
	TElementResize Resize;
	TCSSPageBreak PageBreakBefore;
	TCSSPageBreak PageBreakAfter;
	TCSSPageBreak PageBreakInside;
	TCSSDraggable Draggable;
	TCSSTextOverflow TextOverflow;
	TCSSTableLayout TableLayout;
	TCSSVisibility Visibility;
	TCSSAppearance Appearance;
	float BGTransitionProgress;
	TCSSDirection Direction;
	bool ContentEditable;
	System::Set<TCSSPseudoClass, TCSSPseudoClass::pcNone, TCSSPseudoClass::pcInvalid> CurrentPC;
	Htutils::TFastStringList* Transitions;
	TCSSAnimation* Animation;
	int TransitionDelay;
	System::UnicodeString FontName;
	System::UnicodeString RunningBlock;
	TTransform* Transform;
	TBoxReflect* BoxReflect;
	TElementShadow* BoxShadow;
	TElementShadow* TextShadow;
	TCSSPointerEvents PointerEvents;
	int Page;
	__fastcall virtual TBaseElementStyle();
	__fastcall virtual ~TBaseElementStyle();
	System::Types::TRect __fastcall ScaleRect(const System::Types::TRect &R);
	THtBorder* __fastcall CreateBorder();
	bool __fastcall ApplyPseudoClass(TCSSPseudoClass PClass, bool Add = true);
	virtual void __fastcall CreateTransform();
	void __fastcall SetSolidBorder(int AWidth, unsigned AColor);
	bool __fastcall BorderOneRadius(int RX, int RY);
	bool __fastcall BorderOneStyle();
	bool __fastcall BorderPresent();
	int __fastcall MaxBorderRadius();
	int __fastcall MaxBorderRadiusX();
	int __fastcall MaxBorderRadiusY();
	bool __fastcall BackgroundPresent();
	virtual void __fastcall Assign(TBaseElementStyle* const s);
	virtual void __fastcall Inherit(TBaseElementStyle* const s);
	virtual void __fastcall Reset();
	__property TStyledHTMLNode* Element = {read=fElement, write=SetElement};
	__property THAlign Align = {read=GetAlign, write=HAlign, nodefault};
	__property PHtBorderStyle Border[int index] = {read=GetBorder};
	__property TElementBackground* Background = {read=GetBackground};
	__property THtBorder* BorderObject = {read=fBorder};
	
__published:
	__property TDisplayStyle Display = {read=fDisplay, write=fDisplay, nodefault};
	__property TElementPosition Position = {read=fPosition, write=fPosition, nodefault};
	__property unsigned TextColor = {read=fTextColor, write=fTextColor, nodefault};
	__property float Opacity = {read=fOpacity, write=fOpacity};
	__property unsigned BorderColor = {read=fBorderColor, write=SetBorderColor, nodefault};
};

#pragma pack(pop)

typedef System::TMetaClass* TElementStyleClass;

enum DECLSPEC_DENUM TElementFlag : unsigned char { efDrag, efDragMoved, efHasFloatElements, efHasAnimatedImages, efHSizeTracking, efVSizeTracking, efPBBeforeProcessed, efPBAfterProcessed, efPBInsideProcessed, efDrawn, efCompletelyDrawn, efSelfStyleProcessed, efDesignerSelected, efChecked, efMultiClass, efLineBreak, efNeedRecalc, efHasBlockElements, efHasBackground, efHasBorder, efVisible, efStyleCalculated, efHasCounters, efHasOutOfFlowElements, efText, efSpellChecked };

typedef System::Set<TElementFlag, TElementFlag::efDrag, TElementFlag::efSpellChecked> TElementFlags;

struct DECLSPEC_DRECORD TBlockSideRec
{
public:
	int Top;
	int Bottom;
	int Offset;
};


typedef TBlockSideRec *PBlockSideRec;

#pragma pack(push,4)
class PASCALIMPLEMENTATION TBlockSide : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<TBlockSideRec> _TBlockSide__1;
	
	
public:
	_TBlockSide__1 A;
	int MaxTop;
	void __fastcall AddBlock(int ATop, int ABottom, int ARight);
	int __fastcall MaxOffset(int ATop = 0x0, int ABottom = 0x7fffffff);
	int __fastcall ClearTop();
	void __fastcall Clear();
	bool __fastcall Empty();
	int __fastcall Y(int AWidth, int StartY, int Height, int BlockWidth, /* out */ int &NewOffset);
	void __fastcall Assign(TBlockSide* Source, int OffsetDelta, int TopDelta);
	System::Types::TPoint __fastcall MaxOffsetBlock();
public:
	/* TObject.Create */ inline __fastcall TBlockSide() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TBlockSide() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TBlockFloats : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	TBlockSide* LeftSide;
	TBlockSide* RightSide;
	int BlockWidth;
	int BlockTop;
	int BlockBottom;
	TStyledHTMLNode* Container;
	__fastcall TBlockFloats(TStyledHTMLNode* const AContainer);
	__fastcall virtual ~TBlockFloats();
	void __fastcall Clear();
	int __fastcall Y(int AWidth, int StartY, int Height, /* out */ int &OffsetLeft, /* out */ int &OffsetRight, bool ClearLeft = false, bool ClearRight = false);
	int __fastcall MaxWidth(int StartY, int Height, /* out */ int &OffsetLeft, /* out */ int &OffsetRight);
	void __fastcall AddBlock(TStyledHTMLNode* const E);
	void __fastcall AddRange(int Y1, int Y2, int LeftOffset, int RightOffset);
	void __fastcall AddContainerFloats();
	int __fastcall MaxTop();
};

#pragma pack(pop)

typedef TJQueryProcessor* *PJQueryProcessor;

class PASCALIMPLEMENTATION DECLSPEC_DRTTI TStyledHTMLNode : public Htmlpars::THtmlNode
{
	typedef Htmlpars::THtmlNode inherited;
	
	
private:
	typedef System::DynamicArray<TCSSCounter> _TStyledHTMLNode__1;
	
	
private:
	int __fastcall GetPageX();
	int __fastcall GetPageY();
	TBlockFloats* __fastcall GetFloatMap();
	void __fastcall SetUserHeight(const int Value);
	
protected:
	TBaseElementStyle* fStyle;
	TBlockFloats* fFloatMap;
	System::UnicodeString fVirtualSelfStyle;
	TClassesArray fClassHashes;
	virtual System::Types::PRectF __fastcall GetDrawRect() = 0 ;
	virtual void __fastcall SetUserWidth(int Value);
	virtual void __fastcall CreateStyle();
	virtual TElementStyleClass __fastcall GetStyleClass() = 0 ;
	virtual float __fastcall GetRealLeft() = 0 ;
	virtual float __fastcall GetRealTop() = 0 ;
	virtual float __fastcall GetSurfaceLeft() = 0 ;
	virtual float __fastcall GetSurfaceTop() = 0 ;
	TStyledHTMLNode* __fastcall AbsoluteParent();
	virtual void __fastcall SetStyleClass(const System::UnicodeString Value);
	virtual void __fastcall FindContainer();
	virtual void __fastcall SetContainer() = 0 ;
	virtual Htmlpars::THtmlNode* __fastcall CheckTagOrder(const System::UnicodeString XTag, Htmlpars::THtmlNode* const XRoot);
	bool __fastcall MarginCollapsible(int n);
	bool __fastcall MarginCollapsibleSibling(int n);
	TStyledHTMLNode* __fastcall PreviousMarginElement();
	virtual void __fastcall ResetStyle();
	virtual void __fastcall SetOuterHTML(const System::UnicodeString s);
	virtual System::UnicodeString __fastcall GetCSSContent(const System::UnicodeString s);
	void __fastcall InternalJQuery(TCSSSelectors* const SL, Htmlpars::THtNodeList* const L, bool FirstOnly = true);
	bool __fastcall InternalJQueryRef(TCSSSelectors* const SL, Htmlpars::_di_THtNodeProcRef P);
	virtual System::UnicodeString __fastcall GetInnerText();
	virtual void __fastcall ClearSelfStyleSheet();
	void __fastcall ResetCSSCounter(const TCSSTokenSequence &TS);
	void __fastcall IncrementCSSCounter(const System::UnicodeString CounterName);
	virtual TStyledHTMLNode* __fastcall RootNodeElement();
	bool __fastcall IsRunning();
	bool __fastcall IsTransformed();
	void __fastcall GetClassesHashes();
	System::UnicodeString __fastcall ListCountertoString(TListStyleType ListStyle, int Value);
	virtual bool __fastcall QuirksMode();
	void __fastcall CalcSizeFlags(bool Reset = true);
	
public:
	TCSSStyleSheet* SelfStyleSheet;
	System::Currency Index;
	System::Types::TRectF OuterRect;
	System::Types::TRectF BorderRect;
	float ContentWidth;
	float ContentHeight;
	float InnerWidth;
	float InnerHeight;
	float VDelta;
	TStyledHTMLNode* Container;
	TElementFlags Flags;
	System::Set<TCSSSizeFlag, TCSSSizeFlag::sfFixedWidth, TCSSSizeFlag::sfGrowToContainer> SizeFlags;
	int FUserWidth;
	int FUserHeight;
	TStyledHTMLNode* Before;
	TStyledHTMLNode* After;
	_TStyledHTMLNode__1 Counters;
	float LeftDelta;
	float TopDelta;
	int StartPage;
	__fastcall virtual ~TStyledHTMLNode();
	void __fastcall SaveOldStyle();
	void __fastcall UniqueSelfStyle();
	virtual void __fastcall CalcRects();
	virtual int __fastcall VScrollBarWidth();
	virtual void __fastcall ParseAttribute(const System::UnicodeString Param, const System::UnicodeString Value);
	virtual void __fastcall SetAttribute(const System::UnicodeString Name, const System::UnicodeString Value);
	bool __fastcall SameLine(TStyledHTMLNode* const E);
	void __fastcall GrowtoContainer();
	bool __fastcall IsLineBreak();
	TStyledHTMLNode* __fastcall FirstNonEmptyChild();
	TStyledHTMLNode* __fastcall LastNonEmptyChild();
	virtual void __fastcall StyleChanged();
	virtual void __fastcall AddClass(const System::UnicodeString CSSClass);
	virtual void __fastcall RemoveClass(const System::UnicodeString CSSClass);
	virtual bool __fastcall HasClass(const System::UnicodeString CSSClass);
	void __fastcall AddCSS(const System::UnicodeString css, bool UpdateStyleAttr = false, int AWeight = 0x0);
	virtual void __fastcall CSS(const System::UnicodeString Value);
	void __fastcall AddVirtualCSS(const System::UnicodeString css);
	void __fastcall AddVirtualCSS2(const System::UnicodeString CSSName, const System::UnicodeString CSSValue);
	void __fastcall ClearCSS(const System::UnicodeString PropName, bool UpdateStyleAttr = false);
	virtual Htmlpars::THtmlNode* __fastcall InternalParse(Htmlpars::THtmlParser* const HP);
	void __fastcall DebugPrint(const System::UnicodeString Offset, System::Classes::TStrings* L);
	virtual System::Types::TRectF __fastcall Rects(int Line);
	void __fastcall OffsetRects(const int dx, const int dy);
	System::Types::TRectF __fastcall InnerRect();
	float __fastcall CalcWidth();
	float __fastcall CalcHeight();
	System::Types::TRectF __fastcall PaddingRect();
	int __fastcall InnerDeltaX();
	int __fastcall InnerDeltaY();
	float __fastcall GetLeftDelta();
	float __fastcall GetTopDelta();
	int __fastcall OuterDeltaX();
	int __fastcall OuterDeltaY();
	int __fastcall TopBorder();
	int __fastcall BottomBorder();
	virtual bool __fastcall RelativeWidth();
	bool __fastcall RelativeHeight();
	int __fastcall RightDelta();
	virtual int __fastcall StartLine();
	virtual int __fastcall EndLine();
	int __fastcall GetLeft(int y1, int y2);
	int __fastcall GetRight(int y1, int y2);
	int __fastcall GetLeftClearTop(TStyledHTMLNode* const LastElement);
	int __fastcall GetRightClearTop(TStyledHTMLNode* const LastElement);
	TStyledHTMLNode* __fastcall BlockContainer();
	void __fastcall RTLInc(int &X, int Value);
	void __fastcall SetFlag(TElementFlag Flag, bool Value = true, bool RecursiveUp = false, bool RecursiveDown = false, TStyledHTMLNode* const StopElement = (TStyledHTMLNode*)(0x0));
	unsigned __fastcall BackgroundColor();
	virtual bool __fastcall Visible();
	virtual bool __fastcall IsText();
	bool __fastcall IsBlock();
	bool __fastcall IsBlockOrInlineBlock();
	bool __fastcall OutofFlow();
	bool __fastcall InFlow();
	bool __fastcall IsBlockContainer();
	bool __fastcall IsAbsoluteContainer();
	virtual bool __fastcall IsReplacedElement();
	TStyledHTMLNode* __fastcall NearestBlockParent();
	virtual int __fastcall StyleHeight();
	virtual Htmlpars::THtNodeList* __fastcall GetJQueryList(const System::UnicodeString Query, bool FirstOnly = false);
	Htmlpars::_di_IHtNodeList __fastcall JQuery(const System::UnicodeString Query, bool FirstOnly = false)/* overload */;
	void __fastcall JQuery(const System::UnicodeString query, Htmlpars::_di_THtNodeProcRef Proc)/* overload */;
	__property TBaseElementStyle* BaseStyle = {read=fStyle, write=fStyle};
	__property int UserWidth = {read=FUserWidth, write=SetUserWidth, nodefault};
	__property int UserHeight = {read=FUserHeight, write=SetUserHeight, nodefault};
	__property TBlockFloats* FloatMap = {read=GetFloatMap};
	
__published:
	__property float RealLeft = {read=GetRealLeft};
	__property float RealTop = {read=GetRealTop};
	__property float SurfaceLeft = {read=GetSurfaceLeft};
	__property float SurfaceTop = {read=GetSurfaceTop};
	__property int PageX = {read=GetPageX, nodefault};
	__property int PageY = {read=GetPageY, nodefault};
public:
	/* THtmlNode.Create */ inline __fastcall virtual TStyledHTMLNode()/* overload */ : Htmlpars::THtmlNode() { }
	/* THtmlNode.Create */ inline __fastcall TStyledHTMLNode(const System::UnicodeString ATag)/* overload */ : Htmlpars::THtmlNode(ATag) { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TJQueryProcessor : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	bool Root;
	System::UnicodeString Value;
	TCSSSection* Section;
	__fastcall TJQueryProcessor(const System::UnicodeString query);
	__fastcall virtual ~TJQueryProcessor();
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION ECSSParserError : public System::Sysutils::Exception
{
	typedef System::Sysutils::Exception inherited;
	
public:
	/* Exception.Create */ inline __fastcall ECSSParserError(const System::UnicodeString Msg) : System::Sysutils::Exception(Msg) { }
	/* Exception.CreateFmt */ inline __fastcall ECSSParserError(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High) : System::Sysutils::Exception(Msg, Args, Args_High) { }
	/* Exception.CreateRes */ inline __fastcall ECSSParserError(NativeUInt Ident)/* overload */ : System::Sysutils::Exception(Ident) { }
	/* Exception.CreateRes */ inline __fastcall ECSSParserError(System::PResStringRec ResStringRec)/* overload */ : System::Sysutils::Exception(ResStringRec) { }
	/* Exception.CreateResFmt */ inline __fastcall ECSSParserError(NativeUInt Ident, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High) { }
	/* Exception.CreateResFmt */ inline __fastcall ECSSParserError(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High) { }
	/* Exception.CreateHelp */ inline __fastcall ECSSParserError(const System::UnicodeString Msg, int AHelpContext) : System::Sysutils::Exception(Msg, AHelpContext) { }
	/* Exception.CreateFmtHelp */ inline __fastcall ECSSParserError(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High, int AHelpContext) : System::Sysutils::Exception(Msg, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall ECSSParserError(NativeUInt Ident, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall ECSSParserError(System::PResStringRec ResStringRec, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall ECSSParserError(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall ECSSParserError(NativeUInt Ident, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High, AHelpContext) { }
	/* Exception.Destroy */ inline __fastcall virtual ~ECSSParserError() { }
	
};

#pragma pack(pop)

struct DECLSPEC_DRECORD TPageSize
{
public:
	System::UnicodeString Name;
	int Width;
	int Height;
};


typedef System::StaticArray<TPageSize, 13> Htmlcss__82;

//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE Htmlcss__82 PageSizes;
#define wsCollapsible (System::Set<TWhiteSpace, TWhiteSpace::wsNormal, TWhiteSpace::wsInherit>() << TWhiteSpace::wsNormal << TWhiteSpace::wsNowrap << TWhiteSpace::wsPreLine )
#define wsWrappable (System::Set<TWhiteSpace, TWhiteSpace::wsNormal, TWhiteSpace::wsInherit>() << TWhiteSpace::wsNormal << TWhiteSpace::wsPreLine << TWhiteSpace::wsPreWrap )
extern DELPHI_PACKAGE TCSSStyleSheet* __fastcall HTML4StyleSheet(void);
extern DELPHI_PACKAGE System::UnicodeString __fastcall CSSValuetoString(const TCSSValue &V);
}	/* namespace Htmlcss */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTMLCSS)
using namespace Htmlcss;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtmlcssHPP
