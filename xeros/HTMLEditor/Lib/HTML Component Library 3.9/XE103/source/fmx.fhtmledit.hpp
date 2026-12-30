// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'fmx.fhtmledit.pas' rev: 33.00 (Windows)

#ifndef Fmx_FhtmleditHPP
#define Fmx_FhtmleditHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <System.Classes.hpp>
#include <FMX.Types.hpp>
#include <System.Types.hpp>
#include <System.Generics.Collections.hpp>
#include <System.UITypes.hpp>
#include <System.TypInfo.hpp>
#include <System.RTLConsts.hpp>
#include <FMX.Controls.hpp>
#include <FMX.Platform.hpp>
#include <FMX.ListBox.hpp>
#include <FMX.Menus.hpp>
#include <System.StrUtils.hpp>
#include <FMX.Text.hpp>
#include <FMX.Dialogs.hpp>
#include <FMX.Forms.hpp>
#include <FMX.Objects.hpp>
#include <Winapi.Windows.hpp>
#include <Vcl.Graphics.hpp>
#include <htmlcss.hpp>
#include <htmlpars.hpp>
#include <htutils.hpp>
#include <htrtf.hpp>
#include <htxml.hpp>
#include <fmx.htcanvasfmx.hpp>
#include <System.Messaging.hpp>
#include <System.Threading.hpp>
#include <FMX.Graphics.hpp>
#include <fmx.fhtmldraw.hpp>
#include <fmx.fhtmlgraph.hpp>
#include <fmx.fhtmlcomp.hpp>
#include <fmx.fhtclasses.hpp>
#include <fmx.fhttables.hpp>
#include <FMX.Layouts.hpp>

//-- user supplied -----------------------------------------------------------

namespace Fmx
{
namespace Fhtmledit
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS EHtmlEditorException;
struct THtCaret;
struct THtFontSize;
struct THtTextStyle;
struct THtAutoreplaceItem;
class DELPHICLASS THtEditorState;
class DELPHICLASS THtEditorStateStack;
class DELPHICLASS THtTemplateStorage;
class DELPHICLASS THtmlEditor;
__interface DELPHIINTERFACE IHtEditNotify;
typedef System::DelphiInterface<IHtEditNotify> _di_IHtEditNotify;
class DELPHICLASS THtTagNavigator;
class DELPHICLASS THtEditorSchema;
class DELPHICLASS THtmlAnalyzer;
//-- type declarations -------------------------------------------------------
#pragma pack(push,4)
class PASCALIMPLEMENTATION EHtmlEditorException : public System::Sysutils::Exception
{
	typedef System::Sysutils::Exception inherited;
	
public:
	/* Exception.Create */ inline __fastcall EHtmlEditorException(const System::UnicodeString Msg) : System::Sysutils::Exception(Msg) { }
	/* Exception.CreateFmt */ inline __fastcall EHtmlEditorException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High) : System::Sysutils::Exception(Msg, Args, Args_High) { }
	/* Exception.CreateRes */ inline __fastcall EHtmlEditorException(NativeUInt Ident)/* overload */ : System::Sysutils::Exception(Ident) { }
	/* Exception.CreateRes */ inline __fastcall EHtmlEditorException(System::PResStringRec ResStringRec)/* overload */ : System::Sysutils::Exception(ResStringRec) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtmlEditorException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtmlEditorException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High) { }
	/* Exception.CreateHelp */ inline __fastcall EHtmlEditorException(const System::UnicodeString Msg, int AHelpContext) : System::Sysutils::Exception(Msg, AHelpContext) { }
	/* Exception.CreateFmtHelp */ inline __fastcall EHtmlEditorException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High, int AHelpContext) : System::Sysutils::Exception(Msg, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtmlEditorException(NativeUInt Ident, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtmlEditorException(System::PResStringRec ResStringRec, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtmlEditorException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtmlEditorException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High, AHelpContext) { }
	/* Exception.Destroy */ inline __fastcall virtual ~EHtmlEditorException() { }
	
};

#pragma pack(pop)

struct DECLSPEC_DRECORD THtCaret
{
public:
	int X;
	int Y;
	int CurrentChar;
	int UserX;
	int Height;
	bool SelectRight;
};


struct DECLSPEC_DRECORD THtFontSize
{
public:
	float operator[](Htmlcss::TMeasureUnit AUnit) { return this->Value[AUnit]; }
	
private:
	THtmlEditor* fEditor;
	float __fastcall GetValue(Htmlcss::TMeasureUnit AUnit);
	void __fastcall SetValue(Htmlcss::TMeasureUnit AUnit, const float AValue);
	float __fastcall GetEM();
	float __fastcall GetInches();
	float __fastcall GetMM();
	int __fastcall GetPixels();
	float __fastcall GetPoints();
	void __fastcall SetEM(const float AValue);
	void __fastcall SetInches(const float AValue);
	void __fastcall SetMM(const float AValue);
	void __fastcall SetPixels(const int AValue);
	void __fastcall SetPoints(const float AValue);
	
public:
	__property float Value[Htmlcss::TMeasureUnit AUnit] = {read=GetValue, write=SetValue};
	__property int Pixels = {read=GetPixels, write=SetPixels};
	__property float Points = {read=GetPoints, write=SetPoints};
	__property float Inches = {read=GetInches, write=SetInches};
	__property float Em = {read=GetEM, write=SetEM};
	__property float MM = {read=GetMM, write=SetMM};
};


struct DECLSPEC_DRECORD THtTextStyle
{
private:
	System::UnicodeString fFontName;
	Htmlcss::TMeasure fFontSize;
	bool fBold;
	bool fItalic;
	bool fUnderline;
	bool fStrikeout;
	bool fSubscript;
	bool fSuperscript;
	unsigned fColor;
	unsigned fBgColor;
	unsigned fBorderColor;
	THtmlEditor* fEditor;
	bool selempty;
	bool fStyleChanged;
	Htmlcss::TCSSTextTransform fTextTransform;
	Htmlcss::THAlign fParaAlign;
	System::UnicodeString fLeftMargin;
	bool fOrderedList;
	bool fUnorderedList;
	Htmlcss::TVAlign fVAlign;
	void __fastcall SetBold(const bool Value);
	void __fastcall SetItalic(const bool Value);
	void __fastcall SetUnderline(const bool Value);
	void __fastcall SetFontName(const System::UnicodeString Value);
	void __fastcall SetFontSize(const int Value);
	void __fastcall SetStrikeout(const bool Value);
	void __fastcall SetSubscript(const bool Value);
	void __fastcall SetSuperScript(const bool Value);
	void __fastcall SetBGColor(const unsigned Value);
	void __fastcall SetColor(const unsigned Value);
	void __fastcall SetTextTransform(const Htmlcss::TCSSTextTransform Value);
	void __fastcall EndUpdate();
	bool __fastcall StartUpdate(bool SelectWord = true);
	void __fastcall OnCaretMoved();
	void __fastcall SetParaAlign(const Htmlcss::THAlign Value);
	void __fastcall SetOrderedList(const bool Value);
	void __fastcall SetUnorderedList(const bool Value);
	void __fastcall SetBorderColor(const unsigned Value);
	float __fastcall GetFontSizeValue(Htmlcss::TMeasureUnit AUnit);
	bool __fastcall GetSelectionHasOneFontSize();
	void __fastcall SetEditor(THtmlEditor* Value);
	void __fastcall SetLeftMargin(const System::UnicodeString Value);
	void __fastcall SetVAlign(const Htmlcss::TVAlign Value);
	int __fastcall GetFontSize();
	
public:
	THtFontSize FontSizeValue;
	void __fastcall Assign(Fmx::Fhtmldraw::TElement* const E)/* overload */;
	void __fastcall Assign(const THtTextStyle &TS)/* overload */;
	bool __fastcall Same(Fmx::Fhtmldraw::TElement* const E);
	void __fastcall SetFontSizeValue(const float Value, Htmlcss::TMeasureUnit AUnit);
	void __fastcall ClearCSS(const System::UnicodeString PropName);
	__property bool Bold = {read=fBold, write=SetBold};
	__property bool Italic = {read=fItalic, write=SetItalic};
	__property bool Underline = {read=fUnderline, write=SetUnderline};
	__property bool StrikeOut = {read=fStrikeout, write=SetStrikeout};
	__property bool Subscript = {read=fSubscript, write=SetSubscript};
	__property bool SuperScript = {read=fSuperscript, write=SetSuperScript};
	__property System::UnicodeString FontName = {read=fFontName, write=SetFontName};
	__property int FontSize = {read=GetFontSize, write=SetFontSize};
	__property unsigned Color = {read=fColor, write=SetColor};
	__property unsigned BGColor = {read=fBgColor, write=SetBGColor};
	__property unsigned BorderColor = {read=fBorderColor, write=SetBorderColor};
	__property Htmlcss::TCSSTextTransform TextTransform = {read=fTextTransform, write=SetTextTransform};
	__property Htmlcss::THAlign Alignment = {read=fParaAlign, write=SetParaAlign};
	__property Htmlcss::TVAlign VerticalAlignment = {read=fVAlign, write=SetVAlign};
	__property bool OrderedList = {read=fOrderedList, write=SetOrderedList};
	__property bool UnorderedList = {read=fUnorderedList, write=SetUnorderedList};
	__property System::UnicodeString LeftMargin = {read=fLeftMargin, write=SetLeftMargin};
	__property bool SelectionHasOneFontSize = {read=GetSelectionHasOneFontSize};
	__property THtmlEditor* Editor = {read=fEditor, write=SetEditor};
};


struct DECLSPEC_DRECORD THtAutoreplaceItem
{
public:
	System::WideChar Key;
	System::UnicodeString Template;
	System::UnicodeString Value;
	System::UnicodeString Block;
	System::UnicodeString Attributes;
};


typedef bool __fastcall (__closure *TWordCorrectionEvent)(Fmx::Fhtmldraw::TElement* E, const System::UnicodeString AWord, System::UnicodeString &NewWord);

enum DECLSPEC_DENUM THtEditorOperation : unsigned char { eopOther, eopTyping, eopBackspace };

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtEditorState : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	THtEditorOperation Operation;
	int CaretPosition;
	int SelectionStart;
	int SelectionEnd;
	int OffsetX;
	int OffsetY;
	int TagIndex;
	int CurrentTagIndex;
	bool CaretAtStart;
	System::UnicodeString ElementCode;
	Fmx::Fhtmldraw::TElement* TextElement;
	bool CellMode;
	__fastcall THtEditorState(THtmlEditor* E, Fmx::Fhtmldraw::TElement* Element);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtEditorState() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtEditorStateStack : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	void __fastcall ApplyStatetoEditor(THtEditorState* const ST, bool AddUndoRedo);
	
protected:
	void __fastcall PushState(Fmx::Fhtmldraw::TElement* Element, THtEditorOperation AOperation = (THtEditorOperation)(0x0));
	void __fastcall PopState(bool DoRepaint = true);
	
public:
	Htutils::THtObjectList* Stack;
	THtmlEditor* Editor;
	__fastcall THtEditorStateStack(THtmlEditor* const AEditor);
	__fastcall virtual ~THtEditorStateStack();
	void __fastcall DeleteLastState();
	int __fastcall Count();
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtTemplateStorage : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	Htxml::THtXMLNode* Vars;
	THtmlEditor* Editor;
	void __fastcall AddVar(Fmx::Menus::TMenuItem* Item, Htxml::THtXMLNode* V);
	void __fastcall OnClick(System::TObject* Sender);
	void __fastcall TemplateFunctionClick(System::TObject* Sender);
	
public:
	__fastcall THtTemplateStorage(THtmlEditor* AEditor);
	__fastcall virtual ~THtTemplateStorage();
	void __fastcall RegisterVariable(Htxml::THtXMLNode* const AData);
	void __fastcall CreateMenu(Fmx::Menus::TMenuItem* AMenuItem);
	void __fastcall CreateFunctionMenu(Fmx::Menus::TMenuItem* AMenuItem);
	Htxml::THtXMLNode* __fastcall FindVariable(const System::UnicodeString AName);
	void __fastcall Clear();
};

#pragma pack(pop)

enum DECLSPEC_DENUM THtTemplateMode : unsigned char { htmName, htmCaption, htmValue };

typedef void __fastcall (__closure *TEditorActionEvent)(THtmlEditor* const Editor, System::TObject* Action);

typedef void __fastcall (__closure *THtPrepareClipboardEvent)(System::UnicodeString &ClipboardHTML);

typedef System::DynamicArray<System::Byte> _dt_Fmx_Fhtmledit_1;
typedef void __fastcall (__closure *THtPrepareClipboardImageEvent)(System::TObject* Sender, _dt_Fmx_Fhtmledit_1 &ClipboardImage);

typedef System::DynamicArray<System::Byte> _dt_Fmx_Fhtmledit_2;
typedef void __fastcall (__closure *THtPrepareClipboardImageExEvent)(System::TObject* Sender, _dt_Fmx_Fhtmledit_2 &ClipboardImage, bool &Handled);

enum DECLSPEC_DENUM THtEditorOption : unsigned char { eoCaretVisible, eoSelectionDisabled, eoAnimateCaret, eoEmbedDroppedImages, eoEmbedPastedImages, eoEmbedPastedStyles, eoClearPastedFormatting, eoProportionalImageResize, eoAddColMarks, eoAddRowMarks };

typedef System::Set<THtEditorOption, THtEditorOption::eoCaretVisible, THtEditorOption::eoAddRowMarks> THtEditorOptions;

typedef int DragInt;

class PASCALIMPLEMENTATION THtmlEditor : public Fmx::Fhtmlcomp::THtPanel
{
	typedef Fmx::Fhtmlcomp::THtPanel inherited;
	
	
private:
	typedef System::DynamicArray<THtAutoreplaceItem> _THtmlEditor__1;
	
	
private:
	System::Classes::TNotifyEvent fOnCaretMoved;
	bool fSpellChecking;
	Fmx::Fhtmldraw::TSpellCheckEvent fOnSpellCheck;
	TWordCorrectionEvent fOnWordCorrection;
	bool fWordCorrection;
	System::Classes::TNotifyEvent fOnChange;
	bool fPreserveStyleOnNewBlock;
	System::Classes::TNotifyEvent fAfterLoad;
	unsigned fBlockHighlightColor;
	bool fTableDrawMode;
	Fmx::Fhtmldraw::TElement* fTableDrawElement;
	THtTemplateMode fTemplateMode;
	Fmx::Fhtmldraw::TElement* fSelectedImage;
	System::Classes::TNotifyEvent fAfterSave;
	Htmlpars::THtmlEncoding fDefaultEncoding;
	TEditorActionEvent fOnAfterAction;
	THtPrepareClipboardEvent fOnPrepareClipboardText;
	THtPrepareClipboardImageEvent fOnPrepareClipboardImage;
	THtPrepareClipboardImageExEvent fOnPrepareClipboardImageEx;
	THtEditorOptions fEditorOptions;
	bool fDisableHistory;
	System::UnicodeString fDefaultParaTag;
	System::UnicodeString fAuthor;
	bool fTrackChanges;
	bool fWantTabs;
	bool fWantReturns;
	int fTabSpaces;
	System::Classes::TShiftState fLastShiftState;
	System::Uitypes::TCursor fDefaultCursor;
	Fmx::Controls::TCaret* FMXCaret;
	Fmx::Text::TTextService* FTextService;
	int FStateChangeMessageId;
	void __fastcall PaintCaret(bool bShow);
	void __fastcall RecreateCaret();
	void __fastcall SetCurrent(Fmx::Fhtmldraw::TElement* const Value);
	void __fastcall RemoveBlockElement(Fmx::Fhtmldraw::TElement* BE, Fmx::Fhtmldraw::TElement* NewParent, Fmx::Fhtmldraw::TElement* AddAfter, bool DoRecalc = true);
	Fmx::Fhtmldraw::TElement* __fastcall WrapbyTag(Fmx::Fhtmldraw::TTextElement* TE, const System::UnicodeString Tag, const System::UnicodeString Attributes, const System::UnicodeString StyleName, const System::UnicodeString StyleValue, int StartPos, int EndPos);
	void __fastcall UnwrapbyTag(Fmx::Fhtmldraw::TTextElement* TE, Fmx::Fhtmldraw::TElement* E, Fmx::Fhtmldraw::TElementList* L);
	void __fastcall DeleteTextElement(Fmx::Fhtmldraw::TTextElement* TE);
	Fmx::Fhtmldraw::TElement* __fastcall SplitListItem();
	bool __fastcall SplitBlock(const System::UnicodeString ATag, Fmx::Fhtmldraw::TElement* ST, /* out */ Fmx::Fhtmldraw::TElement* &P1, /* out */ Fmx::Fhtmldraw::TElement* &P2, bool SplitAfter = false);
	void __fastcall ListPara(Fmx::Fhtmldraw::TElement* P, const System::UnicodeString ListType, Fmx::Fhtmldraw::TElement* AParent = (Fmx::Fhtmldraw::TElement*)(0x0));
	void __fastcall UnlistItem(Fmx::Fhtmldraw::TElement* LI);
	void __fastcall DeleteBlockElement(Fmx::Fhtmldraw::TElement* const E);
	void __fastcall SetSpellChecking(const bool Value);
	void __fastcall SetOnSpellCheck(const Fmx::Fhtmldraw::TSpellCheckEvent Value);
	int __fastcall GetAbsoluteCaretPostion();
	void __fastcall SetAbsoluteCaretPosition(const int Value);
	void __fastcall DropImages(System::Classes::TStringList* L, const System::Types::TPoint &DropPoint);
	unsigned __fastcall GetBlockHighlightColor();
	void __fastcall SetBlockHighlightColor(const unsigned Value);
	void __fastcall SetEditorOptions(const THtEditorOptions Value);
	void __fastcall ClearSelectedCellsCSS(const System::UnicodeString StyleName);
	void __fastcall BeforeDeleteElement(Fmx::Fhtmldraw::TElement* const E);
	void __fastcall CheckCaretHeight();
	void __fastcall CheckSelectState(System::Classes::TShiftState Shift);
	Fmx::Fhtmldraw::TElement* __fastcall AddNewParatoBody();
	bool __fastcall InsideAddedText(Fmx::Fhtmldraw::TElement* E);
	bool __fastcall InsideDeletedText(Fmx::Fhtmldraw::TElement* E);
	void __fastcall WrapAddedText(Fmx::Fhtmldraw::TElement* TE);
	void __fastcall WrapDeletedText(Fmx::Fhtmldraw::TElement* TE);
	void __fastcall DoUpdateUserX();
	void __fastcall UpdateCaretPos();
	void __fastcall SetTemplateMode(const THtTemplateMode Value);
	bool __fastcall ElementEditable(Fmx::Fhtmldraw::TElement* const E);
	bool __fastcall IsSpacePara(Fmx::Fhtmldraw::TElement* const TE);
	void __fastcall OnOwnCaretTimer(System::TObject* Sender);
	bool __fastcall IsStartofDeletedText();
	bool __fastcall ShiftPressed();
	bool __fastcall CtrlPressed();
	bool __fastcall MouseLeftPressed();
	Fmx::Controls::TCaret* __fastcall FMXCreateCaret();
	void __fastcall FMXShowCaret();
	void __fastcall FMXHideCaret();
	Fmx::Types::TCustomCaret* __fastcall FMXGetCaret();
	void __fastcall TADeleteSelection();
	void __fastcall TASelectWord();
	void __fastcall GoToTextEnd();
	void __fastcall GoToTextBegin();
	void __fastcall Replace(const int AStartPos, const int ALength, const System::UnicodeString AStr);
	
protected:
	Fmx::Fhtmldraw::TElement* ShiftElement;
	int ShiftPos;
	Fmx::Fhtmldraw::TElement* fCurrent;
	bool fCaretVisible;
	bool fCaretDisabled;
	int fCaretSavedPos;
	bool fChanged;
	bool fReadOnly;
	bool LineEndFlag;
	THtTextStyle LastStyle;
	Htutils::THtObjectList* Subscribers;
	System::Types::TRect fLastDragCursorPos;
	System::TObject* fEditorSchema;
	bool fOwnCaret;
	bool fOwnCaretShown;
	Fmx::Types::TTimer* fOwnCaretTimer;
	bool FImeInput;
	bool FImeProcessing;
	void __fastcall UpdateCaretPoint();
	Fmx::Text::TTextService* __fastcall GetTextService();
	void __fastcall IMEStateUpdated();
	System::Types::TPointF __fastcall GetTargetClausePointF();
	void __fastcall StartIMEInput();
	void __fastcall EndIMEInput();
	System::Types::TSizeF __fastcall GetSelectionPointSize();
	System::UnicodeString __fastcall GetSelection();
	System::Types::TRect __fastcall GetSelectionBounds();
	bool __fastcall HasText();
	bool __fastcall IsReadOnly();
	void __fastcall PrepareClipboardText(System::UnicodeString &s);
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	virtual void __fastcall HTMLChange(System::TObject* Sender);
	virtual void __fastcall Loaded();
	virtual void __fastcall KeyDown(System::Word &Key, System::WideChar &KeyChar, System::Classes::TShiftState Shift);
	virtual void __fastcall KeyUp(System::Word &Key, System::WideChar &KeyChar, System::Classes::TShiftState Shift);
	virtual void __fastcall MouseDown(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, float X, float Y);
	virtual void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, float X, float Y);
	virtual void __fastcall MouseMove(System::Classes::TShiftState Shift, float X, float Y);
	virtual bool __fastcall IsAddToContent(Fmx::Types::TFmxObject* const AObject);
	virtual System::Types::TRectF __fastcall DoCalcContentBounds();
	virtual void __fastcall ViewportPositionChange(const System::Types::TPointF &OldViewportPosition, const System::Types::TPointF &NewViewportPosition, const bool ContentSizeChanged);
	virtual void __fastcall VirtualKeyboardChangeHandler(System::TObject* const Sender, System::Messaging::TMessageBase* const Msg);
	virtual void __fastcall DragOver(const Fmx::Types::TDragObject &Data, const System::Types::TPointF &Point, Fmx::Types::TDragOperation &Operation);
	virtual void __fastcall DragDrop(const Fmx::Types::TDragObject &Data, const System::Types::TPointF &Point);
	virtual void __fastcall DragEnd();
	virtual bool __fastcall ProcessAutoReplace(System::WideChar Key, System::UnicodeString &s, int &CaretPos, bool IsLineStart);
	void __fastcall KeyPress(System::WideChar &Key);
	Fmx::Fhtmldraw::THtLineBlock* __fastcall CurrentRun(bool UseLineEndFlag = false);
	virtual void __fastcall DoEnter();
	virtual void __fastcall DoExit();
	bool __fastcall IsBlockEnd(Fmx::Fhtmldraw::TElement* BE);
	void __fastcall RemoveStyleFromElement(Fmx::Fhtmldraw::TTextElement* TE, const System::UnicodeString Tag, const System::UnicodeString Attributes = System::UnicodeString());
	void __fastcall ListSelection(const System::UnicodeString ListType, Fmx::Fhtmldraw::TElement* AParent = (Fmx::Fhtmldraw::TElement*)(0x0));
	void __fastcall SplitTextElement(Fmx::Fhtmldraw::TTextElement* E, int Start, /* out */ Fmx::Fhtmldraw::TElement* &T1, /* out */ Fmx::Fhtmldraw::TElement* &T2);
	void __fastcall ApplyStyleChanges(Fmx::Fhtmldraw::TTextElement* TE);
	virtual void __fastcall DoElementResizeEnd(Fmx::Fhtmldraw::TElement* Element);
	int __fastcall S2D(int x);
	int __fastcall D2S(int x);
	virtual bool __fastcall DoSpellCheck(Fmx::Fhtmldraw::TElement* Element, const System::UnicodeString Word);
	virtual bool __fastcall DoWordCorrection(Fmx::Fhtmldraw::TElement* E, const System::UnicodeString AWord, System::UnicodeString &NewWord);
	virtual void __fastcall DoCaretMoved();
	virtual void __fastcall SetChanged(const bool Value);
	void __fastcall Subscribe(System::Classes::TComponent* Component);
	void __fastcall Unsubscribe(System::Classes::TComponent* Component);
	void __fastcall XSetCaretPos(int x, int y);
	bool __fastcall AllowDeletion(Fmx::Fhtmldraw::TElement* const E);
	virtual void __fastcall DoElementDragEnd(Fmx::Fhtmldraw::TElement* Element, const System::Types::TPoint &Point);
	System::Types::TRect __fastcall GetDragCursorPos(int x, int y);
	void __fastcall ShowDragCursor(const System::Types::TRect &R);
	void __fastcall HideDragCursor();
	virtual System::UnicodeString __fastcall DoGetParam(Fmx::Fhtmldraw::TElement* const Element, const System::UnicodeString Param);
	virtual void __fastcall DialogKey(System::Word &Key, System::Classes::TShiftState Shift);
	void __fastcall SetSelectedCellsCSS(const System::UnicodeString CSS);
	void __fastcall ResetIMEInput();
	virtual bool __fastcall GetReadOnly();
	virtual void __fastcall SetReadOnly(const bool Value);
	__property bool DisableHistory = {read=fDisableHistory, write=fDisableHistory, nodefault};
	virtual bool __fastcall CanEdit();
	bool __fastcall AllowAddTag(Fmx::Fhtmldraw::TElement* const ParentNode, const System::UnicodeString ATag);
	virtual void __fastcall SetContentScale(const float Value);
	void __fastcall UnionElements(Fmx::Fhtmldraw::TElement* E1, Fmx::Fhtmldraw::TElement* E2);
	virtual void __fastcall Resize();
	
public:
	THtCaret Caret;
	THtTextStyle TextStyle;
	Fmx::Fhtmldraw::TElement* DesignerElement;
	THtEditorStateStack* History;
	THtEditorStateStack* RedoHistory;
	int NewTableCols;
	int NewTableRows;
	THtTemplateStorage* Templates;
	System::UnicodeString AddTableAttributes;
	System::UnicodeString fIMEList;
	_THtmlEditor__1 AutoreplaceList;
	__fastcall virtual THtmlEditor(System::Classes::TComponent* AOwner)/* overload */;
	__fastcall virtual ~THtmlEditor();
	void __fastcall SelectAll();
	void __fastcall ResetSelection();
	virtual void __fastcall Paint();
	virtual void __fastcall Scroll(int DX, int DY, bool AUpdateScrollBars = true);
	bool __fastcall Focused();
	System::WideChar __fastcall CharAtCursor();
	System::UnicodeString __fastcall WordAtCursor();
	System::UnicodeString __fastcall WordAt(int ScreenX, int ScreenY, /* out */ Fmx::Fhtmldraw::TTextElement* &E, int &CharPos);
	void __fastcall CaretStart();
	void __fastcall CaretEnd();
	void __fastcall CaretLineStart();
	void __fastcall CaretLineEnd();
	bool __fastcall CaretNext();
	bool __fastcall CaretPrevious();
	void __fastcall CaretNextWord();
	void __fastcall CaretPreviousWord();
	void __fastcall CaretNextCell();
	void __fastcall CaretPreviousCell();
	void __fastcall CaretFirstCell();
	void __fastcall CaretLastCell();
	bool __fastcall CaretDown();
	bool __fastcall CaretUp();
	void __fastcall CaretPageUp();
	void __fastcall CaretPageDown();
	void __fastcall CarettoStartof(Fmx::Fhtmldraw::TElement* E);
	void __fastcall CarettoEndof(Fmx::Fhtmldraw::TElement* const E);
	void __fastcall CaretParaStart();
	void __fastcall CaretParaEnd();
	void __fastcall SetCaret(int X, int Y);
	bool __fastcall CarettoElement(Fmx::Fhtmldraw::TElement* E, int CharPos = 0x1, bool UpdateUserX = true, bool AfterPrevious = false)/* overload */;
	bool __fastcall CarettoElement(Fmx::Fhtmldraw::TElement* const E, Fmx::Fhtmldraw::THtLineBlock* const LB, int X, bool UpdateUserX = true)/* overload */;
	void __fastcall SetCarettoPoint(int x, int y);
	void __fastcall UpdateCaret();
	void __fastcall DisableCaret();
	void __fastcall EnableCaret();
	System::Types::TPoint __fastcall DoctoScreen(int x, int y);
	void __fastcall SaveCaret();
	void __fastcall RestoreCaret();
	void __fastcall AddChar(System::WideChar Key);
	void __fastcall AddString(const System::UnicodeString Str);
	Fmx::Fhtmldraw::TElement* __fastcall AddHTMLAtCursor(const System::UnicodeString HTML);
	Fmx::Fhtmldraw::TElement* __fastcall AddPara();
	Fmx::Fhtmldraw::TElement* __fastcall AddHR();
	Fmx::Fhtmldraw::TTextElement* __fastcall AddTextElement(Fmx::Fhtmldraw::TElement* EBefore, Fmx::Fhtmldraw::TElement* EAfter, const System::UnicodeString s = System::UnicodeString());
	Fmx::Fhtmldraw::TImageElement* __fastcall AddImageAtCursor(const System::DynamicArray<System::Byte> ImageData, const System::UnicodeString Url = System::UnicodeString())/* overload */;
	Fmx::Fhtmldraw::TImageElement* __fastcall AddImageAtCursor(const System::UnicodeString Url, int AWidth = 0x0, int AHeight = 0x0, const System::UnicodeString Align = System::UnicodeString())/* overload */;
	Fmx::Fhtmldraw::TElement* __fastcall AddLineBreak(Fmx::Fhtmldraw::TElement* AddAfter = (Fmx::Fhtmldraw::TElement*)(0x0), bool AddHistory = false, bool Soft = false);
	void __fastcall DeleteSelection(bool DeleteEmptyElements = true, bool AddtoHistory = false, bool DoRefresh = true);
	void __fastcall DeleteChar(Fmx::Fhtmldraw::TElement* const E, int Char);
	void __fastcall DeletePreviousChar();
	void __fastcall DeleteElement(Fmx::Fhtmldraw::TElement* E, bool AddHistory = false);
	void __fastcall TagSelection(const System::UnicodeString Tag, System::UnicodeString attributes = System::UnicodeString());
	void __fastcall SetSelectionCSS(const System::UnicodeString CSS);
	Fmx::Fhtmldraw::TElement* __fastcall WrapBlock(Fmx::Fhtmldraw::TElement* BL, const System::UnicodeString Tag, const System::UnicodeString Attributes = System::UnicodeString());
	void __fastcall UntagSelection(const System::UnicodeString Tag, const System::UnicodeString attributes = System::UnicodeString());
	void __fastcall SetAlignment(const System::UnicodeString Align);
	void __fastcall SetVerticalAlignment(const System::UnicodeString VAlign);
	void __fastcall SetHeaderLevel(int Level);
	void __fastcall SetLineHeight(const System::UnicodeString LineHeight);
	Fmx::Fhtmldraw::TElement* __fastcall SplitBlockAtCursor(bool AddHistory = false);
	bool __fastcall InsertElementTo(Fmx::Fhtmldraw::TElement* Element, Fmx::Fhtmldraw::TElement* InsertTo, int CharPos, /* out */ bool &MoveCaret);
	void __fastcall SetListStyle(const System::UnicodeString ListStyle);
	void __fastcall UnListSelection();
	void __fastcall IncreaseIdent();
	void __fastcall DecreaseIdent();
	void __fastcall SelectWordAtCursor();
	virtual void __fastcall CopySelectiontoClipboard();
	void __fastcall CutSelectiontoClipboard();
	virtual void __fastcall PastefromClipboard();
	void __fastcall PasteImageFromClipboard();
	Fmx::Fhtmldraw::TElement* __fastcall AddTable(int Cols, int Rows, const System::UnicodeString Attributes, const System::UnicodeString CellContent, int HeaderRows = 0x0);
	bool __fastcall CurrentIsText();
	Fmx::Fhtmldraw::TTextElement* __fastcall CurrentText();
	void __fastcall Refresh(bool ARepaint = true);
	void __fastcall RegisterAutoreplace(const System::UnicodeString ATemplate, const System::UnicodeString AValue, const System::UnicodeString ABlock = System::UnicodeString(), const System::UnicodeString AAttributes = System::UnicodeString());
	void __fastcall DocChanged(Fmx::Fhtmldraw::TElement* const TopElement = (Fmx::Fhtmldraw::TElement*)(0x0), THtEditorOperation AOperation = (THtEditorOperation)(0x0));
	bool __fastcall Selected();
	bool __fastcall CanUndo();
	void __fastcall Undo();
	bool __fastcall CanRedo();
	void __fastcall Redo();
	void __fastcall SavetoFile(const System::UnicodeString FileName);
	System::UnicodeString __fastcall CreateTableofContents();
	System::UnicodeString __fastcall CreateSearchResult(const System::UnicodeString s);
	Fmx::Fhtmldraw::TElement* __fastcall GetElementbyAbsolutePosition(int Value, bool SelectRight = false);
	void __fastcall MergeSelectedCells();
	void __fastcall UnMergeSelectedCell();
	System::Types::TRectF __fastcall GetSelectionRect();
	void __fastcall DeleteTableRow(Fmx::Fhttables::TTableElement* const Table, int Row);
	System::UnicodeString __fastcall ChangesReport();
	void __fastcall ApplyAllChanges();
	void __fastcall SetEditSchema(const System::UnicodeString XSDSchema);
	__property Fmx::Fhtmldraw::TElement* Current = {read=fCurrent, write=SetCurrent};
	__property bool Modified = {read=fChanged, write=SetChanged, nodefault};
	__property int AbsoluteCaretPosition = {read=GetAbsoluteCaretPostion, write=SetAbsoluteCaretPosition, nodefault};
	__property bool TableDrawMode = {read=fTableDrawMode, write=fTableDrawMode, nodefault};
	__property System::Uitypes::TCursor DefaultCursor = {read=fDefaultCursor, write=fDefaultCursor, nodefault};
	
__published:
	__property System::Classes::TNotifyEvent OnCaretMoved = {read=fOnCaretMoved, write=fOnCaretMoved};
	__property bool SpellChecking = {read=fSpellChecking, write=SetSpellChecking, default=0};
	__property bool WordCorrection = {read=fWordCorrection, write=fWordCorrection, default=0};
	__property Fmx::Fhtmldraw::TSpellCheckEvent OnSpellCheck = {read=fOnSpellCheck, write=SetOnSpellCheck};
	__property TWordCorrectionEvent OnWordCorrection = {read=fOnWordCorrection, write=fOnWordCorrection};
	__property bool ReadOnly = {read=GetReadOnly, write=SetReadOnly, default=0};
	__property OnKeyDown;
	__property OnKeyUp;
	__property System::Classes::TNotifyEvent OnChange = {read=fOnChange, write=fOnChange};
	__property CanFocus = {default=1};
	__property bool PreserveStyleOnNewBlock = {read=fPreserveStyleOnNewBlock, write=fPreserveStyleOnNewBlock, default=0};
	__property System::Classes::TNotifyEvent AfterLoad = {read=fAfterLoad, write=fAfterLoad};
	__property System::Classes::TNotifyEvent AfterSave = {read=fAfterSave, write=fAfterSave};
	__property unsigned BlockHighlightColor = {read=GetBlockHighlightColor, write=SetBlockHighlightColor, nodefault};
	__property THtTemplateMode TemplateMode = {read=fTemplateMode, write=SetTemplateMode, default=0};
	__property Htmlpars::THtmlEncoding Encoding = {read=fDefaultEncoding, write=fDefaultEncoding, nodefault};
	__property TEditorActionEvent OnAfterAction = {read=fOnAfterAction, write=fOnAfterAction};
	__property THtPrepareClipboardEvent OnPrepareClipboardText = {read=fOnPrepareClipboardText, write=fOnPrepareClipboardText};
	__property THtPrepareClipboardImageEvent OnPrepareClipboardImage = {read=fOnPrepareClipboardImage, write=fOnPrepareClipboardImage};
	__property THtPrepareClipboardImageExEvent OnPrepareClipboardImageEx = {read=fOnPrepareClipboardImageEx, write=fOnPrepareClipboardImageEx};
	__property THtEditorOptions Options = {read=fEditorOptions, write=SetEditorOptions, default=773};
	__property System::UnicodeString DefaultParaTag = {read=fDefaultParaTag, write=fDefaultParaTag};
	__property bool TrackChanges = {read=fTrackChanges, write=fTrackChanges, default=0};
	__property System::UnicodeString Author = {read=fAuthor, write=fAuthor};
	__property bool WantTabs = {read=fWantTabs, write=fWantTabs, default=0};
	__property bool WantReturns = {read=fWantReturns, write=fWantReturns, default=1};
	__property int TabSpaces = {read=fTabSpaces, write=fTabSpaces, default=4};
private:
	void *__IReadOnly;	// Fmx::Types::IReadOnly 
	void *__ITextActions;	// Fmx::Text::ITextActions 
	void *__ITextInput;	// Fmx::Text::ITextInput 
	void *__ICaret;	// Fmx::Types::ICaret 
	
public:
	#if defined(MANAGED_INTERFACE_OPERATORS)
	// {495B8B0C-D7C8-4835-AA5F-580939D21444}
	operator Fmx::Types::_di_IReadOnly()
	{
		Fmx::Types::_di_IReadOnly intf;
		this->GetInterface(intf);
		return intf;
	}
	#else
	operator Fmx::Types::IReadOnly*(void) { return (Fmx::Types::IReadOnly*)&__IReadOnly; }
	#endif
	#if defined(MANAGED_INTERFACE_OPERATORS)
	// {9DB49126-36DB-4193-AE96-C0BD27090DCD}
	operator Fmx::Text::_di_ITextActions()
	{
		Fmx::Text::_di_ITextActions intf;
		this->GetInterface(intf);
		return intf;
	}
	#else
	operator Fmx::Text::ITextActions*(void) { return (Fmx::Text::ITextActions*)&__ITextActions; }
	#endif
	#if defined(MANAGED_INTERFACE_OPERATORS)
	// {56D79E74-58D6-4C1E-B832-F133D669B952}
	operator Fmx::Text::_di_ITextInput()
	{
		Fmx::Text::_di_ITextInput intf;
		this->GetInterface(intf);
		return intf;
	}
	#else
	operator Fmx::Text::ITextInput*(void) { return (Fmx::Text::ITextInput*)&__ITextInput; }
	#endif
	#if defined(MANAGED_INTERFACE_OPERATORS)
	// {F4EFFFB8-E83C-421D-B123-C370FB7BCCC7}
	operator Fmx::Types::_di_ICaret()
	{
		Fmx::Types::_di_ICaret intf;
		this->GetInterface(intf);
		return intf;
	}
	#else
	operator Fmx::Types::ICaret*(void) { return (Fmx::Types::ICaret*)&__ICaret; }
	#endif
	
};


__interface  INTERFACE_UUID("{A48D7182-F878-4F89-963F-C1CB5E64D18A}") IHtEditNotify  : public System::IInterface 
{
	virtual void __fastcall OnCaretMoved(THtmlEditor* Sender) = 0 ;
};

typedef Fmx::Listbox::TComboBox THtFontCombo;

class PASCALIMPLEMENTATION THtTagNavigator : public Fmx::Fhtmlcomp::THtPanel
{
	typedef Fmx::Fhtmlcomp::THtPanel inherited;
	
private:
	THtmlEditor* fEditor;
	unsigned SaveDesignerColor;
	System::UnicodeString fSelectionColor;
	System::UnicodeString LastText;
	Fmx::Fhtmldraw::TElement* BlockCurrent;
	Fmx::Fhtmldraw::TElement* InlineCurrent;
	void __fastcall SetEditor(THtmlEditor* const Value);
	
protected:
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	virtual void __fastcall Loaded();
	virtual void __fastcall DoClick(System::TObject* Sender);
	
public:
	__fastcall virtual THtTagNavigator(System::Classes::TComponent* AOwner)/* overload */;
	virtual void __fastcall OnCaretMoved(THtmlEditor* Sender);
	virtual void __fastcall DoUrlEnter(Fmx::Fhtmldraw::TElement* Sender);
	virtual void __fastcall DoUrlExit(Fmx::Fhtmldraw::TElement* Sender);
	
__published:
	__property THtmlEditor* Editor = {read=fEditor, write=SetEditor};
	__property System::UnicodeString SelectionColor = {read=fSelectionColor, write=fSelectionColor};
public:
	/* THtPanel.Destroy */ inline __fastcall virtual ~THtTagNavigator() { }
	
private:
	void *__IHtEditNotify;	// IHtEditNotify 
	
public:
	#if defined(MANAGED_INTERFACE_OPERATORS)
	// {A48D7182-F878-4F89-963F-C1CB5E64D18A}
	operator _di_IHtEditNotify()
	{
		_di_IHtEditNotify intf;
		this->GetInterface(intf);
		return intf;
	}
	#else
	operator IHtEditNotify*(void) { return (IHtEditNotify*)&__IHtEditNotify; }
	#endif
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtEditorSchema : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	Htxml::THtXMLNode* fSchema;
	System::UnicodeString fNS;
	bool __fastcall ProcessChoice(Htxml::THtXMLNode* const CT, Htmlpars::THtNode* const ParentNode, const System::UnicodeString ATag);
	bool __fastcall ProcessGroup(Htxml::THtXMLNode* const CT, Htmlpars::THtNode* const ParentNode, const System::UnicodeString ATag);
	bool __fastcall ProcessSequence(Htxml::THtXMLNode* const CT, Htmlpars::THtNode* const ParentNode, const System::UnicodeString ATag);
	
protected:
	bool __fastcall ProcessComplexType(Htxml::THtXMLNode* const CT, Htmlpars::THtNode* const ParentNode, const System::UnicodeString ATag);
	
public:
	__fastcall virtual THtEditorSchema(const System::UnicodeString ASchema);
	__fastcall virtual ~THtEditorSchema();
	virtual bool __fastcall CanAddTag(Htmlpars::THtNode* const ParentNode, const System::UnicodeString ATag);
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtmlAnalyzer : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	bool __fastcall GetHasBlocks();
	bool __fastcall GetHasInline();
	System::UnicodeString __fastcall GetLeadingText();
	bool __fastcall GetPlainText();
	bool __fastcall GetSingleBlock();
	System::UnicodeString __fastcall GetTrailingText();
	bool __fastcall GetHasTableCells();
	void __fastcall RemoveUnecessaryInlines(Fmx::Fhtmldraw::TElement* TopNode);
	bool __fastcall NodeIsBlockOrHasBlocks(Htmlpars::THtmlNode* const ANode);
	bool __fastcall NeedSplitBlock(Fmx::Fhtmldraw::TElement* TopNode);
	
protected:
	Htmlpars::THtmlNode* fNode;
	bool __fastcall IsBlock(const System::UnicodeString Tag);
	
public:
	__fastcall THtmlAnalyzer(const System::UnicodeString HTML);
	__fastcall virtual ~THtmlAnalyzer();
	Htmlpars::THtmlNode* __fastcall FindNode(const System::UnicodeString Tag);
	bool __fastcall HasRootTag(const System::UnicodeString Tag);
	bool __fastcall NodeHasBlocks(Htmlpars::THtmlNode* const ANode);
	void __fastcall RemoveUnallowedBlocks(Fmx::Fhtmldraw::TElement* TopNode);
	void __fastcall DeleteLeadingText();
	void __fastcall DeleteTrailingText();
	void __fastcall CheckListItems();
	__property bool HasBlocks = {read=GetHasBlocks, nodefault};
	__property bool HasInline = {read=GetHasInline, nodefault};
	__property System::UnicodeString LeadingText = {read=GetLeadingText};
	__property System::UnicodeString TrailingText = {read=GetTrailingText};
	__property bool PlainText = {read=GetPlainText, nodefault};
	__property bool SingleBlock = {read=GetSingleBlock, nodefault};
	__property bool HasTableCells = {read=GetHasTableCells, nodefault};
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE int HtUndoHistoryCount;
extern DELPHI_PACKAGE void __fastcall Register(void);
extern DELPHI_PACKAGE bool __fastcall SameTag(System::UnicodeString Tag1, System::UnicodeString Tag2);
}	/* namespace Fhtmledit */
}	/* namespace Fmx */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX_FHTMLEDIT)
using namespace Fmx::Fhtmledit;
#endif
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX)
using namespace Fmx;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Fmx_FhtmleditHPP
