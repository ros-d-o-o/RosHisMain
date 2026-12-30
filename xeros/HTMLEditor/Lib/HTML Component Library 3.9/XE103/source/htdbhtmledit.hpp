// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htdbhtmledit.pas' rev: 33.00 (Windows)

#ifndef HtdbhtmleditHPP
#define HtdbhtmleditHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <Winapi.Windows.hpp>
#include <System.SysUtils.hpp>
#include <System.Classes.hpp>
#include <Winapi.Messages.hpp>
#include <Vcl.Controls.hpp>
#include <Data.DB.hpp>
#include <Vcl.DBCtrls.hpp>
#include <htmledit.hpp>
#include <htmlcomp.hpp>
#include <htutils.hpp>
#include <Vcl.ExtCtrls.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htdbhtmledit
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TDBHtmlEditor;
//-- type declarations -------------------------------------------------------
typedef void __fastcall (__closure *TDBHtmlEditorUpdateEvent)(TDBHtmlEditor* Sender, bool &AllowUpdate);

class PASCALIMPLEMENTATION TDBHtmlEditor : public Htmledit::THtmlEditor
{
	typedef Htmledit::THtmlEditor inherited;
	
private:
	Vcl::Dbctrls::TFieldDataLink* FDataLink;
	bool FAutoDisplay;
	bool FFocused;
	bool FMemoLoaded;
	System::UnicodeString FDataSave;
	bool FStartEditing;
	TDBHtmlEditorUpdateEvent fOnUpdate;
	bool FUseOuterHTML;
	System::UnicodeString FEmptyDocument;
	void __fastcall DataChange(System::TObject* Sender);
	System::UnicodeString __fastcall GetDataField();
	Data::Db::TDataSource* __fastcall GetDataSource();
	Data::Db::TField* __fastcall GetField();
	void __fastcall SetDataField(const System::UnicodeString Value);
	void __fastcall SetDataSource(Data::Db::TDataSource* Value);
	void __fastcall SetAutoDisplay(bool Value);
	void __fastcall SetFocused(bool Value);
	HIDESBASE MESSAGE void __fastcall CMEnter(Winapi::Messages::TWMNoParams &Message);
	HIDESBASE MESSAGE void __fastcall CMExit(Winapi::Messages::TWMNoParams &Message);
	MESSAGE void __fastcall CMGetDataLink(Winapi::Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMLButtonDblClk(Winapi::Messages::TWMMouse &Message);
	bool __fastcall BeginEditing();
	HIDESBASE void __fastcall SetHTML(const System::UnicodeString AHTML);
	
protected:
	bool fInternalSet;
	bool fLoading;
	virtual void __fastcall SetChanged(const bool Value);
	virtual void __fastcall Loaded();
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	DYNAMIC void __fastcall KeyPress(System::WideChar &Key);
	virtual void __fastcall UpdateData(System::TObject* Sender);
	virtual bool __fastcall CanEdit();
	virtual void __fastcall HTMLChange(System::TObject* Sender);
	System::UnicodeString __fastcall EditorHTML();
	
public:
	__fastcall virtual TDBHtmlEditor(System::Classes::TComponent* AOwner);
	__fastcall virtual ~TDBHtmlEditor();
	DYNAMIC bool __fastcall ExecuteAction(System::Classes::TBasicAction* Action);
	virtual void __fastcall LoadMemo();
	virtual bool __fastcall UpdateAction(System::Classes::TBasicAction* Action);
	__property Data::Db::TField* Field = {read=GetField};
	
__published:
	__property bool AutoDisplay = {read=FAutoDisplay, write=SetAutoDisplay, default=1};
	__property System::UnicodeString DataField = {read=GetDataField, write=SetDataField};
	__property Data::Db::TDataSource* DataSource = {read=GetDataSource, write=SetDataSource};
	__property TDBHtmlEditorUpdateEvent OnUpdateData = {read=fOnUpdate, write=fOnUpdate};
	__property bool UseOuterHTML = {read=FUseOuterHTML, write=FUseOuterHTML, default=0};
	__property System::UnicodeString NewDocumentTemplate = {read=FEmptyDocument, write=FEmptyDocument};
public:
	/* TWinControl.CreateParented */ inline __fastcall TDBHtmlEditor(HWND ParentWindow) : Htmledit::THtmlEditor(ParentWindow) { }
	
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE void __fastcall Register(void);
}	/* namespace Htdbhtmledit */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTDBHTMLEDIT)
using namespace Htdbhtmledit;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtdbhtmleditHPP
