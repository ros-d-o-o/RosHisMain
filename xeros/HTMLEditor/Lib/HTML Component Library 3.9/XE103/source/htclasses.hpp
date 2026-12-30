// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htclasses.pas' rev: 33.00 (Windows)

#ifndef HtclassesHPP
#define HtclassesHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <Winapi.Windows.hpp>
#include <Winapi.Messages.hpp>
#include <System.Types.hpp>
#include <Vcl.Graphics.hpp>
#include <Vcl.Controls.hpp>
#include <Vcl.StdCtrls.hpp>
#include <Vcl.Forms.hpp>
#include <Vcl.ComCtrls.hpp>
#include <htutils.hpp>
#include <htmlcss.hpp>
#include <htmldraw.hpp>
#include <htmlpars.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htclasses
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TFieldSetElement;
class DELPHICLASS THtLabelElement;
class DELPHICLASS THtCommentElement;
class DELPHICLASS TFrameElement;
class DELPHICLASS TFrameSetElement;
class DELPHICLASS TInputElement;
class DELPHICLASS TInternalListBox;
class DELPHICLASS TSelectElement;
class DELPHICLASS TTextAreaElement;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TFieldSetElement : public Htmldraw::TElement
{
	typedef Htmldraw::TElement inherited;
	
private:
	Htmldraw::TElement* Legend;
	
public:
	virtual void __fastcall DrawInnerElements(Htmldraw::TFlow* const Flow, int ZIndex);
public:
	/* TElement.Create */ inline __fastcall virtual TFieldSetElement()/* overload */ : Htmldraw::TElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~TFieldSetElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TFieldSetElement(const System::UnicodeString ATag)/* overload */ : Htmldraw::TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtLabelElement : public Htmldraw::TElement
{
	typedef Htmldraw::TElement inherited;
	
public:
	virtual void __fastcall MouseDown(int X, int Y, bool Down, int ZIndex, System::Classes::TShiftState Shift, bool Outside);
	virtual void __fastcall StyleChanged();
	virtual bool __fastcall MouseMove(int X, int Y, System::Classes::TShiftState State, int ZIndex, bool Outside);
public:
	/* TElement.Create */ inline __fastcall virtual THtLabelElement()/* overload */ : Htmldraw::TElement() { }
	/* TElement.Destroy */ inline __fastcall virtual ~THtLabelElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall THtLabelElement(const System::UnicodeString ATag)/* overload */ : Htmldraw::TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI THtCommentElement : public Htmldraw::TElement
{
	typedef Htmldraw::TElement inherited;
	
public:
	__fastcall virtual THtCommentElement()/* overload */;
public:
	/* TElement.Destroy */ inline __fastcall virtual ~THtCommentElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall THtCommentElement(const System::UnicodeString ATag)/* overload */ : Htmldraw::TElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TFrameElement : public Htmldraw::TElement
{
	typedef Htmldraw::TElement inherited;
	
public:
	__fastcall virtual TFrameElement()/* overload */;
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual bool __fastcall MouseMove(int X, int Y, System::Classes::TShiftState State, int ZIndex, bool Outside);
public:
	/* TElement.Destroy */ inline __fastcall virtual ~TFrameElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TFrameElement(const System::UnicodeString ATag)/* overload */ : Htmldraw::TElement(ATag) { }
	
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
	int __fastcall FrameSize(Htmldraw::TElement* const Frame);
	int __fastcall FrameIndex(Htmldraw::TElement* const Frame);
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	void __fastcall UpdateSize(Htmldraw::TElement* const E, int W, int h);
	int __fastcall FrameLeft(Htmldraw::TElement* const E);
public:
	/* TFrameElement.Create */ inline __fastcall virtual TFrameSetElement()/* overload */ : TFrameElement() { }
	
public:
	/* TElement.Destroy */ inline __fastcall virtual ~TFrameSetElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TFrameSetElement(const System::UnicodeString ATag)/* overload */ : TFrameElement(ATag) { }
	
};


enum DECLSPEC_DENUM TInputType : unsigned char { itText, itCheck, itRadio, itButton };

class PASCALIMPLEMENTATION DECLSPEC_DRTTI TInputElement : public Htmldraw::TBaseInputElement
{
	typedef Htmldraw::TBaseInputElement inherited;
	
private:
	void __fastcall DrawRadio(const System::Types::TRectF &R);
	void __fastcall CheckFont();
	
protected:
	Vcl::Controls::TWinControl* fEdit;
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
	virtual void __fastcall DrawInnerElements(Htmldraw::TFlow* const Flow, int ZIndex);
	void __fastcall DrawCheck(const System::Types::TRectF &R);
	virtual void __fastcall ParseAttribute(const System::UnicodeString param, const System::UnicodeString Value);
	virtual void __fastcall DoMouseDown(int X, int Y, bool Down, bool &Ignore, System::Classes::TShiftState Shift);
	virtual void __fastcall MouseDown(int X, int Y, bool Down, int ZIndex, System::Classes::TShiftState Shift, bool Outside);
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall CalcBoxes(Htmldraw::TFlow* const Flow);
	virtual void __fastcall FillBackground();
	virtual void __fastcall StyleChanged();
	virtual void __fastcall Focus();
	
__published:
	__property bool Checked = {read=GetChecked, write=SetChecked, nodefault};
public:
	/* TElement.Create */ inline __fastcall virtual TInputElement()/* overload */ : Htmldraw::TBaseInputElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TInputElement(const System::UnicodeString ATag)/* overload */ : Htmldraw::TBaseInputElement(ATag) { }
	
};


class PASCALIMPLEMENTATION TInternalListBox : public Vcl::Stdctrls::TListBox
{
	typedef Vcl::Stdctrls::TListBox inherited;
	
public:
	float SurfaceScale;
	__fastcall virtual TInternalListBox(System::Classes::TComponent* AOwner);
	virtual void __fastcall DrawItem(int Index, const System::Types::TRect &Rect, Winapi::Windows::TOwnerDrawState State);
	virtual void __fastcall MeasureItem(int Index, int &Height);
	HIDESBASE MESSAGE void __fastcall WMEraseBkgnd(Winapi::Messages::TWMEraseBkgnd &Message);
	virtual void __fastcall PaintWindow(HDC DC);
public:
	/* TCustomListBox.Destroy */ inline __fastcall virtual ~TInternalListBox() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall TInternalListBox(HWND ParentWindow) : Vcl::Stdctrls::TListBox(ParentWindow) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TSelectElement : public Htmldraw::TBaseInputElement
{
	typedef Htmldraw::TBaseInputElement inherited;
	
private:
	void __fastcall LoadItemstoControl();
	void __fastcall CreateControl();
	void __fastcall CalcDefaultWidth();
	void __fastcall UpdateControlWidth();
	
protected:
	Vcl::Stdctrls::TComboBox* fCombo;
	TInternalListBox* fList;
	Vcl::Controls::TWinControl* fControl;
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
	virtual void __fastcall DrawInnerElements(Htmldraw::TFlow* const Flow, int ZIndex);
	virtual void __fastcall AfterParse();
	void __fastcall AddString(const System::UnicodeString s);
	void __fastcall ScrolltoBottom();
	virtual void __fastcall SetInnerHTML(const System::UnicodeString s);
	virtual bool __fastcall CalcStyle(Htmlcss::TCSSStyleSheet* const Styles);
	virtual void __fastcall CalcBoxes(Htmldraw::TFlow* const Flow);
	virtual void __fastcall Focus();
	__property Vcl::Controls::TWinControl* Control = {read=fControl};
public:
	/* THtmlNode.Create */ inline __fastcall TSelectElement(const System::UnicodeString ATag)/* overload */ : Htmldraw::TBaseInputElement(ATag) { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TTextAreaElement : public Htmldraw::TBaseInputElement
{
	typedef Htmldraw::TBaseInputElement inherited;
	
protected:
	Vcl::Stdctrls::TMemo* fMemo;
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
	virtual void __fastcall CalcBoxes(Htmldraw::TFlow* const Flow);
	__fastcall virtual ~TTextAreaElement();
	virtual void __fastcall Focus();
	__property Vcl::Stdctrls::TMemo* Control = {read=fMemo};
public:
	/* TElement.Create */ inline __fastcall virtual TTextAreaElement()/* overload */ : Htmldraw::TBaseInputElement() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TTextAreaElement(const System::UnicodeString ATag)/* overload */ : Htmldraw::TBaseInputElement(ATag) { }
	
};


//-- var, const, procedure ---------------------------------------------------
}	/* namespace Htclasses */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTCLASSES)
using namespace Htclasses;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtclassesHPP
