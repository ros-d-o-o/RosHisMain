// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'hteditactions.pas' rev: 33.00 (Windows)

#ifndef HteditactionsHPP
#define HteditactionsHPP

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
#include <System.Math.hpp>
#include <Winapi.Messages.hpp>
#include <Vcl.Dialogs.hpp>
#include <Vcl.Forms.hpp>
#include <Vcl.Graphics.hpp>
#include <Vcl.Controls.hpp>
#include <Vcl.StdCtrls.hpp>
#include <Vcl.ActnList.hpp>
#include <Vcl.StdActns.hpp>
#include <Vcl.Menus.hpp>
#include <Vcl.Clipbrd.hpp>
#include <System.UITypes.hpp>
#include <Vcl.Imaging.pngimage.hpp>
#include <htmledit.hpp>
#include <htmlcss.hpp>
#include <htmldraw.hpp>
#include <htutils.hpp>
#include <htmlpars.hpp>
#include <htmlgraph.hpp>
#include <htsyntax.hpp>
#include <httables.hpp>
#include <htrtf.hpp>
#include <htmlcomp.hpp>
#include <System.Actions.hpp>

//-- user supplied -----------------------------------------------------------

namespace Hteditactions
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtCustomAction;
class DELPHICLASS THtEditAction;
class DELPHICLASS THtStyleAction;
class DELPHICLASS THtActionFontBold;
class DELPHICLASS THtActionFontItalic;
class DELPHICLASS THtActionFontUnderline;
class DELPHICLASS THtActionFontStrikeout;
class DELPHICLASS THtActionSubscript;
class DELPHICLASS THtActionSuperscript;
class DELPHICLASS THtActionAlignLeft;
class DELPHICLASS THtActionAlignRight;
class DELPHICLASS THtActionAlignCenter;
class DELPHICLASS THtActionAlignFull;
class DELPHICLASS THtActionVerticalAlignTop;
class DELPHICLASS THtActionVerticalAlignBottom;
class DELPHICLASS THtActionVerticalAlignMiddle;
class DELPHICLASS THtActionUnorderedList;
class DELPHICLASS THtActionOrderedList;
class DELPHICLASS THtActionIncreaseIndent;
class DELPHICLASS THtActionDecreaseIndent;
class DELPHICLASS THtActionCopy;
class DELPHICLASS THtActionCut;
class DELPHICLASS THtActionPaste;
class DELPHICLASS THtActionPasteImage;
class DELPHICLASS THtFileOpen;
class DELPHICLASS THtFileSaveAs;
class DELPHICLASS THtFileSave;
class DELPHICLASS THtActionNew;
class DELPHICLASS THtActionAddUrl;
class DELPHICLASS THtActionSetHeader;
class DELPHICLASS THtActionUndo;
class DELPHICLASS THtActionRedo;
class DELPHICLASS THtTableAction;
class DELPHICLASS THtTableAddRow;
class DELPHICLASS THtTableDeleteRow;
class DELPHICLASS THtTableInsertCol;
class DELPHICLASS THtTableDeleteCol;
class DELPHICLASS THtTableIncColspan;
class DELPHICLASS THtTableDecColspan;
class DELPHICLASS THtActionSyntaxHighlight;
class DELPHICLASS THtActionMarkdownHighlight;
class DELPHICLASS THtActionPascalHighlight;
class DELPHICLASS THtActionHTMLHighlight;
class DELPHICLASS THtCharMap;
class DELPHICLASS THtActionAddChar;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION THtCustomAction : public Vcl::Actnlist::TAction
{
	typedef Vcl::Actnlist::TAction inherited;
	
protected:
	bool FDisabled;
	
__published:
	__property bool Disabled = {read=FDisabled, write=FDisabled, default=0};
public:
	/* TAction.Create */ inline __fastcall virtual THtCustomAction(System::Classes::TComponent* AOwner) : Vcl::Actnlist::TAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtCustomAction() { }
	
};


class PASCALIMPLEMENTATION THtEditAction : public THtCustomAction
{
	typedef THtCustomAction inherited;
	
private:
	Htmledit::THtmlEditor* FEditor;
	System::Classes::TShortCut fShortCutSave;
	void __fastcall SetEditor(Htmledit::THtmlEditor* Value);
	
protected:
	bool __fastcall IsShortCutStored();
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	virtual Htmledit::THtmlEditor* __fastcall GetControl(System::TObject* Target);
	
public:
	__fastcall virtual THtEditAction(System::Classes::TComponent* AOwner);
	virtual bool __fastcall HandlesTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
	
__published:
	__property Htmledit::THtmlEditor* Editor = {read=FEditor, write=SetEditor};
	__property ShortCut = {stored=IsShortCutStored, default=0};
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtEditAction() { }
	
};


class PASCALIMPLEMENTATION THtStyleAction : public THtEditAction
{
	typedef THtEditAction inherited;
	
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtStyleAction(System::Classes::TComponent* AOwner) : THtEditAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtStyleAction() { }
	
};


class PASCALIMPLEMENTATION THtActionFontBold : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall UpdateTarget(System::TObject* Target);
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionFontBold(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionFontBold() { }
	
};


class PASCALIMPLEMENTATION THtActionFontItalic : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionFontItalic(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionFontItalic() { }
	
};


class PASCALIMPLEMENTATION THtActionFontUnderline : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionFontUnderline(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionFontUnderline() { }
	
};


class PASCALIMPLEMENTATION THtActionFontStrikeout : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionFontStrikeout(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionFontStrikeout() { }
	
};


class PASCALIMPLEMENTATION THtActionSubscript : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionSubscript(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionSubscript() { }
	
};


class PASCALIMPLEMENTATION THtActionSuperscript : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionSuperscript(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionSuperscript() { }
	
};


class PASCALIMPLEMENTATION THtActionAlignLeft : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionAlignLeft(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionAlignLeft() { }
	
};


class PASCALIMPLEMENTATION THtActionAlignRight : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionAlignRight(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionAlignRight() { }
	
};


class PASCALIMPLEMENTATION THtActionAlignCenter : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionAlignCenter(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionAlignCenter() { }
	
};


class PASCALIMPLEMENTATION THtActionAlignFull : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionAlignFull(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionAlignFull() { }
	
};


class PASCALIMPLEMENTATION THtActionVerticalAlignTop : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionVerticalAlignTop(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionVerticalAlignTop() { }
	
};


class PASCALIMPLEMENTATION THtActionVerticalAlignBottom : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionVerticalAlignBottom(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionVerticalAlignBottom() { }
	
};


class PASCALIMPLEMENTATION THtActionVerticalAlignMiddle : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionVerticalAlignMiddle(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionVerticalAlignMiddle() { }
	
};


class PASCALIMPLEMENTATION THtActionUnorderedList : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionUnorderedList(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionUnorderedList() { }
	
};


class PASCALIMPLEMENTATION THtActionOrderedList : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionOrderedList(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionOrderedList() { }
	
};


class PASCALIMPLEMENTATION THtActionIncreaseIndent : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionIncreaseIndent(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionIncreaseIndent() { }
	
};


class PASCALIMPLEMENTATION THtActionDecreaseIndent : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionDecreaseIndent(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionDecreaseIndent() { }
	
};


class PASCALIMPLEMENTATION THtActionCopy : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionCopy(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionCopy() { }
	
};


class PASCALIMPLEMENTATION THtActionCut : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionCut(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionCut() { }
	
};


class PASCALIMPLEMENTATION THtActionPaste : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionPaste(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionPaste() { }
	
};


class PASCALIMPLEMENTATION THtActionPasteImage : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionPasteImage(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionPasteImage() { }
	
};


class PASCALIMPLEMENTATION THtFileOpen : public Vcl::Stdactns::TFileOpen
{
	typedef Vcl::Stdactns::TFileOpen inherited;
	
private:
	Htmledit::THtmlEditor* FEditor;
	void __fastcall SetEditor(Htmledit::THtmlEditor* Value);
	
protected:
	System::Classes::TShortCut fShortCutSave;
	bool __fastcall IsShortCutStored();
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	Htmledit::THtmlEditor* __fastcall GetControl(System::TObject* Target);
	
public:
	__fastcall virtual THtFileOpen(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtFileOpen();
	virtual bool __fastcall HandlesTarget(System::TObject* Target);
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
	void __fastcall OnPrepareImage(System::TObject* Sender, System::DynamicArray<System::Byte> &PictData, System::UnicodeString &Ext, int Width, int Height);
	
__published:
	__property Htmledit::THtmlEditor* Editor = {read=FEditor, write=SetEditor};
	__property ShortCut = {stored=IsShortCutStored, default=0};
};


class PASCALIMPLEMENTATION THtFileSaveAs : public Vcl::Stdactns::TFileSaveAs
{
	typedef Vcl::Stdactns::TFileSaveAs inherited;
	
private:
	Htmledit::THtmlEditor* FEditor;
	void __fastcall SetEditor(Htmledit::THtmlEditor* Value);
	
protected:
	System::Classes::TShortCut fShortCutSave;
	bool __fastcall IsShortCutStored();
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	Htmledit::THtmlEditor* __fastcall GetControl(System::TObject* Target);
	
public:
	__fastcall virtual THtFileSaveAs(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtFileSaveAs();
	virtual bool __fastcall HandlesTarget(System::TObject* Target);
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
	
__published:
	__property Htmledit::THtmlEditor* Editor = {read=FEditor, write=SetEditor};
	__property ShortCut = {stored=IsShortCutStored, default=0};
};


class PASCALIMPLEMENTATION THtFileSave : public THtEditAction
{
	typedef THtEditAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtFileSave(System::Classes::TComponent* AOwner) : THtEditAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtFileSave() { }
	
};


class PASCALIMPLEMENTATION THtActionNew : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionNew(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionNew() { }
	
};


class PASCALIMPLEMENTATION THtActionAddUrl : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionAddUrl(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionAddUrl() { }
	
};


class PASCALIMPLEMENTATION THtActionSetHeader : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionSetHeader(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionSetHeader() { }
	
};


class PASCALIMPLEMENTATION THtActionUndo : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionUndo(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionUndo() { }
	
};


class PASCALIMPLEMENTATION THtActionRedo : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionRedo(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionRedo() { }
	
};


class PASCALIMPLEMENTATION THtTableAction : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall UpdateTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtTableAction(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtTableAction() { }
	
};


class PASCALIMPLEMENTATION THtTableAddRow : public THtTableAction
{
	typedef THtTableAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtTableAddRow(System::Classes::TComponent* AOwner) : THtTableAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtTableAddRow() { }
	
};


class PASCALIMPLEMENTATION THtTableDeleteRow : public THtTableAction
{
	typedef THtTableAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtTableDeleteRow(System::Classes::TComponent* AOwner) : THtTableAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtTableDeleteRow() { }
	
};


class PASCALIMPLEMENTATION THtTableInsertCol : public THtTableAction
{
	typedef THtTableAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtTableInsertCol(System::Classes::TComponent* AOwner) : THtTableAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtTableInsertCol() { }
	
};


class PASCALIMPLEMENTATION THtTableDeleteCol : public THtTableAction
{
	typedef THtTableAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtTableDeleteCol(System::Classes::TComponent* AOwner) : THtTableAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtTableDeleteCol() { }
	
};


class PASCALIMPLEMENTATION THtTableIncColspan : public THtTableAction
{
	typedef THtTableAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtTableIncColspan(System::Classes::TComponent* AOwner) : THtTableAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtTableIncColspan() { }
	
};


class PASCALIMPLEMENTATION THtTableDecColspan : public THtTableAction
{
	typedef THtTableAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtTableDecColspan(System::Classes::TComponent* AOwner) : THtTableAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtTableDecColspan() { }
	
};


class PASCALIMPLEMENTATION THtActionSyntaxHighlight : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	Htsyntax::THtSyntaxHighlightClass HLClass;
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionSyntaxHighlight(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionSyntaxHighlight() { }
	
};


class PASCALIMPLEMENTATION THtActionMarkdownHighlight : public THtActionSyntaxHighlight
{
	typedef THtActionSyntaxHighlight inherited;
	
public:
	__fastcall virtual THtActionMarkdownHighlight(System::Classes::TComponent* AOwner);
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionMarkdownHighlight() { }
	
};


class PASCALIMPLEMENTATION THtActionPascalHighlight : public THtActionSyntaxHighlight
{
	typedef THtActionSyntaxHighlight inherited;
	
public:
	__fastcall virtual THtActionPascalHighlight(System::Classes::TComponent* AOwner);
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionPascalHighlight() { }
	
};


class PASCALIMPLEMENTATION THtActionHTMLHighlight : public THtActionSyntaxHighlight
{
	typedef THtActionSyntaxHighlight inherited;
	
public:
	__fastcall virtual THtActionHTMLHighlight(System::Classes::TComponent* AOwner);
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionHTMLHighlight() { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtCharMap : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	Htmlcomp::THtPanel* Map;
	Htmlcomp::THtPanel* Sym;
	void __fastcall MapElementClick(Htmldraw::TElement* Sender);
	void __fastcall FontCombo1Change(System::TObject* Sender);
	
public:
	System::UnicodeString Symbol;
	System::UnicodeString SymbolFont;
	System::UnicodeString __fastcall GenerateMapHTML(const System::UnicodeString FontName);
	bool __fastcall ShowModal();
public:
	/* TObject.Create */ inline __fastcall THtCharMap() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtCharMap() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtActionAddChar : public THtStyleAction
{
	typedef THtStyleAction inherited;
	
public:
	virtual void __fastcall ExecuteTarget(System::TObject* Target);
public:
	/* THtEditAction.Create */ inline __fastcall virtual THtActionAddChar(System::Classes::TComponent* AOwner) : THtStyleAction(AOwner) { }
	
public:
	/* TCustomAction.Destroy */ inline __fastcall virtual ~THtActionAddChar() { }
	
};


//-- var, const, procedure ---------------------------------------------------
}	/* namespace Hteditactions */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTEDITACTIONS)
using namespace Hteditactions;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HteditactionsHPP
