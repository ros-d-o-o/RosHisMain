// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htinet.pas' rev: 33.00 (Windows)

#ifndef HtinetHPP
#define HtinetHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <Winapi.Windows.hpp>
#include <System.SysUtils.hpp>
#include <System.StrUtils.hpp>
#include <htutils.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htinet
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS EHtInetException;
class DELPHICLASS THtInetClient;
struct URL_COMPONENTS;
struct WINHTTP_PROXY_INFO;
struct WINHTTP_CURRENT_USER_IE_PROXY_CONFIG;
struct _CERT_CHAIN_ELEMENT;
struct _CERT_SIMPLE_CHAIN;
//-- type declarations -------------------------------------------------------
#pragma pack(push,4)
class PASCALIMPLEMENTATION EHtInetException : public System::Sysutils::Exception
{
	typedef System::Sysutils::Exception inherited;
	
public:
	/* Exception.Create */ inline __fastcall EHtInetException(const System::UnicodeString Msg) : System::Sysutils::Exception(Msg) { }
	/* Exception.CreateFmt */ inline __fastcall EHtInetException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High) : System::Sysutils::Exception(Msg, Args, Args_High) { }
	/* Exception.CreateRes */ inline __fastcall EHtInetException(NativeUInt Ident)/* overload */ : System::Sysutils::Exception(Ident) { }
	/* Exception.CreateRes */ inline __fastcall EHtInetException(System::PResStringRec ResStringRec)/* overload */ : System::Sysutils::Exception(ResStringRec) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtInetException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtInetException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High) { }
	/* Exception.CreateHelp */ inline __fastcall EHtInetException(const System::UnicodeString Msg, int AHelpContext) : System::Sysutils::Exception(Msg, AHelpContext) { }
	/* Exception.CreateFmtHelp */ inline __fastcall EHtInetException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High, int AHelpContext) : System::Sysutils::Exception(Msg, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtInetException(NativeUInt Ident, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtInetException(System::PResStringRec ResStringRec, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtInetException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtInetException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High, AHelpContext) { }
	/* Exception.Destroy */ inline __fastcall virtual ~EHtInetException() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtInetClient : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	void __fastcall SendGetRequest(const System::UnicodeString AURL, const System::WideString ACommand, const System::RawByteString query = System::RawByteString());
	void __fastcall GetClientCertificates(System::Classes::TList* const ACertificateList);
	void __fastcall GetResponse(System::UnicodeString &AResult);
	
protected:
	System::UnicodeString LastHost;
	System::UnicodeString LastPath;
	System::UnicodeString LastURL;
	void *Connect;
	void *Request;
	System::UnicodeString __fastcall GetCharset(const System::UnicodeString AContentType);
	
public:
	int TimeOut;
	System::UnicodeString User;
	System::UnicodeString Password;
	System::UnicodeString Referer;
	System::UnicodeString ContentType;
	System::UnicodeString ResponseContentType;
	unsigned ResponseCode;
	__fastcall THtInetClient();
	__fastcall virtual ~THtInetClient();
	System::UnicodeString __fastcall Get(const System::UnicodeString AURL);
	System::DynamicArray<System::Byte> __fastcall GetBytes(const System::UnicodeString AURL);
	System::UnicodeString __fastcall Post(const System::UnicodeString AURL, const System::RawByteString query, const System::UnicodeString AContentType = System::UnicodeString());
	System::UnicodeString __fastcall Delete(const System::UnicodeString AURL, const System::RawByteString query, const System::UnicodeString AContentType = System::UnicodeString());
};

#pragma pack(pop)

typedef void * HINTERNET;

typedef void * *PHINTERNET;

typedef PHINTERNET LPHINTERNET;

typedef System::Word INTERNET_PORT;

typedef int *PInternetScheme;

typedef int TInternetScheme;

typedef URL_COMPONENTS *PURLComponents;

struct DECLSPEC_DRECORD URL_COMPONENTS
{
public:
	unsigned dwStructSize;
	System::WideChar *lpszScheme;
	unsigned dwSchemeLength;
	int nScheme;
	System::WideChar *lpszHostName;
	unsigned dwHostNameLength;
	System::Word nPort;
	System::Word pad;
	System::WideChar *lpszUserName;
	unsigned dwUserNameLength;
	System::WideChar *lpszPassword;
	unsigned dwPasswordLength;
	System::WideChar *lpszUrlPath;
	unsigned dwUrlPathLength;
	System::WideChar *lpszExtraInfo;
	unsigned dwExtraInfoLength;
};


typedef URL_COMPONENTS TURLComponents;

typedef PURLComponents LPURL_COMPONENTS;

typedef WINHTTP_PROXY_INFO *PWINHTTP_PROXY_INFO;

struct DECLSPEC_DRECORD WINHTTP_PROXY_INFO
{
public:
	unsigned dwAccessType;
	System::WideChar *lpszProxy;
	System::WideChar *lpszProxyBypass;
};


typedef WINHTTP_PROXY_INFO TWINHTTP_PROXY_INFO;

typedef PWINHTTP_PROXY_INFO LPWINHTTP_PROXY_INFO;

typedef WINHTTP_CURRENT_USER_IE_PROXY_CONFIG *PWINHTTP_CURRENT_USER_IE_PROXY_CONFIG;

struct DECLSPEC_DRECORD WINHTTP_CURRENT_USER_IE_PROXY_CONFIG
{
public:
	System::LongBool fAutoDetect;
	System::WideChar *lpszAutoConfigUrl;
	System::WideChar *lpszProxy;
	System::WideChar *lpszProxyBypass;
};


typedef WINHTTP_CURRENT_USER_IE_PROXY_CONFIG TWINHTTP_CURRENT_USER_IE_PROXY_CONFIG;

typedef PWINHTTP_CURRENT_USER_IE_PROXY_CONFIG LPWINHTTP_CURRENT_USER_IE_PROXY_CONFIG;

typedef NativeUInt HCRYPTPROV;

struct DECLSPEC_DRECORD _CERT_CHAIN_ELEMENT
{
public:
	unsigned cbSize;
	_CERT_CONTEXT *pCertContext;
	_CERT_TRUST_STATUS TrustStatus;
	void *pRevocationInfo;
	void *pIssuanceUsage;
	void *pApplicationUsage;
	System::WideChar *pwszExtendedErrorInfo;
};


typedef _CERT_CHAIN_ELEMENT CERT_CHAIN_ELEMENT;

typedef _CERT_CHAIN_ELEMENT *PCERT_CHAIN_ELEMENT;

typedef PCERT_CHAIN_ELEMENT *PPCERT_CHAIN_ELEMENT;

struct DECLSPEC_DRECORD _CERT_SIMPLE_CHAIN
{
public:
	unsigned cbSize;
	_CERT_TRUST_STATUS TrustStatus;
	unsigned cElement;
	PCERT_CHAIN_ELEMENT *rgpElement;
	void *pTrustListInfo;
	System::LongBool fHasRevocationFreshnessTime;
	unsigned dwRevocationFreshnessTime;
};


typedef _CERT_SIMPLE_CHAIN CERT_SIMPLE_CHAIN;

typedef _CERT_SIMPLE_CHAIN *PCERT_SIMPLE_CHAIN;

typedef PCERT_SIMPLE_CHAIN *PPCERT_SIMPLE_CHAIN;

typedef PCCERT_CHAIN_CONTEXT *PPCCERT_CHAIN_CONTEXT;

typedef void __fastcall (*PFN_CERT_CHAIN_FIND_BY_ISSUER_CALLBACK)(void);

//-- var, const, procedure ---------------------------------------------------
static const System::Word ERROR_WINHTTP_AUTO_PROXY_SERVICE_ERROR = System::Word(0x2f92);
static const System::Word ERROR_WINHTTP_BAD_AUTO_PROXY_SCRIPT = System::Word(0x2f86);
static const System::Word ERROR_WINHTTP_UNABLE_TO_DOWNLOAD_SCRIPT = System::Word(0x2f87);
static const System::Word ERROR_WINHTTP_NOT_INITIALIZED = System::Word(0x2f8c);
static const System::Word ERROR_WINHTTP_SECURE_FAILURE = System::Word(0x2f8f);
static const System::Word ERROR_WINHTTP_SECURE_CERT_DATE_INVALID = System::Word(0x2f05);
static const System::Word ERROR_WINHTTP_SECURE_CERT_CN_INVALID = System::Word(0x2f06);
static const System::Word ERROR_WINHTTP_SECURE_INVALID_CA = System::Word(0x2f0d);
static const System::Word ERROR_WINHTTP_SECURE_CERT_REV_FAILED = System::Word(0x2f19);
static const System::Word ERROR_WINHTTP_SECURE_CHANNEL_ERROR = System::Word(0x2f7d);
static const System::Word ERROR_WINHTTP_SECURE_INVALID_CERT = System::Word(0x2f89);
static const System::Word ERROR_WINHTTP_SECURE_CERT_REVOKED = System::Word(0x2f8a);
static const System::Word ERROR_WINHTTP_SECURE_CERT_WRONG_USAGE = System::Word(0x2f93);
static const System::Word ERROR_WINHTTP_AUTODETECTION_FAILED = System::Word(0x2f94);
static const System::Word ERROR_WINHTTP_HEADER_COUNT_EXCEEDED = System::Word(0x2f95);
static const System::Word ERROR_WINHTTP_HEADER_SIZE_OVERFLOW = System::Word(0x2f96);
static const System::Word ERROR_WINHTTP_CHUNKED_ENCODING_HEADER_SIZE_OVERFLOW = System::Word(0x2f97);
static const System::Word ERROR_WINHTTP_RESPONSE_DRAIN_OVERFLOW = System::Word(0x2f98);
static const System::Word WINHTTP_ERROR_LAST = System::Word(0x2f98);
static const System::Word WINHTTP_FLAG_NULL_CODEPAGE = System::Word(0x8);
static const System::Word CERT_CHAIN_FIND_BY_ISSUER_COMPARE_KEY_FLAG1 = System::Word(0x1);
static const System::Word CERT_CHAIN_FIND_BY_ISSUER_COMPLEX_CHAIN_FLAG1 = System::Word(0x2);
static const System::Word CERT_CHAIN_FIND_BY_ISSUER_CACHE_ONLY_URL_FLAG1 = System::Word(0x4);
static const System::Word CERT_CHAIN_FIND_BY_ISSUER_LOCAL_MACHINE_FLAG1 = System::Word(0x8);
static const System::Word CERT_CHAIN_FIND_BY_ISSUER_NO_KEY_FLAG1 = System::Word(0x4000);
static const System::Word CERT_CHAIN_FIND_BY_ISSUER_CACHE_ONLY_FLAG1 = System::Word(0x8000);
static const System::Int8 CERT_CHAIN_FIND_BY_ISSUER1 = System::Int8(0x1);
static const System::Int8 CERT_INFO_VERSION_FLAG1 = System::Int8(0x1);
static const System::Int8 CERT_INFO_SERIAL_NUMBER_FLAG1 = System::Int8(0x2);
static const System::Int8 CERT_INFO_SIGNATURE_ALGORITHM_FLAG1 = System::Int8(0x3);
static const System::Int8 CERT_INFO_ISSUER_FLAG1 = System::Int8(0x4);
static const System::Int8 CERT_INFO_NOT_BEFORE_FLAG1 = System::Int8(0x5);
static const System::Int8 CERT_INFO_NOT_AFTER_FLAG1 = System::Int8(0x6);
static const System::Int8 CERT_INFO_SUBJECT_FLAG1 = System::Int8(0x7);
static const System::Int8 CERT_INFO_SUBJECT_PUBLIC_KEY_INFO_FLAG1 = System::Int8(0x8);
static const System::Int8 CERT_INFO_ISSUER_UNIQUE_ID_FLAG1 = System::Int8(0x9);
static const System::Int8 CERT_INFO_SUBJECT_UNIQUE_ID_FLAG1 = System::Int8(0xa);
static const System::Int8 CERT_INFO_EXTENSION_FLAG1 = System::Int8(0xb);
static const System::Word CERT_COMPARE_MASK1 = System::Word(0xffff);
static const System::Int8 CERT_COMPARE_SHIFT1 = System::Int8(0x10);
static const System::Int8 CERT_COMPARE_ANY1 = System::Int8(0x0);
static const System::Int8 CERT_COMPARE_SHA1_HASH1 = System::Int8(0x1);
static const System::Int8 CERT_COMPARE_NAME1 = System::Int8(0x2);
static const System::Int8 CERT_COMPARE_ATTR1 = System::Int8(0x3);
static const System::Int8 CERT_COMPARE_MD5_HASH1 = System::Int8(0x4);
static const System::Int8 CERT_COMPARE_PROPERTY1 = System::Int8(0x5);
static const System::Int8 CERT_COMPARE_PUBLIC_KEY1 = System::Int8(0x6);
static const System::Int8 CERT_COMPARE_HASH1 = System::Int8(0x1);
static const System::Int8 CERT_COMPARE_NAME_STR_A1 = System::Int8(0x7);
static const System::Int8 CERT_COMPARE_NAME_STR_W1 = System::Int8(0x8);
static const System::Int8 CERT_COMPARE_KEY_SPEC1 = System::Int8(0x9);
static const System::Int8 CERT_COMPARE_ENHKEY_USAGE1 = System::Int8(0xa);
static const System::Int8 CERT_COMPARE_CTL_USAGE1 = System::Int8(0xa);
static const System::Int8 CERT_COMPARE_SUBJECT_CERT1 = System::Int8(0xb);
static const System::Int8 CERT_COMPARE_ISSUER_OF1 = System::Int8(0xc);
static const System::Int8 CERT_COMPARE_EXISTING1 = System::Int8(0xd);
static const System::Int8 CERT_COMPARE_SIGNATURE_HASH1 = System::Int8(0xe);
static const System::Int8 CERT_COMPARE_KEY_IDENTIFIER1 = System::Int8(0xf);
static const System::Int8 CERT_COMPARE_CERT_ID1 = System::Int8(0x10);
static const System::Int8 CERT_FIND_ANY1 = System::Int8(0x0);
static const int CERT_FIND_SHA1_HASH1 = int(0x10000);
static const int CERT_FIND_MD5_HASH1 = int(0x40000);
static const int CERT_FIND_SIGNATURE_HASH1 = int(0xe0000);
static const int CERT_FIND_KEY_IDENTIFIER1 = int(0xf0000);
static const int CERT_FIND_HASH1 = int(0x10000);
static const int CERT_FIND_PROPERTY1 = int(0x50000);
static const int CERT_FIND_PUBLIC_KEY1 = int(0x60000);
static const int CERT_FIND_SUBJECT_NAME1 = int(0x20007);
static const int CERT_FIND_SUBJECT_ATTR1 = int(0x30007);
static const int CERT_FIND_ISSUER_NAME1 = int(0x20004);
static const int CERT_FIND_ISSUER_ATTR1 = int(0x30004);
static const int CERT_FIND_SUBJECT_STR_A1 = int(0x70007);
static const int CERT_FIND_SUBJECT_STR_W1 = int(0x80007);
static const int CERT_FIND_SUBJECT_STR1 = int(0x80007);
static const int CERT_FIND_ISSUER_STR_A1 = int(0x70004);
static const int CERT_FIND_ISSUER_STR_W1 = int(0x80004);
static const int CERT_FIND_ISSUER_STR1 = int(0x80004);
static const int CERT_FIND_KEY_SPEC1 = int(0x90000);
static const int CERT_FIND_ENHKEY_USAGE1 = int(0xa0000);
static const int CERT_FIND_CTL_USAGE1 = int(0xa0000);
static const int CERT_FIND_SUBJECT_CERT1 = int(0xb0000);
static const int CERT_FIND_ISSUER_OF1 = int(0xc0000);
static const int CERT_FIND_EXISTING1 = int(0xd0000);
static const int CERT_FIND_CERT_ID1 = int(0x100000);
static const System::Int8 CRYPT_ASN_ENCODING1 = System::Int8(0x1);
static const System::Int8 CRYPT_NDR_ENCODING1 = System::Int8(0x2);
static const System::Int8 X509_ASN_ENCODING1 = System::Int8(0x1);
static const System::Int8 X509_NDR_ENCODING1 = System::Int8(0x2);
static const int PKCS_7_ASN_ENCODING1 = int(0x10000);
static const int PKCS_7_NDR_ENCODING1 = int(0x20000);
static const System::Int8 CERT_SIMPLE_NAME_STR1 = System::Int8(0x1);
static const int CERT_NAME_STR_CRLF_FLAG1 = int(0x8000000);
extern "C" System::LongBool __stdcall WinHttpQueryDataAvailable(void * hRequest, unsigned &lpdwNumberOfBytesAvailable);
}	/* namespace Htinet */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTINET)
using namespace Htinet;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtinetHPP
