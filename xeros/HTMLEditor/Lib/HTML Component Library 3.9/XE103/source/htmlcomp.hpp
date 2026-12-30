// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htmlcomp.pas' rev: 33.00 (Windows)

#ifndef HtmlcompHPP
#define HtmlcompHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <Winapi.Windows.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <Winapi.Messages.hpp>
#include <Vcl.StdCtrls.hpp>
#include <Vcl.Buttons.hpp>
#include <Vcl.Graphics.hpp>
#include <Vcl.ExtCtrls.hpp>
#include <Vcl.Controls.hpp>
#include <Vcl.Forms.hpp>
#include <Vcl.Menus.hpp>
#include <Vcl.ComCtrls.hpp>
#include <Vcl.Dialogs.hpp>
#include <Vcl.Tabs.hpp>
#include <Vcl.ImgList.hpp>
#include <Vcl.SysStyles.hpp>
#include <htinet.hpp>
#include <htmldraw.hpp>
#include <htutils.hpp>
#include <htmlani.hpp>
#include <htcanvas.hpp>
#include <htmlpars.hpp>
#include <System.UITypes.hpp>
#include <System.Types.hpp>
#include <Vcl.Themes.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htmlcomp
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtBalloonHint;
class DELPHICLASS THtLabel;
class DELPHICLASS THtScrollingStyleHook;
class DELPHICLASS THtPanel;
class DELPHICLASS THtListBox;
class DELPHICLASS THtCheckBox;
class DELPHICLASS THtRadioButton;
class DELPHICLASS THtButton;
class DELPHICLASS THtTabSet;
class DELPHICLASS THtStatusPanel;
class DELPHICLASS THtStatusBar;
class DELPHICLASS THtNotifyWindow;
class DELPHICLASS THtMetroItem;
class DELPHICLASS THtMetroList;
class DELPHICLASS THtMetroPanel;
class DELPHICLASS THtFloatForm;
class DELPHICLASS THtFloatWindow;
class DELPHICLASS THtSpeedButton;
class DELPHICLASS THtPopupMenu;
class DELPHICLASS THtPopupStyleHook;
class DELPHICLASS THtComboBox;
class DELPHICLASS THtComboList;
class DELPHICLASS THtColorCombo;
class DELPHICLASS TWinShellIcons;
class DELPHICLASS TWinShellLargeIcons;
class DELPHICLASS TWinDialogIcons;
//-- type declarations -------------------------------------------------------
typedef void __fastcall (__closure *TElementClickEx)(Htmldraw::TElement* const Sender, System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift);

;

;

class PASCALIMPLEMENTATION THtBalloonHint : public Vcl::Controls::TBalloonHint
{
	typedef Vcl::Controls::TBalloonHint inherited;
	
private:
	bool fAlwaysBottom;
	Htmldraw::TGetImageEvent fOnGetImage;
	Htmldraw::TGetUrlEvent fOnGetURL;
	
protected:
	System::UnicodeString LastDescription;
	System::Classes::TStrings* fStyles;
	void __fastcall CreateDoc();
	void __fastcall DocRepaint(System::TObject* Sender);
	void __fastcall SetStyles(System::Classes::TStrings* L);
	
public:
	Vcl::Controls::TCustomHintWindow* fHintWindow;
	Htmldraw::THtDocument* Doc;
	int CurrentDPI;
	__fastcall virtual THtBalloonHint(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtBalloonHint();
	virtual void __fastcall PaintHint(Vcl::Controls::TCustomHintWindow* HintWindow);
	virtual void __fastcall SetHintSize(Vcl::Controls::TCustomHintWindow* HintWindow);
	
__published:
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
	__property Htmldraw::TGetUrlEvent OnGetURL = {read=fOnGetURL, write=fOnGetURL};
	__property Htmldraw::TGetImageEvent OnGetImage = {read=fOnGetImage, write=fOnGetImage};
	__property bool AlwaysBottom = {read=fAlwaysBottom, write=fAlwaysBottom, nodefault};
};


typedef void __fastcall (__closure *TElementNotifyEvent)(Htmldraw::TElement* Sender);

class PASCALIMPLEMENTATION THtLabel : public Vcl::Stdctrls::TLabel
{
	typedef Vcl::Stdctrls::TLabel inherited;
	
private:
	HIDESBASE MESSAGE void __fastcall CMMouseEnter(Winapi::Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Winapi::Messages::TMessage &Message);
	MESSAGE void __fastcall CMFontChange(Winapi::Messages::TMessage &Msg);
	MESSAGE void __fastcall CMSysColorChange(Winapi::Messages::TMessage &Msg);
	HIDESBASE MESSAGE void __fastcall CMColorChanged(Winapi::Messages::TMessage &Msg);
	void __fastcall RecreateDoc();
	
protected:
	System::UnicodeString LastCaption;
	TElementNotifyEvent fOnUrlClick;
	TElementNotifyEvent fOnUrlEnter;
	TElementNotifyEvent fOnUrlExit;
	Htmldraw::TGetUrlEvent fOnGetURL;
	System::Classes::TStrings* fStyles;
	virtual void __fastcall StylesChange(System::TObject* Sender);
	void __fastcall OnPaint(System::TObject* Sender);
	virtual void __fastcall CreateDoc();
	virtual void __fastcall SetOnGetUrl(Htmldraw::TGetUrlEvent GU);
	void __fastcall SetStyles(System::Classes::TStrings* L);
	void __fastcall DoClick(System::TObject* Sender);
	System::DynamicArray<System::Byte> __fastcall DoGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	DYNAMIC void __fastcall Resize();
	virtual void __fastcall DoElementEnter(Htmldraw::TElement* Sender);
	virtual void __fastcall DoElementExit(Htmldraw::TElement* Sender);
	DYNAMIC void __fastcall ChangeScale(int M, int D, bool IsDpiChange)/* overload */;
	
public:
	Htmldraw::THtDocument* Doc;
	THtBalloonHint* HtHint;
	Htmldraw::TElement* HintElement;
	__fastcall virtual THtLabel(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtLabel();
	DYNAMIC void __fastcall AdjustBounds();
	DYNAMIC void __fastcall DoDrawText(System::Types::TRect &ARect, int Flags);
	DYNAMIC void __fastcall MouseMove(System::Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseDown(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	HIDESBASE void __fastcall Paint();
	void __fastcall DoUrlEnter(Htmldraw::TElement* Sender);
	void __fastcall DoUrlExit(Htmldraw::TElement* Sender);
	
__published:
	__property TElementNotifyEvent OnUrlClick = {read=fOnUrlClick, write=fOnUrlClick};
	__property Htmldraw::TGetUrlEvent OnGetURL = {read=fOnGetURL, write=SetOnGetUrl};
	__property TElementNotifyEvent OnURLEnter = {read=fOnUrlEnter, write=fOnUrlEnter};
	__property TElementNotifyEvent OnURLExit = {read=fOnUrlExit, write=fOnUrlExit};
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
	/* Hoisted overloads: */
	
protected:
	DYNAMIC inline void __fastcall  ChangeScale(int M, int D){ Vcl::Controls::TControl::ChangeScale(M, D); }
	
};


typedef System::TMetaClass* THtDocumentClass;

enum DECLSPEC_DENUM THtScrollbar : unsigned char { hsbNone, hsbAlways, hsbAuto };

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtScrollingStyleHook : public Vcl::Forms::TScrollingStyleHook
{
	typedef Vcl::Forms::TScrollingStyleHook inherited;
	
protected:
	virtual void __fastcall DrawVertScroll(HDC DC);
	
public:
	__property VertDownButtonRect;
	__property VertScrollRect;
	__property VertSliderRect;
	__property VertTrackRect;
	__property VertUpButtonRect;
	__property LeftButtonDown;
public:
	/* TScrollingStyleHook.Create */ inline __fastcall virtual THtScrollingStyleHook(Vcl::Controls::TWinControl* AControl) : Vcl::Forms::TScrollingStyleHook(AControl) { }
	/* TScrollingStyleHook.Destroy */ inline __fastcall virtual ~THtScrollingStyleHook() { }
	
};

#pragma pack(pop)

typedef void __fastcall (__closure *TVScrollBarPaintEvent)(THtScrollingStyleHook* Sender, HDC DC);

typedef void __fastcall (__closure *TAfterImageLoaded)(System::TObject* Sender, Htcanvas::THtImage* Image);

class PASCALIMPLEMENTATION THtPanel : public Vcl::Extctrls::TPanel
{
	typedef Vcl::Extctrls::TPanel inherited;
	
private:
	Htmldraw::THtDocument* FDoc;
	Htmldraw::THtGetParamEvent fOnGetParam;
	bool fTouchScroll;
	bool fLazyImageLoading;
	bool fBackgroundImageLoading;
	Htmldraw::THtTableColumnMoveEvent fAfterTableColumnMoved;
	TElementNotifyEvent fOnElementClick;
	Htmldraw::THtDragEndEvent fOnElementDragEnd;
	TElementNotifyEvent fOnElementResizeEnd;
	System::Classes::TNotifyEvent fAfterPaint;
	Htmldraw::TGetImageObject fOnGetImageObj;
	bool fCleartype;
	bool fInZoom;
	Htmldraw::THtSelectHandleStyle fSelectHandleStyle;
	Htcanvas::THtCanvasClass fCanvasClass;
	System::UnicodeString fCurrentFile;
	bool fWebLoading;
	Htmldraw::TAfterControlCreated fAfterControlCreated;
	bool fActive;
	Htmldraw::TAniNotifyEvent fOnAnimationEnd;
	Htmldraw::THtScriptAdapter* fScriptAdapter;
	TElementClickEx fOnElementClickEx;
	Vcl::Dialogs::TFindDialog* fFindDialog;
	Vcl::Dialogs::TReplaceDialog* fReplaceDialog;
	bool fAllowFocus;
	TAfterImageLoaded fAfterImageLoaded;
	TAfterImageLoaded fOnImageLoadFailed;
	Htmldraw::THtCreateControlEvent fOnCreateControl;
	bool FPreservePositionOnHTMLChange;
	bool FAllowScaling;
	TElementNotifyEvent fOnElementEnter;
	TElementNotifyEvent fOnElementExit;
	TVScrollBarPaintEvent fVScrollBarPaint;
	
private:
	// __classmethod void __fastcall Create@();
	
private:
	void __fastcall DoTableColumnMoved(Htmldraw::TElement* Table, int OldIndex, int NewIndex);
	int __fastcall GetScale();
	void __fastcall SetCleartype(const bool Value);
	void __fastcall SetScriptAdapter(Htmldraw::THtScriptAdapter* const Value);
	void __fastcall SetHighlightTextColor(const unsigned Value);
	void __fastcall FindDialogFind(System::TObject* Sender);
	void __fastcall FindDialogReplace(System::TObject* Sender);
	void __fastcall AfterImageLoaded(Htcanvas::THtImage* Sender);
	void __fastcall DoImageLoadFailed(Htcanvas::THtImage* Sender);
	void __fastcall MenuItemClick(System::TObject* Sender);
	int __fastcall GetInnerHeight();
	int __fastcall GetInnerWidth();
	int __fastcall GetOuterHeight();
	int __fastcall GetOuterWidth();
	int __fastcall DPIClientWidth();
	float __fastcall DPIScale();
	void __fastcall AfterInit();
	int __fastcall DPIClientHeight();
	void __fastcall SetCanvasClass(const Htcanvas::THtCanvasClass Value);
	
protected:
	TElementNotifyEvent fOnUrlClick;
	TElementNotifyEvent fOnUrlEnter;
	TElementNotifyEvent fOnUrlExit;
	Vcl::Controls::TMouseWheelEvent fOnMouseWheel;
	Htmldraw::TGetUrlEvent fOnGetURL;
	Htmldraw::TGetImageEvent fOnGetImage;
	System::Classes::TStrings* fHTML;
	bool fAutoHeight;
	System::Classes::TStrings* fStyles;
	Vcl::Controls::TImageList* fImageList;
	bool fTransparent;
	bool fEditorMode;
	THtScrollbar FVScrollBar;
	THtScrollbar FHScrollBar;
	bool VBarVisible;
	bool HBarVisible;
	Htmldraw::TElement* HintElement;
	System::Types::TPoint MouseDownPos;
	__int64 DoubleClickTime;
	int fZoomStartDistance;
	int fZoomStartScale;
	bool FTouchEnabled;
	bool TouchSelectionMode;
	Htinet::THtInetClient* fInetClient;
	System::Classes::TList* fUrlClickList;
	unsigned fHighlightTextColor;
	bool fDisableKeyboard;
	bool fIsDoubleClick;
	bool fIsTouchClick;
	System::Classes::TNotifyEvent fPopupMenuSave;
	Htmldraw::TElement* fPopupMenuOrigin;
	bool fEnableSelection;
	bool fInDocEvent;
	bool fHTMLChanged;
	__int64 fLastScrollTime;
	Htmlpars::THtmlEncoding fForcedEncoding;
	int fForcedCodePage;
	bool fTouchScrolled;
	void __fastcall SetAutoHeight(bool AH);
	void __fastcall SetStyles(System::Classes::TStrings* L);
	void __fastcall SetHTML(System::Classes::TStrings* L);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Winapi::Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall CMColorChanged(Winapi::Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall CMFontChanged(Winapi::Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMEraseBkgnd(Winapi::Messages::TWMEraseBkgnd &Message);
	virtual void __fastcall SetScale(const int Value);
	HIDESBASE MESSAGE void __fastcall WMVScroll(Winapi::Messages::TWMScroll &Msg);
	HIDESBASE MESSAGE void __fastcall WMHScroll(Winapi::Messages::TWMScroll &Msg);
	HIDESBASE MESSAGE void __fastcall CMSysColorChange(Winapi::Messages::TMessage &Msg);
	DYNAMIC void __fastcall MouseMove(System::Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseDown(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall HTMLChange(System::TObject* Sender);
	DYNAMIC void __fastcall Resize();
	MESSAGE void __fastcall HTAnimate(Winapi::Messages::TMessage &Message);
	DYNAMIC bool __fastcall DoMouseWheel(System::Classes::TShiftState Shift, int WheelDelta, const System::Types::TPoint &MousePos);
	virtual void __fastcall DoGesture(const Vcl::Controls::TGestureEventInfo &EventInfo, bool &Handled);
	virtual System::UnicodeString __fastcall DoGetUrl(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	System::DynamicArray<System::Byte> __fastcall DoGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	virtual Htcanvas::THtImage* __fastcall DoGetImageObject(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	virtual void __fastcall DoClick(System::TObject* Sender);
	void __fastcall SetTransparent(bool Value);
	DYNAMIC void __fastcall VisibleChanging();
	void __fastcall SetVScrollBar(THtScrollbar SB);
	void __fastcall SetHScrollBar(THtScrollbar SB);
	void __fastcall DocSizeChanged(System::TObject* Sender);
	virtual void __fastcall Loaded();
	virtual void __fastcall SetParent(Vcl::Controls::TWinControl* AParent);
	virtual void __fastcall AdjustClientRect(System::Types::TRect &Rect);
	MESSAGE void __fastcall NCPaint(Winapi::Messages::TWMNCPaint &Message);
	virtual void __fastcall DoElementResizeEnd(Htmldraw::TElement* Element);
	virtual void __fastcall DoElementDragEnd(Htmldraw::TElement* Element, const System::Types::TPoint &Point);
	virtual System::UnicodeString __fastcall DoGetParam(Htmldraw::TElement* const Element, const System::UnicodeString Param);
	void __fastcall DoAnimationEnd(Htmldraw::THtDocument* const Sender, System::TObject* const AAnimation);
	MESSAGE void __fastcall WMGetDlgCode(Winapi::Messages::TWMNoParams &Msg);
	DYNAMIC void __fastcall KeyDown(System::Word &Key, System::Classes::TShiftState Shift);
	void __fastcall PopupMenuPopup(System::TObject* Sender);
	void __fastcall ShowHTMLHintAt(int x, int y, const System::UnicodeString HintTemplate, Htmldraw::TElement* AElement, bool Animated = true);
	virtual bool __fastcall GetEnableSelection();
	virtual void __fastcall SetEnableSelection(const bool Value);
	DYNAMIC void __fastcall ChangeScale(int M, int D, bool IsDpiChange)/* overload */;
	virtual void __fastcall OnElementDeleted(Htmldraw::TElement* Sender);
	
public:
	THtBalloonHint* HtHint;
	THtFloatWindow* HtFloatHint;
	int OffsetX;
	int OffsetY;
	THtDocumentClass DocumentClass;
	bool PrintedTextMap;
	int CurrentDPI;
	System::TObject* TagObject;
	__int64 LastPaintTime;
	__fastcall virtual THtPanel(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtPanel();
	virtual void __fastcall CreateParams(Vcl::Controls::TCreateParams &Params);
	System::DynamicArray<System::Byte> __fastcall DefaultGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	DYNAMIC void __fastcall AdjustSize();
	virtual void __fastcall Repaint();
	virtual void __fastcall Paint();
	void __fastcall ScrollX(int DX);
	void __fastcall ScrollY(int DY);
	virtual void __fastcall Scroll(int DX, int DY, bool AUpdateScrollBars = true);
	void __fastcall DoRepaint(System::TObject* Sender);
	virtual void __fastcall DoUrlEnter(Htmldraw::TElement* Sender);
	virtual void __fastcall DoUrlExit(Htmldraw::TElement* Sender);
	virtual void __fastcall DoElementEnter(Htmldraw::TElement* Sender);
	virtual void __fastcall DoElementExit(Htmldraw::TElement* Sender);
	void __fastcall UpdateScrollBars();
	void __fastcall ScrollIntoView(Htmldraw::TElement* E);
	void __fastcall ScrollIntoCenter(Htmldraw::TElement* E);
	void __fastcall ScrollIntoTop(Htmldraw::TElement* E);
	void __fastcall ScrollRectIntoView(const System::Types::TRect &R);
	void __fastcall ScrollSelectionIntoView();
	void __fastcall ScrollSelectionIntoCenter();
	void __fastcall PageUp();
	void __fastcall PageDown();
	void __fastcall SetDPI(int NewDPI);
	virtual void __fastcall CopySelectiontoClipboard();
	virtual void __fastcall CopytoClipboard();
	System::Types::TPoint __fastcall Screen2Doc(const int X, const int Y);
	virtual void __fastcall LoadFromFile(const System::UnicodeString FileName);
	virtual void __fastcall LoadFromURL(const System::UnicodeString AURL);
	virtual void __fastcall LoadFromString(const System::UnicodeString s, Htmlpars::THtmlEncoding AEncoding = (Htmlpars::THtmlEncoding)(0x0), int ACodePage = 0x0);
	virtual void __fastcall LoadfromResource(const System::UnicodeString AResourceName, Htmlpars::THtmlEncoding AEncoding);
	void __fastcall Print(Vcl::Dialogs::TPrintDialog* PrintDialog = (Vcl::Dialogs::TPrintDialog*)(0x0));
	void __fastcall FindDialog(Vcl::Dialogs::TFindDialog* ADialog = (Vcl::Dialogs::TFindDialog*)(0x0));
	void __fastcall ReplaceDialog(Vcl::Dialogs::TReplaceDialog* ADialog = (Vcl::Dialogs::TReplaceDialog*)(0x0));
	void __fastcall ShowFloatHint(Htmldraw::TElement* AElement, const System::UnicodeString Template, bool Animated);
	void __fastcall HideFloatHint();
	__property Canvas;
	void __fastcall NotifyDocumentChanged();
	__property Htmldraw::THtDocument* Doc = {read=FDoc};
	__property Htcanvas::THtCanvasClass CanvasClass = {read=fCanvasClass, write=SetCanvasClass};
	__property Htmldraw::THtScriptAdapter* ScriptAdapter = {read=fScriptAdapter, write=SetScriptAdapter};
	__property Htmldraw::THtDocument* Document = {read=FDoc};
	__property int InnerHeight = {read=GetInnerHeight, nodefault};
	__property int InnerWidth = {read=GetInnerWidth, nodefault};
	__property int OuterHeight = {read=GetOuterHeight, nodefault};
	__property int OuterWidth = {read=GetOuterWidth, nodefault};
	__property System::UnicodeString Location = {read=fCurrentFile};
	__property Htmldraw::TGetImageObject OnGetImageObject = {read=fOnGetImageObj, write=fOnGetImageObj};
	
__published:
	__property Align = {default=0};
	__property bool Active = {read=fActive, write=fActive, default=1};
	__property Htmldraw::TAfterControlCreated AfterControlCreated = {read=fAfterControlCreated, write=fAfterControlCreated};
	__property System::Classes::TNotifyEvent AfterPaint = {read=fAfterPaint, write=fAfterPaint};
	__property Htmldraw::THtTableColumnMoveEvent AfterTableColumnMoved = {read=fAfterTableColumnMoved, write=fAfterTableColumnMoved};
	__property bool AutoHeight = {read=fAutoHeight, write=SetAutoHeight, default=0};
	__property bool BackgroundImageLoading = {read=fBackgroundImageLoading, write=fBackgroundImageLoading, default=0};
	__property bool CleartypeText = {read=fCleartype, write=SetCleartype, default=1};
	__property System::UnicodeString CurrentFile = {read=fCurrentFile, write=fCurrentFile};
	__property THtScrollbar HorizontalScrollBar = {read=FHScrollBar, write=SetHScrollBar, default=0};
	__property System::Classes::TStrings* HTML = {read=fHTML, write=SetHTML};
	__property Vcl::Controls::TImageList* Images = {read=fImageList, write=fImageList};
	__property bool LazyImageLoading = {read=fLazyImageLoading, write=fLazyImageLoading, default=0};
	__property Htmldraw::THtGetParamEvent OnGetParam = {read=fOnGetParam, write=fOnGetParam};
	__property Htmldraw::TGetUrlEvent OnGetURL = {read=fOnGetURL, write=fOnGetURL};
	__property Htmldraw::TGetImageEvent OnGetImage = {read=fOnGetImage, write=fOnGetImage};
	__property TElementNotifyEvent OnUrlClick = {read=fOnUrlClick, write=fOnUrlClick};
	__property TElementNotifyEvent OnURLEnter = {read=fOnUrlEnter, write=fOnUrlEnter};
	__property TElementNotifyEvent OnURLExit = {read=fOnUrlExit, write=fOnUrlExit};
	__property TElementNotifyEvent OnElementEnter = {read=fOnElementEnter, write=fOnElementEnter};
	__property TElementNotifyEvent OnElementExit = {read=fOnElementExit, write=fOnElementExit};
	__property Vcl::Controls::TMouseWheelEvent OnMouseWheel = {read=fOnMouseWheel, write=fOnMouseWheel};
	__property Htmldraw::TAniNotifyEvent OnAnimationEnd = {read=fOnAnimationEnd, write=fOnAnimationEnd};
	__property Htmldraw::THtDragEndEvent OnElementDragEnd = {read=fOnElementDragEnd, write=fOnElementDragEnd};
	__property TElementNotifyEvent OnElementResizeEnd = {read=fOnElementResizeEnd, write=fOnElementResizeEnd};
	__property TElementNotifyEvent OnElementClick = {read=fOnElementClick, write=fOnElementClick};
	__property TElementClickEx OnElementClickEx = {read=fOnElementClickEx, write=fOnElementClickEx};
	__property TAfterImageLoaded OnAfterImageLoaded = {read=fAfterImageLoaded, write=fAfterImageLoaded};
	__property TAfterImageLoaded OnImageLoadFailed = {read=fOnImageLoadFailed, write=fOnImageLoadFailed};
	__property OnKeyDown;
	__property TVScrollBarPaintEvent OnVScrollBarPaint = {read=fVScrollBarPaint, write=fVScrollBarPaint};
	__property int Scale = {read=GetScale, write=SetScale, default=100};
	__property Htmldraw::THtSelectHandleStyle SelectHandleStyle = {read=fSelectHandleStyle, write=fSelectHandleStyle, default=0};
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
	__property bool WebLoading = {read=fWebLoading, write=fWebLoading, default=1};
	__property bool TouchScroll = {read=fTouchScroll, write=fTouchScroll, default=1};
	__property bool Transparent = {read=fTransparent, write=SetTransparent, default=0};
	__property THtScrollbar VerticalScrollBar = {read=FVScrollBar, write=SetVScrollBar, default=0};
	__property unsigned HighlightTextColor = {read=fHighlightTextColor, write=SetHighlightTextColor, default=-4224};
	__property bool AllowFocus = {read=fAllowFocus, write=fAllowFocus, default=1};
	__property bool EnableSelection = {read=GetEnableSelection, write=SetEnableSelection, default=0};
	__property Htmldraw::THtCreateControlEvent OnCreateControl = {read=fOnCreateControl, write=fOnCreateControl};
	__property bool PreservePositionOnHTMLChange = {read=FPreservePositionOnHTMLChange, write=FPreservePositionOnHTMLChange, default=0};
	__property bool AllowScaling = {read=FAllowScaling, write=FAllowScaling, default=1};
	
private:
	// __classmethod void __fastcall Destroy@();
public:
	/* TWinControl.CreateParented */ inline __fastcall THtPanel(HWND ParentWindow) : Vcl::Extctrls::TPanel(ParentWindow) { }
	
	/* Hoisted overloads: */
	
protected:
	DYNAMIC inline void __fastcall  ChangeScale(int M, int D){ Vcl::Controls::TControl::ChangeScale(M, D); }
	
};


class PASCALIMPLEMENTATION THtListBox : public Vcl::Stdctrls::TListBox
{
	typedef Vcl::Stdctrls::TListBox inherited;
	
private:
	bool Activated;
	bool fActive;
	Vcl::Controls::TImageList* fImageList;
	System::Uitypes::TColor fSelectedBGColor;
	System::Uitypes::TColor fSelectedTextColor;
	Htmldraw::TGetImageEvent fOnGetImage;
	Htmldraw::THtDocument* __fastcall GetDoc(int Index);
	void __fastcall SetStyles2(System::Classes::TStrings* L);
	void __fastcall DoClick(System::TObject* Sender);
	
protected:
	Htmldraw::THtDocument* LastMouseDoc;
	Htmldraw::TGetUrlEvent fOnGetURL;
	System::Classes::TNotifyEvent fOnUrlClick;
	System::Classes::TNotifyEvent fOnUrlEnter;
	System::Classes::TNotifyEvent fOnUrlExit;
	System::Classes::TStrings* fStyles;
	System::Classes::TList* fDocs;
	System::UnicodeString fDefaultFontName;
	float fScale;
	virtual void __fastcall DrawItem(int Index, const System::Types::TRect &Rect, Winapi::Windows::TOwnerDrawState State);
	DYNAMIC void __fastcall MouseDown(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Winapi::Messages::TMessage &Message);
	DYNAMIC void __fastcall MouseMove(System::Classes::TShiftState Shift, int X, int Y);
	void __fastcall BeforePaint(System::TObject* Sender);
	DYNAMIC void __fastcall DeleteString(int Index);
	void __fastcall DoUrlClick(System::TObject* Sender);
	System::DynamicArray<System::Byte> __fastcall DoGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	System::UnicodeString __fastcall DoGetUrl(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	void __fastcall DoUrlEnter(Htmldraw::TElement* Sender);
	void __fastcall DoUrlExit(Htmldraw::TElement* Sender);
	virtual void __fastcall Loaded();
	void __fastcall DeleteDoc(int Index);
	HIDESBASE MESSAGE void __fastcall WMEraseBkgnd(Winapi::Messages::TWMEraseBkgnd &Message);
	virtual void __fastcall PaintWindow(HDC DC);
	virtual void __fastcall RequestAlign();
	void __fastcall RecalcHeights();
	virtual void __fastcall SetParent(Vcl::Controls::TWinControl* AParent);
	MESSAGE void __fastcall LBSetCurSel(Winapi::Messages::TMessage &Message);
	void __fastcall OnDocPaint(System::TObject* Sender);
	DYNAMIC void __fastcall ChangeScale(int M, int D, bool IsDpiChange)/* overload */;
	
public:
	THtBalloonHint* HtHint;
	__fastcall virtual THtListBox(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtListBox();
	virtual void __fastcall Clear();
	virtual void __fastcall MeasureItem(int Index, int &Height);
	DYNAMIC void __fastcall Click();
	__property Htmldraw::THtDocument* Documents[int Index] = {read=GetDoc};
	System::DynamicArray<System::Byte> __fastcall DefaultGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element);
	
__published:
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles2};
	__property Htmldraw::TGetUrlEvent OnGetURL = {read=fOnGetURL, write=fOnGetURL};
	__property System::Classes::TNotifyEvent OnUrlClick = {read=fOnUrlClick, write=fOnUrlClick};
	__property System::Classes::TNotifyEvent OnURLEnter = {read=fOnUrlEnter, write=fOnUrlEnter};
	__property System::Classes::TNotifyEvent OnURLExit = {read=fOnUrlExit, write=fOnUrlExit};
	__property Items;
	__property Vcl::Controls::TImageList* Images = {read=fImageList, write=fImageList};
	__property bool Active = {read=fActive, write=fActive, default=1};
	__property System::Uitypes::TColor SelectedTextColor = {read=fSelectedTextColor, write=fSelectedTextColor, default=-16777202};
	__property System::Uitypes::TColor SelectedBGColor = {read=fSelectedBGColor, write=fSelectedBGColor, default=-16777203};
	__property Htmldraw::TGetImageEvent OnGetImage = {read=fOnGetImage, write=fOnGetImage};
public:
	/* TWinControl.CreateParented */ inline __fastcall THtListBox(HWND ParentWindow) : Vcl::Stdctrls::TListBox(ParentWindow) { }
	
	/* Hoisted overloads: */
	
protected:
	DYNAMIC inline void __fastcall  ChangeScale(int M, int D){ Vcl::Controls::TControl::ChangeScale(M, D); }
	
};


class PASCALIMPLEMENTATION THtCheckBox : public Vcl::Stdctrls::TCheckBox
{
	typedef Vcl::Stdctrls::TCheckBox inherited;
	
private:
	Vcl::Graphics::TCanvas* FCanvas;
	Htmldraw::TGetUrlEvent fOnGetURL;
	unsigned FCurrentState;
	unsigned FNewState;
	float FScale;
	void __fastcall DocRepaint(System::TObject* Sender);
	
protected:
	System::UnicodeString LastCaption;
	System::Classes::TStrings* fStyles;
	System::Classes::TStrings* fHTMLHint;
	THtBalloonHint* fBHint;
	bool fTransparent;
	void __fastcall CreateDoc();
	void __fastcall SetStyles(System::Classes::TStrings* L);
	void __fastcall SetHTMLHint(System::Classes::TStrings* L);
	virtual void __fastcall CreateParams(Vcl::Controls::TCreateParams &Params);
	HIDESBASE MESSAGE void __fastcall WMEraseBkgnd(Winapi::Messages::TWMEraseBkgnd &Message);
	MESSAGE void __fastcall CNDrawItem(Winapi::Messages::TWMDrawItem &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseEnter(Winapi::Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Winapi::Messages::TMessage &Message);
	DYNAMIC void __fastcall MouseMove(System::Classes::TShiftState Shift, int X, int Y);
	void __fastcall DrawItem(const tagDRAWITEMSTRUCT &DrawItemStruct);
	virtual void __fastcall CreateWnd();
	virtual void __fastcall Toggle();
	DYNAMIC void __fastcall ChangeScale(int M, int D, bool IsDpiChange)/* overload */;
	int __fastcall Scale(float n);
	
public:
	Htmldraw::THtDocument* Doc;
	__fastcall virtual THtCheckBox(System::Classes::TComponent* AOwner);
	void __fastcall ShowHTMLHint();
	__fastcall virtual ~THtCheckBox();
	
__published:
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
	__property System::Classes::TStrings* HTMLHint = {read=fHTMLHint, write=SetHTMLHint};
	__property Htmldraw::TGetUrlEvent OnGetURL = {read=fOnGetURL, write=fOnGetURL};
	__property bool Transparent = {read=fTransparent, write=fTransparent, default=0};
public:
	/* TWinControl.CreateParented */ inline __fastcall THtCheckBox(HWND ParentWindow) : Vcl::Stdctrls::TCheckBox(ParentWindow) { }
	
	/* Hoisted overloads: */
	
protected:
	DYNAMIC inline void __fastcall  ChangeScale(int M, int D){ Vcl::Controls::TControl::ChangeScale(M, D); }
	
};


class PASCALIMPLEMENTATION THtRadioButton : public Vcl::Stdctrls::TRadioButton
{
	typedef Vcl::Stdctrls::TRadioButton inherited;
	
private:
	Vcl::Graphics::TCanvas* FCanvas;
	Htmldraw::TGetUrlEvent fOnGetURL;
	bool fTransparent;
	float fScale;
	void __fastcall DocRepaint(System::TObject* Sender);
	void __fastcall DrawCheck(Vcl::Graphics::TCanvas* Canvas, int X, int Y);
	int __fastcall Scale(float n);
	void __fastcall DrawThemedCheck(Vcl::Graphics::TCanvas* Canvas, int X, int Y);
	
protected:
	System::UnicodeString LastCaption;
	System::Classes::TStrings* fStyles;
	System::Classes::TStrings* fHTMLHint;
	THtBalloonHint* fBHint;
	void __fastcall CreateDoc();
	void __fastcall SetStyles(System::Classes::TStrings* L);
	void __fastcall SetHTMLHint(System::Classes::TStrings* L);
	virtual void __fastcall CreateParams(Vcl::Controls::TCreateParams &Params);
	HIDESBASE MESSAGE void __fastcall WMEraseBkgnd(Winapi::Messages::TWMEraseBkgnd &Message);
	MESSAGE void __fastcall CNMeasureItem(Winapi::Messages::TWMMeasureItem &Message);
	MESSAGE void __fastcall CNDrawItem(Winapi::Messages::TWMDrawItem &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseEnter(Winapi::Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Winapi::Messages::TMessage &Message);
	DYNAMIC void __fastcall MouseMove(System::Classes::TShiftState Shift, int X, int Y);
	void __fastcall DrawItem(const tagDRAWITEMSTRUCT &DrawItemStruct);
	virtual void __fastcall CreateWnd();
	virtual void __fastcall SetChecked(bool Value);
	
public:
	Htmldraw::THtDocument* Doc;
	__fastcall virtual THtRadioButton(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtRadioButton();
	void __fastcall ShowHTMLHint();
	
__published:
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
	__property Htmldraw::TGetUrlEvent OnGetURL = {read=fOnGetURL, write=fOnGetURL};
	__property System::Classes::TStrings* HTMLHint = {read=fHTMLHint, write=SetHTMLHint};
	__property bool Transparent = {read=fTransparent, write=fTransparent, default=0};
public:
	/* TWinControl.CreateParented */ inline __fastcall THtRadioButton(HWND ParentWindow) : Vcl::Stdctrls::TRadioButton(ParentWindow) { }
	
};


class PASCALIMPLEMENTATION THtButton : public Vcl::Buttons::TBitBtn
{
	typedef Vcl::Buttons::TBitBtn inherited;
	
private:
	Vcl::Graphics::TCanvas* FCanvas;
	System::UnicodeString LastCaption;
	HIDESBASE MESSAGE void __fastcall CNDrawItem(Winapi::Messages::TWMDrawItem &Message);
	HIDESBASE void __fastcall DrawItem(const tagDRAWITEMSTRUCT &DrawItemStruct);
	
protected:
	void __fastcall DocRepaint(System::TObject* Sender);
	DYNAMIC void __fastcall MouseMove(System::Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	
public:
	Htmldraw::THtDocument* Doc;
	__fastcall virtual THtButton(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtButton();
	void __fastcall CreateDoc();
public:
	/* TWinControl.CreateParented */ inline __fastcall THtButton(HWND ParentWindow) : Vcl::Buttons::TBitBtn(ParentWindow) { }
	
};


class PASCALIMPLEMENTATION THtTabSet : public Vcl::Tabs::TTabSet
{
	typedef Vcl::Tabs::TTabSet inherited;
	
	
private:
	typedef System::DynamicArray<Htmldraw::THtDocument*> _THtTabSet__1;
	
	
private:
	System::Classes::TStrings* fStyles;
	Htmldraw::TGetUrlEvent fOnGetURL;
	int LastMouseTab;
	int LeftDelta;
	THtBalloonHint* fBHint;
	
protected:
	_THtTabSet__1 Docs;
	Htmldraw::THtDocument* __fastcall CheckDoc(int Index);
	virtual void __fastcall MeasureTab(int Index, int &TabWidth);
	virtual void __fastcall DrawTab(Vcl::Graphics::TCanvas* TabCanvas, const System::Types::TRect &R, int Index, bool Selected);
	void __fastcall SetStyles(System::Classes::TStrings* L);
	DYNAMIC void __fastcall MouseMove(System::Classes::TShiftState Shift, int X, int Y);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Winapi::Messages::TMessage &Message);
	
public:
	__fastcall virtual THtTabSet(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtTabSet();
	
__published:
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
	__property Htmldraw::TGetUrlEvent OnGetURL = {read=fOnGetURL, write=fOnGetURL};
public:
	/* TWinControl.CreateParented */ inline __fastcall THtTabSet(HWND ParentWindow) : Vcl::Tabs::TTabSet(ParentWindow) { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtStatusPanel : public Vcl::Comctrls::TStatusPanel
{
	typedef Vcl::Comctrls::TStatusPanel inherited;
	
private:
	Htmldraw::THtDocument* Doc;
	
public:
	__fastcall virtual THtStatusPanel(System::Classes::TCollection* Collection);
	__fastcall virtual ~THtStatusPanel();
	Htmldraw::THtDocument* __fastcall GetDoc();
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtStatusBar : public Vcl::Comctrls::TStatusBar
{
	typedef Vcl::Comctrls::TStatusBar inherited;
	
private:
	System::Classes::TStrings* fStyles;
	System::Classes::TNotifyEvent fOnUrlClick;
	Htmldraw::TGetUrlEvent fOnGetURL;
	THtBalloonHint* fBHint;
	int LastMouseTab;
	Vcl::Controls::TImageList* fImageList;
	Htmldraw::TGetImageEvent fOnGetImage;
	void __fastcall SetStyles(System::Classes::TStrings* L);
	void __fastcall DoDrawPanel(Vcl::Comctrls::TStatusBar* Sender, Vcl::Comctrls::TStatusPanel* Panel, const System::Types::TRect &Rect);
	
protected:
	int __fastcall ItemAtPos(int X, int Y);
	System::Types::TRect __fastcall ItemRect(int Index);
	virtual Vcl::Comctrls::TStatusPanelClass __fastcall GetPanelClass();
	DYNAMIC void __fastcall DrawPanel(Vcl::Comctrls::TStatusPanel* Panel, const System::Types::TRect &Rect);
	DYNAMIC void __fastcall MouseMove(System::Classes::TShiftState Shift, int X, int Y);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Winapi::Messages::TMessage &Message);
	void __fastcall DoPaint(System::TObject* Sender);
	DYNAMIC void __fastcall MouseDown(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	System::DynamicArray<System::Byte> __fastcall DoGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	System::DynamicArray<System::Byte> __fastcall DefaultGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	DYNAMIC void __fastcall ChangeScale(int M, int D, bool IsDpiChange)/* overload */;
	
public:
	__fastcall virtual THtStatusBar(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtStatusBar();
	
__published:
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
	__property Vcl::Controls::TImageList* Images = {read=fImageList, write=fImageList};
	__property Htmldraw::TGetUrlEvent OnGetURL = {read=fOnGetURL, write=fOnGetURL};
	__property System::Classes::TNotifyEvent OnUrlClick = {read=fOnUrlClick, write=fOnUrlClick};
	__property Htmldraw::TGetImageEvent OnGetImage = {read=fOnGetImage, write=fOnGetImage};
public:
	/* TWinControl.CreateParented */ inline __fastcall THtStatusBar(HWND ParentWindow) : Vcl::Comctrls::TStatusBar(ParentWindow) { }
	
	/* Hoisted overloads: */
	
protected:
	DYNAMIC inline void __fastcall  ChangeScale(int M, int D){ Vcl::Controls::TControl::ChangeScale(M, D); }
	
};


class PASCALIMPLEMENTATION THtNotifyWindow : public Vcl::Controls::THintWindow
{
	typedef Vcl::Controls::THintWindow inherited;
	
private:
	void __fastcall SetStyles(System::Classes::TStrings* L);
	HIDESBASE MESSAGE void __fastcall WMEraseBkgnd(Winapi::Messages::TWMEraseBkgnd &Message);
	HIDESBASE MESSAGE void __fastcall WMNCPaint(Winapi::Messages::TMessage &Message);
	MESSAGE void __fastcall WMFREE(Winapi::Messages::TMessage &Message);
	MESSAGE void __fastcall WMDPIChange(Winapi::Messages::TMessage &Message);
	
protected:
	System::Classes::TStrings* fStyles;
	int Alfa;
	bool Showing;
	unsigned HTimer;
	Htmldraw::THtDocument* Doc;
	int CurrentDPI;
	virtual void __fastcall CreateParams(Vcl::Controls::TCreateParams &Params);
	void __fastcall Animate(int Step);
	MESSAGE void __fastcall WMTimer(Winapi::Messages::TWMTimer &Message);
	MESSAGE void __fastcall WMUpdate(Winapi::Messages::TMessage &Message);
	
public:
	int ShowTime;
	int AnimationTime;
	System::UnicodeString HTML;
	bool FreeAfterHide;
	__fastcall virtual THtNotifyWindow(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtNotifyWindow();
	virtual void __fastcall Paint();
	void __fastcall AnimatedShow(int ALeft = 0xffffffff, int ATop = 0xffffffff);
	void __fastcall AnimatedHide();
	
__published:
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
public:
	/* TWinControl.CreateParented */ inline __fastcall THtNotifyWindow(HWND ParentWindow) : Vcl::Controls::THintWindow(ParentWindow) { }
	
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
class PASCALIMPLEMENTATION THtMetroList : public System::Classes::TList
{
	typedef System::Classes::TList inherited;
	
public:
	THtMetroItem* operator[](int Index) { return this->MetroItems[Index]; }
	
private:
	THtMetroItem* __fastcall GetItem(int Index);
	
public:
	__fastcall virtual ~THtMetroList();
	THtMetroItem* __fastcall AddItem(THtMetroItem* AItem);
	THtMetroItem* __fastcall FindItem(const System::UnicodeString Id);
	__property THtMetroItem* MetroItems[int Index] = {read=GetItem/*, default*/};
public:
	/* TObject.Create */ inline __fastcall THtMetroList() : System::Classes::TList() { }
	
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
	void __fastcall SetItemHeight(const int Value);
	void __fastcall SetItemWidth(const int Value);
	
protected:
	DYNAMIC void __fastcall MouseDown(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall DoClick(System::TObject* Sender);
	
public:
	THtMetroList* Items;
	__fastcall virtual THtMetroPanel(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtMetroPanel();
	void __fastcall Render();
	
__published:
	__property int ItemHeight = {read=fItemHeight, write=SetItemHeight, default=120};
	__property int ItemWidth = {read=fItemWidth, write=SetItemWidth, default=180};
	__property System::Classes::TNotifyEvent OnItemClick = {read=fItemClick, write=fItemClick};
	__property int CloseButtonIndex = {read=fCloseButton, write=fCloseButton, nodefault};
	__property System::Classes::TNotifyEvent OnCloseClick = {read=fCloseClick, write=fCloseClick};
	__property TItemMoveEvent OnItemMoved = {read=fItemMove, write=fItemMove};
public:
	/* TWinControl.CreateParented */ inline __fastcall THtMetroPanel(HWND ParentWindow) : THtPanel(ParentWindow) { }
	
};


enum DECLSPEC_DENUM TFloatWindowState : unsigned char { fwsHidden, fwsShowing, fwsVisible, fwsHiding };

class PASCALIMPLEMENTATION THtFloatForm : public Vcl::Forms::TCustomForm
{
	typedef Vcl::Forms::TCustomForm inherited;
	
protected:
	virtual void __fastcall CreateParams(Vcl::Controls::TCreateParams &Params);
	HIDESBASE MESSAGE void __fastcall WMMouseActivate(Winapi::Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMNCHitTest(Winapi::Messages::TWMNCHitTest &Message);
public:
	/* TCustomForm.Create */ inline __fastcall virtual THtFloatForm(System::Classes::TComponent* AOwner) : Vcl::Forms::TCustomForm(AOwner) { }
	/* TCustomForm.CreateNew */ inline __fastcall virtual THtFloatForm(System::Classes::TComponent* AOwner, int Dummy) : Vcl::Forms::TCustomForm(AOwner, Dummy) { }
	/* TCustomForm.Destroy */ inline __fastcall virtual ~THtFloatForm() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtFloatForm(HWND ParentWindow) : Vcl::Forms::TCustomForm(ParentWindow) { }
	
};


class PASCALIMPLEMENTATION THtFloatWindow : public System::Classes::TComponent
{
	typedef System::Classes::TComponent inherited;
	
private:
	TElementNotifyEvent fOnUrlClick;
	bool fWebLoading;
	bool fAutoSize;
	bool fBackgroundImageLoading;
	bool fAllowFocus;
	bool fLastInWindow;
	bool __fastcall GetShowing();
	bool __fastcall MouseInWindow(bool Exact = false);
	System::UnicodeString __fastcall GetHTML();
	void __fastcall SetHTML(const System::UnicodeString Value);
	void __fastcall AdjustSize(bool UnderMouse = false);
	void __fastcall SetAutoSize(const bool Value);
	
protected:
	THtFloatForm* F;
	Htmldraw::THtDocument* Doc;
	Vcl::Extctrls::TTimer* ST;
	Vcl::Extctrls::TTimer* Ani;
	Vcl::Extctrls::TTimer* MouseMon;
	TFloatWindowState fState;
	bool fHideOnLeave;
	THtPanel* P;
	int UserX;
	int UserY;
	int fAlpha;
	int UserWidth;
	int UserHeight;
	bool __fastcall MouseInside();
	void __fastcall OnTimer(System::TObject* Sender);
	void __fastcall OnAniTimer(System::TObject* Sender);
	void __fastcall OnMouseMonTimer(System::TObject* Sender);
	void __fastcall OnMouseLeave(System::TObject* Sender);
	void __fastcall OnMouseEnter(System::TObject* Sender);
	void __fastcall DoUrlClick(Htmldraw::TElement* Sender);
	void __fastcall PanelResize(System::TObject* Sender);
	
public:
	__fastcall virtual THtFloatWindow(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtFloatWindow();
	void __fastcall Show(int X, int Y, int Width, int Height, const System::UnicodeString HTML, Htmldraw::THtDocument* MainDoc = (Htmldraw::THtDocument*)(0x0), bool Animated = true);
	void __fastcall Hide(bool Force = false);
	__property bool Showing = {read=GetShowing, nodefault};
	__property TElementNotifyEvent OnUrlClick = {read=fOnUrlClick, write=fOnUrlClick};
	__property System::UnicodeString HTML = {read=GetHTML, write=SetHTML};
	__property bool WebLoading = {read=fWebLoading, write=fWebLoading, nodefault};
	__property THtPanel* Panel = {read=P};
	__property bool Autosize = {read=fAutoSize, write=SetAutoSize, nodefault};
	__property bool HideOnLeave = {read=fHideOnLeave, write=fHideOnLeave, nodefault};
	__property bool BackgroundImageLoading = {read=fBackgroundImageLoading, write=fBackgroundImageLoading, nodefault};
	__property bool AllowFocus = {read=fAllowFocus, write=fAllowFocus, nodefault};
};


class PASCALIMPLEMENTATION THtSpeedButton : public Vcl::Buttons::TSpeedButton
{
	typedef Vcl::Buttons::TSpeedButton inherited;
	
private:
	Htmldraw::TGetImageEvent fOnGetImage;
	
protected:
	Vcl::Controls::TImageList* fImageList;
	System::DynamicArray<System::Byte> __fastcall DoGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	System::DynamicArray<System::Byte> __fastcall DefaultGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	
public:
	virtual void __fastcall Paint();
	
__published:
	__property Vcl::Controls::TImageList* Images = {read=fImageList, write=fImageList};
	__property Htmldraw::TGetImageEvent OnGetImage = {read=fOnGetImage, write=fOnGetImage};
public:
	/* TSpeedButton.Create */ inline __fastcall virtual THtSpeedButton(System::Classes::TComponent* AOwner) : Vcl::Buttons::TSpeedButton(AOwner) { }
	/* TSpeedButton.Destroy */ inline __fastcall virtual ~THtSpeedButton() { }
	
};


class PASCALIMPLEMENTATION THtPopupMenu : public Vcl::Menus::TPopupMenu
{
	typedef Vcl::Menus::TPopupMenu inherited;
	
private:
	Htmldraw::TGetImageEvent fOnGetImage;
	bool fThemed;
	int fDefaultWidth;
	
protected:
	void __fastcall MeasureItem(System::TObject* Sender, Vcl::Graphics::TCanvas* ACanvas, int &Width, int &Height);
	void __fastcall DrawItem(System::TObject* Sender, Vcl::Graphics::TCanvas* ACanvas, const System::Types::TRect &ARect, bool Selected);
	System::DynamicArray<System::Byte> __fastcall DefaultGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	System::DynamicArray<System::Byte> __fastcall DoGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	virtual void __fastcall MenuChanged(System::TObject* Sender, Vcl::Menus::TMenuItem* Source, bool Rebuild);
	
public:
	__fastcall virtual THtPopupMenu(System::Classes::TComponent* AOwner);
	
__published:
	__property int DefaultWidth = {read=fDefaultWidth, write=fDefaultWidth, default=200};
	__property Htmldraw::TGetImageEvent OnGetImage = {read=fOnGetImage, write=fOnGetImage};
public:
	/* TPopupMenu.Destroy */ inline __fastcall virtual ~THtPopupMenu() { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtPopupStyleHook : public Vcl::Sysstyles::TSysPopupStyleHook
{
	typedef Vcl::Sysstyles::TSysPopupStyleHook inherited;
	
public:
	virtual void __fastcall DrawItem(Vcl::Graphics::TCanvas* Canvas, int Index, const System::Types::TRect &ItemRect, System::UnicodeString ItemText, Vcl::Sysstyles::TSysPopupItemState State, Vcl::Sysstyles::TSysPopupItemStyle Style);
public:
	/* TSysPopupStyleHook.Create */ inline __fastcall virtual THtPopupStyleHook(NativeUInt AHandle) : Vcl::Sysstyles::TSysPopupStyleHook(AHandle) { }
	/* TSysPopupStyleHook.Destroy */ inline __fastcall virtual ~THtPopupStyleHook() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtComboBox : public Vcl::Stdctrls::TComboBox
{
	typedef Vcl::Stdctrls::TComboBox inherited;
	
private:
	int fDropDownWidth;
	Vcl::Imglist::TCustomImageList* fImageList;
	void __fastcall SetHTML(System::Classes::TStrings* const Value);
	void __fastcall SetComboHTML(System::Classes::TStrings* const Value);
	void __fastcall CreateComboDoc();
	void __fastcall UpdateDPI();
	
protected:
	void *FNewListInstance;
	void *FOldListProc;
	HWND MyListHandle;
	bool Hooked;
	int LastX;
	int LastY;
	System::Classes::TStrings* fHTML;
	System::Classes::TStrings* fComboHTML;
	bool ListMode;
	int CurrentDPI;
	int InitialWidth;
	int InitialDropDownWidth;
	virtual void __fastcall CreateDoc();
	virtual void __fastcall CreateWnd();
	DYNAMIC void __fastcall MouseMove(System::Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall MeasureItem(int Index, int &Height);
	void __fastcall ListProc(Winapi::Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMParentNotify(Winapi::Messages::TMessage &Message);
	void __fastcall OnComboPaint(System::TObject* Sender);
	void __fastcall OnDocPaint(System::TObject* Sender);
	virtual void __fastcall Loaded();
	virtual void __fastcall HTMLChange(System::TObject* Sender);
	virtual void __fastcall ComboHTMLChange(System::TObject* Sender);
	HIDESBASE MESSAGE void __fastcall CNDrawItem(Winapi::Messages::TWMDrawItem &Message);
	virtual void __fastcall ElementClick(System::TObject* Sender);
	virtual void __fastcall ElementEnter(Htmldraw::TElement* Sender);
	DYNAMIC void __fastcall DropDown();
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	System::DynamicArray<System::Byte> __fastcall DoGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	virtual void __fastcall SetParent(Vcl::Controls::TWinControl* AParent);
	virtual bool __fastcall DoCloseOnClick(Htmldraw::TElement* E);
	DYNAMIC void __fastcall Resize();
	DYNAMIC void __fastcall ChangeScale(int M, int D, bool IsDpiChange)/* overload */;
	
public:
	Htmldraw::THtDocument* Doc;
	Htmldraw::THtDocument* ComboDoc;
	Htmldraw::TElement* Selected;
	__fastcall virtual THtComboBox(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtComboBox();
	void __fastcall AddHook(HWND LH);
	
private:
	// __classmethod void __fastcall Create@();
	
public:
	virtual void __fastcall DrawItem(int Index, const System::Types::TRect &Rect, Winapi::Windows::TOwnerDrawState State);
	void __fastcall SetDPI(int Value);
	
__published:
	__property System::Classes::TStrings* HTML = {read=fHTML, write=SetHTML};
	__property System::Classes::TStrings* ComboHTML = {read=fComboHTML, write=SetComboHTML};
	__property int DropDownWidth = {read=fDropDownWidth, write=fDropDownWidth, default=0};
	__property Vcl::Imglist::TCustomImageList* Images = {read=fImageList, write=fImageList};
	
private:
	// __classmethod void __fastcall Destroy@();
public:
	/* TWinControl.CreateParented */ inline __fastcall THtComboBox(HWND ParentWindow) : Vcl::Stdctrls::TComboBox(ParentWindow) { }
	
	/* Hoisted overloads: */
	
protected:
	DYNAMIC inline void __fastcall  ChangeScale(int M, int D){ Vcl::Controls::TControl::ChangeScale(M, D); }
	
};


class PASCALIMPLEMENTATION THtComboList : public Vcl::Stdctrls::TComboBox
{
	typedef Vcl::Stdctrls::TComboBox inherited;
	
private:
	Vcl::Controls::TImageList* fImageList;
	int fDropDownWidth;
	System::Classes::TStrings* fStyles;
	System::UnicodeString fDefaultFontName;
	System::Uitypes::TColor fSelectedBGColor;
	System::Uitypes::TColor fSelectedTextColor;
	void __fastcall SetDropDownWidth(const int Value);
	
protected:
	int CurrentDPI;
	int InitialWidth;
	int InitialDropDownWidth;
	void __fastcall SetStyles2(System::Classes::TStrings* L);
	Htmldraw::THtDocument* __fastcall GetDoc(int Index);
	virtual void __fastcall MeasureItem(int Index, int &Height);
	virtual void __fastcall Loaded();
	void __fastcall UpdateDPI();
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	System::DynamicArray<System::Byte> __fastcall DoGetImage(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	DYNAMIC void __fastcall ChangeScale(int M, int D, bool IsDpiChange)/* overload */;
	virtual void __fastcall SetParent(Vcl::Controls::TWinControl* AParent);
	
public:
	__fastcall virtual THtComboList(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtComboList();
	virtual void __fastcall DrawItem(int Index, const System::Types::TRect &Rect, Winapi::Windows::TOwnerDrawState State);
	
__published:
	__property int DropDownWidth = {read=fDropDownWidth, write=SetDropDownWidth, default=0};
	__property Vcl::Controls::TImageList* Images = {read=fImageList, write=fImageList};
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles2};
	__property System::Uitypes::TColor SelectedTextColor = {read=fSelectedTextColor, write=fSelectedTextColor, default=-16777202};
	__property System::Uitypes::TColor SelectedBGColor = {read=fSelectedBGColor, write=fSelectedBGColor, default=-16777203};
public:
	/* TWinControl.CreateParented */ inline __fastcall THtComboList(HWND ParentWindow) : Vcl::Stdctrls::TComboBox(ParentWindow) { }
	
	/* Hoisted overloads: */
	
protected:
	DYNAMIC inline void __fastcall  ChangeScale(int M, int D){ Vcl::Controls::TControl::ChangeScale(M, D); }
	
};


class PASCALIMPLEMENTATION THtColorCombo : public THtComboBox
{
	typedef THtComboBox inherited;
	
private:
	unsigned fSelectedColor;
	void __fastcall SetSelectedColor(const unsigned Value);
	
protected:
	System::UnicodeString fColorCSS;
	System::UnicodeString fColorHTML;
	DYNAMIC void __fastcall Change();
	virtual void __fastcall Loaded();
	virtual void __fastcall SetParent(Vcl::Controls::TWinControl* AParent);
	virtual void __fastcall GetSelectedColor(Htmldraw::TElement* E);
	
public:
	__fastcall virtual THtColorCombo(System::Classes::TComponent* AOwner);
	
__published:
	__property unsigned SelectedColor = {read=fSelectedColor, write=SetSelectedColor, default=0};
public:
	/* THtComboBox.Destroy */ inline __fastcall virtual ~THtColorCombo() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtColorCombo(HWND ParentWindow) : THtComboBox(ParentWindow) { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TWinShellIcons : public Htmldraw::THtVirtualImageSource
{
	typedef Htmldraw::THtVirtualImageSource inherited;
	
public:
	virtual bool __fastcall GetImage(const System::UnicodeString URL, System::DynamicArray<System::Byte> &ImageData);
public:
	/* TObject.Create */ inline __fastcall TWinShellIcons() : Htmldraw::THtVirtualImageSource() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TWinShellIcons() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TWinShellLargeIcons : public Htmldraw::THtVirtualImageSource
{
	typedef Htmldraw::THtVirtualImageSource inherited;
	
public:
	virtual bool __fastcall GetImage(const System::UnicodeString URL, System::DynamicArray<System::Byte> &ImageData);
public:
	/* TObject.Create */ inline __fastcall TWinShellLargeIcons() : Htmldraw::THtVirtualImageSource() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TWinShellLargeIcons() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TWinDialogIcons : public Htmldraw::THtVirtualImageSource
{
	typedef Htmldraw::THtVirtualImageSource inherited;
	
public:
	virtual bool __fastcall GetImage(const System::UnicodeString URL, System::DynamicArray<System::Byte> &ImageData);
public:
	/* TObject.Create */ inline __fastcall TWinDialogIcons() : Htmldraw::THtVirtualImageSource() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TWinDialogIcons() { }
	
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
static const System::Word WM_DPICHANGE = System::Word(0x2e0);
static const System::Word WM_HNWFREE = System::Word(0x401);
static const System::Word WM_ANIUPDATE = System::Word(0x402);
extern DELPHI_PACKAGE System::StaticArray<unsigned, 11> MetroColors;
extern DELPHI_PACKAGE void __fastcall Register(void);
extern DELPHI_PACKAGE void __fastcall HtNotify(const System::UnicodeString HTML, int DisplayTime = 0x7d0, int AWidth = 0x258, int AHeight = 0x96, int ALeft = 0xffffffff, int ATop = 0xffffffff, const System::UnicodeString AStyles = System::UnicodeString())/* overload */;
extern DELPHI_PACKAGE void __fastcall HtNotify(const System::UnicodeString HTML, const System::UnicodeString AStyles)/* overload */;
extern DELPHI_PACKAGE void __fastcall HtNotifyError(const System::UnicodeString HTML);
extern DELPHI_PACKAGE void __fastcall HtNotifyInfo(const System::UnicodeString HTML);
extern DELPHI_PACKAGE void __fastcall HtNotifyWarning(const System::UnicodeString HTML);
}	/* namespace Htmlcomp */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTMLCOMP)
using namespace Htmlcomp;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtmlcompHPP
