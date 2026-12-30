// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'httextedit.pas' rev: 33.00 (Windows)

#ifndef HttexteditHPP
#define HttexteditHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <Winapi.Windows.hpp>
#include <Winapi.Messages.hpp>
#include <System.SysUtils.hpp>
#include <System.Variants.hpp>
#include <System.Classes.hpp>
#include <System.UITypes.hpp>
#include <Vcl.Graphics.hpp>
#include <Vcl.Controls.hpp>
#include <Vcl.Forms.hpp>
#include <Vcl.Dialogs.hpp>
#include <Vcl.StdCtrls.hpp>
#include <Vcl.ExtCtrls.hpp>
#include <Vcl.ComCtrls.hpp>
#include <Vcl.ToolWin.hpp>
#include <Vcl.Buttons.hpp>
#include <htmldraw.hpp>
#include <htmlpars.hpp>

//-- user supplied -----------------------------------------------------------

namespace Httextedit
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtTextEditForm;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION THtTextEditForm : public Vcl::Forms::TForm
{
	typedef Vcl::Forms::TForm inherited;
	
__published:
	Vcl::Stdctrls::TMemo* Memo1;
	Vcl::Comctrls::TToolBar* ToolBar1;
	Vcl::Comctrls::TToolButton* BoldBtn;
	Vcl::Comctrls::TToolButton* ItalicBtn;
	Vcl::Comctrls::TToolButton* UnderlineBtn;
	Vcl::Extctrls::TPanel* Panel1;
	Vcl::Extctrls::TPanel* Panel2;
	Vcl::Stdctrls::TButton* Button1;
	Vcl::Stdctrls::TButton* Button2;
	Vcl::Stdctrls::TComboBox* FontSizeCombo;
	Vcl::Dialogs::TColorDialog* ColorDialog1;
	Vcl::Buttons::TSpeedButton* ColorBtn;
	Vcl::Stdctrls::TComboBox* FontNameCombo;
	void __fastcall BoldBtnClick(System::TObject* Sender);
	void __fastcall FormClose(System::TObject* Sender, System::Uitypes::TCloseAction &Action);
	void __fastcall ColorBtnClick(System::TObject* Sender);
	
public:
	bool StyleChanged;
	System::UnicodeString Style;
	unsigned SelectedColor;
	void __fastcall GetFontNames();
	HIDESBASE void __fastcall SetColor(unsigned Color);
public:
	/* TCustomForm.Create */ inline __fastcall virtual THtTextEditForm(System::Classes::TComponent* AOwner) : Vcl::Forms::TForm(AOwner) { }
	/* TCustomForm.CreateNew */ inline __fastcall virtual THtTextEditForm(System::Classes::TComponent* AOwner, int Dummy) : Vcl::Forms::TForm(AOwner, Dummy) { }
	/* TCustomForm.Destroy */ inline __fastcall virtual ~THtTextEditForm() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtTextEditForm(HWND ParentWindow) : Vcl::Forms::TForm(ParentWindow) { }
	
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE THtTextEditForm* HtTextEditForm;
}	/* namespace Httextedit */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTTEXTEDIT)
using namespace Httextedit;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HttexteditHPP
