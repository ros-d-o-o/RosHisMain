// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htmailfrm.pas' rev: 33.00 (Windows)

#ifndef HtmailfrmHPP
#define HtmailfrmHPP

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
#include <Vcl.Samples.Spin.hpp>
#include <System.Win.Registry.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htmailfrm
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtMailForm;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION THtMailForm : public Vcl::Forms::TForm
{
	typedef Vcl::Forms::TForm inherited;
	
__published:
	Vcl::Comctrls::TPageControl* PageControl1;
	Vcl::Extctrls::TPanel* Panel1;
	Vcl::Extctrls::TPanel* Panel2;
	Vcl::Stdctrls::TButton* OkBtn;
	Vcl::Stdctrls::TButton* CancelBtn;
	Vcl::Comctrls::TTabSheet* EmailPage;
	Vcl::Comctrls::TTabSheet* AccountPage;
	Vcl::Stdctrls::TLabel* ToLabel;
	Vcl::Stdctrls::TComboBox* ToCombo;
	Vcl::Stdctrls::TLabel* SubjectLabel;
	Vcl::Stdctrls::TEdit* SubjectEdit;
	Vcl::Stdctrls::TMemo* BodyMemo;
	Vcl::Stdctrls::TComboBox* FormatCombo;
	Vcl::Stdctrls::TLabel* AttachmentLabel;
	Vcl::Stdctrls::TLabel* SMTPServerLabel;
	Vcl::Stdctrls::TEdit* SMTPServerEdit;
	Vcl::Stdctrls::TLabel* UserLabel;
	Vcl::Stdctrls::TEdit* UserEdit;
	Vcl::Stdctrls::TLabel* PasswordLabel;
	Vcl::Stdctrls::TLabel* FromLabel;
	Vcl::Stdctrls::TEdit* FromEdit;
	Vcl::Stdctrls::TEdit* PasswordEdit;
	Vcl::Stdctrls::TCheckBox* SaveSettingsCheck;
	Vcl::Samples::Spin::TSpinEdit* PortEdit;
	Vcl::Stdctrls::TLabel* PortLabel;
	Vcl::Stdctrls::TLabel* SendViaLabel;
	Vcl::Stdctrls::TComboBox* SendViaCombo;
	Vcl::Stdctrls::TLabel* ErrorLabel;
	Vcl::Stdctrls::TCheckBox* ConfirmBox;
	void __fastcall FormCloseQuery(System::TObject* Sender, bool &CanClose);
	
private:
	bool __fastcall CheckField(Vcl::Controls::TControl* C, Vcl::Stdctrls::TLabel* L);
	bool __fastcall CheckFields(Vcl::Controls::TControl* const *A, const int A_High);
	
public:
	bool __fastcall Execute();
	void __fastcall SavetoRegistry();
	void __fastcall LoadfromRegistry();
public:
	/* TCustomForm.Create */ inline __fastcall virtual THtMailForm(System::Classes::TComponent* AOwner) : Vcl::Forms::TForm(AOwner) { }
	/* TCustomForm.CreateNew */ inline __fastcall virtual THtMailForm(System::Classes::TComponent* AOwner, int Dummy) : Vcl::Forms::TForm(AOwner, Dummy) { }
	/* TCustomForm.Destroy */ inline __fastcall virtual ~THtMailForm() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtMailForm(HWND ParentWindow) : Vcl::Forms::TForm(ParentWindow) { }
	
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE System::ResourceString _sFieldRequired;
#define Htmailfrm_sFieldRequired System::LoadResourceString(&Htmailfrm::_sFieldRequired)
extern DELPHI_PACKAGE THtMailForm* HtMailForm;
}	/* namespace Htmailfrm */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTMAILFRM)
using namespace Htmailfrm;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtmailfrmHPP
