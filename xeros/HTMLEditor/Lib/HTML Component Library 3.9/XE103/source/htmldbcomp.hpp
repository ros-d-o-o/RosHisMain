// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htmldbcomp.pas' rev: 33.00 (Windows)

#ifndef HtmldbcompHPP
#define HtmldbcompHPP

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
#include <Vcl.Forms.hpp>
#include <Vcl.Controls.hpp>
#include <Vcl.Graphics.hpp>
#include <Vcl.DBCtrls.hpp>
#include <Winapi.Messages.hpp>
#include <Data.DB.hpp>
#include <htmldraw.hpp>
#include <htmlcomp.hpp>
#include <htutils.hpp>
#include <htmlcss.hpp>
#include <htmlgraph.hpp>
#include <htmlpars.hpp>
#include <htclasses.hpp>
#include <Vcl.ExtCtrls.hpp>
#include <Vcl.StdCtrls.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htmldbcomp
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtDataLink;
class DELPHICLASS TTemplatedComment;
class DELPHICLASS TTemplatedDoc;
class DELPHICLASS THtTemplatePanel;
class DELPHICLASS THtDBLabel;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION THtDataLink : public Data::Db::TDataLink
{
	typedef Data::Db::TDataLink inherited;
	
private:
	System::Classes::TNotifyEvent FOnDataChange;
	
protected:
	virtual void __fastcall RecordChanged(Data::Db::TField* Field);
	
public:
	Vcl::Controls::TControl* Control;
	__property System::Classes::TNotifyEvent OnDataChange = {read=FOnDataChange, write=FOnDataChange};
public:
	/* TDataLink.Create */ inline __fastcall THtDataLink() : Data::Db::TDataLink() { }
	/* TDataLink.Destroy */ inline __fastcall virtual ~THtDataLink() { }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TTemplatedComment : public Htclasses::THtCommentElement
{
	typedef Htclasses::THtCommentElement inherited;
	
public:
	virtual void __fastcall ParseAttributes(Htmlpars::THtmlParser* const HP)/* overload */;
public:
	/* THtCommentElement.Create */ inline __fastcall virtual TTemplatedComment()/* overload */ : Htclasses::THtCommentElement() { }
	
public:
	/* TElement.Destroy */ inline __fastcall virtual ~TTemplatedComment() { }
	
public:
	/* THtmlNode.Create */ inline __fastcall TTemplatedComment(const System::UnicodeString ATag)/* overload */ : Htclasses::THtCommentElement(ATag) { }
	
	/* Hoisted overloads: */
	
public:
	inline void __fastcall  ParseAttributes(const System::UnicodeString s){ Htmlpars::THtmlNode::ParseAttributes(s); }
	
};


class PASCALIMPLEMENTATION DECLSPEC_DRTTI TTemplatedDoc : public Htmldraw::THtDocument
{
	typedef Htmldraw::THtDocument inherited;
	
public:
	virtual Htmlpars::THtmlNodeClass __fastcall GetElementClass(const System::UnicodeString Tag, Htmlpars::THtmlNode* const ARoot = (Htmlpars::THtmlNode*)(0x0));
public:
	/* THtDocument.Create */ inline __fastcall TTemplatedDoc(const Htcanvas::THtCanvasClass ACanvasClass) : Htmldraw::THtDocument(ACanvasClass) { }
	/* THtDocument.Destroy */ inline __fastcall virtual ~TTemplatedDoc() { }
	
};


class PASCALIMPLEMENTATION THtTemplatePanel : public Htmlcomp::THtPanel
{
	typedef Htmlcomp::THtPanel inherited;
	
public:
	__fastcall virtual THtTemplatePanel(System::Classes::TComponent* AOwner);
public:
	/* THtPanel.Destroy */ inline __fastcall virtual ~THtTemplatePanel() { }
	
public:
	/* TWinControl.CreateParented */ inline __fastcall THtTemplatePanel(HWND ParentWindow) : Htmlcomp::THtPanel(ParentWindow) { }
	
};


class PASCALIMPLEMENTATION THtDBLabel : public Htmlcomp::THtLabel
{
	typedef Htmlcomp::THtLabel inherited;
	
protected:
	THtDataLink* FDataLink;
	Data::Db::TDataSource* __fastcall GetDataSource();
	void __fastcall SetDataSource(Data::Db::TDataSource* Value);
	MESSAGE void __fastcall CMGetDataLink(Winapi::Messages::TMessage &Message);
	virtual void __fastcall Notification(System::Classes::TComponent* AComponent, System::Classes::TOperation Operation);
	void __fastcall DataChange(System::TObject* Sender);
	virtual void __fastcall Loaded();
	System::UnicodeString __fastcall GetFieldValue(const System::UnicodeString FieldName);
	System::UnicodeString __fastcall GetUrl(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element = (Htmldraw::TElement*)(0x0));
	virtual void __fastcall CreateDoc();
	virtual void __fastcall SetOnGetUrl(Htmldraw::TGetUrlEvent GU);
	System::UnicodeString __fastcall GetParam(Htmldraw::TElement* const Element, const System::UnicodeString Param);
	
public:
	__fastcall virtual THtDBLabel(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtDBLabel();
	
__published:
	__property Data::Db::TDataSource* DataSource = {read=GetDataSource, write=SetDataSource};
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE void __fastcall Register(void);
}	/* namespace Htmldbcomp */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTMLDBCOMP)
using namespace Htmldbcomp;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtmldbcompHPP
