// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htmailsend.pas' rev: 33.00 (Windows)

#ifndef HtmailsendHPP
#define HtmailsendHPP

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
#include <Winapi.Mapi.hpp>
#include <Winapi.WinSock.hpp>
#include <htutils.hpp>
#include <htxml.hpp>
#include <System.DateUtils.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htmailsend
{
//-- forward type declarations -----------------------------------------------
//-- type declarations -------------------------------------------------------
//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE void __fastcall SendMAPI(NativeUInt Handle, const System::AnsiString MailTo, const System::AnsiString Subject, const System::AnsiString Body, const System::AnsiString AttachmentFile);
extern DELPHI_PACKAGE void __fastcall SendSMTP(const System::AnsiString SMTP, const System::AnsiString UserName, const System::AnsiString Password, int Port, System::UnicodeString From, System::UnicodeString Dest, System::UnicodeString Subject, System::UnicodeString Body, System::UnicodeString FileName, bool Confirm = false, Htxml::THtXMLNode* Attachments = (Htxml::THtXMLNode*)(0x0), System::Classes::TStringList* Log = (System::Classes::TStringList*)(0x0));
}	/* namespace Htmailsend */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTMAILSEND)
using namespace Htmailsend;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtmailsendHPP
