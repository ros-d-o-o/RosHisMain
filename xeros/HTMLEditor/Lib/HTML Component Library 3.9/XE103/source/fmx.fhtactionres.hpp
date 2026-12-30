// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'fmx.fhtactionres.pas' rev: 33.00 (Windows)

#ifndef Fmx_FhtactionresHPP
#define Fmx_FhtactionresHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <System.Classes.hpp>
#include <fmx.fhteditactions.hpp>
#include <System.Actions.hpp>
#include <FMX.ActnList.hpp>

//-- user supplied -----------------------------------------------------------

namespace Fmx
{
namespace Fhtactionres
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtActionResources;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION THtActionResources : public System::Classes::TDataModule
{
	typedef System::Classes::TDataModule inherited;
	
__published:
	Fmx::Actnlist::TActionList* ActionList1;
	Fmx::Fhteditactions::THtTableAddRow* HtTableAddRow1;
	Fmx::Fhteditactions::THtTableDeleteRow* HtTableDeleteRow1;
	Fmx::Fhteditactions::THtTableInsertCol* HtTableInsertCol1;
	Fmx::Fhteditactions::THtTableDeleteCol* HtTableDeleteCol1;
	Fmx::Fhteditactions::THtActionNew* HtActionNew1;
	Fmx::Fhteditactions::THtFileOpen* HtFileOpen1;
	Fmx::Fhteditactions::THtFileSave* HtFileSave1;
	Fmx::Fhteditactions::THtFileSaveAs* HtFileSaveAs1;
	Fmx::Fhteditactions::THtActionCopy* HtActionCopy1;
	Fmx::Fhteditactions::THtActionCut* HtActionCut1;
	Fmx::Fhteditactions::THtActionPaste* HtActionPaste1;
	Fmx::Fhteditactions::THtActionPasteImage* HtActionPasteImage1;
	Fmx::Fhteditactions::THtActionUndo* HtActionUndo1;
	Fmx::Fhteditactions::THtActionFontBold* HtActionFontBold1;
	Fmx::Fhteditactions::THtActionFontItalic* HtActionFontItalic1;
	Fmx::Fhteditactions::THtActionFontUnderline* HtActionFontUnderline1;
	Fmx::Fhteditactions::THtActionFontStrikeout* HtActionFontStrikeout1;
	Fmx::Fhteditactions::THtActionSubscript* HtActionSubscript1;
	Fmx::Fhteditactions::THtActionSuperscript* HtActionSuperscript1;
	Fmx::Fhteditactions::THtActionAlignLeft* HtActionAlignLeft1;
	Fmx::Fhteditactions::THtActionAlignRight* HtActionAlignRight1;
	Fmx::Fhteditactions::THtActionAlignCenter* HtActionAlignCenter1;
	Fmx::Fhteditactions::THtActionUnorderedList* HtActionUnorderedList1;
	Fmx::Fhteditactions::THtActionOrderedList* HtActionOrderedList1;
	Fmx::Fhteditactions::THtActionIncreaseIndent* HtActionIncreaseIndent1;
	Fmx::Fhteditactions::THtActionDecreaseIndent* HtActionDecreaseIndent1;
	Fmx::Fhteditactions::THtActionAddUrl* HtActionAddUrl1;
	Fmx::Fhteditactions::THtActionSetHeader* HtActionSetHeader1;
	Fmx::Fhteditactions::THtActionMarkdownHighlight* HtActionMarkdownHighlight1;
	Fmx::Fhteditactions::THtActionPascalHighlight* HtActionPascalHighlight1;
	Fmx::Fhteditactions::THtActionHTMLHighlight* HtActionHTMLHighlight1;
	Fmx::Fhteditactions::THtActionAddChar* HtActionAddChar1;
	Fmx::Fhteditactions::THtTableIncColspan* HtTableIncColspan1;
	Fmx::Fhteditactions::THtTableDecColspan* HtTableDecColspan1;
	Fmx::Fhteditactions::THtActionRedo* HtActionRedo1;
public:
	/* TDataModule.Create */ inline __fastcall virtual THtActionResources(System::Classes::TComponent* AOwner) : System::Classes::TDataModule(AOwner) { }
	/* TDataModule.CreateNew */ inline __fastcall virtual THtActionResources(System::Classes::TComponent* AOwner, int Dummy) : System::Classes::TDataModule(AOwner, Dummy) { }
	/* TDataModule.Destroy */ inline __fastcall virtual ~THtActionResources() { }
	
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE THtActionResources* HtActionResources;
}	/* namespace Fhtactionres */
}	/* namespace Fmx */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX_FHTACTIONRES)
using namespace Fmx::Fhtactionres;
#endif
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX)
using namespace Fmx;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Fmx_FhtactionresHPP
