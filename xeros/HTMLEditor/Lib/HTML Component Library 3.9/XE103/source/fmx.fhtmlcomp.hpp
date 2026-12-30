// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'fmx.fhtmlcomp.pas' rev: 33.00 (Windows)

#ifndef Fmx_FhtmlcompHPP
#define Fmx_FhtmlcompHPP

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
#include <System.UITypes.hpp>
#include <System.Generics.Collections.hpp>
#include <System.Math.hpp>
#include <System.Diagnostics.hpp>
#include <System.RTLConsts.hpp>
#include <Winapi.Windows.hpp>
#include <FMX.Platform.Win.hpp>
#include <FMX.Types.hpp>
#include <FMX.Controls.hpp>
#include <FMX.Layouts.hpp>
#include <FMX.Objects.hpp>
#include <FMX.Forms.hpp>
#include <FMX.Menus.hpp>
#include <FMX.StdCtrls.hpp>
#include <FMX.ListBox.hpp>
#include <FMX.ListView.hpp>
#include <FMX.Graphics.hpp>
#include <System.Math.Vectors.hpp>
#include <FMX.ImgList.hpp>
#include <FMX.Dialogs.hpp>
#include <htutils.hpp>
#include <htmlcss.hpp>
#include <htmlpars.hpp>
#include <htcanvas.hpp>
#include <htplatform.hpp>
#include <htinet.hpp>
#include <fmx.fhtmldraw.hpp>
#include <fmx.fhtmlgraph.hpp>
#include <fmx.fhtsvg.hpp>
#include <fmx.htcanvasfmx.hpp>
#include <FMX.Controls.Presentation.hpp>

//-- user supplied -----------------------------------------------------------

namespace Fmx
{
namespace Fhtmlcomp
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtLabel;
class DELPHICLASS THtPanel;
class DELPHICLASS THtMetroItem;
class DELPHICLASS THtMetroList;
class DELPHICLASS THtMetroPanel;
class DELPHICLASS THtNotifyWindow;
class DELPHICLASS THtListBoxItem;
//-- type declarations -------------------------------------------------------
typedef void __fastcall (__closure *TElementNotifyEvent)(Fmx::Fhtmldraw::TElement* Sender);

class PASCALIMPLEMENTATION THtLabel : public Fmx::Stdctrls::TLabel
{
	typedef Fmx::Stdctrls::TLabel inherited;
	
private:
	void __fastcall SetOnUrlClick(System::Classes::TNotifyEvent UC);
	void __fastcall StylesChange(System::TObject* Sender);
	void __fastcall RecreateDoc();
	
protected:
	System::UnicodeString LastCaption;
	System::Classes::TNotifyEvent fOnUrlClick;
	System::Classes::TNotifyEvent fOnUrlEnter;
	System::Classes::TNotifyEvent fOnUrlExit;
	Fmx::Fhtmldraw::TGetUrlEvent fOnGetURL;
	System::Classes::TStrings* fStyles;
	virtual void __fastcall Resize();
	virtual void __fastcall DoMouseEnter();
	virtual void __fastcall DoMouseLeave();
	HIDESBASE void __fastcall OnPaint(System::TObject* Sender);
	virtual void __fastcall CreateDoc();
	virtual void __fastcall SetOnGetUrl(Fmx::Fhtmldraw::TGetUrlEvent GU);
	void __fastcall SetStyles(System::Classes::TStrings* L);
	virtual void __fastcall SetText(const System::UnicodeString Value);
	virtual void __fastcall ApplyStyle();
	virtual void __fastcall MouseMove(System::Classes::TShiftState Shift, float X, float Y);
	void __fastcall DoRepaint(System::TObject* Sender);
	void __fastcall UrlClick(System::TObject* Sender);
	
public:
	Fmx::Fhtmldraw::THtDocument* Doc;
	__fastcall virtual THtLabel(System::Classes::TComponent* AOwner)/* overload */;
	__fastcall virtual ~THtLabel();
	virtual void __fastcall PrepareForPaint();
	virtual void __fastcall Painting();
	virtual void __fastcall MouseDown(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, float X, float Y);
	virtual void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, float X, float Y);
	void __fastcall DoUrlEnter(Fmx::Fhtmldraw::TElement* Sender);
	void __fastcall DoUrlExit(Fmx::Fhtmldraw::TElement* Sender);
	
__published:
	__property System::Classes::TNotifyEvent OnUrlClick = {read=fOnUrlClick, write=SetOnUrlClick};
	__property Fmx::Fhtmldraw::TGetUrlEvent OnGetURL = {read=fOnGetURL, write=SetOnGetUrl};
	__property System::Classes::TNotifyEvent OnURLEnter = {read=fOnUrlEnter, write=fOnUrlEnter};
	__property System::Classes::TNotifyEvent OnURLExit = {read=fOnUrlExit, write=fOnUrlExit};
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
};


typedef System::TMetaClass* THtDocumentClass;

enum DECLSPEC_DENUM THtScrollbar : unsigned char { hsbNone, hsbAlways, hsbAuto };

enum DECLSPEC_DENUM THtScrollingDirection : unsigned char { hsdHorizontal, hsdVertical };

typedef System::Set<THtScrollingDirection, THtScrollingDirection::hsdHorizontal, THtScrollingDirection::hsdVertical> THtScrollingDirections;

typedef void __fastcall (__closure *TElementClickEx)(Fmx::Fhtmldraw::TElement* const Sender, System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift);

class PASCALIMPLEMENTATION THtPanel : public Fmx::Layouts::TScrollBox
{
	typedef Fmx::Layouts::TScrollBox inherited;
	
private:
	Fmx::Fhtmldraw::THtDocument* FDoc;
	unsigned fBackground;
	bool fActive;
	bool fTouchScroll;
	bool fLazyImageLoading;
	bool fBackgroundImageLoading;
	Fmx::Fhtmldraw::THtSelectHandleStyle fSelectHandleStyle;
	System::Classes::TNotifyEvent fPopupMenuSave;
	Fmx::Fhtmldraw::TElement* fPopupMenuOrigin;
	bool fEnableSelection;
	bool fWebLoading;
	System::UnicodeString fCurrentFile;
	float fContentScale;
	bool fAdaptiveZoom;
	Fmx::Fhtmldraw::THtDragEndEvent fOnElementDragEnd;
	System::Classes::TNotifyEvent fOnElementResizeEnd;
	Fmx::Fhtmldraw::THtTableColumnMoveEvent fAfterTableColumnMoved;
	TElementNotifyEvent fOnElementClick;
	Fmx::Imglist::TImageList* fImageList;
	float fStartScale;
	float fStartDistance;
	float StartOffsetY;
	float StartOffsetX;
	Htcanvas::THtCanvasClass fCanvasClass;
	Fmx::Fhtmldraw::THtGetParamEvent fOnGetParam;
	THtScrollingDirections fScrollingDirections;
	bool fLastDoubleClick;
	Fmx::Fhtmldraw::THtCreateControlEvent fOnCreateControl;
	bool FPreservePositionOnHTMLChange;
	TElementClickEx fOnElementClickEx;
	TElementNotifyEvent fOnElementEnter;
	TElementNotifyEvent fOnElementExit;
	void __fastcall SetEnableSelection(const bool Value);
	void __fastcall SetBackground(const unsigned Value);
	int __fastcall GetInnerHeight();
	int __fastcall GetInnerWidth();
	int __fastcall GetOuterHeight();
	int __fastcall GetOuterWidth();
	
protected:
	System::Classes::TNotifyEvent fOnUrlClick;
	System::Classes::TNotifyEvent fOnUrlEnter;
	System::Classes::TNotifyEvent fOnUrlExit;
	Fmx::Fhtmldraw::TGetUrlEvent fOnGetURL;
	Fmx::Fhtmldraw::TGetImageEvent fOnGetImage;
	Fmx::Fhtmldraw::TGetImageObject fOnGetImageObject;
	System::Classes::TStrings* fHTML;
	bool fAutoHeight;
	System::Classes::TStrings* fStyles;
	Fmx::Graphics::TBitmap* TempBmp;
	System::Types::TPointF MouseDownPos;
	int fScrollY;
	bool VBarVisible;
	bool HBarVisible;
	bool fTouchScrolled;
	float fLastClientWidth;
	float fLastFullWidth;
	float fLastScale;
	System::Diagnostics::TStopwatch SW;
	__int64 DoubleClickTime;
	__int64 SingleClickTime;
	bool TouchSelectionMode;
	bool fInGesture;
	Htinet::THtInetClient* fInetClient;
	bool fDisableKeyboard;
	bool FTouchEnabled;
	bool fEditorMode;
	int fLastGesture;
	System::Types::TPointF fLastMouseMovePos;
	bool fInRecalc;
	bool FInResize;
	void __fastcall PopupMenuPopup(System::TObject* Sender);
	void __fastcall MenuItemClick(System::TObject* Sender);
	void __fastcall SetAutoHeight(bool AH);
	void __fastcall SetStyles(System::Classes::TStrings* L);
	void __fastcall SetHTML(System::Classes::TStrings* L);
	virtual void __fastcall DoMouseLeave();
	virtual void __fastcall MouseMove(System::Classes::TShiftState Shift, float X, float Y);
	virtual void __fastcall MouseDown(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, float X, float Y);
	virtual void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, float X, float Y);
	virtual void __fastcall HTMLChange(System::TObject* Sender);
	virtual void __fastcall AdjustSize();
	virtual void __fastcall Resize();
	virtual void __fastcall MouseWheel(System::Classes::TShiftState Shift, int WheelDelta, bool &Handled);
	virtual System::UnicodeString __fastcall DoGetUrl(Fmx::Fhtmldraw::THtDocument* Sender, const System::UnicodeString Url, Fmx::Fhtmldraw::TElement* Element = (Fmx::Fhtmldraw::TElement*)(0x0));
	virtual System::DynamicArray<System::Byte> __fastcall DoGetImage(Fmx::Fhtmldraw::THtDocument* Sender, const System::UnicodeString Url, Fmx::Fhtmldraw::TElement* Element = (Fmx::Fhtmldraw::TElement*)(0x0));
	virtual Htcanvas::THtImage* __fastcall DoGetImageObject(Fmx::Fhtmldraw::THtDocument* Sender, const System::UnicodeString Url, Fmx::Fhtmldraw::TElement* Element = (Fmx::Fhtmldraw::TElement*)(0x0));
	virtual void __fastcall ApplyStyle();
	virtual void __fastcall DoUpdateAniCalculations(Fmx::Layouts::TScrollCalculations* const AAniCalculations);
	virtual System::Types::TRectF __fastcall DoCalcContentBounds();
	virtual void __fastcall HScrollChange();
	virtual void __fastcall VScrollChange();
	virtual void __fastcall ViewportPositionChange(const System::Types::TPointF &OldViewportPosition, const System::Types::TPointF &NewViewportPosition, const bool ContentSizeChanged);
	void __fastcall DocSizeChanged(System::TObject* Sender);
	virtual void __fastcall DoElementDragEnd(Fmx::Fhtmldraw::TElement* Element, const System::Types::TPoint &Point);
	virtual void __fastcall DoElementResizeEnd(Fmx::Fhtmldraw::TElement* Element);
	void __fastcall DoTableColumnMoved(Fmx::Fhtmldraw::TElement* Table, int OldIndex, int NewIndex);
	virtual void __fastcall DoClick(System::TObject* Sender);
	virtual System::UnicodeString __fastcall DoGetParam(Fmx::Fhtmldraw::TElement* const Element, const System::UnicodeString Param);
	virtual void __fastcall KeyDown(System::Word &Key, System::WideChar &KeyChar, System::Classes::TShiftState Shift);
	virtual void __fastcall Loaded();
	virtual void __fastcall SetContentScale(const float Value);
	
public:
	int OffsetX;
	int OffsetY;
	int VirtualKeyboardOffset;
	THtDocumentClass DocumentClass;
	bool ScrollLocked;
	__fastcall virtual THtPanel(System::Classes::TComponent* AOwner)/* overload */;
	__fastcall virtual ~THtPanel();
	virtual void __fastcall PrepareForPaint();
	virtual void __fastcall Painting();
	virtual void __fastcall Scroll(int DX, int DY, bool AUpdateScrollBars = true);
	void __fastcall ScrollY(int DY);
	void __fastcall ScrollX(int DX);
	void __fastcall ScrollIntoView(Fmx::Fhtmldraw::TElement* const E);
	void __fastcall ScrollIntoTop(Fmx::Fhtmldraw::TElement* const E);
	void __fastcall ScrollRectIntoView(const System::Types::TRect &R);
	void __fastcall DoRepaint(System::TObject* Sender);
	virtual void __fastcall DoUrlEnter(Fmx::Fhtmldraw::TElement* Sender);
	virtual void __fastcall DoUrlExit(Fmx::Fhtmldraw::TElement* Sender);
	virtual void __fastcall DoElementEnter(Fmx::Fhtmldraw::TElement* Sender);
	virtual void __fastcall DoElementExit(Fmx::Fhtmldraw::TElement* Sender);
	void __fastcall PageUp();
	void __fastcall PageDown();
	System::Types::TPoint __fastcall Screen2Doc(const int X, const int Y);
	virtual void __fastcall CopySelectiontoClipboard();
	virtual void __fastcall CMGesture(Fmx::Types::TGestureEventInfo &EventInfo);
	virtual void __fastcall LoadFromFile(const System::UnicodeString FileName);
	virtual void __fastcall LoadFromURL(const System::UnicodeString AURL);
	void __fastcall Print(System::TObject* PrintDialog = (System::TObject*)(0x0));
	__property Fmx::Fhtmldraw::THtDocument* Doc = {read=FDoc};
	__property Htcanvas::THtCanvasClass CanvasClass = {read=fCanvasClass, write=fCanvasClass};
	
__published:
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
	__property System::Classes::TStrings* HTML = {read=fHTML, write=SetHTML};
	__property Fmx::Fhtmldraw::TGetUrlEvent OnGetURL = {read=fOnGetURL, write=fOnGetURL};
	__property Fmx::Fhtmldraw::TGetImageEvent OnGetImage = {read=fOnGetImage, write=fOnGetImage};
	__property Fmx::Fhtmldraw::TGetImageObject OnGetImageObject = {read=fOnGetImageObject, write=fOnGetImageObject};
	__property System::Classes::TNotifyEvent OnUrlClick = {read=fOnUrlClick, write=fOnUrlClick};
	__property bool AutoHeight = {read=fAutoHeight, write=SetAutoHeight, nodefault};
	__property System::Classes::TNotifyEvent OnURLEnter = {read=fOnUrlEnter, write=fOnUrlEnter};
	__property System::Classes::TNotifyEvent OnURLExit = {read=fOnUrlExit, write=fOnUrlExit};
	__property TElementNotifyEvent OnElementEnter = {read=fOnElementEnter, write=fOnElementEnter};
	__property TElementNotifyEvent OnElementExit = {read=fOnElementExit, write=fOnElementExit};
	__property unsigned BackgroundColor = {read=fBackground, write=SetBackground, nodefault};
	__property bool Active = {read=fActive, write=fActive, nodefault};
	__property bool TouchScroll = {read=fTouchScroll, write=fTouchScroll, nodefault};
	__property float ContentScale = {read=fContentScale, write=SetContentScale};
	__property bool AdaptiveZoom = {read=fAdaptiveZoom, write=fAdaptiveZoom, nodefault};
	__property bool EnableSelection = {read=fEnableSelection, write=SetEnableSelection, nodefault};
	__property Fmx::Fhtmldraw::THtDragEndEvent OnElementDragEnd = {read=fOnElementDragEnd, write=fOnElementDragEnd};
	__property System::Classes::TNotifyEvent OnElementResizeEnd = {read=fOnElementResizeEnd, write=fOnElementResizeEnd};
	__property Fmx::Fhtmldraw::THtTableColumnMoveEvent AfterTableColumnMoved = {read=fAfterTableColumnMoved, write=fAfterTableColumnMoved};
	__property TElementNotifyEvent OnElementClick = {read=fOnElementClick, write=fOnElementClick};
	__property TElementClickEx OnElementClickEx = {read=fOnElementClickEx, write=fOnElementClickEx};
	__property Fmx::Fhtmldraw::THtGetParamEvent OnGetParam = {read=fOnGetParam, write=fOnGetParam};
	__property Fmx::Fhtmldraw::THtSelectHandleStyle SelectHandleStyle = {read=fSelectHandleStyle, write=fSelectHandleStyle, nodefault};
	__property bool WebLoading = {read=fWebLoading, write=fWebLoading, nodefault};
	__property Fmx::Imglist::TImageList* Images = {read=fImageList, write=fImageList};
	__property System::UnicodeString CurrentFile = {read=fCurrentFile, write=fCurrentFile};
	__property THtScrollingDirections ScrollingDirections = {read=fScrollingDirections, write=fScrollingDirections, default=3};
	__property bool BackgroundImageLoading = {read=fBackgroundImageLoading, write=fBackgroundImageLoading, nodefault};
	__property Fmx::Fhtmldraw::THtCreateControlEvent OnCreateControl = {read=fOnCreateControl, write=fOnCreateControl};
	__property Fmx::Fhtmldraw::THtDocument* Document = {read=FDoc};
	__property int InnerHeight = {read=GetInnerHeight, nodefault};
	__property int InnerWidth = {read=GetInnerWidth, nodefault};
	__property int OuterHeight = {read=GetOuterHeight, nodefault};
	__property int OuterWidth = {read=GetOuterWidth, nodefault};
	__property System::UnicodeString Location = {read=fCurrentFile};
	__property bool PreservePositionOnHTMLChange = {read=FPreservePositionOnHTMLChange, write=FPreservePositionOnHTMLChange, default=0};
	__property OnEnter;
	__property OnExit;
	__property OnKeyDown;
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetroItem : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString Id;
	System::UnicodeString Caption;
	System::UnicodeString Description;
	System::UnicodeString Info;
	int Tag;
	int ImageIndex;
	unsigned Color;
	System::TObject* Data;
	__fastcall THtMetroItem(const System::UnicodeString AId, const System::UnicodeString ACaption, const System::UnicodeString ADescription, System::UnicodeString AInfo, int AImageIndex, unsigned AColor);
	virtual System::UnicodeString __fastcall AsHTML(int ItemWidth, int ItemHeight);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtMetroItem() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtMetroList : public Htutils::THtObjectList
{
	typedef Htutils::THtObjectList inherited;
	
public:
	THtMetroItem* operator[](int Index) { return this->MetroItems[Index]; }
	
private:
	THtMetroItem* __fastcall GetItem(int Index);
	
public:
	THtMetroItem* __fastcall AddItem(THtMetroItem* AItem);
	THtMetroItem* __fastcall FindItem(const System::UnicodeString ID);
	__property THtMetroItem* MetroItems[int Index] = {read=GetItem/*, default*/};
public:
	/* THtObjectList.Create */ inline __fastcall virtual THtMetroList(bool AOwnsObjects) : Htutils::THtObjectList(AOwnsObjects) { }
	/* THtObjectList.Destroy */ inline __fastcall virtual ~THtMetroList() { }
	
};

#pragma pack(pop)

typedef void __fastcall (__closure *TItemMoveEvent)(THtMetroPanel* Sender, THtMetroItem* Item, int OldIndex, int NewIndex);

class PASCALIMPLEMENTATION THtMetroPanel : public THtPanel
{
	typedef THtPanel inherited;
	
private:
	int fItemHeight;
	int fItemWidth;
	System::Classes::TNotifyEvent fItemClick;
	int fCloseButton;
	System::Classes::TNotifyEvent fCloseClick;
	TItemMoveEvent fItemMove;
	System::UnicodeString fCaption;
	void __fastcall SetItemHeight(const int Value);
	void __fastcall SetItemWidth(const int Value);
	
protected:
	virtual void __fastcall MouseDown(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, float X, float Y);
	virtual void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, float X, float Y);
	void __fastcall URLClick(System::TObject* Sender);
	
public:
	THtMetroList* Items;
	__fastcall virtual THtMetroPanel(System::Classes::TComponent* AOwner)/* overload */;
	__fastcall virtual ~THtMetroPanel();
	void __fastcall Render();
	
__published:
	__property int ItemHeight = {read=fItemHeight, write=SetItemHeight, default=120};
	__property int ItemWidth = {read=fItemWidth, write=SetItemWidth, default=180};
	__property System::Classes::TNotifyEvent OnItemClick = {read=fItemClick, write=fItemClick};
	__property int CloseButtonIndex = {read=fCloseButton, write=fCloseButton, nodefault};
	__property System::Classes::TNotifyEvent OnCloseClick = {read=fCloseClick, write=fCloseClick};
	__property TItemMoveEvent OnItemMoved = {read=fItemMove, write=fItemMove};
	__property System::UnicodeString Caption = {read=fCaption, write=fCaption};
};


enum DECLSPEC_DENUM TAniStage : unsigned char { asShow, asWait, asHide };

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtNotifyWindow : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	int WaitTime;
	void __fastcall SetStyles(System::Classes::TStrings* L);
	
protected:
	System::Classes::TStrings* fStyles;
	int Alfa;
	Fmx::Forms::TForm* Form;
	THtPanel* Panel;
	TAniStage Stage;
	void __fastcall Animate(int Step);
	
public:
	int ShowTime;
	int AnimationTime;
	System::UnicodeString HTML;
	bool FreeAfterHide;
	__fastcall THtNotifyWindow();
	__fastcall virtual ~THtNotifyWindow();
	void __fastcall AnimatedShow(int ALeft = 0xffffffff, int ATop = 0xffffffff);
	void __fastcall AnimatedHide();
	
__published:
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtListBoxItem : public Fmx::Listbox::TListBoxItem
{
	typedef Fmx::Listbox::TListBoxItem inherited;
	
protected:
	float LastWidth;
	System::UnicodeString fLastText;
	bool fLastSelected;
	bool fActive;
	virtual void __fastcall SetText(const System::UnicodeString Value);
	void __fastcall OnRepaint(System::TObject* Sender);
	
public:
	Fmx::Fhtmldraw::THtDocument* Doc;
	__fastcall virtual ~THtListBoxItem();
	virtual void __fastcall PaintChildren();
	virtual void __fastcall Paint();
	void __fastcall CreateDoc();
	virtual void __fastcall DoMouseLeave();
	virtual void __fastcall MouseMove(System::Classes::TShiftState Shift, float X, float Y);
	virtual void __fastcall MouseDown(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, float X, float Y);
	virtual void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, float X, float Y);
	__property bool Active = {read=fActive, write=fActive, nodefault};
public:
	/* TListBoxItem.Create */ inline __fastcall virtual THtListBoxItem(System::Classes::TComponent* AOwner)/* overload */ : Fmx::Listbox::TListBoxItem(AOwner) { }
	
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE System::StaticArray<unsigned, 11> MetroColors;
extern DELPHI_PACKAGE void __fastcall Register(void);
extern DELPHI_PACKAGE void __fastcall HtNotify(const System::UnicodeString HTML, int DisplayTime = 0x7d0, int AWidth = 0x258, int AHeight = 0x96, int ALeft = 0xffffffff, int ATop = 0xffffffff);
}	/* namespace Fhtmlcomp */
}	/* namespace Fmx */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX_FHTMLCOMP)
using namespace Fmx::Fhtmlcomp;
#endif
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX)
using namespace Fmx;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Fmx_FhtmlcompHPP
