// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htmlcatbuttons.pas' rev: 33.00 (Windows)

#ifndef HtmlcatbuttonsHPP
#define HtmlcatbuttonsHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <Vcl.CategoryButtons.hpp>
#include <Vcl.Graphics.hpp>
#include <Vcl.Forms.hpp>
#include <Winapi.Windows.hpp>
#include <htmldraw.hpp>
#include <Vcl.Controls.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htmlcatbuttons
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtCategoryButtons;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION THtCategoryButtons : public Vcl::Categorybuttons::TCategoryButtons
{
	typedef Vcl::Categorybuttons::TCategoryButtons inherited;
	
protected:
	System::Classes::TStrings* fStyles;
	System::Classes::TStrings* fTemplate;
	void __fastcall SetStyles(System::Classes::TStrings* L);
	void __fastcall SetTemplate(System::Classes::TStrings* L);
	virtual void __fastcall DrawButton(Vcl::Categorybuttons::TButtonItem* const Button, Vcl::Graphics::TCanvas* Canvas, const System::Types::TRect &Rect, Vcl::Categorybuttons::TButtonDrawState State);
	
public:
	__fastcall virtual THtCategoryButtons(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtCategoryButtons();
	
__published:
	__property System::Classes::TStrings* Styles = {read=fStyles, write=SetStyles};
	__property System::Classes::TStrings* Template = {read=fTemplate, write=SetTemplate};
public:
	/* TWinControl.CreateParented */ inline __fastcall THtCategoryButtons(HWND ParentWindow) : Vcl::Categorybuttons::TCategoryButtons(ParentWindow) { }
	
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE void __fastcall Register(void);
}	/* namespace Htmlcatbuttons */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTMLCATBUTTONS)
using namespace Htmlcatbuttons;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtmlcatbuttonsHPP
