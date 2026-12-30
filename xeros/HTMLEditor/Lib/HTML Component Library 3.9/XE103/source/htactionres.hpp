// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htactionres.pas' rev: 33.00 (Windows)

#ifndef HtactionresHPP
#define HtactionresHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <System.Classes.hpp>
#include <System.Actions.hpp>
#include <Vcl.Controls.hpp>
#include <Vcl.ImgList.hpp>
#include <Vcl.StdActns.hpp>
#include <Vcl.ActnList.hpp>
#include <hteditactions.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htactionres
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtActionResources;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION THtActionResources : public System::Classes::TDataModule
{
	typedef System::Classes::TDataModule inherited;
	
__published:
	Vcl::Actnlist::TActionList* ActionList1;
	Hteditactions::THtTableAddRow* HtTableAddRow1;
	Hteditactions::THtTableDeleteRow* HtTableDeleteRow1;
	Hteditactions::THtTableInsertCol* HtTableInsertCol1;
	Hteditactions::THtTableDeleteCol* HtTableDeleteCol1;
	Hteditactions::THtActionNew* HtActionNew1;
	Hteditactions::THtActionCopy* HtActionCopy1;
	Hteditactions::THtActionCut* HtActionCut1;
	Hteditactions::THtActionPaste* HtActionPaste1;
	Hteditactions::THtActionPasteImage* HtActionPasteImage1;
	Hteditactions::THtActionUndo* HtActionUndo1;
	Hteditactions::THtActionFontBold* HtActionFontBold1;
	Hteditactions::THtActionFontItalic* HtActionFontItalic1;
	Hteditactions::THtActionFontUnderline* HtActionFontUnderline1;
	Hteditactions::THtActionFontStrikeout* HtActionFontStrikeout1;
	Hteditactions::THtActionSubscript* HtActionSubscript1;
	Hteditactions::THtActionSuperscript* HtActionSuperscript1;
	Hteditactions::THtActionAlignLeft* HtActionAlignLeft1;
	Hteditactions::THtActionAlignRight* HtActionAlignRight1;
	Hteditactions::THtActionAlignCenter* HtActionAlignCenter1;
	Hteditactions::THtActionUnorderedList* HtActionUnorderedList1;
	Hteditactions::THtActionOrderedList* HtActionOrderedList1;
	Hteditactions::THtActionIncreaseIndent* HtActionIncreaseIndent1;
	Hteditactions::THtActionDecreaseIndent* HtActionDecreaseIndent1;
	Hteditactions::THtActionAddUrl* HtActionAddUrl1;
	Hteditactions::THtActionSetHeader* HtActionSetHeader1;
	Hteditactions::THtActionMarkdownHighlight* HtActionMarkdownHighlight1;
	Hteditactions::THtActionPascalHighlight* HtActionPascalHighlight1;
	Hteditactions::THtActionHTMLHighlight* HtActionHTMLHighlight1;
	Hteditactions::THtActionAddChar* HtActionAddChar1;
	Hteditactions::THtFileOpen* HtFileOpen1;
	Hteditactions::THtFileSave* HtFileSave1;
	Hteditactions::THtFileSaveAs* HtFileSaveAs1;
	Vcl::Controls::TImageList* ImageList1;
	Hteditactions::THtTableIncColspan* HtTableIncColspan;
	Hteditactions::THtTableDecColspan* HtTableDecColspan;
	Hteditactions::THtActionRedo* HtActionRedo1;
	Hteditactions::THtActionVerticalAlignTop* HtActionVerticalAlignTop1;
	Hteditactions::THtActionVerticalAlignBottom* HtActionVerticalAlignBottom1;
	Hteditactions::THtActionVerticalAlignMiddle* HtActionVerticalAlignMiddle1;
public:
	/* TDataModule.Create */ inline __fastcall virtual THtActionResources(System::Classes::TComponent* AOwner) : System::Classes::TDataModule(AOwner) { }
	/* TDataModule.CreateNew */ inline __fastcall virtual THtActionResources(System::Classes::TComponent* AOwner, int Dummy) : System::Classes::TDataModule(AOwner, Dummy) { }
	/* TDataModule.Destroy */ inline __fastcall virtual ~THtActionResources() { }
	
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE THtActionResources* HtActionResources;
}	/* namespace Htactionres */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTACTIONRES)
using namespace Htactionres;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtactionresHPP
