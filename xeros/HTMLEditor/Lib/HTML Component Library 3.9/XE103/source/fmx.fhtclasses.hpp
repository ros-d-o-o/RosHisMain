// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'fmx.fhtclasses.pas' rev: 33.00 (Windows)

#ifndef Fmx_FhtclassesHPP
#define Fmx_FhtclassesHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <System.Classes.hpp>
#include <htmlcss.hpp>
#include <FMX.Types.hpp>
#include <FMX.Edit.hpp>
#include <FMX.ListBox.hpp>
#include <FMX.Memo.hpp>
#include <FMX.Controls.hpp>
#include <FMX.DateTimeCtrls.hpp>
#include <System.Types.hpp>
#include <FMX.Graphics.hpp>
#include <fmx.fhtmldraw.hpp>
#include <htutils.hpp>
#include <htmlpars.hpp>

//-- user supplied -----------------------------------------------------------

namespace Fmx
{
namespace Fhtclasses
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TFieldSetElement;
class DELPHICLASS THtLabelElement;
class DELPHICLASS THtCommentElement;
class DELPHICLASS TFrameElement;
class DELPHICLASS TFrameSetElement;
class DELPHICLASS TInputElement;
class DELPHICLASS TSelectElement;
class DELPHICLASS TTextAreaElement;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TFieldSetElement : public Fmx::Fhtmldraw::TElement
{
	typedef Fmx::Fhtmldraw::TElement inherited;
	
private:
	Fmx::Fhtmldraw::TElement* Legend;
	
public:
	virtual void __fastcall DrawInnerElements(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
public:
	/* TElement.Create */ inline __fastcall virtual TFieldSetElement()/* overload */ : Fmx::Fhtmldraw::TElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TFieldSetElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TFieldSetElement(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtLabelElement : public Fmx::Fhtmldraw::TElement
{
	typedef Fmx::Fhtmldraw::TElement inherited;
	
public:
	virtual void __fastcall MouseDown(int X, int Y, bool Down, int ZIndex, System::Classes::TShiftState Shift, bool Outside);
	virtual void __fastcall StyleChanged();
	virtual bool __fastcall MouseMove(int X, int Y, System::Classes::TShiftState State, int ZIndex, bool Outside);
public:
	/* TElement.Create */ inline __fastcall virtual THtLabelElement()/* overload */ : Fmx::Fhtmldraw::TElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~THtLabelElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall THtLabelElement(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtCommentElement : public Fmx::Fhtmldraw::TElement
{
	typedef Fmx::Fhtmldraw::TElement inherited;
	
public:
	__fastcall virtual THtCommentElement()/* overload */;
public:
	/* TElement.Destroy */ inline __fastcall virtual ~THtCommentElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall THtCommentElement(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TFrameElement : public Fmx::Fhtmldraw::TElement
{
	typedef Fmx::Fhtmldraw::TElement inherited;
	
public:
	__fastcall virtual TFrameElement()/* overload */;
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual bool __fastcall MouseMove(int X, int Y, System::Classes::TShiftState State, int ZIndex, bool Outside);
public:
	/* TElement.Destroy */ inline __fastcall virtual ~TFrameElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TFrameElement(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TFrameSetElement : public TFrameElement
{
	typedef TFrameElement inherited;
	
	
private:
	typedef System::DynamicArray<Htmlcss::TMeasure> _TFrameSetElement__1;
	
	typedef System::DynamicArray<int> _TFrameSetElement__2;
	
	
private:
	void __fastcall DecodeRows(const System::UnicodeString Value, bool AIsRows);
	
protected:
	void __fastcall CalcSizes();
	
public:
	_TFrameSetElement__1 Rows;
	_TFrameSetElement__2 Sizes;
	bool IsRows;
	int __fastcall FrameSize(Fmx::Fhtmldraw::TElement* const Frame);
	int __fastcall FrameIndex(Fmx::Fhtmldraw::TElement* const Frame);
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	void __fastcall UpdateSize(Fmx::Fhtmldraw::TElement* const E, int W, int h);
	int __fastcall FrameLeft(Fmx::Fhtmldraw::TElement* const E);
public:
	/* TFrameElement.Create */ inline __fastcall virtual TFrameSetElement()/* overload */ : TFrameElement() { }
	
public:
	/* TElement.Destroy */ inline __fastcall virtual ~TFrameSetElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TFrameSetElement(const System::UnicodeString ATag)/* overload */ : TFrameElement(ATag) { }
	
};


enum DECLSPEC_DENUM TInputType : unsigned char { itText, itCheck, itRadio, itButton };

class PASCALIMPLEMENTATION DECLSPEC_DRTTI TInputElement : public Fmx::Fhtmldraw::TBaseInputElement
{
	typedef Fmx::Fhtmldraw::TBaseInputElement inherited;
	
private:
	void __fastcall DrawRadio(const System::Types::TRectF &R);
	void __fastcall CheckFont();
	
protected:
	Fmx::Controls::TControl* fEdit;
	float RealScale;
	bool fDisabled;
	virtual System::UnicodeString __fastcall GetValue();
	virtual void __fastcall SetValue(const System::UnicodeString Value);
	bool __fastcall GetChecked();
	void __fastcall SetChecked(const bool Value);
	virtual void __fastcall BeforeDocumentPaint();
	void __fastcall OnChange(System::TObject* Sender);
	void __fastcall OnExit(System::TObject* Sender);
	virtual bool __fastcall GetDisabled();
	virtual void __fastcall SetDisabled(const bool Value);
	virtual bool __fastcall HasIntrinsicSize(/* out */ int &Width, /* out */ int &Height, /* out */ bool &HasRatio);
	void __fastcall CreateEdit();
	
public:
	TInputType InputType;
	__fastcall virtual ~TInputElement();
	virtual void __fastcall DrawInnerElements(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	void __fastcall DrawCheck(const System::Types::TRectF &R);
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual void __fastcall DoMouseDown(int X, int Y, bool Down, bool &Ignore, System::Classes::TShiftState Shift);
	virtual void __fastcall MouseDown(int X, int Y, bool Down, int ZIndex, System::Classes::TShiftState Shift, bool Outside);
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall CalcBoxes(Fmx::Fhtmldraw::TFlow* const Flow);
	virtual void __fastcall FillBackground();
	virtual void __fastcall StyleChanged();
	virtual void __fastcall Focus();
	
__published:
	__property bool Checked = {read=GetChecked, write=SetChecked, nodefault};
public:
	/* TElement.Create */ inline __fastcall virtual TInputElement()/* overload */ : Fmx::Fhtmldraw::TBaseInputElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TInputElement(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TBaseInputElement(ATag) { }
	
};


typedef Fmx::Listbox::TListBox TInternalListBox;

class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSelectElement : public Fmx::Fhtmldraw::TBaseInputElement
{
	typedef Fmx::Fhtmldraw::TBaseInputElement inherited;
	
private:
	void __fastcall LoadItemstoControl();
	void __fastcall CreateControl();
	void __fastcall CalcDefaultWidth();
	void __fastcall UpdateControlWidth();
	
protected:
	Fmx::Listbox::TComboBox* fCombo;
	Fmx::Listbox::TListBox* fList;
	Fmx::Controls::TControl* fControl;
	bool fIsCombo;
	System::Classes::TStringList* fKeys;
	System::Classes::TStringList* fValues;
	int DefaultSelectedIndex;
	int DefaultWidth;
	virtual System::UnicodeString __fastcall GetValue();
	virtual void __fastcall SetValue(const System::UnicodeString Value);
	virtual void __fastcall BeforeDocumentPaint();
	virtual bool __fastcall GetDisabled();
	virtual void __fastcall SetDisabled(const bool Value);
	void __fastcall OnChange(System::TObject* Sender);
	virtual System::UnicodeString __fastcall GetDisplayValue();
	virtual bool __fastcall HasIntrinsicSize(/* out */ int &Width, /* out */ int &Height, /* out */ bool &HasRatio);
	
public:
	__fastcall virtual TSelectElement()/* overload */;
	__fastcall virtual ~TSelectElement();
	virtual void __fastcall DrawInnerElements(Fmx::Fhtmldraw::TFlow* const Flow, int ZIndex);
	virtual void __fastcall AfterParse();
	void __fastcall AddString(const System::UnicodeString s);
	void __fastcall ScrolltoBottom();
	virtual void __fastcall SetInnerHTML(const System::UnicodeString s);
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall CalcBoxes(Fmx::Fhtmldraw::TFlow* const Flow);
	virtual void __fastcall Focus();
	__property Fmx::Controls::TControl* Control = {read=fControl};
public:
	/* THtmlNode.Create */ inline __fastcall TSelectElement(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TBaseInputElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TTextAreaElement : public Fmx::Fhtmldraw::TBaseInputElement
{
	typedef Fmx::Fhtmldraw::TBaseInputElement inherited;
	
protected:
	Fmx::Memo::TMemo* fMemo;
	int fCols;
	int fRows;
	virtual System::UnicodeString __fastcall GetValue();
	virtual void __fastcall SetValue(const System::UnicodeString Value);
	virtual bool __fastcall GetDisabled();
	virtual void __fastcall SetDisabled(const bool Value);
	virtual void __fastcall BeforeDocumentPaint();
	virtual bool __fastcall HasIntrinsicSize(/* out */ int &Width, /* out */ int &Height, /* out */ bool &HasRatio);
	void __fastcall UpdateControlWidth();
	void __fastcall CreateControl();
	void __fastcall OnChange(System::TObject* Sender);
	
public:
	virtual void __fastcall CalcBoxes(Fmx::Fhtmldraw::TFlow* const Flow);
	__fastcall virtual ~TTextAreaElement();
	virtual void __fastcall Focus();
	__property Fmx::Memo::TMemo* Control = {read=fMemo};
public:
	/* TElement.Create */ inline __fastcall virtual TTextAreaElement()/* overload */ : Fmx::Fhtmldraw::TBaseInputElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TTextAreaElement(const System::UnicodeString ATag)/* overload */ : Fmx::Fhtmldraw::TBaseInputElement(ATag) { }
	
};


//-- var, const, procedure ---------------------------------------------------
}	/* namespace Fhtclasses */
}	/* namespace Fmx */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX_FHTCLASSES)
using namespace Fmx::Fhtclasses;
#endif
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX)
using namespace Fmx;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Fmx_FhtclassesHPP
