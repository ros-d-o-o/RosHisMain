// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htmledit.pas' rev: 33.00 (Windows)

#ifndef HtmleditHPP
#define HtmleditHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <Winapi.Windows.hpp>
#include <Winapi.ShellAPI.hpp>
#include <Winapi.Imm.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <Vcl.StdCtrls.hpp>
#include <Vcl.Controls.hpp>
#include <Winapi.Messages.hpp>
#include <Vcl.Graphics.hpp>
#include <Vcl.Forms.hpp>
#include <Winapi.ActiveX.hpp>
#include <Vcl.Menus.hpp>
#include <Vcl.Imaging.pngimage.hpp>
#include <Vcl.ExtCtrls.hpp>
#include <System.RTLConsts.hpp>
#include <System.Types.hpp>
#include <System.StrUtils.hpp>
#include <htmldraw.hpp>
#include <htmlcss.hpp>
#include <htmlcomp.hpp>
#include <htutils.hpp>
#include <htmlpars.hpp>
#include <htmlgraph.hpp>
#include <htclasses.hpp>
#include <httables.hpp>
#include <htxml.hpp>
#include <System.UITypes.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htmledit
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
class DELPHICLASS THtEditCombo;
class DELPHICLASS THtFontCombo;
class DELPHICLASS THtFontSizeCombo;
class DELPHICLASS THtTextColorCombo;
class DELPHICLASS THtBgColorCombo;
class DELPHICLASS THtAddTableCombo;
class DELPHICLASS THtBorderCombo;
class DELPHICLASS THtTableBorderCombo;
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
	void __fastcall Assign(Htmldraw::TElement* const E)/* overload */;
	void __fastcall Assign(const THtTextStyle &TS)/* overload */;
	bool __fastcall Same(Htmldraw::TElement* const E);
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


typedef bool __fastcall (__closure *TWordCorrectionEvent)(Htmldraw::TElement* E, const System::UnicodeString AWord, System::UnicodeString &NewWord);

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
	Htmldraw::TElement* TextElement;
	bool CellMode;
	__fastcall THtEditorState(THtmlEditor* E, Htmldraw::TElement* Element);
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
	void __fastcall PushState(Htmldraw::TElement* Element, THtEditorOperation AOperation = (THtEditorOperation)(0x0));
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
	void __fastcall AddVar(Vcl::Menus::TMenuItem* Item, Htxml::THtXMLNode* V);
	void __fastcall OnClick(System::TObject* Sender);
	void __fastcall TemplateFunctionClick(System::TObject* Sender);
	
public:
	__fastcall THtTemplateStorage(THtmlEditor* AEditor);
	__fastcall virtual ~THtTemplateStorage();
	void __fastcall RegisterVariable(Htxml::THtXMLNode* const AData);
	void __fastcall CreateMenu(Vcl::Menus::TMenuItem* AMenuItem);
	void __fastcall CreateFunctionMenu(Vcl::Menus::TMenuItem* AMenuItem);
	Htxml::THtXMLNode* __fastcall FindVariable(const System::UnicodeString AName);
	void __fastcall Clear();
};

#pragma pack(pop)

enum DECLSPEC_DENUM THtTemplateMode : unsigned char { htmName, htmCaption, htmValue };

typedef void __fastcall (__closure *TEditorActionEvent)(THtmlEditor* const Editor, System::TObject* Action);

typedef void __fastcall (__closure *THtPrepareClipboardEvent)(System::UnicodeString &ClipboardHTML);

typedef System::DynamicArray<System::Byte> _dt_Htmledit_1;
typedef void __fastcall (__closure *THtPrepareClipboardImageEvent)(System::TObject* Sender, _dt_Htmledit_1 &ClipboardImage);

typedef System::DynamicArray<System::Byte> _dt_Htmledit_2;
typedef void __fastcall (__closure *THtPrepareClipboardImageExEvent)(System::TObject* Sender, _dt_Htmledit_2 &ClipboardImage, bool &Handled);

enum DECLSPEC_DENUM THtEditorOption : unsigned char { eoCaretVisible, eoSelectionDisabled, eoAnimateCaret, eoEmbedDroppedImages, eoEmbedPastedImages, eoEmbedPastedStyles, eoClearPastedFormatting, eoProportionalImageResize, eoAddColMarks, eoAddRowMarks };

typedef System::Set<THtEditorOption, THtEditorOption::eoCaretVisible, THtEditorOption::eoAddRowMarks> THtEditorOptions;

typedef int DragInt;

class PASCALIMPLEMENTATION THtmlEditor : public Htmlcomp::THtPanel
{
	typedef Htmlcomp::THtPanel inherited;
	
	
private:
	typedef System::DynamicArray<THtAutoreplaceItem> _THtmlEditor__1;
	
	
private:
	System::Classes::TNotifyEvent fOnCaretMoved;
	bool fSpellChecking;
	Htmldraw::TSpellCheckEvent fOnSpellCheck;
	TWordCorrectionEvent fOnWordCorrection;
	bool fWordCorrection;
	System::Classes::TNotifyEvent fOnChange;
	bool fPreserveStyleOnNewBlock;
	System::Classes::TNotifyEvent fAfterLoad;
	unsigned fBlockHighlightColor;
	bool fTableDrawMode;
	Htmldraw::TElement* fTableDrawElement;
	THtTemplateMode fTemplateMode;
	Htmldraw::TElement* fSelectedImage;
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
	void __fastcall PaintCaret(bool bShow);
	void __fastcall RecreateCaret();
	void __fastcall SetCurrent(Htmldraw::TElement* const Value);
	void __fastcall RemoveBlockElement(Htmldraw::TElement* BE, Htmldraw::TElement* NewParent, Htmldraw::TElement* AddAfter, bool DoRecalc = true);
	Htmldraw::TElement* __fastcall WrapbyTag(Htmldraw::TTextElement* TE, const System::UnicodeString Tag, const System::UnicodeString Attributes, const System::UnicodeString StyleName, const System::UnicodeString StyleValue, int StartPos, int EndPos);
	void __fastcall UnwrapbyTag(Htmldraw::TTextElement* TE, Htmldraw::TElement* E, Htmldraw::TElementList* L);
	void __fastcall DeleteTextElement(Htmldraw::TTextElement* TE);
	Htmldraw::TElement* __fastcall SplitListItem();
	bool __fastcall SplitBlock(const System::UnicodeString ATag, Htmldraw::TElement* ST, /* out */ Htmldraw::TElement* &P1, /* out */ Htmldraw::TElement* &P2, bool SplitAfter = false);
	void __fastcall ListPara(Htmldraw::TElement* P, const System::UnicodeString ListType, Htmldraw::TElement* AParent = (Htmldraw::TElement*)(0x0));
	void __fastcall UnlistItem(Htmldraw::TElement* LI);
	void __fastcall DeleteBlockElement(Htmldraw::TElement* const E);
	void __fastcall SetSpellChecking(const bool Value);
	void __fastcall SetOnSpellCheck(const Htmldraw::TSpellCheckEvent Value);
	int __fastcall GetAbsoluteCaretPostion();
	void __fastcall SetAbsoluteCaretPosition(const int Value);
	void __fastcall DropImages(System::Classes::TStringList* L, const System::Types::TPoint &DropPoint);
	unsigned __fastcall GetBlockHighlightColor();
	void __fastcall SetBlockHighlightColor(const unsigned Value);
	void __fastcall SetEditorOptions(const THtEditorOptions Value);
	void __fastcall ClearSelectedCellsCSS(const System::UnicodeString StyleName);
	void __fastcall BeforeDeleteElement(Htmldraw::TElement* const E);
	void __fastcall CheckCaretHeight();
	void __fastcall CheckSelectState(System::Classes::TShiftState Shift);
	Htmldraw::TElement* __fastcall AddNewParatoBody();
	bool __fastcall InsideAddedText(Htmldraw::TElement* E);
	bool __fastcall InsideDeletedText(Htmldraw::TElement* E);
	void __fastcall WrapAddedText(Htmldraw::TElement* TE);
	void __fastcall WrapDeletedText(Htmldraw::TElement* TE);
	void __fastcall DoUpdateUserX();
	void __fastcall UpdateCaretPos();
	void __fastcall SetTemplateMode(const THtTemplateMode Value);
	bool __fastcall ElementEditable(Htmldraw::TElement* const E);
	bool __fastcall IsSpacePara(Htmldraw::TElement* const TE);
	void __fastcall OnOwnCaretTimer(System::TObject* Sender);
	bool __fastcall IsStartofDeletedText();
	bool __fastcall ShiftPressed();
	bool __fastcall CtrlPressed();
	bool __fastcall MouseLeftPressed();
	
protected:
	Htmldraw::TElement* ShiftElement;
	int ShiftPos;
	Htmldraw::TElement* fCurrent;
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
	Vcl::Extctrls::TTimer* fOwnCaretTimer;
	void __fastcall PrepareClipboardText(System::UnicodeString &s);
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	virtual void __fastcall HTMLChange(System::TObject* Sender);
	virtual void __fastcall Loaded();
	HRESULT __stdcall DropTargetDragEnter(const _di_IDataObject dataObj, int grfKeyState, System::Types::TPoint pt, int &dwEffect);
	HRESULT __stdcall DropTargetDragOver(int grfKeyState, System::Types::TPoint pt, int &dwEffect);
	HRESULT __stdcall DropTargetDragLeave();
	HRESULT __stdcall DropTargetDrop(const _di_IDataObject dataObj, int grfKeyState, System::Types::TPoint pt, int &dwEffect);
	MESSAGE void __fastcall WMDropFiles(Winapi::Messages::TWMDropFiles &Msg);
	HIDESBASE MESSAGE void __fastcall WMSetFocus(Winapi::Messages::TWMSetFocus &Message);
	HIDESBASE MESSAGE void __fastcall WMKillFocus(Winapi::Messages::TWMKillFocus &Message);
	tagCOMPOSITIONFORM __fastcall CreateCompositionForm();
	void __fastcall UpdateImeForm();
	MESSAGE void __fastcall WMImeStartComposition(Winapi::Messages::TMessage &Message);
	MESSAGE void __fastcall WMImeEndComposition(Winapi::Messages::TMessage &Message);
	MESSAGE void __fastcall WMImeComposition(Winapi::Messages::TMessage &Message);
	MESSAGE void __fastcall WMImeChar(Winapi::Messages::TMessage &Message);
	virtual void __fastcall CreateWnd();
	virtual void __fastcall DestroyWnd();
	DYNAMIC void __fastcall KeyDown(System::Word &Key, System::Classes::TShiftState Shift);
	DYNAMIC void __fastcall KeyUp(System::Word &Key, System::Classes::TShiftState Shift);
	HIDESBASE MESSAGE void __fastcall WMGetDlgCode(Winapi::Messages::TWMNoParams &Msg);
	DYNAMIC void __fastcall MouseDown(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseMove(System::Classes::TShiftState Shift, int X, int Y);
	virtual bool __fastcall ProcessAutoReplace(System::WideChar Key, System::UnicodeString &s, int &CaretPos, bool IsLineStart);
	DYNAMIC void __fastcall KeyPress(System::WideChar &Key);
	Htmldraw::THtLineBlock* __fastcall CurrentRun(bool UseLineEndFlag = false);
	DYNAMIC void __fastcall DoEnter();
	DYNAMIC void __fastcall DoExit();
	bool __fastcall IsBlockEnd(Htmldraw::TElement* BE);
	void __fastcall RemoveStyleFromElement(Htmldraw::TTextElement* TE, const System::UnicodeString Tag, const System::UnicodeString Attributes = System::UnicodeString());
	void __fastcall ListSelection(const System::UnicodeString ListType, Htmldraw::TElement* AParent = (Htmldraw::TElement*)(0x0));
	void __fastcall SplitTextElement(Htmldraw::TTextElement* E, int Start, /* out */ Htmldraw::TElement* &T1, /* out */ Htmldraw::TElement* &T2);
	void __fastcall ApplyStyleChanges(Htmldraw::TTextElement* TE);
	virtual void __fastcall DoElementResizeEnd(Htmldraw::TElement* Element);
	int __fastcall S2D(int x);
	int __fastcall D2S(int x);
	virtual bool __fastcall DoSpellCheck(Htmldraw::TElement* Element, const System::UnicodeString Word);
	virtual bool __fastcall DoWordCorrection(Htmldraw::TElement* E, const System::UnicodeString AWord, System::UnicodeString &NewWord);
	virtual void __fastcall DoCaretMoved();
	virtual void __fastcall SetChanged(const bool Value);
	void __fastcall Subscribe(System::Classes::TComponent* Component);
	void __fastcall Unsubscribe(System::Classes::TComponent* Component);
	void __fastcall XSetCaretPos(int x, int y);
	bool __fastcall AllowDeletion(Htmldraw::TElement* const E);
	virtual void __fastcall DoElementDragEnd(Htmldraw::TElement* Element, const System::Types::TPoint &Point);
	System::Types::TRect __fastcall GetDragCursorPos(int x, int y);
	void __fastcall ShowDragCursor(const System::Types::TRect &R);
	void __fastcall HideDragCursor();
	virtual System::UnicodeString __fastcall DoGetParam(Htmldraw::TElement* const Element, const System::UnicodeString Param);
	void __fastcall SetSelectedCellsCSS(const System::UnicodeString CSS);
	void __fastcall ResetIMEInput();
	virtual bool __fastcall GetReadOnly();
	virtual void __fastcall SetReadOnly(const bool Value);
	__property bool DisableHistory = {read=fDisableHistory, write=fDisableHistory, nodefault};
	virtual bool __fastcall CanEdit();
	bool __fastcall AllowAddTag(Htmldraw::TElement* const ParentNode, const System::UnicodeString ATag);
	virtual void __fastcall SetScale(const int Value);
	void __fastcall UnionElements(Htmldraw::TElement* E1, Htmldraw::TElement* E2);
	DYNAMIC void __fastcall Resize();
	
public:
	THtCaret Caret;
	THtTextStyle TextStyle;
	Htmldraw::TElement* DesignerElement;
	THtEditorStateStack* History;
	THtEditorStateStack* RedoHistory;
	int NewTableCols;
	int NewTableRows;
	THtTemplateStorage* Templates;
	System::UnicodeString AddTableAttributes;
	System::UnicodeString fIMEList;
	_THtmlEditor__1 AutoreplaceList;
	__fastcall virtual THtmlEditor(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtmlEditor();
	void __fastcall SelectAll();
	void __fastcall ResetSelection();
	virtual void __fastcall Paint();
	virtual void __fastcall Scroll(int DX, int DY, bool AUpdateScrollBars = true);
	System::WideChar __fastcall CharAtCursor();
	System::UnicodeString __fastcall WordAtCursor();
	System::UnicodeString __fastcall WordAt(int ScreenX, int ScreenY, /* out */ Htmldraw::TTextElement* &E, int &CharPos);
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
	void __fastcall CarettoStartof(Htmldraw::TElement* E);
	void __fastcall CarettoEndof(Htmldraw::TElement* const E);
	void __fastcall CaretParaStart();
	void __fastcall CaretParaEnd();
	void __fastcall SetCaret(int X, int Y);
	bool __fastcall CarettoElement(Htmldraw::TElement* E, int CharPos = 0x1, bool UpdateUserX = true, bool AfterPrevious = false)/* overload */;
	bool __fastcall CarettoElement(Htmldraw::TElement* const E, Htmldraw::THtLineBlock* const LB, int X, bool UpdateUserX = true)/* overload */;
	void __fastcall SetCarettoPoint(int x, int y);
	void __fastcall UpdateCaret();
	void __fastcall DisableCaret();
	void __fastcall EnableCaret();
	System::Types::TPoint __fastcall DoctoScreen(int x, int y);
	void __fastcall SaveCaret();
	void __fastcall RestoreCaret();
	void __fastcall AddChar(System::WideChar Key);
	void __fastcall AddString(const System::UnicodeString Str);
	Htmldraw::TElement* __fastcall AddHTMLAtCursor(const System::UnicodeString HTML);
	Htmldraw::TElement* __fastcall AddPara();
	Htmldraw::TElement* __fastcall AddHR();
	Htmldraw::TTextElement* __fastcall AddTextElement(Htmldraw::TElement* EBefore, Htmldraw::TElement* EAfter, const System::UnicodeString s = System::UnicodeString());
	Htmldraw::TImageElement* __fastcall AddImageAtCursor(const System::DynamicArray<System::Byte> ImageData, const System::UnicodeString Url = System::UnicodeString())/* overload */;
	Htmldraw::TImageElement* __fastcall AddImageAtCursor(const System::UnicodeString Url, int AWidth = 0x0, int AHeight = 0x0, const System::UnicodeString Align = System::UnicodeString())/* overload */;
	Htmldraw::TElement* __fastcall AddLineBreak(Htmldraw::TElement* AddAfter = (Htmldraw::TElement*)(0x0), bool AddHistory = false, bool Soft = false);
	void __fastcall DeleteSelection(bool DeleteEmptyElements = true, bool AddtoHistory = false, bool DoRefresh = true);
	void __fastcall DeleteChar(Htmldraw::TElement* const E, int Char);
	void __fastcall DeletePreviousChar();
	void __fastcall DeleteElement(Htmldraw::TElement* E, bool AddHistory = false);
	void __fastcall TagSelection(const System::UnicodeString Tag, System::UnicodeString attributes = System::UnicodeString());
	void __fastcall SetSelectionCSS(const System::UnicodeString CSS);
	Htmldraw::TElement* __fastcall WrapBlock(Htmldraw::TElement* BL, const System::UnicodeString Tag, const System::UnicodeString Attributes = System::UnicodeString());
	void __fastcall UntagSelection(const System::UnicodeString Tag, const System::UnicodeString attributes = System::UnicodeString());
	HIDESBASE void __fastcall SetAlignment(const System::UnicodeString Align);
	HIDESBASE void __fastcall SetVerticalAlignment(const System::UnicodeString VAlign);
	void __fastcall SetHeaderLevel(int Level);
	void __fastcall SetLineHeight(const System::UnicodeString LineHeight);
	Htmldraw::TElement* __fastcall SplitBlockAtCursor(bool AddHistory = false);
	bool __fastcall InsertElementTo(Htmldraw::TElement* Element, Htmldraw::TElement* InsertTo, int CharPos, /* out */ bool &MoveCaret);
	void __fastcall SetListStyle(const System::UnicodeString ListStyle);
	void __fastcall UnListSelection();
	void __fastcall IncreaseIdent();
	void __fastcall DecreaseIdent();
	void __fastcall SelectWordAtCursor();
	virtual void __fastcall CopySelectiontoClipboard();
	void __fastcall CutSelectiontoClipboard();
	virtual void __fastcall PastefromClipboard();
	void __fastcall PasteImageFromClipboard();
	Htmldraw::TElement* __fastcall AddTable(int Cols, int Rows, const System::UnicodeString Attributes, const System::UnicodeString CellContent, int HeaderRows = 0x0);
	bool __fastcall CurrentIsText();
	Htmldraw::TTextElement* __fastcall CurrentText();
	HIDESBASE void __fastcall Refresh(bool ARepaint = true);
	void __fastcall RegisterAutoreplace(const System::UnicodeString ATemplate, const System::UnicodeString AValue, const System::UnicodeString ABlock = System::UnicodeString(), const System::UnicodeString AAttributes = System::UnicodeString());
	void __fastcall DocChanged(Htmldraw::TElement* const TopElement = (Htmldraw::TElement*)(0x0), THtEditorOperation AOperation = (THtEditorOperation)(0x0));
	bool __fastcall Selected();
	bool __fastcall CanUndo();
	void __fastcall Undo();
	bool __fastcall CanRedo();
	void __fastcall Redo();
	void __fastcall SavetoFile(const System::UnicodeString FileName);
	System::UnicodeString __fastcall CreateTableofContents();
	System::UnicodeString __fastcall CreateSearchResult(const System::UnicodeString s);
	Htmldraw::TElement* __fastcall GetElementbyAbsolutePosition(int Value, bool SelectRight = false);
	void __fastcall MergeSelectedCells();
	void __fastcall UnMergeSelectedCell();
	System::Types::TRectF __fastcall GetSelectionRect();
	void __fastcall DeleteTableRow(Httables::TTableElement* const Table, int Row);
	System::UnicodeString __fastcall ChangesReport();
	void __fastcall ApplyAllChanges();
	void __fastcall SetEditSchema(const System::UnicodeString XSDSchema);
	__property Htmldraw::TElement* Current = {read=fCurrent, write=SetCurrent};
	__property bool Modified = {read=fChanged, write=SetChanged, nodefault};
	__property int AbsoluteCaretPosition = {read=GetAbsoluteCaretPostion, write=SetAbsoluteCaretPosition, nodefault};
	__property bool TableDrawMode = {read=fTableDrawMode, write=fTableDrawMode, nodefault};
	__property System::Uitypes::TCursor DefaultCursor = {read=fDefaultCursor, write=fDefaultCursor, nodefault};
	
__published:
	__property System::Classes::TNotifyEvent OnCaretMoved = {read=fOnCaretMoved, write=fOnCaretMoved};
	__property bool SpellChecking = {read=fSpellChecking, write=SetSpellChecking, default=0};
	__property bool WordCorrection = {read=fWordCorrection, write=fWordCorrection, default=0};
	__property Htmldraw::TSpellCheckEvent OnSpellCheck = {read=fOnSpellCheck, write=SetOnSpellCheck};
	__property TWordCorrectionEvent OnWordCorrection = {read=fOnWordCorrection, write=fOnWordCorrection};
	__property bool ReadOnly = {read=GetReadOnly, write=SetReadOnly, default=0};
	__property OnKeyDown;
	__property OnKeyUp;
	__property System::Classes::TNotifyEvent OnChange = {read=fOnChange, write=fOnChange};
	__property OnKeyPress;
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
	__property HorizontalScrollBar = {default=1};
	__property VerticalScrollBar = {default=1};
	__property System::UnicodeString DefaultParaTag = {read=fDefaultParaTag, write=fDefaultParaTag};
	__property bool TrackChanges = {read=fTrackChanges, write=fTrackChanges, default=0};
	__property System::UnicodeString Author = {read=fAuthor, write=fAuthor};
	__property bool WantTabs = {read=fWantTabs, write=fWantTabs, default=0};
	__property bool WantReturns = {read=fWantReturns, write=fWantReturns, default=1};
	__property int TabSpaces = {read=fTabSpaces, write=fTabSpaces, default=4};
public:
	/* TWinControl.CreateParented */ inline __fastcall THtmlEditor(HWND ParentWindow) : Htmlcomp::THtPanel(ParentWindow) { }
	
private:
	void *__IDropTarget;	// IDropTarget 
	
public:
	#if defined(MANAGED_INTERFACE_OPERATORS)
	// {00000122-0000-0000-C000-000000000046}
	operator _di_IDropTarget()
	{
		_di_IDropTarget intf;
		this->GetInterface(intf);
		return intf;
	}
	#else
	operator IDropTarget*(void) { return (IDropTarget*)&__IDropTarget; }
	#endif
	
};


__interface  INTERFACE_UUID("{A48D7182-F878-4F89-963F-C1CB5E64D18A}") IHtEditNotify  : public System::IInterface 
{
	virtual void __fastcall OnCaretMoved(THtmlEditor* Sender) = 0 ;
};

class PASCALIMPLEMENTATION THtEditCombo : public Vcl::Stdctrls::TComboBox
{
	typedef Vcl::Stdctrls::TComboBox inherited;
	
private:
	THtmlEditor* fEditor;
	int fLastListItem;
	void __fastcall SetEditor(THtmlEditor* const Value);
	
protected:
	void *FNewListInstance;
	void *FOldListProc;
	HWND MyListHandle;
	bool Hooked;
	bool FInUpdate;
	bool fLivePreview;
	THtEditorState* LastState;
	int FInitialWidth;
	DYNAMIC void __fastcall DropDown();
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	virtual void __fastcall Loaded();
	virtual void __fastcall OnCaretMoved(THtmlEditor* Sender);
	void __fastcall AddHook(HWND LH);
	void __fastcall ListProc(Winapi::Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMParentNotify(Winapi::Messages::TMessage &Message);
	virtual void __fastcall ListItemChanged(int ListItemIndex);
	void __fastcall RestoreEditorState();
	DYNAMIC void __fastcall ChangeScale(int M, int D, bool IsDpiChange)/* overload */;
	
public:
	__fastcall virtual THtEditCombo(System::Classes::TComponent* AOwner);
	virtual void __fastcall SetBounds(int ALeft, int ATop, int AWidth, int AHeight);
	
__published:
	__property THtmlEditor* Editor = {read=fEditor, write=SetEditor};
	__property bool LivePreview = {read=fLivePreview, write=fLivePreview, nodefault};
public:
	/* TCustomComboBox.Destroy */ inline __fastcall virtual ~THtEditCombo() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtEditCombo(HWND ParentWindow) : Vcl::Stdctrls::TComboBox(ParentWindow) { }
	
	/* Hoisted overloads: */
	
protected:
	DYNAMIC inline void __fastcall  ChangeScale(int M, int D){ Vcl::Controls::TControl::ChangeScale(M, D); }
	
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


class PASCALIMPLEMENTATION THtFontCombo : public THtEditCombo
{
	typedef THtEditCombo inherited;
	
private:
	System::UnicodeString fSelectedFont;
	bool fShowFontHint;
	void __fastcall UpdateHint(int n);
	void __fastcall SetFavoriteFonts(System::Classes::TStrings* const Value);
	HIDESBASE MESSAGE void __fastcall CMExit(Winapi::Messages::TWMNoParams &Message);
	
protected:
	System::Classes::TStrings* fFavoriteFonts;
	int LastItemIndex;
	Htmlcomp::THtBalloonHint* fHintWindow;
	bool fHintEnabled;
	int LastHintIndex;
	int fListBottom;
	System::UnicodeString SelectedText;
	int SelectedSize;
	virtual void __fastcall Loaded();
	DYNAMIC void __fastcall Change();
	DYNAMIC void __fastcall DropDown();
	DYNAMIC void __fastcall CloseUp();
	MESSAGE void __fastcall WMUpdateHint(Winapi::Messages::TMessage &Message);
	virtual void __fastcall ListItemChanged(int ListItemIndex);
	
public:
	__fastcall virtual THtFontCombo(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtFontCombo();
	virtual void __fastcall DrawItem(int Index, const System::Types::TRect &Rect, Winapi::Windows::TOwnerDrawState State);
	void __fastcall LoadFonts();
	virtual void __fastcall OnCaretMoved(THtmlEditor* Sender);
	__property System::UnicodeString SelectedFont = {read=fSelectedFont, write=fSelectedFont};
	
__published:
	__property System::Classes::TStrings* FavoriteFonts = {read=fFavoriteFonts, write=SetFavoriteFonts};
	__property bool ShowFontHint = {read=fShowFontHint, write=fShowFontHint, nodefault};
public:
	/* TWinControl.CreateParented */ inline __fastcall THtFontCombo(HWND ParentWindow) : THtEditCombo(ParentWindow) { }
	
};


class PASCALIMPLEMENTATION THtFontSizeCombo : public THtEditCombo
{
	typedef THtEditCombo inherited;
	
protected:
	virtual void __fastcall Loaded();
	DYNAMIC void __fastcall Change();
	virtual void __fastcall MeasureItem(int Index, int &Height);
	virtual void __fastcall OnCaretMoved(THtmlEditor* Sender);
	DYNAMIC void __fastcall DropDown();
	DYNAMIC void __fastcall CloseUp();
	virtual void __fastcall ListItemChanged(int ListItemIndex);
	MESSAGE void __fastcall WMUpdateHint(Winapi::Messages::TMessage &Message);
	virtual void __fastcall SetParent(Vcl::Controls::TWinControl* AParent);
	
public:
	System::UnicodeString Text2;
	__fastcall virtual THtFontSizeCombo(System::Classes::TComponent* AOwner);
	virtual void __fastcall DrawItem(int Index, const System::Types::TRect &Rect, Winapi::Windows::TOwnerDrawState State);
public:
	/* TCustomComboBox.Destroy */ inline __fastcall virtual ~THtFontSizeCombo() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtFontSizeCombo(HWND ParentWindow) : THtEditCombo(ParentWindow) { }
	
};


class PASCALIMPLEMENTATION THtTextColorCombo : public Htmlcomp::THtColorCombo
{
	typedef Htmlcomp::THtColorCombo inherited;
	
private:
	THtmlEditor* fEditor;
	bool fLivePreview;
	THtEditorState* LastState;
	void __fastcall SetEditor(THtmlEditor* const Value);
	void __fastcall RestoreEditorState();
	
protected:
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	virtual void __fastcall Loaded();
	virtual void __fastcall InitComboHTML();
	virtual void __fastcall ApplyColor(unsigned c);
	DYNAMIC void __fastcall Change();
	virtual void __fastcall OnCaretMoved(THtmlEditor* Sender);
	virtual void __fastcall ElementEnter(Htmldraw::TElement* Sender);
	DYNAMIC void __fastcall DropDown();
	DYNAMIC void __fastcall CloseUp();
	
public:
	__fastcall virtual THtTextColorCombo(System::Classes::TComponent* AOwner);
	
__published:
	__property THtmlEditor* Editor = {read=fEditor, write=SetEditor};
	__property bool LivePreview = {read=fLivePreview, write=fLivePreview, nodefault};
public:
	/* THtComboBox.Destroy */ inline __fastcall virtual ~THtTextColorCombo() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtTextColorCombo(HWND ParentWindow) : Htmlcomp::THtColorCombo(ParentWindow) { }
	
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


class PASCALIMPLEMENTATION THtBgColorCombo : public THtTextColorCombo
{
	typedef THtTextColorCombo inherited;
	
protected:
	virtual void __fastcall ApplyColor(unsigned c);
	virtual void __fastcall InitComboHTML();
	virtual void __fastcall ElementEnter(Htmldraw::TElement* Sender);
	virtual void __fastcall GetSelectedColor(Htmldraw::TElement* E);
	
public:
	virtual void __fastcall OnCaretMoved(THtmlEditor* Sender);
public:
	/* THtTextColorCombo.Create */ inline __fastcall virtual THtBgColorCombo(System::Classes::TComponent* AOwner) : THtTextColorCombo(AOwner) { }
	
public:
	/* THtComboBox.Destroy */ inline __fastcall virtual ~THtBgColorCombo() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtBgColorCombo(HWND ParentWindow) : THtTextColorCombo(ParentWindow) { }
	
};


class PASCALIMPLEMENTATION THtAddTableCombo : public Htmlcomp::THtComboBox
{
	typedef Htmlcomp::THtComboBox inherited;
	
private:
	THtmlEditor* fEditor;
	System::UnicodeString TableLabel;
	bool FullWidth;
	bool Fixed;
	void __fastcall SetEditor(THtmlEditor* const Value);
	System::UnicodeString __fastcall GetParam(Htmldraw::TElement* const Element, const System::UnicodeString param);
	void __fastcall BuildComboHTML();
	
protected:
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	virtual void __fastcall Loaded();
	DYNAMIC void __fastcall Change();
	virtual void __fastcall CreateDoc();
	virtual void __fastcall SetParent(Vcl::Controls::TWinControl* AParent);
	virtual void __fastcall ElementClick(System::TObject* Sender);
	virtual bool __fastcall DoCloseOnClick(Htmldraw::TElement* E);
	virtual void __fastcall ElementEnter(Htmldraw::TElement* Sender);
	
public:
	__fastcall virtual THtAddTableCombo(System::Classes::TComponent* AOwner);
	void __fastcall OnCaretMoved(THtmlEditor* Sender);
	
__published:
	__property THtmlEditor* Editor = {read=fEditor, write=SetEditor};
public:
	/* THtComboBox.Destroy */ inline __fastcall virtual ~THtAddTableCombo() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtAddTableCombo(HWND ParentWindow) : Htmlcomp::THtComboBox(ParentWindow) { }
	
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


enum DECLSPEC_DENUM THtBorderSide : unsigned char { bsTop, bsRight, bsBottom, bsLeft };

typedef System::Set<THtBorderSide, THtBorderSide::bsTop, THtBorderSide::bsLeft> THtBorderSides;

class PASCALIMPLEMENTATION THtBorderCombo : public THtTextColorCombo
{
	typedef THtTextColorCombo inherited;
	
private:
	THtBorderSides CurrentBorder;
	Htmlcss::TLineStyle CurrentLinerStyle;
	int CurrentLineWidth;
	int CurrentPadding;
	int CurrentRadius;
	unsigned CurrentColor;
	Htmldraw::TElement* EditorElement;
	System::UnicodeString __fastcall BuildStyle();
	void __fastcall ApplyStyletoDoc();
	void __fastcall ApplyStyletoEditor();
	System::UnicodeString __fastcall InternalBuildStyle();
	
protected:
	virtual void __fastcall ElementClick(System::TObject* Sender);
	virtual void __fastcall OnCaretMoved(THtmlEditor* Sender);
	virtual bool __fastcall DoCloseOnClick(Htmldraw::TElement* E);
	virtual void __fastcall InitComboHTML();
	
public:
	__fastcall virtual THtBorderCombo(System::Classes::TComponent* AOwner);
public:
	/* THtComboBox.Destroy */ inline __fastcall virtual ~THtBorderCombo() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtBorderCombo(HWND ParentWindow) : THtTextColorCombo(ParentWindow) { }
	
};


class PASCALIMPLEMENTATION THtTableBorderCombo : public THtTextColorCombo
{
	typedef THtTextColorCombo inherited;
	
private:
	int CurrentLineWidth;
	int CurrentPadding;
	int CurrentSpacing;
	int CurrentWidth;
	unsigned CurrentColor;
	Htmldraw::TElement* EditorElement;
	void __fastcall ApplyStyletoDoc();
	void __fastcall ApplyStyletoEditor();
	void __fastcall UpdateHTML();
	
protected:
	virtual void __fastcall ElementClick(System::TObject* Sender);
	virtual void __fastcall OnCaretMoved(THtmlEditor* Sender);
	virtual bool __fastcall DoCloseOnClick(Htmldraw::TElement* E);
	virtual void __fastcall Loaded();
	
public:
	__fastcall virtual THtTableBorderCombo(System::Classes::TComponent* AOwner);
public:
	/* THtComboBox.Destroy */ inline __fastcall virtual ~THtTableBorderCombo() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtTableBorderCombo(HWND ParentWindow) : THtTextColorCombo(ParentWindow) { }
	
};


class PASCALIMPLEMENTATION THtTagNavigator : public Htmlcomp::THtPanel
{
	typedef Htmlcomp::THtPanel inherited;
	
private:
	THtmlEditor* fEditor;
	unsigned SaveDesignerColor;
	System::UnicodeString fSelectionColor;
	System::UnicodeString LastText;
	Htmldraw::TElement* BlockCurrent;
	Htmldraw::TElement* InlineCurrent;
	void __fastcall SetEditor(THtmlEditor* const Value);
	
protected:
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	virtual void __fastcall Loaded();
	virtual void __fastcall DoClick(System::TObject* Sender);
	
public:
	__fastcall virtual THtTagNavigator(System::Classes::TComponent* AOwner);
	virtual void __fastcall OnCaretMoved(THtmlEditor* Sender);
	virtual void __fastcall DoUrlEnter(Htmldraw::TElement* Sender);
	virtual void __fastcall DoUrlExit(Htmldraw::TElement* Sender);
	
__published:
	__property THtmlEditor* Editor = {read=fEditor, write=SetEditor};
	__property System::UnicodeString SelectionColor = {read=fSelectionColor, write=fSelectionColor};
public:
	/* THtPanel.Destroy */ inline __fastcall virtual ~THtTagNavigator() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtTagNavigator(HWND ParentWindow) : Htmlcomp::THtPanel(ParentWindow) { }
	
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
	void __fastcall RemoveUnecessaryInlines(Htmldraw::TElement* TopNode);
	bool __fastcall NodeIsBlockOrHasBlocks(Htmlpars::THtmlNode* const ANode);
	bool __fastcall NeedSplitBlock(Htmldraw::TElement* TopNode);
	
protected:
	Htmlpars::THtmlNode* fNode;
	bool __fastcall IsBlock(const System::UnicodeString Tag);
	
public:
	__fastcall THtmlAnalyzer(const System::UnicodeString HTML);
	__fastcall virtual ~THtmlAnalyzer();
	Htmlpars::THtmlNode* __fastcall FindNode(const System::UnicodeString Tag);
	bool __fastcall HasRootTag(const System::UnicodeString Tag);
	bool __fastcall NodeHasBlocks(Htmlpars::THtmlNode* const ANode);
	void __fastcall RemoveUnallowedBlocks(Htmldraw::TElement* TopNode);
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
static const System::Word WM_UPDATEHINT = System::Word(0x401);
extern DELPHI_PACKAGE void __fastcall Register(void);
extern DELPHI_PACKAGE bool __fastcall SameTag(System::UnicodeString Tag1, System::UnicodeString Tag2);
}	/* namespace Htmledit */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTMLEDIT)
using namespace Htmledit;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtmleditHPP
